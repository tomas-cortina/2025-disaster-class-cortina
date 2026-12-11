Class {
	#name : 'Acceleration',
	#superclass : 'Permanent',
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'removing' }
Acceleration >> removeEffectsWith: aCardEnforcer [

	aCardEnforcer changeDiceAdjustmentOfAllShipsBy: -1
]

{ #category : 'playing' }
Acceleration >> use: aCardEnforcer from: cardThrower target: aTarget [

	aCardEnforcer changeDiceAdjustmentOfAllShipsBy: 1.
	aCardEnforcer addActiveCardEffect: self
]
