fn compact(n) {
    for pair in [[1000000000, "B"], [1000000, "M"], [1000, "K"]] {
        let unit = pair[0];
        if abs(n) >= unit {
            let tenths = (abs(n) * 10 + unit / 2) / unit;
            let sign = if n < 0 { "-" } else { "" };
            return sign + (tenths / 10).to_string() + "." + (tenths % 10).to_string() + pair[1];
        }
    }
    n.to_string()
}

fn ratio(used, capacity) {
    if capacity <= 0 { return -1; }
    max(0, used) * 100 / capacity
}

fn percent(n) {
    if n < 0 { "—" } else { n.to_string() + "%" }
}

fn tile(label, value, accent, selected, gauge) {
    let t = #{label: label, value: value, accent: accent, selected: selected};
    if gauge >= 0 { t.gauge = min(100, gauge); }
    t
}

fn render(page, key, d) {
    for field in ["city", "clock", "speed", "population", "happiness", "money", "balance",
                  "income", "expenses", "flow", "volume", "production", "consumption", "water", "water_use"] {
        if !d.contains(field) {
            return #{heading: "Cities: Skylines II", detail: "Waiting for city data…", keys: [], page: page};
        }
    }
    if key >= 4 { page = key - 4; }
    let blue = [97, 196, 255];
    let green = [92, 225, 171];
    let red = [255, 113, 102];
    let gold = [255, 198, 92];
    let power = ratio(d.consumption, d.production);
    let water = ratio(d.water_use, d.water);
    let peak = max(power, water);
    let shortage = (power < 0 && d.consumption > 0) || (water < 0 && d.water_use > 0);
    let paused = d.speed == 0;
    let keys = [];
    if paused { keys.push(tile("Resume", "▶", gold, true, -1)); }
    else { keys.push(tile("Pause", "Ⅱ", blue, false, -1)); }
    for speed in [1, 2, 4] {
        keys.push(tile("Speed", speed.to_string() + "×", blue, d.speed == speed, -1));
    }
    keys.push(tile("City", compact(d.population), blue, page == 0, max(0, d.happiness)));
    keys.push(tile("Economy", compact(d.balance), if d.balance < 0 { red } else { green },
                   page == 1, ratio(d.income, max(1, abs(d.expenses)))));
    keys.push(tile("Traffic", percent(d.flow), if d.flow < 50 { red } else { green }, page == 2, max(0, d.flow)));
    let color = if shortage || peak > 100 { red } else if peak >= 90 { gold } else { blue };
    keys.push(tile("Utilities", if shortage { "Check" } else { percent(peak) }, color, page == 3, peak));

    let panel = #{page: page, keys: keys, heading: d.clock + "   " + d.city,
                  detail: `Pop ${d.population}   Happy ${d.happiness}%`};
    if page == 1 {
        panel.heading = "Treasury   ₡" + compact(d.money);
        panel.detail = "In " + compact(d.income) + "   Out " + compact(d.expenses);
    } else if page == 2 {
        panel.heading = "Traffic flow   " + percent(d.flow);
        panel.detail = "Volume   " + percent(d.volume);
    } else if page == 3 {
        panel.heading = "Power load   " + percent(power);
        panel.detail = "Water load   " + percent(water);
    }
    if key >= 0 && key < 4 {
        panel.command = ["toggle", "slow", "normal", "fast"][key];
    }
    panel
}
