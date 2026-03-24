extends CharacterBody2D

signal torch_lighting_attempted(player_name)
signal won_round(player_name)

@onready var sprite: AnimatedSprite2D = $Sprite
@onready var collision: CollisionShape2D = $Collision
@onready var point_label: Label = $"Point Label"

var is_playing := false

var points := 0

func _ready() -> void:
	#connect the signals to the proper functions
	EventBus.countdown_entered.connect(countdown_handling)
	EventBus.false_start_entered.connect(false_start_handling)
	EventBus.competition_entered.connect(competition_handling)
	EventBus.completion_entered.connect(completion_handling)
	
	flip_needed_nodes()

func _process(delta: float) -> void:
	point_label.text = "Points: " + str(points) #Be constantly displaying a players points
	
	if is_playing:
		return
	if Input.is_action_just_pressed("Player 1 Light") and name == "Player 1": #If player 1 is pressing the light button
		light_torch(name) #call the light_torch function on player 1 to light the torch
	elif Input.is_action_just_pressed("Player 2 Light")and name == "Player 2": #but if player 2 is pressing the light button
		light_torch(name) #light the torch for player 2
	else: #and if nobody is pressing anything 
		idle() #just idle

func light_torch(player: String):
	var player_wins : bool
	
	print("Light torch on player reached for ", player)
	is_playing = true #set the is_playing flag to true, stopping multiplays
	sprite.play("Light Torch") #Play the light torch animation on the player
	await sprite.animation_finished #wait for the sprite to finish the animation
	
	collision.disabled = false #enable the collision shape
	await get_tree().physics_frame #Wait for the tree's next physics frame, making sure that the collision shape isn't attempted to be found too soon
	
	EventBus.player_trying_to_light_torch.emit(player)
	
	await get_tree().create_timer(0.5).timeout #wait half a second after this and then
	
	is_playing = false #Set the is_playing flag to false, allowing for more torch lightings
	collision.disabled = true #and disable the collision once again.

func idle():
	sprite.play("Idle") #play the idle animation

func flip_needed_nodes(): #Since player 2 is just player 1 flipped on the x axis, this will unflip necissary things, like the point label
	if scale.x < 0: #If the player's x scale is less then 0 (i.e. flipped on the x-axis)
		point_label.scale.x *= -1 #Multiply the point label by -1 (unflip the point label)
		point_label.position.x += 87.0 #Move the point label position by 87 pixel's to the right (realign the point label to correctly be under the sprite)

#Handles countdown phase
func countdown_handling():
	pass

#Handles the false start phase
func false_start_handling():
	if name == EventBus.focused_player && points > 0:
		points -= 1

#Handles the competition phase
func competition_handling():
	pass

#Handles the completion phase
func completion_handling():
	if name == EventBus.focused_player:
		points += 1
