Class {
	#name : 'SpaceShipGame',
	#superclass : 'Object',
	#instVars : [
		'board',
		'dice',
		'ships',
		'cardEnforcer',
		'turnManager',
		'rewards'
	],
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'instance creation' }
SpaceShipGame class >> withShipsNamed: someShipNames playedWith: someDice createdWith: aCellGenerator withWormholesAt: aFirstWormholeLocation and: aSecondWormholeLocation onABoardSized: aBoardSize whichToParsecsIs: anAmountOfParsecs forLaps: aLapCount withRewards: someRewards andDeck: aDeckOfCards [

	^ self new
		  initializeWith: someShipNames
		  withDice: someDice
		  withGenerator: aCellGenerator
		  withWormholesAt: aFirstWormholeLocation
		  and: aSecondWormholeLocation
		  withBoardSize: aBoardSize
		  withParsecs: anAmountOfParsecs
		  withLaps: aLapCount
		  withRewards: someRewards
		  andDeck: aDeckOfCards
]

{ #category : 'instance creation' }
SpaceShipGame class >> withShipsNamed: someShipNames playedWith: someDice onABoardSized: aBoardSize whichToParsecsIs: aLengthInParsecs forLaps: aLapCount withWormholesAt: aFirstWormholeLocation and: aSecondWormholeLocation [

	^ self
		  withShipsNamed: someShipNames
		  playedWith: someDice
		  createdWith: (CellGenerator
				   defaultWithCellCount: aBoardSize
				   andMaxThrow: (Dice with: someDice) maxThrow)
		  withWormholesAt: aFirstWormholeLocation
		  and: aSecondWormholeLocation
		  onABoardSized: aBoardSize
		  whichToParsecsIs: aLengthInParsecs
		  forLaps: aLapCount
		  withRewards: RewardManager default
		  andDeck: Card defaultDeck
]

{ #category : 'accessing' }
SpaceShipGame >> deckOf: aShipName [

	^ (self findShip: aShipName) cards
]

{ #category : 'accessing' }
SpaceShipGame >> findShip: aShipName [

	^ cardEnforcer findShip: aShipName
]

{ #category : 'initialization' }
SpaceShipGame >> initializeWith: someShipNames withDice: someDice withGenerator: aCellGenerator withWormholesAt: aWormholeStartLocation and: aWormholeEndLocation withBoardSize: aBoardSize withParsecs: aLengthInParsecs withLaps: aLapCount withRewards: someRewards andDeck: aDeckOfCards [

	dice := Dice with: someDice.
	ships := someShipNames collect: [ :eachName |
		         Ship withName: eachName and: 2 * dice maxThrow ].
	ships do: [ :ship |
		ship
			giveCard: aDeckOfCards first deepCopy;
			giveCard: aDeckOfCards second deepCopy ].
	turnManager := TurnManager withShips: ships.
	board := Board
		         withShips: ships
		         boardSize: aBoardSize
		         lengthInParsecs: aLengthInParsecs
		         lapsToWin: aLapCount
		         wormholeStart: aWormholeStartLocation
		         wormholeEnd: aWormholeEndLocation
		         cellGenerator: aCellGenerator
		         cards: aDeckOfCards.
	rewards := someRewards.
	cardEnforcer := CardEnforcer
		                withShips: ships
		                withBoard: board
		                withTurnManager: turnManager
]

{ #category : 'testing' }
SpaceShipGame >> isOver [

	^ board gameState isOver
]

{ #category : 'accessing' }
SpaceShipGame >> lapsCompletedOf: aShipName [

	^ board lapsCompletedOf: (self findShip: aShipName)
]

{ #category : 'playing' }
SpaceShipGame >> playCard: aCard from: aShipNamed to: aTarget [

	self verifyIsNotOver.
	cardEnforcer
		playCard: aCard
		from: (self findShip: aShipNamed)
		target: aTarget
]

{ #category : 'playing' }
SpaceShipGame >> playTurn [

	self verifyIsNotOver.
	turnManager playTurnWith: dice in: board rewardingWith: rewards
]

{ #category : 'accessing' }
SpaceShipGame >> positionOfShip: aShip [

	^ board indexOfCellContaining: aShip
]

{ #category : 'accessing' }
SpaceShipGame >> positions [

	^ Dictionary newFrom:
		  (ships collect: [ :ship | ship name -> (self positionOfShip: ship) ])
]

{ #category : 'accessing' }
SpaceShipGame >> rankings [

	board gameState verifyIsOver.
	^ (RankingTable forPlayers: ships withGameboard: board) rankings
]

{ #category : 'accessing' }
SpaceShipGame >> ships [

	^ ships
]

{ #category : 'playing' }
SpaceShipGame >> skipTurn [

	self verifyIsNotOver.
	turnManager skipTurn
]

{ #category : 'verifying' }
SpaceShipGame >> verifyIsNotOver [

	board gameState verifyIsNotOver
]

{ #category : 'accessing' }
SpaceShipGame >> winner [

	^ board gameState winner
]
