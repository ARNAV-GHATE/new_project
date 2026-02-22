extends Resource
class_name Ability

@export var ability_name: String = "Default"
@export var ability_desc: String = "Default"
@export var difficulty_desc: String = "Average Difficulty"
@export var icon: CompressedTexture2D

@export var jutsu = [true, "your", true, "mom"]


@export var time_per_letter: float = 1
@export var time_between_words = 1.0


@export var score_per_letter: float
@export var score_per_word: float
@export var score_per_jutsu: float

@export var penalty_per_mistake: float
@export var penalty_per_failure: float
@export var max_mistakes: int
