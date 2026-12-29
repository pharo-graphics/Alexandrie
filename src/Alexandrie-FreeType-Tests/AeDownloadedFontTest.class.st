"
I test the download of the fonts that the subclasses of `AeDownloadedFont` describe. My tests need a network connection.
"
Class {
	#name : #AeDownloadedFontTest,
	#superclass : #TestCase,
	#category : #'Alexandrie-FreeType-Tests-Downloaded'
}

{ #category : #tests }
AeDownloadedFontTest >> testDownload [

	| aFont aDirectory |
	self timeLimit: 60 seconds.

	aDirectory := FileReference newTempFilePrefix: 'AeDownloadedFontTest' suffix: ''.
	aFont := AeCascadiaCodeDownloadedFont new
		downloadDirectory: aDirectory;
		yourself.

	[	self shouldnt: [ aFont download ] raise: Deprecation.
		self assert: aFont isDownloaded
	] ensure: [ aDirectory ensureDeleteAll ]
]

{ #category : #tests }
AeDownloadedFontTest >> testUrlsDoNotRedirect [
	"The headers of a redirection from github.com can be longer than what Zinc accepts."

	self timeLimit: 60 seconds.

	AeDownloadedFont allSubclassesDo: [ :each |
		| aFont aClient |
		aFont := each new.
		aClient := ZnClient new.
		aClient
			beOneShot;
			followRedirects: false;
			head: aFont baseUrl, aFont fileName.
		self assert: aClient response code equals: 200 ]
]
