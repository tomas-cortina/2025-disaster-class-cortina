Class {
	#name : 'SecondWormhole',
	#superclass : 'WormholeCell',
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'effects' }
SecondWormhole >> applyInvertedEffectTo: aShip in: aBoard [

	self applyNormalEffectTo: aShip in: aBoard.
	aBoard addLapTo: aShip
]
