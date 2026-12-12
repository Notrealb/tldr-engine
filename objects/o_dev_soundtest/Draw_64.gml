event_inherited();

var _bx = -80
var _by = 50

draw_set_font(loc_font("main"));
draw_set_colour(merge_color(c_white, c_orange, .5));
var text = "[CTRL+UP] to pitch up played sounds."
+"\n[CTRL+DOWN] to pitch down played sounds."
+"\n[ALT] to reset the pitch."
+"\n[BACKSPACE] to toggle current sound stopping when playing."
draw_text_transformed(_bx+320, _by, text, 1, 1, 0);

if (category < 0 or selection < 0 or category > array_length(display_list) - 1 or selection > array_length(display_list[category].items) - 1) exit
var hovered_item = display_list[category].items[selection]
if !is_undefined(hovered_item) {
	//var cat_color = display_list[category].color;
	//var cat_color_mellow = merge_colour(cat_color, c_white, .5);
	//var cat_color_highlight = merge_colour(cat_color, c_white, .75);
    
	_by += string_height_ext(text, 20, 280) + 30;
	draw_set_colour(merge_color(c_white, c_blue, .5));
	text = ("astreams:\n" + string(global.astreams));
	draw_text_ext_transformed(_bx+320, _by, text, 20, 280, 1, 1, 0);
}
draw_set_colour(c_white);
draw_set_alpha(1);
//text = string_truncate_words(string_remove_newlines(text), 100);