Class {
	#name : 'Reversal',
	#superclass : 'Permanent',
	#instVars : [
		'affectedTarget'
	],
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'removing' }
Reversal >> removeEffectsWith: aCardEnforcer [

	aCardEnforcer invertCell: affectedTarget
]

{ #category : 'playing' }
Reversal >> use: aCardEnforcer from: cardThrower target: aTarget [

	aCardEnforcer invertCell: aTarget.
	affectedTarget := aTarget.
	aCardEnforcer addActiveCardEffect: self
]
