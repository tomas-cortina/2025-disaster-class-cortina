Class {
	#name : 'GameOver',
	#superclass : 'Object',
	#instVars : [
		'winner'
	],
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'instance creation' }
GameOver class >> wonBy: aShip [

	^ self new initializeWonBy: aShip
]

{ #category : 'initialization' }
GameOver >> initializeWonBy: aShip [

	winner := aShip
]

{ #category : 'testing' }
GameOver >> isOver [

	^ true
]

{ #category : 'verifying' }
GameOver >> verifyIsNotOver [

	Error signal: 'game is over!'
]

{ #category : 'verifying' }
GameOver >> verifyIsOver [

	^ self
]

{ #category : 'accessing' }
GameOver >> winner [

	^ winner
]
