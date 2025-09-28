// --- Draw health hearts ---
var heart_x = 16;   // starting x position
var heart_y = 16;   // starting y position
var hp_left = hp;   // copy of current HP

for (var i = 0; i < hearts; i++) {
    var frame;

    if (hp_left >= 4) {
        frame = 0; // full
    } else if (hp_left == 3) {
        frame = 1; // ¾
    } else if (hp_left == 2) {
        frame = 2; // ½
    } else if (hp_left == 1) {
        frame = 3; // ¼
    } else {
        frame = 4; // empty
    }

    draw_sprite(s_heart, frame, heart_x + (i * 20), heart_y);
    hp_left -= 4;
    if (hp_left < 0) hp_left = 0; // stop negative hp
}
