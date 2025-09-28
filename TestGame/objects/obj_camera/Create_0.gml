// get the viewport camera
cam = view_camera[0];

// set the camera to start at the player’s position
if (instance_exists(obj_player)) {
    var vw = camera_get_view_width(cam);
    var vh = camera_get_view_height(cam);
    camera_set_view_pos(cam, obj_player.x - vw/2, obj_player.y - vh/2);
}
