Class {
	#name : 'NormalState',
	#superclass : 'CellState',
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'effects' }
NormalState >> applyEffectFrom: aCell to: aShip in: aBoard [

	aCell applyNormalEffectTo: aShip in: aBoard
]

{ #category : 'effects' }
NormalState >> invert [

	^ InvertedState new
]
