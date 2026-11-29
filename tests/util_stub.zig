const std = @import("std");
const cc = @import("cc");
const ffi = @import("ffi");
const __helpers = std.zig.c_translation.helpers;
const __builtin = std.zig.c_translation.builtins;

const server = &cc.server;
const config = &cc.config;

pub export var stub_error_calls: c_int = 0;

extern "c" fn vsnprintf(buf: [*c]u8, size: usize, fmt: [*c]const u8, ap: [*c]std.builtin.VaList) c_int;

export fn acwm_error_impl(log: bool, verbosity: c_uint, file: [*c]const u8, line: c_int, fmt: [*c]const u8, ...) callconv(.c) void {
    _ = log;
    _ = verbosity;
    _ = file;
    _ = line;
    var ap = @cVaStart();
    defer @cVaEnd(&ap);
    _ = fmt;
    stub_error_calls += 1;
}
