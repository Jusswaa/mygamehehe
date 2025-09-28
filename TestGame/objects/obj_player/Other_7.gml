if (attacking) {
    attacking = false;
    image_speed = 0;

    // Reset to correct standing sprite
    switch (facing) {
        case "down":  sprite_index = spr_player_walkdown; break;
        case "up":    sprite_index = spr_player_walkup; break;
        case "left":  sprite_index = spr_player_walkleft; break;
        case "right": sprite_index = spr_player_walkright; break;
    }

    image_index = 0;
}
