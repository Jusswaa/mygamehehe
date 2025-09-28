if (instance_exists(obj_player)) {
    var cam = view_camera[0];

    var vw = camera_get_view_width(cam);
    var vh = camera_get_view_height(cam);

    // Smooth follow (you can adjust 0.1 to be faster or slower)
    var targetX = obj_player.x - vw / 2;
    var targetY = obj_player.y - vh / 2;

    var cx = camera_get_view_x(cam);
    var cy = camera_get_view_y(cam);

    var newX = lerp(cx, targetX, 0.1);
    var newY = lerp(cy, targetY, 0.1);

    camera_set_view_pos(cam, newX, newY);
}
