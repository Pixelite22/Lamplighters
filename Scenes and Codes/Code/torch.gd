extends Area2D

@onready var sprite: AnimatedSprite2D = $Sprite
@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D

func _ready() -> void:
	EventBus.countdown_entered.connect(countdown_handling)
	EventBus.false_start_entered.connect(false_start_handling)
	EventBus.competition_entered.connect(competition_handling)
	EventBus.completion_entered.connect(completion_handling)

func torch_lighting(player):
	if not self in get_tree().get_nodes_in_group(player):
		return
	if not get_overlapping_bodies():
		return
	match GameStateMachine.current:
		GameStateMachine.State.COUNTDOWN:
			GameStateMachine.transition_to(GameStateMachine.State.FALSE_START)
		GameStateMachine.State.COMPETITION:
			GameStateMachine.transition_to(GameStateMachine.State.COMPLETION)

func countdown_handling():
	pass

func false_start_handling():
	#In the future fill this function for code for a whomp whomp side effect
	pass

func competition_handling():
	sprite.play("Lit")

func completion_handling():
	sprite.play("Unlit")

#func _ready() -> void:
#	#Event Bus Connection Suite
#	EventBus.player_trying_to_light_torch.connect(torch_lighting)
#	EventBus.time_expired.connect(valid_light_timing)

#func torch_lighting(player): #Function to light the torch temporarily
#	if self in get_tree().get_nodes_in_group(player): #If the torch is within the same group as the player trying to light
#		await get_tree().physics_frame #Wait a frame to sync the timing
#		if get_overlapping_bodies(): #If there are any overlapping bodies, which would be the player trying to light the torch
#			if light_valid: #If it is a valid time time to light the torch
#				light_valid = false #Set the validity to false so it doesn't double light
#				if not light_busy: #if the light isn't busy
#					sprite.play("Lit") #Play the lit animation
#					light_busy = true #Make the light busy
#					EventBus.torch_lit.emit(self, true) #Emit the torch_lit signal from the eventbus
#					
#					await get_tree().create_timer(5.0).timeout #Wait 5 seconds
#					
#					sprite.play("Unlit") #Play the unlit animation
#					light_busy = false #Make it so the light is no longer busy
#					EventBus.torch_unlit.emit(self) #and then emit the torch unlit signal
#				else: #Otherwise
#					pass #Pass
#					#place sprite playing here if wanted
#					#EventBus.torch_lit.emit(self, false)
#					
#					#await get_tree().create_timer(2.0).timeout
#					
#					#place sprite reversion here if wanted
#					#EventBus.torch_unlit.emit(self)
#			else: #If the light isn't valid
#				EventBus.false_start.emit(player) #Emit the false start signal from the event bus
#
##Function or quickly changing the light valid flag
#func valid_light_timing():
#	if light_valid:
#		light_valid = false
#	else:
#		light_valid = true
#	print("light_valid is ", light_valid)
#
##Function for quickly changing the light_busy flag
#func light_busy_timing():
#	if light_busy:
#		light_busy = false
#	else:
#		light_busy = true
#	print("light_busy is ", light_busy)
