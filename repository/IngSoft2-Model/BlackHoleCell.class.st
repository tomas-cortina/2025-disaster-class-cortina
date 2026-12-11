Class {
	#name : 'BlackHoleCell',
	#superclass : 'Cell',
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'effects' }
BlackHoleCell >> applyInvertedEffectTo: aShip in: aBoard [

	aShip move: 4 in: aBoard
]

{ #category : 'effects' }
BlackHoleCell >> applyNormalEffectTo: aShip in: aBoard [

	aShip move: -4 in: aBoard
]
