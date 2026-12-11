Class {
	#name : 'CellGenerator',
	#superclass : 'Object',
	#instVars : [
		'distribution',
		'numberOfCells',
		'cellProbabilities'
	],
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'instance creation' }
CellGenerator class >> defaultWithCellCount: aNumberOfCells andMaxThrow: aMaxThrow [

	^ self withCellCount: aNumberOfCells andDistribution: {
			  {
				  0.3.
				  [ RegularCell new ] }.
			  {
				  0.1.
				  [ CardCell new ] }.
			  {
				  0.2.
				  [ BlackHoleCell new ] }.
			  {
				  0.2.
				  [ HyperGravityCell requiringMinimumRoll: aMaxThrow atRandom ] }.
			  {
				  0.1.
				  [ MoonWalkCell withSteps: 3 ] }.
			  {
				  0.08.
				  [
				  HyperJumpCell withLengths: {
						  2 parsecs.
						  5 lightYears.
						  7 parsecs } ] }.
			  {
				  0.02.
				  [ AtomicBombCell new ] } }
]

{ #category : 'validation' }
CellGenerator class >> verifyValidityOf: someProbabilities [

	| probabilitiesSum |
	probabilitiesSum := (someProbabilities collect: [ :eachProbability |
		                     eachProbability first ]) sum.
	probabilitiesSum ~= 1 ifTrue: [
		Error signal: 'probabilities should sum one in total' ]
]

{ #category : 'instance creation' }
CellGenerator class >> withCellCount: aNumberOfCells andDistribution: aDistribution [

	self verifyValidityOf: aDistribution.
	^ self new
		  initializeWith: aNumberOfCells
		  and: aDistribution
]

{ #category : 'initialization' }
CellGenerator >> generate [

	| cells random seed |
	seed := Random new.
	cells := OrderedCollection new.
	1 to: numberOfCells do: [ :index |
		random := seed next.
		cellProbabilities do: [ :eachCellProbability |
			eachCellProbability addCellTo: cells ifIsInRange: random ] ].
	^ cells
]

{ #category : 'initialization' }
CellGenerator >> initializeWith: aNumberOfCells and: aDistribution [

	| rangeAcummulator aCellCreation cellRate aRangeStart |
	rangeAcummulator := 0.
	numberOfCells := aNumberOfCells.
	cellProbabilities := aDistribution collect: [ :eachProbability |
		                     cellRate := eachProbability first.
		                     aCellCreation := eachProbability second.
		                     aRangeStart := rangeAcummulator.
		                     rangeAcummulator := rangeAcummulator + cellRate.

		                     CellProbability
			                     cellCreation: aCellCreation
			                     rangeStart: aRangeStart
			                     rangeEnd: rangeAcummulator ].
	^ self
]
