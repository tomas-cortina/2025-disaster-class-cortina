Class {
	#name : 'WormholeCell',
	#superclass : 'Cell',
	#instVars : [
		'linkedCell'
	],
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'instance creation' }
WormholeCell class >> newPairIn: someCells at: aPosition and: anotherPosition [

	| firstWormhole secondWormhole |
	firstWormhole := FirstWormhole new.
	secondWormhole := SecondWormhole new.
	firstWormhole linkWith: secondWormhole.
	secondWormhole linkWith: firstWormhole.
	someCells at: (aPosition min: anotherPosition) put: firstWormhole.
	someCells at: (aPosition max: anotherPosition) put: secondWormhole
]

{ #category : 'effects' }
WormholeCell >> applyNormalEffectTo: aShip in: aBoard [

	aBoard transport: aShip to: linkedCell
]

{ #category : 'effects' }
WormholeCell >> invert [

	self onlyInvertSelf.
	linkedCell onlyInvertSelf
]

{ #category : 'initialization' }
WormholeCell >> linkWith: anotherWormholeCell [

	linkedCell := anotherWormholeCell
]

{ #category : 'effects' }
WormholeCell >> onlyInvertSelf [

	super invert
]
