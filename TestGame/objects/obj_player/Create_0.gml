// --- Movement ---
move_speed = 4;

// --- Attack ---
attacking = false;
attack_timer = 0;

// --- Facing direction ---
facing = "down";

// --- Health ---
max_hp = 12;   // total HP (3 hearts × 4 HP)
hp = 12;
hearts = 3;    // how many hearts to draw

// --- Damage / Invincibility frames ---
invincible = false;     // whether player is currently invulnerable
inv_timer = 0;          // countdown for invincibility
damage_cooldown = 0;    // extra cooldown for taking damage
damage_cooldown_max = 20; // ~0.3 sec at 60 FPS

// --- Depth (render order) ---
depth = 0;

// --- Sprite default (idle down) ---
sprite_index = spr_player_walkdown;
image_speed = 0;
image_index = 0;
