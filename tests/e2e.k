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

    // 04: invalid month & full holiday table
    assert(time_calendar::is_workday(cal2, 2024, 13, 1, w) == 1);
    var cal3 = time_calendar::Calendar { .. };
    for i in 32 {
        assert(time_calendar::add_holiday(cal3, 2024, 1 + (i / 28), 1 + (i % 28)) == 0);
    }
    let rc_full = time_calendar::add_holiday(cal3, 2024, 5, 1);
    assert(rc_full == 2 && time_calendar::calendar_diagnostic(rc_full) == "holiday table full");
    assert(time_calendar::calendar_diagnostic(0) == "ok");
    print("E2E OK");
}
