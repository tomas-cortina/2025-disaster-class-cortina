Class {
	#name : 'HyperGravityCell',
	#superclass : 'Cell',
	#instVars : [
		'requiredRoll'
	],
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'instance creation' }
HyperGravityCell class >> requiringMinimumRoll: aNumber [

	^ self new initializeWithRequiredRoll: aNumber
]

{ #category : 'effects' }
HyperGravityCell >> applyInvertedEffectTo: aShip in: aBoard [

	aShip changeRequiredRollTo: 0
]

{ #category : 'effects' }
HyperGravityCell >> applyNormalEffectTo: aShip in: aBoard [

	aShip changeRequiredRollTo: requiredRoll
]

{ #category : 'initialization' }
HyperGravityCell >> initializeWithRequiredRoll: aNumber [

	requiredRoll := aNumber
]
