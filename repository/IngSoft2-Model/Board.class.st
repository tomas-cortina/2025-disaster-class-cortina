Class {
	#name : 'Board',
	#superclass : 'Object',
	#instVars : [
		'map',
		'ships',
		'lapsToWin',
		'lengthInParsecs',
		'lapsPerShip',
		'possibleCards',
		'lastCellLanded'
	],
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'instance creation' }
Board class >> validateIsPositive: aLengthInParsecs and: aLapCount andAlsoStart: aStart andEnd: anEnd areInBoundsOf: aBoardSize [

	aLapCount <= 0 ifTrue: [
		Error signal: 'The lap count must be positive' ].

	aLengthInParsecs <= 0 ifTrue: [
		Error signal: 'Length in parsecs must be positive' ].

	aBoardSize <= 0 ifTrue: [
		Error signal: 'Board size must be positive' ].

	(aStart between: 1 and: aBoardSize) ifFalse: [
		Error signal: 'Wormhole start position is out of bounds' ].

	(anEnd between: 1 and: aBoardSize) ifFalse: [
		Error signal: 'Wormhole end position is out of bounds' ]
]

{ #category : 'instance creation' }
Board class >> withShips: someShips boardSize: aBoardSize lengthInParsecs: aLengthInParsecs lapsToWin: aLapCount wormholeStart: aWormholeStartLocation wormholeEnd: aWormholeEndLocation cellGenerator: aCellGenerator cards: someCards [

	self
		validateIsPositive: aLengthInParsecs
		and: aLapCount
		andAlsoStart: aWormholeStartLocation
		andEnd: aWormholeEndLocation
		areInBoundsOf: aBoardSize.

	^ self new
		  initializeWith: someShips
		  lengthInParsecs: aLengthInParsecs
		  laps: aLapCount
		  wormholeStart: aWormholeStartLocation
		  wormholeEnd: aWormholeEndLocation
		  CellGenerator: aCellGenerator
		  andCards: someCards
]

{ #category : 'moving' }
Board >> absolutePositionOf: aShip [

	^ (self lapsCompletedOf: aShip) * map size
	  + (self indexOfCellContaining: aShip) - 1
]

{ #category : 'laps' }
Board >> addLapTo: aShip [

	self place: aShip at: (self absolutePositionOf: aShip) + map size
]

{ #category : 'effects' }
Board >> applyLastCardEffectTo: aShip [

	lastCellLanded applyEffectTo: aShip in: self
]

{ #category : 'accessing' }
Board >> cellAt: anIndex [

	^ map
		  at: anIndex
		  ifAbsent: [ Error signal: 'Cell index out of bounds' ]
]

{ #category : 'effects' }
Board >> dealRandomCardTo: aShip [

	aShip giveCard: possibleCards atRandom copy
]

{ #category : 'game state' }
Board >> gameState [

	^ ships
		  detect: [ :ship | (self lapsCompletedOf: ship) >= lapsToWin ]
		  ifFound: [ :winner | GameOver wonBy: winner ]
		  ifNone: [ GameInProgress new ]
]

{ #category : 'accessing' }
Board >> indexOfCellContaining: aShip [

	^ map indexOf: (self whereIs: aShip)
]

{ #category : 'initialization' }
Board >> initializeWith: someShips lengthInParsecs: aLengthInParsecs laps: aLapCount wormholeStart: aWormholeStartLocation wormholeEnd: aWormholeEndLocation CellGenerator: aCellGenerator andCards: someCards [

	ships := someShips.
	lastCellLanded := RegularCell new.
	lapsToWin := aLapCount.
	lengthInParsecs := aLengthInParsecs.
	lapsPerShip := Dictionary
		               newFromKeys: ships
		               andValues: (someShips collect: [ :each | 0 ]).
	possibleCards := someCards.
	map := aCellGenerator generate.
	WormholeCell
		newPairIn: map
		at: aWormholeStartLocation
		and: aWormholeEndLocation.
	self placeAllShipsAtStart: ships
]

{ #category : 'effects' }
Board >> invertCellAt: anIndex [

	(self cellAt: anIndex) invert
]

{ #category : 'moving' }
Board >> landShip: aShip by: anAmount [

	lastCellLanded := self moveShip: aShip by: anAmount.
	lastCellLanded applyEffectTo: aShip in: self
]

{ #category : 'laps' }
Board >> lapsCompletedOf: aShip [

	^ lapsPerShip at: aShip
]

{ #category : 'moving' }
Board >> moveAll: anAmount except: aShip [

	(ships reject: [ :ship | ship = aShip ]) do: [ :ship |
		ship move: anAmount in: self ]
]

{ #category : 'moving' }
Board >> moveAllToStart [

	ships do: [ :ship | self moveShipToStart: ship ]
]

{ #category : 'moving' }
Board >> moveShip: aShip by: anAmount [

	^ self
		  place: aShip
		  at: (self absolutePositionOf: aShip) + (anAmount toCellsOf: self)
]

{ #category : 'moving' }
Board >> moveShipToStart: aShip [

	self place: aShip at: (self lapsCompletedOf: aShip) * map size
]

{ #category : 'accessing' }
Board >> parsecsPerCell [

	^ map size // lengthInParsecs
]

{ #category : 'moving' }
Board >> place: aShip at: anAbsolutePosition [

	| position destination |
	position := anAbsolutePosition max: 0.
	destination := map at: position \\ map size + 1.
	(self whereIs: aShip) leaves: aShip.
	destination enters: aShip.
	lapsPerShip at: aShip put: position // map size.
	^ destination
]

{ #category : 'initialization' }
Board >> placeAllShipsAtStart: someShips [

	(map at: 1) entersAll: someShips
]

{ #category : 'laps' }
Board >> subtractLapTo: aShip [

	self place: aShip at: (self absolutePositionOf: aShip) - map size
]

{ #category : 'moving' }
Board >> transport: aShip to: aCell [

	self
		place: aShip
		at: (self lapsCompletedOf: aShip) * map size + (map indexOf: aCell) - 1
]

{ #category : 'accessing' }
Board >> whereIs: aShip [

	^ map detect: [ :cell | cell includes: aShip ]
]
