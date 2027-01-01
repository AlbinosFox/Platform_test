extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#_setup_level()
	pass
	

#func _setup_level () -> void:
	# Connect Enemies
	#var Enemies = $LevelRoot.get_node_or_null("Enemies")
	#if Enemies:
		#get_tree().call_group("Enemies",Enemies.Player_Died.connect(_on_player_died))
			


#------------------
# SIGNAL HANDLERS
#------------------

func _on_player_died(body):
	print(body)
	print("Player killed")
