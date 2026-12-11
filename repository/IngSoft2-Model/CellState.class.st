Class {
	#name : 'CellState',
	#superclass : 'Object',
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'effects' }
CellState >> applyEffectFrom: aCell to: aShip in: aBoard [

	self subclassResponsibility
]

{ #category : 'effects' }
CellState >> invert [

	self subclassResponsibility
]
