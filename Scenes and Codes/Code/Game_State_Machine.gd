extends Node

enum State {COUNTDOWN, FALSE_START, COMPETITION, COMPLETION}

var current: State = State.COUNTDOWN

func transition_to(new_state : State):
	current = new_state
	match new_state:
		#This is transferred from the completion state in code of main
		#This is transferred from the false start state in the code of main
		State.COUNTDOWN:
			EventBus.countdown_entered.emit()
		#This is transferred from the countdown state in the code of torch
		State.FALSE_START:
			EventBus.false_start_entered.emit()
		#This is transferred from the countdown state in the code of main
		State.COMPETITION:
			EventBus.competition_entered.emit()
		#This is transferred from the competition state in the code of torch
		State.COMPLETION:
			EventBus.completion_entered.emit()
