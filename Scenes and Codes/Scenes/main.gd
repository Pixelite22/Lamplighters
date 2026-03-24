extends Node2D

@onready var timer: Timer = $Timer

func _ready() -> void:
	#Connect state machine signals from the eventbus
	EventBus.countdown_entered.connect(countdown_handling)
	EventBus.false_start_entered.connect(false_start_handling)
	EventBus.competition_entered.connect(competition_handling)
	EventBus.completion_entered.connect(completion_handling)
	
	#Call the transition function, to allow the countdown to start as it should, as what it is now would never actually start it
	GameStateMachine.transition_to.call_deferred(GameStateMachine.State.COUNTDOWN)

func _process(delta):
	#If the current state is countdown
	if GameStateMachine.current == GameStateMachine.State.COUNTDOWN:
		#Emit the signal of timer_tick from the event bus, with the time left, so the timer can display it
		EventBus.timer_tick.emit(timer.time_left)

#Function for when countdown state is entered
func countdown_handling():
	print("Countdown Entered")
	
	timer.start(5.0) #Start the timer with 5 seconds on the clock
	
	await timer.timeout #Await it's timeout
	
	#Find the current state after the timeout
	match GameStateMachine.current:
		GameStateMachine.State.COUNTDOWN: #If it is still countdown
			GameStateMachine.transition_to(GameStateMachine.State.COMPETITION) #Enter the competition state

#Function for when false start state is entered
func false_start_handling():
	print("False Start Entered")
	
	await get_tree().create_timer(3.0).timeout #Await the timeout on a 3 second timer
	
	#Find the current state after the timeout
	match GameStateMachine.current:
		GameStateMachine.State.FALSE_START: #If the state is still a false_start
			GameStateMachine.transition_to(GameStateMachine.State.COUNTDOWN) #Move back to countdown

#Function for when false start state is entered
func competition_handling():
	print("Competition Entered")
	
	pass

#Function for when false start state is entered
func completion_handling():
	print("completion entered")
	
	await get_tree().create_timer(7.0).timeout #Wait the timeout
	
	#Find the current state after the timeout
	match GameStateMachine.current:
		GameStateMachine.State.COMPLETION: #If it is still completion
			GameStateMachine.transition_to(GameStateMachine.State.COUNTDOWN) #Re-enter countdown
