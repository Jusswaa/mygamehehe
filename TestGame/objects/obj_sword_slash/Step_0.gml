// Check if slash collides with an enemy
var enemy = instance_place(x, y, obj_enemy);

if (enemy != noone) {
    // Only damage if not already hit this swing
    if (!ds_list_find_index(hit_list, enemy.id) >= 0) {
        ds_list_add(hit_list, enemy.id);

        with (enemy) {
            if (!dead) {
                hp -= other.damage;

                if (hp <= 0) {
                    dead = true;
                    sprite_index = s_orc_die; // use your death sprite
                    image_index = 0;
                    image_speed = 0.2;
                }

                // Knockback effect
                var dir = point_direction(other.x, other.y, x, y);
                x += lengthdir_x(4, dir);
                y += lengthdir_y(4, dir);
            }
        }
    }
}
