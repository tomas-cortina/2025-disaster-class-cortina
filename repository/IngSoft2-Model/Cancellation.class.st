Class {
	#name : 'Cancellation',
	#superclass : 'Instantaneous',
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'playing' }
Cancellation >> use: aCardEnforcer from: cardThrower target: aTarget [

	aCardEnforcer disableCardEffect: aTarget
]
