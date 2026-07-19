extends CanvasLayer

const MAX_SIZE = 96
var percentage: int = MAX_SIZE

@onready var full: NinePatchRect = $Full

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	full.size.x = percentage

func use(amount: int) -> void:
	percentage -= amount
	if percentage < 0:
		percentage = 0

func can_extend() -> bool:
	return percentage > 0
