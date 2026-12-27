// The host maps these names to a fixed set of Konsole window actions.
fn render(page, key, data) {
    if key == 7 {
        if page == 0 { return calculator(0, -1); }
        page = 0;
        key = -1;
    }
    if page > 0 { return calculator(page, key); }

    let actions = ["new_tab", "previous_tab", "next_tab", "next_pane",
                   "split_left_right", "split_top_bottom", "maximize_pane"];
    let labels = ["New tab", "Prev tab", "Next tab", "Next pane",
                  "Split L/R", "Split T/B", "Max/restore", "chmod"];
    let icons = ["+", "←", "→", "⇥", "◫", "⬒", "□", "rwx"];
    let keys = [];
    for i in 0..8 {
        let color = if i < 3 { [103, 199, 255] }
                    else if i == 7 { [240, 189, 104] }
                    else { [102, 229, 171] };
        keys.push(#{ label: labels[i], value: icons[i], accent: color });
    }
    let panel = #{ heading: "Konsole", detail: "Tabs and split panes", keys: keys, page: 0 };
    if key >= 0 && key < 7 {
        panel.konsole = actions[key];
        panel.detail = labels[key];
    }
    panel
}

fn calculator(page, key) {
    if page == 0 { page = 1 + 420; } // 0644
    let who = (page - 1) / 512;
    let mode = (page - 1) % 512;
    if key >= 0 && key < 3 { who = key; }
    if key == 3 { mode = if mode == 420 { 493 } else { 420 }; }

    let scales = [64, 8, 1];
    let bits = [4, 2, 1];
    if key >= 4 && key <= 6 {
        let mask = bits[key - 4] * scales[who];
        mode = mode ^ mask;
    }

    let people = ["Owner", "Group", "Others"];
    let labels = ["Read", "Write", "Execute"];
    let symbols = ["---", "--x", "-w-", "-wx", "r--", "r-x", "rw-", "rwx"];
    let keys = [];
    let digits = "";
    let summary = "";
    for i in 0..3 {
        let digit = (mode / scales[i]) % 8;
        digits += digit.to_string();
        summary += symbols[digit];
        keys.push(#{ label: people[i], value: symbols[digit], selected: who == i,
                     accent: [100, 202, 255] });
    }
    keys.push(#{ label: "Preset", value: if mode == 420 { "755" } else { "644" }, accent: [240, 189, 104] });
    for i in 0..3 {
        let enabled = (mode & (bits[i] * scales[who])) != 0;
        keys.push(#{ label: labels[i], value: if enabled { "On" } else { "Off" },
                     selected: enabled, accent: [102, 229, 171] });
    }
    keys.push(#{ label: "Back", value: "←", accent: [100, 202, 255] });
    #{ heading: "chmod " + digits + " <file>", detail: people[who] + " · " + summary,
       keys: keys, page: 1 + mode + who * 512 }
}
