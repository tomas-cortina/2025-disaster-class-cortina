Class {
	#name : 'TurnManager',
	#superclass : 'Object',
	#instVars : [
		'ships',
		'shipTurnIndex'
	],
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'instance creation' }
TurnManager class >> withShips: someShips [

	someShips isEmpty ifTrue: [
		Error signal: 'Must have at least one ship' ].
	^ self new initializeWithShips: someShips
]

{ #category : 'turns' }
TurnManager >> advanceToNextPlayer [

	shipTurnIndex := shipTurnIndex \\ ships size + 1
]

{ #category : 'turns' }
TurnManager >> currentTurnsShip [

	^ ships at: shipTurnIndex
]

{ #category : 'initialization' }
TurnManager >> initializeWithShips: someShips [

	ships := someShips.
	shipTurnIndex := 1
]

{ #category : 'turns' }
TurnManager >> playTurnWith: someDice in: aBoard rewardingWith: someRewards [

	| ship |
	ship := self currentTurnsShip.
	ship
		playTurnIn: aBoard
		withDiceResult: (someDice throwFor: ship rewardingWith: someRewards).
	self advanceToNextPlayer
]

{ #category : 'turns' }
TurnManager >> skipTurn [

	self currentTurnsShip skipTurn.
	self advanceToNextPlayer
]
