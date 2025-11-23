extends CharacterBody2D

@export var RAPIDEZ = 100
@export var RAPIDEZ_DE_SALTO = 300

func _process(delta: float) -> void:
	if is_on_floor():
		if Input.is_action_pressed("ui_right"):
			velocity.x = RAPIDEZ
		elif Input.is_action_pressed("ui_left"):
			velocity.x = - RAPIDEZ
		else:
			velocity.x = 0
	
	if Input.is_action_pressed("matar"):
		$AnimationPlayer.play('attack')
		
	if Input.is_action_pressed("ui_up") and is_on_floor():
		velocity.y -= RAPIDEZ_DE_SALTO

	velocity += get_gravity() * delta

	
	move_and_slide()


func _on_area_attack_area_entered(area: Area2D) -> void:
	area.get_parent().queue_free()
