global.astreams = {}
global.astream_id_counter = 0
function astream_create(_filepath){
	if !file_exists(_filepath) return 0;
	global.astream_id_counter++;
	if !struct_exists(global.astreams, string(global.astream_id_counter)) {
		struct_set(global.astreams, string(global.astream_id_counter), [audio_create_stream(_filepath), _filepath])
		var inst = instance_create_depth(0, 0, 0, o_astream)
		inst.___mystream = struct_get(global.astreams, string(global.astream_id_counter))[0];
		inst.___myid = global.astream_id_counter;
		array_push(struct_get(global.astreams, string(global.astream_id_counter)), inst);
		return struct_get(global.astreams, string(global.astream_id_counter))[0];
	}
	return 0;
}
function audio_stop_astream_sound(_filepath) {
	var struct = global.astreams;
	var struct_names = variable_struct_get_names(struct);
	var struct_count = variable_struct_names_count(struct);
	for (var i = 0; i < struct_count; i++) {
		var val = variable_struct_get(struct, struct_names[i]);
		if val[1] == _filepath
			instance_destroy(val[2]);
	}
}