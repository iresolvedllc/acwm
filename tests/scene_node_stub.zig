const std = @import("std");
const cc = @import("cc");
const ffi = @import("ffi");
const __helpers = std.zig.c_translation.helpers;
const __builtin = std.zig.c_translation.builtins;

const WL_OUTPUT_TRANSFORM_270 = ffi.WL_OUTPUT_TRANSFORM_270;
const WL_OUTPUT_TRANSFORM_90 = ffi.WL_OUTPUT_TRANSFORM_90;
const WL_OUTPUT_TRANSFORM_FLIPPED_270 = ffi.WL_OUTPUT_TRANSFORM_FLIPPED_270;
const WL_OUTPUT_TRANSFORM_FLIPPED_90 = ffi.WL_OUTPUT_TRANSFORM_FLIPPED_90;
const enum_wl_output_transform = cc.enum_wl_output_transform;
const struct_wlr_box = cc.struct_wlr_box;
const struct_wlr_scene_node = cc.struct_wlr_scene_node;
const server = &cc.server;
const config = &cc.config;

pub export fn wlr_scene_node_coords(arg_node: [*c]struct_wlr_scene_node, arg_lx: [*c]c_int, arg_ly: [*c]c_int) bool {
    var node = arg_node;
    _ = &node;
    var lx = arg_lx;
    _ = &lx;
    var ly = arg_ly;
    _ = &ly;
    var x: c_int = 0;
    _ = &x;
    var y: c_int = 0;
    _ = &y;
    var n: [*c]struct_wlr_scene_node = node;
    _ = &n;
    while (n != null) {
        x += n.*.x;
        y += n.*.y;
        n = @ptrCast(@alignCast(if (n.*.parent != null) @as(?*anyopaque, @ptrCast(@alignCast(&n.*.parent.*.node))) else @as(?*anyopaque, null)));
    }
    lx.* = x;
    ly.* = y;
    return node.*.enabled;
}

pub export fn wlr_output_transform_coords(arg_tr: enum_wl_output_transform, arg_x: [*c]c_int, arg_y: [*c]c_int) void {
    var tr = arg_tr;
    _ = &tr;
    var x = arg_x;
    _ = &x;
    var y = arg_y;
    _ = &y;
    if ((((tr == @as(enum_wl_output_transform, WL_OUTPUT_TRANSFORM_90)) or (tr == @as(enum_wl_output_transform, WL_OUTPUT_TRANSFORM_270))) or (tr == @as(enum_wl_output_transform, WL_OUTPUT_TRANSFORM_FLIPPED_90))) or (tr == @as(enum_wl_output_transform, WL_OUTPUT_TRANSFORM_FLIPPED_270))) {
        var tmp: c_int = x.*;
        _ = &tmp;
        x.* = y.*;
        y.* = tmp;
    }
}

pub export fn wlr_box_contains_point(arg_box: [*c]const struct_wlr_box, arg_x: f64, arg_y: f64) bool {
    var box = arg_box;
    _ = &box;
    var x = arg_x;
    _ = &x;
    var y = arg_y;
    _ = &y;
    return (((x >= @as(f64, @floatFromInt(box.*.x))) and (x < @as(f64, @floatFromInt(box.*.x + box.*.width)))) and (y >= @as(f64, @floatFromInt(box.*.y)))) and (y < @as(f64, @floatFromInt(box.*.y + box.*.height)));
}

pub export fn wlr_box_empty(arg_box: [*c]const struct_wlr_box) bool {
    var box = arg_box;
    _ = &box;
    return (box.*.width <= @as(c_int, 0)) or (box.*.height <= @as(c_int, 0));
}
