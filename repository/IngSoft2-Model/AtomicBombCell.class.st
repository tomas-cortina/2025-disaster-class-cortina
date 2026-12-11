Class {
	#name : 'AtomicBombCell',
	#superclass : 'Cell',
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'effects' }
AtomicBombCell >> applyInvertedEffectTo: aShip in: aBoard [

	self applyNormalEffectTo: aShip in: aBoard
]

{ #category : 'effects' }
AtomicBombCell >> applyNormalEffectTo: aShip in: aBoard [

	aBoard moveAllToStart
]
