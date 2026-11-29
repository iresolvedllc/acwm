const std = @import("std");
const cc = @import("cc");
const ffi = @import("ffi");
const __helpers = std.zig.c_translation.helpers;
const __builtin = std.zig.c_translation.builtins;

const Arg = cc.Arg;
const Client = cc.Client;
const ConfigDeviceRule = cc.ConfigDeviceRule;
const FuncType = cc.FuncType;
const Monitor = cc.Monitor;
const link = cc.link;
const send = ffi.send;
const snprintf = cc.snprintf;
const strcmp = cc.strcmp;
const strlen = cc.strlen;
const struct_wl_event_loop = cc.struct_wl_event_loop;
const struct_wl_event_source = cc.struct_wl_event_source;
const struct_wlr_input_device = cc.struct_wlr_input_device;
const truncate = ffi.truncate;
const wl_event_loop_fd_func_t = ffi.wl_event_loop_fd_func_t;
const wlr_output = ffi.wlr_output;
const server = &cc.server;
const config = &cc.config;

pub export var stub_static_json_calls: c_int = 0;

pub export var stub_last_static_json: [512]u8 = [1]u8{
    0,
} ++ @as([511]u8, @splat(0));

pub export var stub_focus_top: [*c]Client = null;

pub export var stub_monitor_at_point: [*c]Monitor = null;

pub export var stub_parse_calls: c_int = 0;

pub export var stub_parse_enabled: c_int = 0;

pub export var stub_tokens: [6][128]u8 = [1][128]u8{
    [1]u8{
        0,
    } ++ @as([127]u8, @splat(0)),
} ++ @as([5][128]u8, @splat(@import("std").mem.zeroes([128]u8)));

pub export var stub_parse_arg: [*c]Arg = null;

pub export var stub_dispatch_calls: c_int = 0;

pub export var stub_dispatch_client: [*c]Client = null;

pub export fn focus_by_id(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    return 0;
}

pub fn stub_dispatch_impl(arg_arg: [*c]const Arg) callconv(.c) i32 {
    var arg = arg_arg;
    _ = &arg;
    stub_dispatch_calls += 1;
    stub_dispatch_client = @ptrCast(@alignCast(if (arg != null) @as(?*anyopaque, @ptrCast(@alignCast(arg.*.tc))) else @as(?*anyopaque, null)));
    return 0;
}

pub export fn send_static_json(arg_fd: c_int, arg_json_str: [*c]const u8) void {
    var fd = arg_fd;
    _ = &fd;
    var json_str = arg_json_str;
    _ = &json_str;
    stub_static_json_calls += 1;
    _ = snprintf(@ptrCast(@alignCast(&stub_last_static_json)), @sizeOf(@TypeOf(stub_last_static_json)), "%s", json_str);
    var msg_len: isize = @bitCast(@as(c_ulong, @truncate(strlen(json_str))));
    _ = &msg_len;
    var n: isize = send(fd, @ptrCast(@alignCast(json_str)), @bitCast(@as(c_long, msg_len)), 0);
    _ = &n;
    _ = &n;
}

pub export fn monitor_by_name(arg_name: [*c]const u8) [*c]Monitor {
    var name = arg_name;
    _ = &name;
    if (!(name != null)) return null;
    var m: [*c]Monitor = undefined;
    _ = &m;
    {
        m = @ptrCast(@alignCast(@as([*c]u8, @ptrCast(@alignCast((&server.monitors).*.next))) - @intFromPtr(&@as(*allowzero @TypeOf(m.*), @ptrFromInt(0)).link)));
        while ((&m.*.link) != (&server.monitors)) : (m = @ptrCast(@alignCast(@as([*c]u8, @ptrCast(@alignCast(m.*.link.next))) - @intFromPtr(&@as(*allowzero @TypeOf(m.*), @ptrFromInt(0)).link)))) {
            if (strcmp(m.*.wlr_output.*.name, name) == @as(c_int, 0)) return m;
        }
    }
    return null;
}

pub export fn client_by_id(arg_id: u32) [*c]Client {
    var id = arg_id;
    _ = &id;
    var c: [*c]Client = undefined;
    _ = &c;
    {
        c = @ptrCast(@alignCast(@as([*c]u8, @ptrCast(@alignCast((&server.clients).*.next))) - @intFromPtr(&@as(*allowzero @TypeOf(c.*), @ptrFromInt(0)).link)));
        while ((&c.*.link) != (&server.clients)) : (c = @ptrCast(@alignCast(@as([*c]u8, @ptrCast(@alignCast(c.*.link.next))) - @intFromPtr(&@as(*allowzero @TypeOf(c.*), @ptrFromInt(0)).link)))) {
            if (c.*.id == id) return c;
        }
    }
    return null;
}

pub export fn client_by_id_all(arg_id: u32) [*c]Client {
    var id = arg_id;
    _ = &id;
    return client_by_id(id);
}

pub export fn client_focus_top(arg_m: [*c]Monitor) [*c]Client {
    var m = arg_m;
    _ = &m;
    _ = &m;
    return stub_focus_top;
}

pub export fn monitor_at_point(arg_x: f64, arg_y: f64) [*c]Monitor {
    var x = arg_x;
    _ = &x;
    var y = arg_y;
    _ = &y;
    _ = &x;
    _ = &y;
    return stub_monitor_at_point;
}

pub export fn find_device_rule(arg_dev: ?*struct_wlr_input_device) [*c]ConfigDeviceRule {
    var dev = arg_dev;
    _ = &dev;
    _ = &dev;
    return null;
}

pub export fn parse_func_name(arg_func_name: [*c]u8, arg_arg: [*c]Arg, arg_arg_value: [*c]u8, arg_arg_value2: [*c]u8, arg_arg_value3: [*c]u8, arg_arg_value4: [*c]u8, arg_arg_value5: [*c]u8) FuncType {
    var func_name = arg_func_name;
    _ = &func_name;
    var arg = arg_arg;
    _ = &arg;
    var arg_value = arg_arg_value;
    _ = &arg_value;
    var arg_value2 = arg_arg_value2;
    _ = &arg_value2;
    var arg_value3 = arg_arg_value3;
    _ = &arg_value3;
    var arg_value4 = arg_arg_value4;
    _ = &arg_value4;
    var arg_value5 = arg_arg_value5;
    _ = &arg_value5;
    stub_parse_calls += 1;
    var src: [6][*c]const u8 = [6][*c]const u8{
        func_name,
        arg_value,
        arg_value2,
        arg_value3,
        arg_value4,
        arg_value5,
    };
    _ = &src;
    {
        var i: c_int = 0;
        _ = &i;
        while (i < @as(c_int, 6)) : (i += 1) {
            if (src[@bitCast(@as(isize, @intCast(i)))] != null) {
                _ = snprintf(@ptrCast(@alignCast(&stub_tokens[@bitCast(@as(isize, @intCast(i)))])), @sizeOf(@TypeOf(stub_tokens[@bitCast(@as(isize, @intCast(i)))])), "%s", src[@bitCast(@as(isize, @intCast(i)))]);
            } else {
                stub_tokens[@bitCast(@as(isize, @intCast(i)))][@as(c_int, 0)] = '\x00';
            }
        }
    }
    stub_parse_arg = arg;
    return @ptrCast(@alignCast(if (stub_parse_enabled != 0) @as(?*anyopaque, @ptrCast(@alignCast(@constCast(&stub_dispatch_impl)))) else @as(?*anyopaque, null)));
}

pub export fn wl_event_loop_add_fd(arg_loop: ?*struct_wl_event_loop, arg_fd: c_int, arg_mask: u32, arg_func: wl_event_loop_fd_func_t, arg_data: ?*anyopaque) ?*struct_wl_event_source {
    var loop = arg_loop;
    _ = &loop;
    var fd = arg_fd;
    _ = &fd;
    var mask = arg_mask;
    _ = &mask;
    var func = arg_func;
    _ = &func;
    var data = arg_data;
    _ = &data;
    _ = &loop;
    _ = &fd;
    _ = &mask;
    _ = &func;
    _ = &data;
    return @ptrFromInt(@as(usize, @intCast(@as(c_int, 1))));
}
