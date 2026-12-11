Class {
	#name : 'TimeMachine',
	#superclass : 'Instantaneous',
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'playing' }
TimeMachine >> use: aCardEnforcer from: cardThrower target: aTarget [

	aCardEnforcer timeMachineEffectTo: aTarget
]
