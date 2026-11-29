const std = @import("std");
const cc = @import("cc");
const ffi = @import("ffi");
const __helpers = std.zig.c_translation.helpers;
const __builtin = std.zig.c_translation.builtins;

const AcwmSceneNode = cc.AcwmSceneNode;
const calloc = cc.calloc;
const clipped_region = ffi.clipped_region;
const memcpy = cc.memcpy;
const memset = cc.memset;
const struct_clipped_region = cc.struct_clipped_region;
const struct_fx_corner_radii = cc.struct_fx_corner_radii;
const struct_wlr_buffer = cc.struct_wlr_buffer;
const struct_wlr_buffer_impl = cc.struct_wlr_buffer_impl;
const struct_wlr_fbox = cc.struct_wlr_fbox;
const struct_wlr_scene_buffer = cc.struct_wlr_scene_buffer;
const struct_wlr_scene_node = cc.struct_wlr_scene_node;
const struct_wlr_scene_rect = cc.struct_wlr_scene_rect;
const struct_wlr_scene_tree = cc.struct_wlr_scene_tree;
const server = &cc.server;
const config = &cc.config;

pub export var stub_scene_node_set_calls: c_int = 0;

pub export var stub_scene_node_set_type: u32 = 0;

pub export var stub_scene_node_set_data: ?*anyopaque = null;

pub export fn acwm_scene_node_set(arg_node: [*c]struct_wlr_scene_node, arg_type: u32, arg_data: ?*anyopaque) [*c]AcwmSceneNode {
    var node = arg_node;
    _ = &node;
    var @"type" = arg_type;
    _ = &@"type";
    var data = arg_data;
    _ = &data;
    _ = &node;
    stub_scene_node_set_calls += 1;
    stub_scene_node_set_type = @"type";
    stub_scene_node_set_data = data;
    return null;
}

pub export fn wlr_scene_tree_create(arg_parent: [*c]struct_wlr_scene_tree) [*c]struct_wlr_scene_tree {
    var parent = arg_parent;
    _ = &parent;
    _ = &parent;
    return @ptrCast(@alignCast(calloc(1, @sizeOf(struct_wlr_scene_tree))));
}

pub export fn wlr_scene_rect_create(arg_parent: [*c]struct_wlr_scene_tree, arg_width: i32, arg_height: i32, arg_color: [*c]const f32) [*c]struct_wlr_scene_rect {
    var parent = arg_parent;
    _ = &parent;
    var width = arg_width;
    _ = &width;
    var height = arg_height;
    _ = &height;
    var color = arg_color;
    _ = &color;
    _ = &parent;
    var rect: [*c]struct_wlr_scene_rect = undefined;
    rect = @ptrCast(@alignCast(calloc(1, @sizeOf(@TypeOf(rect.*)))));
    _ = &rect;
    rect.*.width = width;
    rect.*.height = height;
    _ = memcpy(@ptrCast(@alignCast(@as([*c]f32, @ptrCast(@alignCast(&rect.*.color))))), @ptrCast(@alignCast(color)), @sizeOf(@TypeOf(rect.*.color)));
    return rect;
}

pub export fn wlr_scene_buffer_create(arg_parent: [*c]struct_wlr_scene_tree, arg_buffer: [*c]struct_wlr_buffer) [*c]struct_wlr_scene_buffer {
    var parent = arg_parent;
    _ = &parent;
    var buffer = arg_buffer;
    _ = &buffer;
    _ = &parent;
    var sb: [*c]struct_wlr_scene_buffer = undefined;
    sb = @ptrCast(@alignCast(calloc(1, @sizeOf(@TypeOf(sb.*)))));
    _ = &sb;
    sb.*.buffer = buffer;
    return sb;
}

pub export fn wlr_scene_node_destroy(arg_node: [*c]struct_wlr_scene_node) void {
    var node = arg_node;
    _ = &node;
    _ = &node;
}

pub export fn wlr_scene_node_set_enabled(arg_node: [*c]struct_wlr_scene_node, arg_enabled: bool) void {
    var node = arg_node;
    _ = &node;
    var enabled = arg_enabled;
    _ = &enabled;
    node.*.enabled = enabled;
}

pub export fn wlr_scene_node_set_position(arg_node: [*c]struct_wlr_scene_node, arg_x: i32, arg_y: i32) void {
    var node = arg_node;
    _ = &node;
    var x = arg_x;
    _ = &x;
    var y = arg_y;
    _ = &y;
    node.*.x = x;
    node.*.y = y;
}

pub export fn wlr_scene_node_place_above(arg_node: [*c]struct_wlr_scene_node, arg_sibling: [*c]struct_wlr_scene_node) void {
    var node = arg_node;
    _ = &node;
    var sibling = arg_sibling;
    _ = &sibling;
    _ = &node;
    _ = &sibling;
}

pub export fn wlr_scene_rect_set_size(arg_rect: [*c]struct_wlr_scene_rect, arg_width: i32, arg_height: i32) void {
    var rect = arg_rect;
    _ = &rect;
    var width = arg_width;
    _ = &width;
    var height = arg_height;
    _ = &height;
    rect.*.width = width;
    rect.*.height = height;
}

pub export fn wlr_scene_rect_set_color(arg_rect: [*c]struct_wlr_scene_rect, arg_color: [*c]const f32) void {
    var rect = arg_rect;
    _ = &rect;
    var color = arg_color;
    _ = &color;
    _ = memcpy(@ptrCast(@alignCast(@as([*c]f32, @ptrCast(@alignCast(&rect.*.color))))), @ptrCast(@alignCast(color)), @sizeOf(@TypeOf(rect.*.color)));
}

pub export fn wlr_scene_rect_set_corner_radii(arg_rect: [*c]struct_wlr_scene_rect, arg_radii: struct_fx_corner_radii) void {
    var rect = arg_rect;
    _ = &rect;
    var radii = arg_radii;
    _ = &radii;
    rect.*.corners = radii;
}

pub export fn wlr_scene_rect_set_clipped_region(arg_rect: [*c]struct_wlr_scene_rect, arg_region: struct_clipped_region) void {
    var rect = arg_rect;
    _ = &rect;
    var region = arg_region;
    _ = &region;
    rect.*.clipped_region = region;
}

pub export fn clipped_region_get_default() struct_clipped_region {
    var region: struct_clipped_region = undefined;
    _ = &region;
    _ = memset(@ptrCast(@alignCast(&region)), 0, @sizeOf(@TypeOf(region)));
    return region;
}

pub export fn wlr_scene_buffer_set_buffer(arg_buffer: [*c]struct_wlr_scene_buffer, arg_wlr_buffer_1: [*c]struct_wlr_buffer) void {
    var buffer = arg_buffer;
    _ = &buffer;
    var wlr_buffer_1 = arg_wlr_buffer_1;
    _ = &wlr_buffer_1;
    buffer.*.buffer = wlr_buffer_1;
}

pub export fn wlr_scene_buffer_set_dest_size(arg_buffer: [*c]struct_wlr_scene_buffer, arg_width: i32, arg_height: i32) void {
    var buffer = arg_buffer;
    _ = &buffer;
    var width = arg_width;
    _ = &width;
    var height = arg_height;
    _ = &height;
    buffer.*.dst_width = width;
    buffer.*.dst_height = height;
}

pub export fn wlr_scene_buffer_set_source_box(arg_buffer: [*c]struct_wlr_scene_buffer, arg_box: [*c]const struct_wlr_fbox) void {
    var buffer = arg_buffer;
    _ = &buffer;
    var box = arg_box;
    _ = &box;
    if (box != null) {
        buffer.*.src_box = box.*;
    }
}

pub export fn wlr_buffer_init(arg_buffer: [*c]struct_wlr_buffer, arg_impl: [*c]const struct_wlr_buffer_impl, arg_width: i32, arg_height: i32) void {
    var buffer = arg_buffer;
    _ = &buffer;
    var impl = arg_impl;
    _ = &impl;
    var width = arg_width;
    _ = &width;
    var height = arg_height;
    _ = &height;
    buffer.*.impl = impl;
    buffer.*.width = width;
    buffer.*.height = height;
}

pub export fn wlr_buffer_drop(arg_buffer: [*c]struct_wlr_buffer) void {
    var buffer = arg_buffer;
    _ = &buffer;
    if (((buffer != null) and (buffer.*.impl != null)) and (buffer.*.impl.*.destroy != null)) {
        buffer.*.impl.*.destroy.?(buffer);
    }
}
