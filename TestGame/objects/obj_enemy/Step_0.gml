// --- If dead, stop everything (just play death anim) ---
if (dead) {
    exit;
}

// --- Knockback handling ---
x += knockback_x;
y += knockback_y;
knockback_x *= knockback_friction;
knockback_y *= knockback_friction;

// --- Find the player ---
var player = instance_nearest(x, y, obj_player);

if (player != noone) {
    var dir = point_direction(x, y, player.x, player.y);

    // Move towards player
    x += lengthdir_x(move_speed, dir);
    y += lengthdir_y(move_speed, dir);

    // Change sprite to run
    sprite_index = s_orc_run;
    image_speed = 0.3;

    // Flip horizontally for left/right movement (optional)
    if (abs(x - player.x) > abs(y - player.y)) {
        if (x < player.x) image_xscale = 1; 
        else image_xscale = -1;
    }

    // --- Damage the player if touching ---
    if (place_meeting(x, y, obj_player)) {
        with (player) {
            if (!invincible) { 
                hp -= 1;                  // ✅ take 1 damage only
                invincible = true;        // turn on i-frames
                inv_timer = 30;           // ~0.5 seconds invincibility
            }
        }
    }

} else {
    // No player? Idle animation
    sprite_index = s_orc_idle;
    image_speed = 0.1;
}
