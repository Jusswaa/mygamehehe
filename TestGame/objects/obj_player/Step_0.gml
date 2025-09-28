// --- Movement only if NOT attacking ---
if (!attacking) {
    var hinput = keyboard_check(vk_right) - keyboard_check(vk_left);
    var vinput = keyboard_check(vk_down) - keyboard_check(vk_up);

    // Prevent diagonal movement
    if (hinput != 0 && vinput != 0) {
        vinput = 0;
    }

    // Apply movement
    x += hinput * move_speed;
    y += vinput * move_speed;

    // Update facing + animation
    if (hinput != 0 || vinput != 0) {
        if (hinput > 0) { facing = "right"; sprite_index = spr_player_walkright; }
        if (hinput < 0) { facing = "left";  sprite_index = spr_player_walkleft; }
        if (vinput > 0) { facing = "down";  sprite_index = spr_player_walkdown; }
        if (vinput < 0) { facing = "up";    sprite_index = spr_player_walkup; }
        image_speed = 0.2;
    } else {
        image_speed = 0;
        image_index = 0;
    }
}

// --- Attack input ---
if (keyboard_check_pressed(ord("Z")) && !attacking && attack_timer <= 0) {
    attacking = true;
    image_speed = 1.2;
    attack_timer = 20; 

    var scale = 3;

    switch (facing) {
        case "down":
            sprite_index = spr_player_slash_down;
            with (instance_create_layer(x, y + 14, "Instances", obj_sword_slash)) {
                sprite_index = spr_player_sword_down;
                image_xscale = scale;
                image_yscale = scale;
                image_speed = 1.2;
                depth = other.depth - 1;
            }
            break;

        case "up":
            sprite_index = spr_player_slash_up;
            with (instance_create_layer(x, y - 4, "Instances", obj_sword_slash)) {
                sprite_index = spr_player_sword_up;
                image_xscale = scale;
                image_yscale = scale;
                image_speed = 1.2;
                depth = other.depth + 1;
            }
            break;

        case "left":
            sprite_index = spr_player_slash_left;
            with (instance_create_layer(x - 18, y, "Instances", obj_sword_slash)) {
                sprite_index = spr_player_sword_left;
                image_xscale = scale;
                image_yscale = scale;
                image_speed = 1.2;
                depth = other.depth - 1;
            }
            break;

        case "right":
            sprite_index = spr_player_slash_right;
            with (instance_create_layer(x + 18, y, "Instances", obj_sword_slash)) {
                sprite_index = spr_player_sword_right;
                image_xscale = scale;
                image_yscale = scale;
                image_speed = 1.2;
                depth = other.depth - 1;
            }
            break;
    }
}

// --- Attack timer cooldown ---
if (attack_timer > 0) attack_timer--;

// --- Flashing effect when invincible ---
if (invincible) {
    if ((inv_timer div 5) mod 2 == 0) {
        image_alpha = 0.4;
    } else {
        image_alpha = 1;
    }
    inv_timer--;

    if (inv_timer <= 0) {
        invincible = false;
        image_alpha = 1;
    }
} else {
    image_alpha = 1;
}

// --- Death check ---
if (hp <= 0) {
    var choice = show_question("You Died! Play again?");
    
    if (choice) {
        room_restart(); 
    } else {
        game_end(); 
    }
}
