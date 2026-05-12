extends Area3D

const rotationSpeed = 70

var start_pos 
var end_pos 

func _ready() -> void:
	start_pos = position.y
	end_pos = position.y + 0.5
	var moeda_tween = create_tween().set_loops().set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_SINE)
	moeda_tween.tween_property(self, "position:y", end_pos, 1.0).from(start_pos)
	moeda_tween.tween_property(self, "position:y", start_pos, 1.0).from(end_pos)

func _process(delta: float) -> void:
	rotate_y(deg_to_rad(rotationSpeed * delta))


func _on_body_entered(body: Node3D) -> void:
	if body.name == "Steve":
		queue_free()
