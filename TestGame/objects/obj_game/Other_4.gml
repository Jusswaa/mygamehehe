// Number of enemies to start with
var count = 10;

for (var i = 0; i < count; i++) {
    var ex = irandom_range(32, room_width - 32);
    var ey = irandom_range(32, room_height - 32);
    instance_create_layer(ex, ey, "Instances", obj_enemy);
}
