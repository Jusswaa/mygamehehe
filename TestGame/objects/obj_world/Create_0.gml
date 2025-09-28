var tile_w = 32; // tile size
var tile_h = 32;
var cols = room_width div tile_w;
var rows = room_height div tile_h;

for (var i = 0; i < cols; i++) {
    for (var j = 0; j < rows; j++) {
        tilemap_set_at_pixel(layer_tilemap_get_id("Tiles"), i * tile_w, j * tile_h, 0);
    }
}
