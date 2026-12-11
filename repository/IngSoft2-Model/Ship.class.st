Class {
	#name : 'Ship',
	#superclass : 'Object',
	#instVars : [
		'name',
		'fuel',
		'fuelCapacity',
		'lostTurns',
		'diceAdjustment',
		'cards',
		'requiredRoll',
		'ally',
		'fuelHistory'
	],
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'validation' }
Ship class >> validateFuelCapacity: aFuelCapacity [

	aFuelCapacity > 0 ifFalse: [
		Error signal: 'Fuel capacity must be positive' ]
]

{ #category : 'instance creation' }
Ship class >> withName: aName and: aFuelAmount [

	self validateFuelCapacity: aFuelAmount.
	^ self new initializeWith: aName and: aFuelAmount
]

{ #category : 'alliances' }
Ship >> allyWith: aShip [

	ally := aShip
]

{ #category : 'penalties' }
Ship >> applyPenaltyIn: aBoard [

	self refuel.
	self loseTurn.
	self loseTurn.
	aBoard moveShipToStart: self
]

{ #category : 'cards' }
Ship >> cards [

	^ cards copy
]

{ #category : 'modifiers' }
Ship >> changeDiceAdjustmentBy: anAmount [

	diceAdjustment := diceAdjustment + anAmount
]

{ #category : 'fuel' }
Ship >> changeFuelCapacityBy: anAmount [

	self class validateFuelCapacity: fuelCapacity + anAmount.
	fuelCapacity := fuelCapacity + anAmount.
	fuel := fuel min: fuelCapacity
]

{ #category : 'modifiers' }
Ship >> changeRequiredRollTo: aRequiredRoll [

	requiredRoll := aRequiredRoll
]

{ #category : 'fuel' }
Ship >> consumeFuel: anAmount [

	self validateFuelAmount: anAmount.
	fuel := fuel - anAmount max: 0
]

{ #category : 'cards' }
Ship >> discardRandomCard [

	cards ifNotEmpty: [ cards remove: cards atRandom ]
]

{ #category : 'cards' }
Ship >> findCardOfClass: aCardClass [

	^ cards
		  detect: [ :card | card class = aCardClass ]
		  ifNone: [ self signalDoesNotHave: aCardClass ]
]

{ #category : 'alliances' }
Ship >> formAllianceWith: aShip [

	aShip = self ifTrue: [
		Error signal: 'A ship cannot ally with itself' ].
	self allyWith: aShip.
	aShip allyWith: self
]

{ #category : 'fuel' }
Ship >> fuelAtStartOfPenultimateTurn [

	^ fuelHistory
		  at: fuelHistory size - 1
		  ifAbsent: [ Error signal: name , ' has not played two turns' ]
]

{ #category : 'cards' }
Ship >> giveCard: aCard [

	cards add: aCard
]

{ #category : 'initialization' }
Ship >> initializeWith: aName and: aFuelAmount [

	name := aName.
	fuel := aFuelAmount.
	fuelCapacity := aFuelAmount.
	lostTurns := 0.
	cards := OrderedCollection new.
	diceAdjustment := 0.
	requiredRoll := 0.
	ally := NullShip new.
	fuelHistory := OrderedCollection new
]

{ #category : 'moving' }
Ship >> land: anAmount in: aBoard [

	self
		travel: anAmount
		in: aBoard
		doing: [ aBoard landShip: self by: anAmount ]
]

{ #category : 'penalties' }
Ship >> loseTurn [

	lostTurns := lostTurns + 1
]

{ #category : 'penalties' }
Ship >> lostATurn [

	lostTurns := lostTurns - 1 max: 0
]

{ #category : 'moving' }
Ship >> move: anAmount in: aBoard [

	self
		travel: anAmount
		in: aBoard
		doing: [ aBoard moveShip: self by: anAmount ]
]

{ #category : 'accessing' }
Ship >> name [

	^ name
]

{ #category : 'playing' }
Ship >> playTurnIn: aBoard withDiceResult: aDiceResult [

	self recordFuel.
	lostTurns > 0 ifTrue: [ ^ self lostATurn ].
	aDiceResult < requiredRoll ifTrue: [ ^ self ].
	requiredRoll := 0.
	self land: aDiceResult + diceAdjustment in: aBoard
]

{ #category : 'fuel' }
Ship >> recordFuel [

	fuelHistory add: fuel
]

{ #category : 'fuel' }
Ship >> refuel [

	fuel := fuelCapacity
]

{ #category : 'fuel' }
Ship >> restoreAllyFuel [

	ally restoreFuel
]

{ #category : 'fuel' }
Ship >> restoreFuel [

	fuel := self fuelAtStartOfPenultimateTurn
]

{ #category : 'cards' }
Ship >> signalDoesNotHave: aCardClass [

	^ Error signal:
		  name , ' does not have a ' , aCardClass name , ' card'
]

{ #category : 'playing' }
Ship >> skipTurn [

	self recordFuel.
	self refuel
]

{ #category : 'fuel' }
Ship >> takeFuel: anAmountOfFuel [

	self validateFuelAmount: anAmountOfFuel.
	anAmountOfFuel > fuel ifTrue: [ ^ 0 ].
	fuel := fuel - anAmountOfFuel.
	^ anAmountOfFuel
]

{ #category : 'moving' }
Ship >> travel: anAmount in: aBoard doing: aMovement [

	self useAllyFuelIfNecessary: anAmount in: aBoard.
	fuel < anAmount abs ifTrue: [ ^ self applyPenaltyIn: aBoard ].
	self consumeFuel: anAmount abs.
	aMovement value
]

{ #category : 'fuel' }
Ship >> useAllyFuelIfNecessary: anAmount in: aBoard [

	| missingFuel |
	missingFuel := anAmount abs - fuel.
	missingFuel > 0 ifFalse: [ ^ self ].
	fuel := fuel + (ally takeFuel: missingFuel).
	fuel < anAmount abs ifTrue: [ ally applyPenaltyIn: aBoard ]
]

{ #category : 'cards' }
Ship >> useCard: aCard [

	self verifyHas: aCard.
	cards remove: aCard
]

{ #category : 'validation' }
Ship >> validateFuelAmount: anAmount [

	anAmount < 0 ifTrue: [ Error signal: 'Fuel amount cannot be negative' ]
]

{ #category : 'fuel' }
Ship >> verifyCanRestoreFuel [

	self fuelAtStartOfPenultimateTurn
]

{ #category : 'fuel' }
Ship >> verifyCanRestoreFuelWithAlly [

	self verifyCanRestoreFuel.
	ally verifyCanRestoreFuel
]

{ #category : 'cards' }
Ship >> verifyHas: aCard [

	cards
		detect: [ :card | card == aCard ]
		ifNone: [ self signalDoesNotHave: aCard class ]
]
