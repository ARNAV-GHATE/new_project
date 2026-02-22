extends Node


func play_sound_effect(sound_effect, volume):
	var sound_player:=SoundEffectPlayer.new()
	add_child(sound_player)
	sound_player.stream = sound_effect
	sound_player.volume_db = volume
	sound_player.play()	
