extends Node
class_name eBus

#Signals from player
signal player_trying_to_light_torch(player) #conencts to torch
signal won_round(player) #connects to countdown

#Signals from torch
signal torch_lit(torch, actual_win) #connects to player
signal torch_unlit(torch) #connects to countdown
signal false_start(player) #Connects to player and countdown

#Signals from Countdown
signal time_expired #connects to torch

#Signals from State Machine
signal countdown_entered
signal false_start_entered
signal competition_entered
signal completion_entered

#Signals from main
signal timer_tick(time_left)
