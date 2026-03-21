extends Label

func _ready() -> void:
	EventBus.countdown_entered.connect(countdown_handling)
	EventBus.false_start_entered.connect(false_start_handling)
	EventBus.competition_entered.connect(competition_handling)
	EventBus.completion_entered.connect(completion_handling)
	EventBus.timer_tick.connect(timer_handling)

func countdown_handling():
	pass

func false_start_handling():
	pass

func competition_handling():
	pass

func completion_handling():
	pass

func timer_handling(time_left):
	text = "Time remaining: " + str(int(time_left + 1))

#func _ready() -> void:
#	#Event Bus Connection Suite
#	EventBus.won_round.connect(display_round_winner)
#	EventBus.torch_unlit.connect(restart_round_display)
#	EventBus.false_start.connect(false_start_handling)
#
#func _process(delta: float) -> void:
#	if not text_taken: #If the text isn't being overridden by another message
#		if timer.time_left > 0:  #if the timer node isn't expired
#			text = str(int(timer.time_left + 1)) #Set the text to display the current time left, adding a 1 to allow players to see 1 as the final number and not 0
#		else: #But if the timerr is expired
#			text = "LIGHT THE TORCH!" #Set the message to this, letting players know it is time to light the torch
#
##When the timer times out
#func _on_timer_timeout() -> void:
#	EventBus.time_expired.emit() #emit the time_expired signal from the event bus
#
##one of the multiple messages that can override the text
#func display_round_winner(player: CharacterBody2D):
#	if not text_taken: #If the text_taken flag isn't already true
#		text_taken = true #set it to true
#		text = player.name + " won the round!" #and display the round winner
#
##Function to restart the round, or more precisely, the text for the round.
#func restart_round_display(torch_or_player):
#	if text_taken: #If the text is taken already
#		reset_timer() #reset the timer
#		text_taken = false #set the text_taken to false
#
#func reset_timer():
#	timer.start() #Using the start function starts the timer at the beginning
#
#func false_start_handling(player: String):
#	if not text_taken: #If the text isn't taken already
#		text_taken = true #Set the text_taken to true
#	timer.stop() #Stop the timer no matter where it is
#	text = "False Start!\n" + player + " loses!" #Display the shamed player
#	
#	await get_tree().create_timer(5.0).timeout #Wait 5 seconds to properly shame the player
#	
#	restart_round_display(player) #Restart the round
#
