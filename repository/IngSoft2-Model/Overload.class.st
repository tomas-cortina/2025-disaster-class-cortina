Class {
	#name : 'Overload',
	#superclass : 'Permanent',
	#instVars : [
		'overloadedShip'
	],
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'removing' }
Overload >> removeEffectsWith: aCardEnforcer [

	overloadedShip changeDiceAdjustmentBy: 2
]

{ #category : 'playing' }
Overload >> use: aCardEnforcer from: cardThrower target: aTarget [

	overloadedShip := aCardEnforcer findShip: aTarget.
	overloadedShip changeDiceAdjustmentBy: -2.
	aCardEnforcer addActiveCardEffect: self
]
