// Display only. Store the selected class and all nine permission bits in page.
// Reserve page zero for first render so 000 remains a valid choice.
fn render(page, key, data) {
    if page == 0 { page = 1 + 420; } // 0644
    let who = (page - 1) / 512;
    let mode = (page - 1) % 512;
    if key >= 0 && key < 3 { who = key; }
    if key == 3 { mode = 420; } // 0644
    if key == 7 { mode = 493; } // 0755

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
    keys.push(#{ label: "File", value: "644", accent: [240, 189, 104], selected: mode == 420 });
    for i in 0..3 {
        let enabled = (mode & (bits[i] * scales[who])) != 0;
        keys.push(#{ label: labels[i], value: if enabled { "On" } else { "Off" },
                     selected: enabled, accent: [102, 229, 171] });
    }
    keys.push(#{ label: "Script", value: "755", accent: [240, 189, 104], selected: mode == 493 });
    #{ heading: "chmod " + digits + " <file>", detail: people[who] + " · " + summary,
       keys: keys, page: 1 + mode + who * 512 }
}
