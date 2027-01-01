extends Area2D

#signal Time_flow

func _physics_process(_delta: float) -> void:
	global_position = get_global_mouse_position()
	#_on_body_entered

#func _on_body_entered(body: Node2D) -> void:
	#print("Pointer entered:", body.name)
#	emit_signal("Time_flow", body)

#func _on_body_exited(area: Area2D) -> void:
	
