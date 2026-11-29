//! Zig test stubs for src/draw/dim-node.zig.

const std = @import("std");
const c = @import("cc");

export var stub_buffer_drops: c_int = 0;
export var stub_scene_destroy: c_int = 0;
export var stub_position_calls: c_int = 0;
export var stub_enabled_calls: c_int = 0;
export var stub_enabled_value: bool = true;
export var stub_dest_calls: c_int = 0;
export var stub_dest_w: i32 = 0;
export var stub_dest_h: i32 = 0;
export var stub_corner_calls: c_int = 0;
export var stub_corner_radius: i32 = -1;

export fn wlr_scene_buffer_create(
    parent: [*c]c.struct_wlr_scene_tree,
    buffer: [*c]c.struct_wlr_buffer,
) callconv(.c) [*c]c.struct_wlr_scene_buffer {
    _ = parent;
    const raw = c.calloc(1, @sizeOf(c.struct_wlr_scene_buffer)) orelse return null;
    const sb: [*c]c.struct_wlr_scene_buffer = @ptrCast(@alignCast(raw));
    sb.*.buffer = buffer;
    return sb;
}

export fn wlr_scene_buffer_set_buffer(
    buffer: [*c]c.struct_wlr_scene_buffer,
    wlr_buffer: [*c]c.struct_wlr_buffer,
) callconv(.c) void {
    buffer.*.buffer = wlr_buffer;
}

export fn wlr_scene_buffer_set_dest_size(
    buffer: [*c]c.struct_wlr_scene_buffer,
    width: i32,
    height: i32,
) callconv(.c) void {
    _ = buffer;
    stub_dest_calls += 1;
    stub_dest_w = width;
    stub_dest_h = height;
}

export fn wlr_scene_buffer_set_corner_radii(
    buffer: [*c]c.struct_wlr_scene_buffer,
    radii: c.struct_fx_corner_radii,
) callconv(.c) void {
    _ = buffer;
    stub_corner_calls += 1;
    stub_corner_radius = radii.top_left;
}

export fn wlr_scene_node_set_position(
    node: [*c]c.struct_wlr_scene_node,
    x: i32,
    y: i32,
) callconv(.c) void {
    node.*.x = x;
    node.*.y = y;
    stub_position_calls += 1;
}

export fn wlr_scene_node_set_enabled(
    node: [*c]c.struct_wlr_scene_node,
    enabled: bool,
) callconv(.c) void {
    node.*.enabled = enabled;
    stub_enabled_calls += 1;
    stub_enabled_value = enabled;
}

export fn wlr_scene_node_destroy(node: [*c]c.struct_wlr_scene_node) callconv(.c) void {
    _ = node;
    stub_scene_destroy += 1;
}

export fn wlr_buffer_init(
    buffer: [*c]c.struct_wlr_buffer,
    impl: [*c]const c.struct_wlr_buffer_impl,
    width: i32,
    height: i32,
) callconv(.c) void {
    buffer.*.impl = impl;
    buffer.*.width = width;
    buffer.*.height = height;
}

export fn wlr_buffer_drop(buffer: [*c]c.struct_wlr_buffer) callconv(.c) void {
    stub_buffer_drops += 1;
    if (buffer != null and buffer.*.impl != null and buffer.*.impl.*.destroy != null)
        buffer.*.impl.*.destroy.?(buffer);
}
