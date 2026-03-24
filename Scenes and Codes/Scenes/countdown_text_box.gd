extends Label

func _ready() -> void:
	#Connects these signals from event bus
	EventBus.countdown_entered.connect(countdown_handling)
	EventBus.false_start_entered.connect(false_start_handling)
	EventBus.competition_entered.connect(competition_handling)
	EventBus.completion_entered.connect(completion_handling)
	
	EventBus.timer_tick.connect(timer_handling)

#This Function handles things that happen on the countdown phase
func countdown_handling():
	pass

#This Function handles the false start
func false_start_handling():
	text = "False Start!\n" + EventBus.focused_player + " loses a point!"

#This function handles the competition phase
func competition_handling():
	text = "LIGHT THE TORCH!!!"

#This function handles the completion phase
func completion_handling():
	text = "Congratulations!!!\n" + EventBus.focused_player + " gets a point!"

#The function handles the timer, called every time timer tick is emitted
func timer_handling(time_left):
	#Display the amount of time remaining in the text
	text = "Time remaining: " + str(int(time_left + 1)) 
