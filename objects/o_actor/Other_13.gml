/// @description player input and follower hook code


// Disable platforming mode if we're in a room without any platforms or
// anything, because, you'd fall through the floor otherwise.
if !(instance_exists(o_plat_swapstatue) or instance_exists(o_plat_wall))
	global.platforming_perspective = 0;

// If platforming mode is enabled, we set the movecode to
// the string for deltarune's platforming movement mode.
if global.platforming_perspective == 1
	player_movecode = "drplatforming";


// Handle whichever movement mode we're using based on logic.
if player_movecode == "standard"
{ // TLDR's standard deltarune "Overworld" moveset:
	player_standard_move();
	player_standard_etc();
	player_followerhookcode_reset();
	handle_walk_sprites_reset();
}
else if !noclip and player_movecode == "drplatforming"
{ // TLDR's deltarune "Platforming Mode" moveset:
	player_platforming_execute();
}
else if array_contains(player_hook_custom_movecode_logic_names, player_movecode)
{ // Custom logic hook
	// This is the hook for custom player_movecode strings,
	// if player_hook_custom_movecode_logic_names contains the
	// string name of your actor's custom moveset.
	player_hook_custom_movecode_logic_exec();
	// If you want every actor to be able to use a custom moveset, you
	// could either add on to the logic used here in this user event, or
	// change the custom movecode names array and exec functions in
	// the create event.
}
else
{ // TLDR's debug noclipping moveset, which is used as a fallback:
	player_locomote_and_collide_except(noone, noone, 4 * (1+InputCheck(INPUT_VERB.CANCEL)));
	player_standard_etc();
	player_followerhookcode_reset();
	handle_walk_sprites_reset();
}
