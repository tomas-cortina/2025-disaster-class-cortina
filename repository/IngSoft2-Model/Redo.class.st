Class {
	#name : 'Redo',
	#superclass : 'Card',
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'playing' }
Redo >> lastUsedCard: aCard [ 
	^ aCard

]

{ #category : 'playing' }
Redo >> use: aCardManager from: cardThrower target: aTarget [ 
	aCardManager redoLastCardFrom: cardThrower target: aTarget

]

{ #category : 'playing' }
Redo >> verifyCanBePlayedBy: aSpaceship with: aTurnManager [ 
	^ self
]
