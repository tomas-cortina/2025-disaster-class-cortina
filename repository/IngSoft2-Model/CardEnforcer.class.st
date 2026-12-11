Class {
	#name : 'CardEnforcer',
	#superclass : 'Object',
	#instVars : [
		'ships',
		'board',
		'activeCards',
		'turnManager',
		'lastCard'
	],
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'instance creation' }
CardEnforcer class >> withShips: someShips withBoard: aBoard withTurnManager: aTurnManager [

	^ self new
		  initializeWithShips: someShips
		  withBoard: aBoard
		  withTurnManager: aTurnManager
]

{ #category : 'effects' }
CardEnforcer >> addActiveCardEffect: aCard [

	activeCards add: aCard
]

{ #category : 'effects' }
CardEnforcer >> applyLastCardEffectTo: aShip [

	board applyLastCardEffectTo: aShip
]

{ #category : 'effects' }
CardEnforcer >> changeDiceAdjustmentOfAllShipsBy: anAmount [

	ships do: [ :ship | ship changeDiceAdjustmentBy: anAmount ]
]

{ #category : 'removing' }
CardEnforcer >> disableCardEffect: aCard [

	activeCards
		remove: aCard
		ifAbsent: [ Error signal: 'There is no such active card' ].
	aCard removeEffectsWith: self
]

{ #category : 'searching' }
CardEnforcer >> findShip: aShipName [

	^ ships
		  detect: [ :ship | ship name = aShipName ]
		  ifNone: [ Error signal: 'No ship name found' ]
]

{ #category : 'initialization' }
CardEnforcer >> initializeWithShips: someShips withBoard: aBoard withTurnManager: aTurnManager [

	ships := someShips.
	board := aBoard.
	turnManager := aTurnManager.
	activeCards := OrderedCollection new.
	lastCard := NullCard new
]

{ #category : 'effects' }
CardEnforcer >> invertCell: anIndex [

	board invertCellAt: anIndex
]

{ #category : 'playing' }
CardEnforcer >> playCard: aCard from: aShip target: aTarget [

	aCard verifyCanBePlayedBy: aShip with: turnManager.
	aShip verifyHas: aCard.
	aCard use: self from: aShip target: aTarget.
	aShip useCard: aCard.
	lastCard := aCard lastUsedCard: lastCard
]

{ #category : 'playing' }
CardEnforcer >> redoLastCardFrom: aShip target: aTarget [

	lastCard verifyCanBePlayedBy: aShip with: turnManager.
	lastCard use: self from: aShip target: aTarget
]

{ #category : 'effects' }
CardEnforcer >> timeMachineEffectTo: aTarget [

	| ship |
	ship := self findShip: aTarget.
	ship verifyCanRestoreFuelWithAlly.
	ship restoreFuel.
	ship restoreAllyFuel
]
