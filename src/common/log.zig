//! Native Zig port of common/log.c.
//!
//! Keeps the C ABI symbols used by the rest of the compositor and by the
//! remaining C glue: acwm_log_init, acwm_error_impl, acwm_error_untagged.

const std = @import("std");
const c = @import("cc");

extern "c" fn vsnprintf(
    buf: [*c]u8,
    size: usize,
    fmt: [*c]const u8,
    ap: [*c]std.builtin.VaList,
) c_int;

const tag_error_color = "\x1b[1m\x1b[31m[ERROR]:\x1b[0m ";
const tag_info_color = "\x1b[1m\x1b[33m[WARN]:\x1b[0m ";
const tag_debug_color = "\x1b[1;32m[DEBUG]:\x1b[0m ";
const tag_error_plain = "[ERROR]: ";
const tag_info_plain = "[WARN]: ";
const tag_debug_plain = "[DEBUG]: ";

fn colorTag(verbosity: c.enum_wlr_log_importance) []const u8 {
    return switch (verbosity) {
        c.WLR_ERROR => tag_error_color,
        c.WLR_INFO => tag_info_color,
        c.WLR_DEBUG => tag_debug_color,
        else => "",
    };
}

fn plainTag(verbosity: c.enum_wlr_log_importance) []const u8 {
    return switch (verbosity) {
        c.WLR_ERROR => tag_error_plain,
        c.WLR_INFO => tag_info_plain,
        c.WLR_DEBUG => tag_debug_plain,
        else => "",
    };
}

fn isPrintable(verbosity: c.enum_wlr_log_importance) bool {
    return verbosity == c.WLR_ERROR or verbosity == c.WLR_INFO or verbosity == c.WLR_DEBUG;
}

fn emit(
    log: bool,
    tagged: bool,
    verbosity: c.enum_wlr_log_importance,
    file: [*:0]const u8,
    line: c_int,
    fmt: [*:0]const u8,
    ap: *std.builtin.VaList,
) void {
    var message: [4096]u8 = undefined;
    const n = vsnprintf(&message, message.len, fmt, @ptrCast(ap));
    if (n < 0) return;
    const len: usize = @intCast(n);
    const end = @min(len, message.len - 1);
    message[end] = 0;
    const text = message[0..end :0];

    if (log) {
        var full: [4096 + 32]u8 = undefined;
        const prefixed = std.fmt.bufPrintSentinel(
            &full,
            "[{s}:{d}] {s}",
            .{ std.mem.span(file), line, text },
            0,
        ) catch {
            c._wlr_log(verbosity, "%s", text.ptr);
            return;
        };
        c._wlr_log(verbosity, "%s", prefixed.ptr);
        return;
    }

    if (isPrintable(verbosity)) {
        std.debug.print("{s}{s}", .{ if (tagged) colorTag(verbosity) else "", text });
    }

    if (c.config_error_store_active()) {
        var full: [4096 + 32]u8 = undefined;
        const tagged_text = std.fmt.bufPrintSentinel(
            &full,
            "{s}{s}",
            .{ if (tagged) plainTag(verbosity) else "", text },
            0,
        ) catch {
            c.config_error_store_record(text.ptr);
            return;
        };
        c.config_error_store_record(tagged_text.ptr);
    }
}

export fn acwm_log_init(
    verbosity: c.enum_wlr_log_importance,
    callback: c.wlr_log_func_t,
) callconv(.c) void {
    c.wlr_log_init(verbosity, callback);
}

export fn acwm_error_impl(log: bool, verbosity: c.enum_wlr_log_importance, file: [*:0]const u8, line: c_int, fmt: [*:0]const u8, ...) callconv(.c) void {
    var ap = @cVaStart();
    defer @cVaEnd(&ap);
    emit(log, true, verbosity, file, line, fmt, &ap);
}

export fn acwm_error_untagged(verbosity: c.enum_wlr_log_importance, fmt: [*:0]const u8, ...) callconv(.c) void {
    var ap = @cVaStart();
    defer @cVaEnd(&ap);
    emit(false, false, verbosity, "", 0, fmt, &ap);
}
