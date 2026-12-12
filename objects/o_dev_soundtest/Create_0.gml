// Inherit the parent event
event_inherited();

_saved_bgm_volume = o_world.volume_bgm
if o_world.volume_bgm != 0 {
	o_world.volume_bgm = 0
	audio_emitter_gain(o_world.emitter_bgm, o_world.volume_bgm)
	o_console.log_text($"BGM's volume set to {o_world.volume_bgm} because Sound Test was opened", c_orange)
}

_current_sound = noone
_do_stop_sound_when_play_new_sound = true
_play_pitch = 1


item_list = audio_group_get_assets(audiogroup_default)

item_list = array_concat(["aud/mus/mus_st_him.ogg", "aud/mus/mus_st_happytown.ogg", "aud/snd/snd_rurus_appear.ogg", "aud/abc_123_a.ogg"], item_list);

_select = function(_item) {
	if _do_stop_sound_when_play_new_sound {
		if is_string(_current_sound)
			audio_stop_astream_sound(_current_sound);
		else if audio_is_playing(_current_sound)
			audio_stop_sound(_current_sound);
	}
	_current_sound = _item;
	audio_play(_current_sound, undefined, undefined, _play_pitch);
}
_item_name = function(_item) {
    return is_string(_item) ? _item : audio_get_name(_item)
}

item_categories = []

var tags_ignore = [];
var unique_tags = [];
for (var i = 0; i < array_length(item_list); i ++) {
	var tags = [];
	if !is_string(item_list[i])
		tags = array_concat(tags, asset_get_tags(item_list[i], asset_sound));
	else if is_string(item_list[i]) {
		var str = item_list[i];
		var cut = [string_copy(str, 1, string_last_pos("/", str)), string_copy(str, string_last_pos("/", str), string_length(str))];
		array_push(tags, cut[0]);
	}
	
    for (var j = 0; j < array_length(tags); j ++) {
        if !array_contains(unique_tags, tags[j])
		and !array_contains(tags_ignore, tags[j])
            array_push(unique_tags, tags[j]);
    }
}

for (var i = 0; i < array_length(unique_tags); i ++) {
    array_push(item_categories, new _item_category(unique_tags[i], tag_get_asset_ids(unique_tags[i], asset_sound)));
}

item_blocked = []
// Playing music that's already playing in the overworld will stop that music when the sound test
// is closed, so, it's added to the item block list to prevent that.
for (var i = 0; i < array_length(item_list); i ++) { 
	if !is_string(item_list[i]) and audio_is_playing(item_list[i])
		array_push(item_blocked, item_list[i])
}

_sort_items();

_hook_item_name_icon = function(i_name, yy) {
	//if string_pos("mus/", i_name) != 0
	//or string_pos("mus_", i_name) != 0
	//or asset_has_tags(i_name, "music")
	//	draw_sprite_ext(spr_ui_music_icon, 0, 35 - 4, yy - scroll + 6, 1, 1, 0, draw_get_color(), draw_get_alpha());
	highlight_left_add = 0;
	if string_pos("/", i_name) != 0 {
		if !(category < 0 or selection < 0 or category > array_length(display_list) - 1 or selection > array_length(display_list[category].items) - 1)
		and i_name == display_list[category].items[selection]
			draw_sprite_ext(spr_pixel, 0, 31 + 2, yy - scroll - 2, -16, 20, 0, c_white, .25);
		
		draw_sprite_ext(spr_ui_folder_icon, 0, 31 + 1, yy - scroll + 4, 1, 1, 0, draw_get_color(), draw_get_alpha());
		highlight_left_add += 20;
	}
}