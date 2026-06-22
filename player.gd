extends CharacterBody2D


const SPEED = 300.0

func eight_way_movement():
	var input_direction = Input.get_vector("left", "right", "up", "down")
	return(input_direction * SPEED)
	
	
	


func _physics_process(delta: float) -> void:

	var mouse_pos = get_global_mouse_position()
	look_at(mouse_pos)

	velocity = eight_way_movement()
	move_and_slide()
	
	

	
	
