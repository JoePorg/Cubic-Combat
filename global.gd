extends Node

var player_loc: Vector3
var player_health: int = 100
var player_slamming = false
var in_combat = false
var weapon = 0
var enemies_defeated = 0
var boss_health = 300
var player_transform
var boss_height = 15
var boss_attack = 0
var shield_health = 4
var boss_phase = 1

signal player_damage(damage_amount: int)
