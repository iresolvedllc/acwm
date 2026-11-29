//! Native Zig replacement for bar/tray_vtable.c.
//!
//! translate-c cannot express the sd-bus vtable macros, so the table is built
//! directly. Layout matches struct sd_bus_vtable (8-byte header + 48-byte
//! variant).

const c = @import("cc");

const Handler = ?*const fn (m: ?*c.struct_sd_bus_message, userdata: ?*anyopaque, ret_error: [*c]c.struct_sd_bus_error) callconv(.c) c_int;
const Getter = ?*const fn (bus: ?*c.struct_sd_bus, path: [*c]const u8, iface: [*c]const u8, prop: [*c]const u8, reply: ?*c.struct_sd_bus_message, userdata: ?*anyopaque, ret_error: [*c]c.struct_sd_bus_error) callconv(.c) c_int;
const Setter = ?*const fn (bus: ?*c.struct_sd_bus, path: [*c]const u8, iface: [*c]const u8, prop: [*c]const u8, value: ?*c.struct_sd_bus_message, userdata: ?*anyopaque, ret_error: [*c]c.struct_sd_bus_error) callconv(.c) c_int;
extern const sd_bus_object_vtable_format: c_uint;

extern fn aw_tray_register_item(m: ?*c.struct_sd_bus_message, userdata: ?*anyopaque, ret_error: [*c]c.struct_sd_bus_error) callconv(.c) c_int;
extern fn aw_tray_register_host(m: ?*c.struct_sd_bus_message, userdata: ?*anyopaque, ret_error: [*c]c.struct_sd_bus_error) callconv(.c) c_int;
extern fn aw_tray_get_items(
    bus: ?*c.struct_sd_bus,
    path: [*c]const u8,
    iface: [*c]const u8,
    prop: [*c]const u8,
    reply: ?*c.struct_sd_bus_message,
    userdata: ?*anyopaque,
    ret_error: [*c]c.struct_sd_bus_error,
) callconv(.c) c_int;
extern fn aw_tray_get_bool(
    bus: ?*c.struct_sd_bus,
    path: [*c]const u8,
    iface: [*c]const u8,
    prop: [*c]const u8,
    reply: ?*c.struct_sd_bus_message,
    userdata: ?*anyopaque,
    ret_error: [*c]c.struct_sd_bus_error,
) callconv(.c) c_int;
extern fn aw_tray_get_version(
    bus: ?*c.struct_sd_bus,
    path: [*c]const u8,
    iface: [*c]const u8,
    prop: [*c]const u8,
    reply: ?*c.struct_sd_bus_message,
    userdata: ?*anyopaque,
    ret_error: [*c]c.struct_sd_bus_error,
) callconv(.c) c_int;

const Vtable = extern struct {
    type: u8,
    flags: [7]u8,
    x: extern union {
        start: extern struct {
            element_size: usize,
            features: u64,
            format_ref: *const c_uint,
        },
        end: extern struct {
            reserved: usize,
        },
        method: extern struct {
            member: [*:0]const u8,
            signature: [*:0]const u8,
            result: [*:0]const u8,
            handler: Handler,
            offset: usize,
            names: ?[*:0]const u8,
        },
        property: extern struct {
            member: [*:0]const u8,
            signature: [*:0]const u8,
            get: Getter,
            set: Setter,
            offset: usize,
        },
    },
};

var table: [7]Vtable = .{
    .{
        .type = 60, // '<'
        .flags = @splat(0),
        .x = .{ .start = .{
            .element_size = @sizeOf(Vtable),
            .features = 1,
            .format_ref = &sd_bus_object_vtable_format,
        } },
    },
    .{
        .type = 77, // 'M'
        .flags = @splat(0),
        .x = .{ .method = .{
            .member = "RegisterStatusNotifierItem",
            .signature = "s",
            .result = "",
            .handler = &aw_tray_register_item,
            .offset = 0,
            .names = null,
        } },
    },
    .{
        .type = 77,
        .flags = @splat(0),
        .x = .{ .method = .{
            .member = "RegisterStatusNotifierHost",
            .signature = "s",
            .result = "",
            .handler = &aw_tray_register_host,
            .offset = 0,
            .names = null,
        } },
    },
    .{
        .type = 80, // 'P'
        .flags = @splat(0),
        .x = .{ .property = .{
            .member = "RegisteredStatusNotifierItems",
            .signature = "as",
            .get = &aw_tray_get_items,
            .set = null,
            .offset = 0,
        } },
    },
    .{
        .type = 80,
        .flags = @splat(0),
        .x = .{ .property = .{
            .member = "IsStatusNotifierHostRegistered",
            .signature = "b",
            .get = &aw_tray_get_bool,
            .set = null,
            .offset = 0,
        } },
    },
    .{
        .type = 80,
        .flags = @splat(0),
        .x = .{ .property = .{
            .member = "ProtocolVersion",
            .signature = "i",
            .get = &aw_tray_get_version,
            .set = null,
            .offset = 0,
        } },
    },
    .{
        .type = 62, // '>'
        .flags = @splat(0),
        .x = .{ .end = .{ .reserved = 0 } },
    },
};

export fn aw_tray_vtable_get() callconv(.c) ?*const c.struct_sd_bus_vtable {
    return @ptrCast(&table);
}
