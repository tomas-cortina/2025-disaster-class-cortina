Class {
	#name : 'CardCell',
	#superclass : 'Cell',
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'effects' }
CardCell >> applyInvertedEffectTo: aShip in: aBoard [

	aShip discardRandomCard
]

{ #category : 'effects' }
CardCell >> applyNormalEffectTo: aShip in: aBoard [

	aBoard dealRandomCardTo: aShip
]
