Class {
	#name : 'NullShip',
	#superclass : 'Object',
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'alliances' }
NullShip >> allyWith: aShip [

	^ self
]

{ #category : 'penalties' }
NullShip >> applyPenaltyIn: aBoard [

	^ self
]

{ #category : 'fuel' }
NullShip >> restoreFuel [

	^ self
]

{ #category : 'fuel' }
NullShip >> takeFuel: anAmountOfFuel [

	^ 0
]

{ #category : 'fuel' }
NullShip >> verifyCanRestoreFuel [

	^ self
]
