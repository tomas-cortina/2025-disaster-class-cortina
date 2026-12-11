Class {
	#name : 'Dice',
	#superclass : 'Object',
	#instVars : [
		'diceCollection'
	],
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'instance creation' }
Dice class >> with: anArrayMadeOfDice [

	anArrayMadeOfDice isEmpty ifTrue: [
		Error signal: 'Dice collection cannot be empty' ].
	^ self new initializeWith: anArrayMadeOfDice
]

{ #category : 'initialization' }
Dice >> initializeWith: anArrayMadeOfDice [

	diceCollection := anArrayMadeOfDice
]

{ #category : 'accessing' }
Dice >> maxThrow [

	^ diceCollection sum: [ :die | die maxThrow ]
]

{ #category : 'throwing' }
Dice >> throw [

	^ (diceCollection collect: [ :eachDie | eachDie throw ]) sum
]

{ #category : 'throwing' }
Dice >> throwFor: aShip rewardingWith: someRewards [

	| result |
	result := self throw.
	result = self maxThrow ifTrue: [ someRewards applyTo: aShip ].
	^ result
]
