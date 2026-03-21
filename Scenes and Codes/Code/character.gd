extends CharacterBody2D

signal torch_lighting_attempted(player_name)
signal won_round(player_name)

@onready var sprite: AnimatedSprite2D = $Sprite
@onready var collision: CollisionShape2D = $Collision
@onready var point_label: Label = $"Point Label"

var is_playing := false

var points := 0

func _ready() -> void:
	EventBus.countdown_entered.connect(countdown_handling)
	EventBus.false_start_entered.connect(false_start_handling)
	EventBus.competition_entered.connect(competition_handling)
	EventBus.completion_entered.connect(completion_handling)

func countdown_handling():
	pass

func false_start_handling():
	pass

func competition_handling():
	pass

func completion_handling():
	pass

#func _ready() -> void:
#	EventBus.torch_lit.connect(winner_handling)
#	EventBus.false_start.connect(false_start_handling)
#	flip_needed_nodes()
#
#func _process(delta: float) -> void:
#	point_label.text = "Points: " + str(points) #Be constantly displaying a players points
#	
#	if is_playing: #If the is playing flag is true
#		return #end the function here, not doing anything under this within the function
#	if Input.is_action_just_pressed("Player 1 Light") and name == "Player 1": #If player 1 is pressing the light button
#		light_torch(name) #call the light_torch function on player 1 to light the torch
#	elif Input.is_action_just_pressed("Player 2 Light")and name == "Player 2": #but if player 2 is pressing the light button
#		light_torch(name) #light the torch for player 2
#	else: #and if nobody is pressing anything 
#		idle() #just idle
#
#func light_torch(player: String):
#	is_playing = true #set the is_playing flag to true, stopping multiplays
#	sprite.play("Light Torch") #Play the light torch animation on the player
#	await sprite.animation_finished #wait for the sprite to finish the animation
#	
#	collision.disabled = false #enable the collision shape
#	await get_tree().physics_frame #Wait for the tree's next physics frame, making sure that the collision shape isn't attempted to be found too soon
#	EventBus.player_trying_to_light_torch.emit(player) #Call the eventbus'ssignal to let the torch know it needs to check if it can be lit
#	
#	await get_tree().create_timer(0.5).timeout #wait half a second after this and then
#	
#	is_playing = false #Set the is_playing flag to false, allowing for more torch lightings
#	collision.disabled = true #and disable the collision once again.
#
#func idle():
#	sprite.play("Idle") #play the idle animation
#
#func winner_handling(winner_torch: Area2D, actual_win: bool):
#	if actual_win: #If the win is true and not just a false or late light
#		if winner_torch.is_in_group(self.name): #check if the winning torch is in the group that shares a name with the player node
#			EventBus.won_round.emit(self) #Emit the won_round signal from the event bus
#			points += 1 #increase the points if it is a true win
#
#func false_start_handling(player_that_false_started):
#	if player_that_false_started == name: #If the player that had a false start is this player
#		points -= 1 #subtract a point
#
#func flip_needed_nodes(): #Since player 2 is just player 1 flipped on the x axis, this will unflip necissary things, like the point label
#	if scale.x < 0: #If the player's x scale is less then 0 (i.e. flipped on the x-axis)
#		point_label.scale.x *= -1 #Multiply the point label by -1 (unflip the point label)
#		point_label.position.x += 87.0 #Move the point label position by 87 pixel's to the right (realign the point label to correctly be under the sprite)
#
