if keyboard_check_pressed(vk_backspace) {
	_do_stop_sound_when_play_new_sound = !_do_stop_sound_when_play_new_sound;
	o_console.log_text($"Sound Test: _do_stop_sound_when_play_new_sound is now {_do_stop_sound_when_play_new_sound}", c_fuchsia);
}
if keyboard_check_pressed(vk_alt) {
	_play_pitch = 1;
	o_console.log_text($"Sound Test: _play_pitch is now {_play_pitch}", c_fuchsia);
}
if keyboard_check(vk_control) {
	can_do_anything = false;
	if keyboard_check_repeat(vk_up, 5) {
		_play_pitch = clamp(_play_pitch + .05, 0, 10);
		o_console.log_text($"Sound Test: _play_pitch is now {_play_pitch}", c_fuchsia);
	}
	else if keyboard_check_repeat(vk_down, 5) {
		_play_pitch = clamp(_play_pitch - .05, 0, 10);
		o_console.log_text($"Sound Test: _play_pitch is now {_play_pitch}", c_fuchsia);
	}
}
else {
	can_do_anything = true;
}

event_inherited();