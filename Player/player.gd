extends CharacterBody3D

@onready var animaciones = $AnimatedSprite3D

const SPEED = 1.0

var ultima_direccion := Vector2(0, 1)

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	var input_dir := Input.get_vector("Left", "Right", "Up", "Down")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	
	actualizar_animacion(input_dir)
	
	if direction:
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)

	move_and_slide()


func actualizar_animacion(input_dir:Vector2):
	if input_dir != Vector2.ZERO:
		ultima_direccion = input_dir
	
	var dir_referencia = input_dir if input_dir != Vector2.ZERO else ultima_direccion
	
	if dir_referencia.x < 0:
		animaciones.flip_h = true
	elif dir_referencia.x > 0:
		animaciones.flip_h = false
	
	var accion = "Walk" if input_dir != Vector2.ZERO else "Idle"
	
	var sufijo = ""
	if dir_referencia.y < 0:
		if dir_referencia.x != 0:
			sufijo = "_Up_Side"
		else:
			sufijo = "_Up"
			
	elif dir_referencia.y > 0:
		if dir_referencia.x != 0:
			sufijo = "_Down_Side"
		else:
			sufijo = "_Down"
			
	else:
		sufijo = "_Side"
	
	animaciones.play(accion + sufijo)
