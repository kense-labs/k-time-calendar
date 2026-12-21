namespace time_calendar;
import std;
import .internal.time_calendar_core;

struct Calendar {
    // Default Sat (bit 5) + Sun (bit 6) = 32 + 64 = 96
    weekend_mask:  i64     = 96,
    holiday_count: i64     = 0,
    holidays:      i64[32] = [0; 32],
}

inline fn calendar_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid civil date"; }
    return "holiday table full";
}

inline fn add_holiday(cal: Calendar&, year: i64, month: i64, day: i64) -> i64 {
    let dim = time_calendar_core::days_in_month(year, month);
    if dim == 0 || day < 1 || day > dim { return 1; }
    if cal.holiday_count >= 32 { return 2; }
    let ed = time_calendar_core::days_from_civil(year, month, day);
    cal.holidays[(cal.holiday_count) & 31] = ed;
    cal.holiday_count += 1;
    return 0;
}

inline fn is_workday(cal: Calendar, year: i64, month: i64, day: i64, work: bool&) -> i64 {
    work = false;
    let dim = time_calendar_core::days_in_month(year, month);
    if dim == 0 || day < 1 || day > dim {
        return 1;
    }
    let ed = time_calendar_core::days_from_civil(year, month, day);
    let wd = time_calendar_core::weekday_mon0(ed);
    let is_weekend = ((cal.weekend_mask >> wd) & 1) != 0;
    if is_weekend {
        work = false;
        return 0;
    }
    for i in cal.holiday_count {
        if cal.holidays[(i) & 31] == ed {
            work = false;
            return 0;
        }
    }
    work = true;
    return 0;
}
