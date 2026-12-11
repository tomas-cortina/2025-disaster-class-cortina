Class {
	#name : 'InvertedState',
	#superclass : 'CellState',
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'effects' }
InvertedState >> applyEffectFrom: aCell to: aShip in: aBoard [

	aCell applyInvertedEffectTo: aShip in: aBoard
]

{ #category : 'effects' }
InvertedState >> invert [

	^ NormalState new
]
