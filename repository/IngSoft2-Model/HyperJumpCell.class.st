Class {
	#name : 'HyperJumpCell',
	#superclass : 'Cell',
	#instVars : [
		'lengths'
	],
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'instance creation' }
HyperJumpCell class >> withLengths: aCollectionOfLenghts [

	^ self new initializeWith: aCollectionOfLenghts
]

{ #category : 'effects' }
HyperJumpCell >> applyInvertedEffectTo: aShip in: aBoard [

	aShip move: (self nextLengthIn: aBoard) negated in: aBoard
]

{ #category : 'effects' }
HyperJumpCell >> applyNormalEffectTo: aShip in: aBoard [

	aShip move: (self nextLengthIn: aBoard) in: aBoard
]

{ #category : 'initialization' }
HyperJumpCell >> initializeWith: someLengths [

	lengths := someLengths asOrderedCollection
]

{ #category : 'effects' }
HyperJumpCell >> nextLengthIn: aBoard [

	| length |
	length := lengths removeFirst.
	lengths addLast: length.
	^ length toCellsOf: aBoard
]
