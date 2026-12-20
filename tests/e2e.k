import std;
import time_calendar from "..";

fn main() {
    var cal = time_calendar::Calendar { .. };
    assert(time_calendar::add_holiday(cal, 2024, 2, 29) == 0);
    var w = false;
    // 01: 2024-02-28 Wed=workday, 2024-02-29 Thu=holiday, 2024-03-02 Sat=weekend
    assert(time_calendar::is_workday(cal, 2024, 2, 28, w) == 0 && w);
    assert(time_calendar::is_workday(cal, 2024, 2, 29, w) == 0 && !w);
    assert(time_calendar::is_workday(cal, 2024, 3, 2, w) == 0 && !w);

    // 02: non-leap Feb 29 rejected
    let rc_bad = time_calendar::is_workday(cal, 2023, 2, 29, w);
    assert(rc_bad == 1 && !w && time_calendar::calendar_diagnostic(rc_bad) == "invalid civil date");

    // 03: isolated calendar without holiday treats 2024-02-29 as workday
    let cal2 = time_calendar::Calendar { .. };
    assert(time_calendar::is_workday(cal2, 2024, 2, 29, w) == 0 && w);
    print("E2E OK");
}
