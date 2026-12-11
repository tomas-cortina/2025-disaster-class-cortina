Class {
	#name : 'Card',
	#superclass : 'Object',
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'instance creation' }
Card class >> defaultDeck [

	^ {
		  Cancellation new.
		  Repeat new.
		  Acceleration new.
		  Ally new.
		  Overload new.
		  Redo new.
		  Reversal new.
		  TimeMachine new } shuffled
]

{ #category : 'playing' }
Card >> lastUsedCard: aCard [

	^ self
]

{ #category : 'playing' }
Card >> use: aCardEnforcer from: cardThrower target: aTarget [

	self subclassResponsibility
]

{ #category : 'playing' }
Card >> verifyCanBePlayedBy: aShip with: aTurnManager [

	self subclassResponsibility
]
