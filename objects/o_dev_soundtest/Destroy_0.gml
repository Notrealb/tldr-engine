// Inherit the parent event
event_inherited();

if o_world.volume_bgm != _saved_bgm_volume {
	o_world.volume_bgm = _saved_bgm_volume
	audio_emitter_gain(o_world.emitter_bgm, o_world.volume_bgm)
	o_console.log_text($"BGM's volume restored to {o_world.volume_bgm} because Sound Test was closed.", c_orange)
}

audio_stop_sound(_current_sound);

