namespace time_calendar_core;
import std;

inline fn is_leap(y: i64) -> bool {
    return (y % 4 == 0 && y % 100 != 0) || (y % 400 == 0);
}

inline fn days_in_month(y: i64, m: i64) -> i64 {
    if m == 2 { return if is_leap(y) { 29 } else { 28 }; }
    if m == 4 || m == 6 || m == 9 || m == 11 { return 30; }
    if m >= 1 && m <= 12 { return 31; }
    return 0;
}

inline fn days_from_civil(y_in: i64, m: i64, d: i64) -> i64 {
    let y = if m <= 2 { y_in - 1 } else { y_in };
    let era = if y >= 0 { y / 400 } else { (y - 399) / 400 };
    let yoe = y - era * 400;
    let mp = if m > 2 { m - 3 } else { m + 9 };
    let doy = (153 * mp + 2) / 5 + d - 1;
    let doe = yoe * 365 + yoe / 4 - yoe / 100 + doy;
    return era * 146097 + doe - 719468;
}

// 0=Mon, 1=Tue, ..., 5=Sat, 6=Sun (1970-01-01 was Thursday = 3)
inline fn weekday_mon0(epoch_day: i64) -> i64 {
    var r = (epoch_day + 3) % 7;
    if r < 0 { r += 7; }
    return r;
}
