"
I test the download of the fonts that the subclasses of `AeDownloadedFont` describe. My tests need a network connection.
"
Class {
	#name : #AeDownloadedFontTest,
	#superclass : #TestCase,
	#category : #'Alexandrie-FreeType-Tests-Downloaded'
}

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
