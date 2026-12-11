Class {
	#name : 'NullCard',
	#superclass : 'Card',
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'playing' }
NullCard >> signalThereIsNoCardToRedo [

	Error signal: 'There is no card to redo'
]

{ #category : 'playing' }
NullCard >> use: aCardEnforcer from: cardThrower target: aTarget [

	self signalThereIsNoCardToRedo
]

{ #category : 'playing' }
NullCard >> verifyCanBePlayedBy: aShip with: aTurnManager [

	self signalThereIsNoCardToRedo
]
