"
I test the edges of a form that an `AeCanvas` draws larger than its size.
"
Class {
	#name : #AeCanvasFormBackgroundTest,
	#superclass : #TestCase,
	#category : #'Alexandrie-Canvas-Tests-Base'
}

{ #category : #helpers }
AeCanvasFormBackgroundTest >> alphasOfFormEnlargedWith: aBlock [
	"Enlarge a red form 10 times, and return the alpha of the pixels of the first row"

	| canvas form |
	form := Form extent: 4 @ 4 depth: 32.
	form fillColor: Color red.
	canvas := AeCanvas extent: 40 @ 40.
	canvas
		pathScale: 10 asPoint asFloatPoint;
		pathFactory: [ :cairoContext | cairoContext rectangleTo: form extent ].
	aBlock value: canvas value: form.
	canvas
		setBorderOff;
		drawFigure.
	^ (0 to: 39) collect: [ :x | (canvas asForm colorAt: x @ 0) alpha ]
]

{ #category : #tests }
AeCanvasFormBackgroundTest >> testEdgesFadeByDefault [

	| alphas |
	alphas := self alphasOfFormEnlargedWith: [ :canvas :form | canvas setBackgroundWithForm: form alpha: 1.0 ].
	self assert: alphas first < 1
]

{ #category : #tests }
AeCanvasFormBackgroundTest >> testEdgesStayOpaqueWithPad [

	| alphas |
	alphas := self alphasOfFormEnlargedWith: [ :canvas :form | canvas setBackgroundWithForm: form extendMode: AeCairoExtendMode pad alpha: 1.0 ].
	self assert: alphas asSet asArray equals: #( 1.0 )
]
