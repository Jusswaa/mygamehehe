// Enemy stats
max_hp = 30;        // max health (so you can reset if needed)
hp = max_hp;       // current health
move_speed = 2;    // movement speed
dead = false;      // alive state

// Default sprite (idle)
sprite_index = s_orc_idle;
image_speed = 0.2;

// Knockback variables
knockback_x = 0;
knockback_y = 0;
knockback_friction = 0.9; // slows knockback each step

// Damage handling
damage_taken = false; // helps prevent multi-hit bugs in one frame
