// Inherit the parent event
event_inherited();

_saved_bgm_volume = o_world.volume_bgm
if o_world.volume_bgm != 0 {
	o_world.volume_bgm = 0
	audio_emitter_gain(o_world.emitter_bgm, o_world.volume_bgm)
	o_console.log_text($"BGM's volume set to {o_world.volume_bgm} because Sound Test was opened", c_orange)
}

_current_sound = noone


item_list = audio_group_get_assets(audiogroup_default)

_select = function(_item) {
    audio_stop_sound(_current_sound)
	_current_sound = _item
	if string_starts_with(audio_get_name(_item), "mus_") and o_world.volume_bgm != 0 {
	    o_world.volume_bgm = 0
	    
	    
		audio_play(_current_sound, undefined, _saved_bgm_volume)
	}else{
		audio_play(_current_sound)
	}
}
_item_name = function(_item) {
    return audio_get_name(_item)
}

item_categories = []

item_blocked = []

_sort_items();

_hook_item_name_icon = function(i_name, yy) {
	if string_starts_with(i_name, "aud/mus/")
	or string_starts_with(i_name, "mus_")
		draw_sprite_ext(spr_ui_music_icon, 0, 35 - 4, yy - scroll + 6, 1, 1, 0, draw_get_color(), draw_get_alpha());
}