// T3 uses Ctrl+number for a model while the picker is open, otherwise a thread.
fn render(page, key, data) {
    let action = "";
    if page == 0 {
        if key >= 0 {
            action = ["previous", "next", "new_chat", "projects",
                      "model", "more", "", ""][key];
            if key == 4 { page = 2; }
            if key == 7 { page = 1; }
        }
    } else if key >= 0 {
        if key < 6 { action = "slot" + (key + 1).to_string(); }
        if key == 6 {
            if page == 2 { action = "provider"; }
            else { action = "model"; page = 2; }
        }
        if key == 7 {
            if page == 2 { action = "model"; }
            page = 0;
        } else if page == 1 && key < 6 { page = 0; }
    }

    let keys = [];
    let blue = [100, 198, 255];
    let green = [101, 227, 183];
    let gold = [255, 195, 106];
    let detail = "Threads and models";
    if page == 0 {
        let labels = ["Prev chat", "Next chat", "New chat", "Projects",
                      "Model", "Effort", "Usage", "Jump"];
        let icons = ["←", "→", "+", "▦", "◇", "↻", "—", "1–6"];
        for i in 0..8 {
            keys.push(#{ label: labels[i], value: icons[i],
                accent: if i == 3 || i == 7 { gold } else if i < 4 { blue } else { green } });
        }
    } else {
        detail = "Picker open: model · Else: chat";
        for i in 1..7 {
            keys.push(#{ label: "Ctrl", value: i.to_string(), accent: blue });
        }
        if page == 2 { keys.push(#{ label: "Provider", value: "→", accent: green }); }
        else { keys.push(#{ label: "Picker", value: "◇", accent: green }); }
        keys.push(#{ label: "Back", value: "←", accent: gold });
    }
    let panel = #{heading: "T3 Code", detail: detail, keys: keys, page: page};
    if action != "" { panel.t3code = action; }
    panel
}
