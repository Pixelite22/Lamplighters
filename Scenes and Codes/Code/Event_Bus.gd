extends Node
class_name eBus

var focused_player : String #informed by torch through the function called by the player trying to light torch signal

#Signals from player
signal player_trying_to_light_torch(player) #connects to torch

#Signals from State Machine, which go to all nodes that care about state of game (all of them so far)
signal countdown_entered
signal false_start_entered
signal competition_entered
signal completion_entered

#Signals from main
signal timer_tick(time_left) #Keeps track of time left in countdown phase and passes that time to the UI
