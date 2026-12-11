Class {
	#name : 'Cell',
	#superclass : 'Object',
	#instVars : [
		'shipContainer',
		'state'
	],
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'effects' }
Cell >> applyEffectTo: aShip in: aBoard [

	state applyEffectFrom: self to: aShip in: aBoard
]

{ #category : 'effects' }
Cell >> applyInvertedEffectTo: aShip in: aBoard [

	self subclassResponsibility
]

{ #category : 'effects' }
Cell >> applyNormalEffectTo: aShip in: aBoard [

	self subclassResponsibility
]

{ #category : 'adding' }
Cell >> enters: aShip [

	shipContainer add: aShip
]

{ #category : 'adding' }
Cell >> entersAll: someShips [

	someShips do: [ :each | self enters: each ]
]

{ #category : 'accessing' }
Cell >> getShips [

	^ shipContainer copy
]

{ #category : 'testing' }
Cell >> includes: aShip [

	^ shipContainer includes: aShip
]

{ #category : 'initialization' }
Cell >> initialize [

	shipContainer := OrderedCollection new.
	state := NormalState new
]

{ #category : 'effects' }
Cell >> invert [

	state := state invert
]

{ #category : 'removing' }
Cell >> leaves: aShip [

	shipContainer remove: aShip
]
