extends Node2D

@onready var timer: Timer = $Timer

func _ready() -> void:
	EventBus.countdown_entered.connect(countdown_handling)
	EventBus.false_start_entered.connect(false_start_handling)
	EventBus.competition_entered.connect(competition_handling)
	EventBus.completion_entered.connect(completion_handling)
	
	GameStateMachine.transition_to.call_deferred(GameStateMachine.State.COUNTDOWN)

func _process(delta):
	if GameStateMachine.current == GameStateMachine.State.COUNTDOWN:
		EventBus.timer_tick.emit(timer.time_left)

func countdown_handling():
	timer.start(5.0)
	
	await timer.timeout
	
	match GameStateMachine.current:
		GameStateMachine.State.COUNTDOWN:
			GameStateMachine.transition_to(GameStateMachine.State.COMPETITION)

func false_start_handling():
	timer.start(3.0)
	
	await timer.timeout
	
	match GameStateMachine.current:
		GameStateMachine.State.FALSE_START:
			GameStateMachine.transition_to(GameStateMachine.State.COUNTDOWN)

func competition_handling():
	pass

func completion_handling():
	timer.start(7.0)
	
	await timer.timeout
	
	match GameStateMachine.current:
		GameStateMachine.State.COMPLETION:
			GameStateMachine.transition_to(GameStateMachine.State.COUNTDOWN)
