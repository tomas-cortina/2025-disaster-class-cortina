Class {
	#name : 'MoonWalkCell',
	#superclass : 'Cell',
	#instVars : [
		'stepsBack'
	],
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'instance creation' }
MoonWalkCell class >> withSteps: aNumberOfSteps [

	^ self new initializeWithSteps: aNumberOfSteps
]

{ #category : 'effects' }
MoonWalkCell >> applyInvertedEffectTo: aShip in: aBoard [

	aBoard moveAll: stepsBack except: aShip
]

{ #category : 'effects' }
MoonWalkCell >> applyNormalEffectTo: aShip in: aBoard [

	aBoard moveAll: stepsBack negated except: aShip
]

{ #category : 'initialization' }
MoonWalkCell >> initializeWithSteps: aNumberOfSteps [

	stepsBack := aNumberOfSteps
]
