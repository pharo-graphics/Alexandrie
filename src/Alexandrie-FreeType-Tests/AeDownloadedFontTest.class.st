"
I test the addresses and the download of the fonts that the subclasses of `AeDownloadedFont` describe. My tests need no network connection.
"
Class {
	#name : #AeDownloadedFontTest,
	#superclass : #TestCase,
	#category : #'Alexandrie-FreeType-Tests-Downloaded'
}

{ #category : #tests }
AeDownloadedFontTest >> testDownload [
	"The server is in the image, so that this test needs no network. The class of the font is anonymous, so that #ensureAllDownloadedAt: does not find it."

	| aFontClass aDirectory |
	aDirectory := FileReference newTempFilePrefix: 'AeDownloadedFontTest' suffix: ''.
	aFontClass := AeCascadiaCodeDownloadedFont newAnonymousSubclass.

	[ ZnServer withOSAssignedPortDo: [ :aServer |
		| aFont |
		aServer onRequestRespond: [ :aRequest | ZnResponse ok: (ZnEntity bytes: #[ 1 2 3 ]) ].
		aFontClass compile: 'baseUrl ^ ', aServer localUrl asString printString.
		aFont := aFontClass new
			downloadDirectory: aDirectory;
			yourself.

		self shouldnt: [ aFont download ] raise: Deprecation.
		self
			assert: (aFont fileReference binaryReadStreamDo: [ :aStream | aStream upToEnd ])
			equals: #[ 1 2 3 ] ]
	] ensure: [ aDirectory ensureDeleteAll ]
]

{ #category : #tests }
AeDownloadedFontTest >> testUrlsAvoidRedirection [
	"github.com redirects to raw.githubusercontent.com, with a header that can be longer than what Zinc accepts."

	AeDownloadedFont allSubclassesDo: [ :each |
		self deny: each new baseUrl asZnUrl host equals: 'github.com' ]
]
