"
I'm (a particular version of) the 'Noto Color Emoji' font.

Thee the `baseUrl`.
"
Class {
	#name : #AeNotoColorEmojiDownloadedFont,
	#superclass : #AeDownloadedFont,
	#category : #'Alexandrie-FreeType-Tests-Downloaded'
}

{ #category : #accessing }
AeNotoColorEmojiDownloadedFont >> baseUrl [

	^ 'https://raw.githubusercontent.com/googlefonts/noto-emoji/v2018-08-10-unicode11/fonts/'
]

{ #category : #accessing }
AeNotoColorEmojiDownloadedFont >> familyName [
	
	^ 'Noto Color Emoji'
]

{ #category : #accessing }
AeNotoColorEmojiDownloadedFont >> fileName [
	
	^ 'NotoColorEmoji.ttf'
]
