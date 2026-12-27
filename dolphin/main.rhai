// The host only accepts the eight standard folder identifiers.
fn render(page, key, data) {
    let places = ["Home", "Projects", "Downloads", "Documents",
                  "Desktop", "Pictures", "Music", "Videos"];
    let keys = [];
    if key >= 0 { page = key + 1; }
    for i in 0..8 {
        keys.push(#{ label: places[i], value: ["⌂", "</>", "↓", "▤", "▣", "▧", "♫", "▶"][i],
                     selected: page == i + 1,
                     accent: if i < 4 { [101, 202, 255] } else { [126, 223, 180] } });
    }
    let panel = #{ heading: "Dolphin", detail: "Quick folders", keys: keys, page: page };
    if page > 0 { panel.detail = places[page - 1]; }
    if key >= 0 { panel.folder = places[key]; }
    panel
}
