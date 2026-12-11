Class {
	#name : 'GameInProgress',
	#superclass : 'Object',
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'testing' }
GameInProgress >> isOver [

	^ false
]

{ #category : 'verifying' }
GameInProgress >> verifyIsNotOver [

	^ self
]

{ #category : 'verifying' }
GameInProgress >> verifyIsOver [

	Error signal: 'Game is not over'
]

{ #category : 'accessing' }
GameInProgress >> winner [

	^ Error signal: 'There is no winner yet'
]
