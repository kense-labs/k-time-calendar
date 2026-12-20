import std;
import time_calendar from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var cal = time_calendar::Calendar { .. };
    let _ = time_calendar::add_holiday(cal, 2024, 1, 1); // Mon 2024-01-01 holiday
    var k: i64 = 0;
    // Test 2024-01-01 (Mon, holiday) through 2024-01-14 (Sun) + invalid dates
    for d in 1..15 {
        let wd = (d - 1) % 7; // 2024-01-01 is Monday (0)
        let want_work = wd < 5 && d != 1;
        var w = false;
        let rc = time_calendar::is_workday(cal, 2024, 1, d, w);
        law(k, want_work, w, rc == 0);
        k += 1;
    }
    // Invalid dates must fail
    let bad_y: i64[4] = [2023, 1900, 2024, 2024];
    let bad_m: i64[4] = [2, 2, 4, 13];
    let bad_d: i64[4] = [29, 29, 31, 1];
    for i in 4 {
        var w = true;
        let rc = time_calendar::is_workday(cal, bad_y[i], bad_m[i], bad_d[i], w);
        law(k, false, rc == 0, !w);
        k += 1;
    }
}
