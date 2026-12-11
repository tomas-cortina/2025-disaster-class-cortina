Class {
	#name : 'FirstWormhole',
	#superclass : 'WormholeCell',
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'effects' }
FirstWormhole >> applyInvertedEffectTo: aShip in: aBoard [

	self applyNormalEffectTo: aShip in: aBoard.
	aBoard subtractLapTo: aShip
]
