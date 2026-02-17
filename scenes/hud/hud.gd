extends Control


@onready var label: Label = $MarginContainer/Label
@onready var label_2: Label = $MarginContainer/Label2

var hsr: HighScoreResource = HighScoreResource.load_or_create()


func _enter_tree() -> void:
	Signalhub.update_score.connect(update_score)

func _ready() -> void:
	var formatted_high_score = str(hsr.high_score).pad_zeros(3)
	label_2.text = "分数：" + formatted_high_score
	


func update_score(best_height: float) -> void:
	var score_int = roundi(best_height)
	var formatted_score = str(score_int).pad_zeros(3)
	label.text = "分数：" + formatted_score
	
	if hsr.high_score < score_int:
		hsr.high_score = score_int
		hsr.save()
	var formatted_high_score = str(hsr.high_score).pad_zeros(3)
	label_2.text = "分数：" + formatted_high_score
	
