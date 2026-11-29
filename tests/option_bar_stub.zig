const std = @import("std");
const cc = @import("cc");
const ffi = @import("ffi");
const __helpers = std.zig.c_translation.helpers;
const __builtin = std.zig.c_translation.builtins;

const server = &cc.server;
const config = &cc.config;

pub export var stub_parse_color: i64 = 287454020;

pub export var stub_converted_hex: u32 = 0;

pub export var stub_convert_calls: c_int = 0;

pub export var stub_last_error: [512]u8 = @import("std").mem.zeroes([512]u8);

pub export var stub_error_count: c_int = 0;

pub export fn parse_color(arg_hex_str: [*c]const u8) i64 {
    var hex_str = arg_hex_str;
    _ = &hex_str;
    _ = &hex_str;
    return stub_parse_color;
}

pub export fn convert_hex_to_rgba(arg_color: [*c]f32, arg_hex: u32) void {
    var color = arg_color;
    _ = &color;
    var hex = arg_hex;
    _ = &hex;
    stub_converted_hex = hex;
    stub_convert_calls += 1;
    color[@as(c_int, 0)] = 0.25;
    color[@as(c_int, 1)] = 0.5;
    color[@as(c_int, 2)] = 0.75;
    color[@as(c_int, 3)] = 1.0;
}

extern "c" fn vsnprintf(buf: [*c]u8, size: usize, fmt: [*c]const u8, ap: [*c]std.builtin.VaList) c_int;

export fn acwm_error_impl(log: bool, verbosity: c_uint, file: [*c]const u8, line: c_int, fmt: [*c]const u8, ...) callconv(.c) void {
    _ = log;
    _ = verbosity;
    _ = file;
    _ = line;
    var ap = @cVaStart();
    defer @cVaEnd(&ap);
    _ = vsnprintf(&stub_last_error, @sizeOf(@TypeOf(stub_last_error)), fmt, @ptrCast(&ap));
    stub_error_count += 1;
}

export fn acwm_error_untagged(verbosity: c_uint, fmt: [*c]const u8, ...) callconv(.c) void {
    _ = verbosity;
    _ = fmt;
}
