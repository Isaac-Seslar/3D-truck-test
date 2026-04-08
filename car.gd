extends VehicleBody3D
var max_rpm = 900
var max_torque = 600
var turn_speed = 3
var turn_amount = 0.3

func _physics_process(delta: float) -> void:
	#$CamArm.position.x = position.x
	#$CamArm.position.y = position.y + 2.0
	#$CamArm.position.z = position.z - 2.0
	$CamArm.position = position
	var dir = Input.get_action_strength("Gas") - Input.get_action_strength("Brake")
	var steering_dir = Input.get_action_strength("Left") - Input.get_action_strength("Right")
	
	var rpm_left = abs($"wheel-back-left".get_rpm())
	var rpm_right = abs($"wheel-back-right".get_rpm())
	var rpm = (rpm_left + rpm_right) / 2.0
	
	var torque = dir * max_torque * (1.0 - rpm/max_rpm)
	
	engine_force = torque
	steering = lerp(steering, steering_dir*turn_amount, turn_speed*delta)
	
	if dir == 0:
		brake = 2
