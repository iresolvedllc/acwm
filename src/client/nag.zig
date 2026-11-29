//! Native Zig port of acwm-nag/acwm-nag.c (C Wayland client API via client_ffi).

const std = @import("std");
const c_ = @import("client_ffi");
const union_unnamed_30 = @TypeOf(@as(c_.struct_sigaction, undefined).__sigaction_handler);
const __helpers = std.zig.c_translation.helpers;
const __builtin = std.zig.c_translation.builtins;

const CAIRO_ANTIALIAS_BEST = c_.CAIRO_ANTIALIAS_BEST;
const CAIRO_FORMAT_ARGB32 = c_.CAIRO_FORMAT_ARGB32;
const CAIRO_OPERATOR_SOURCE = c_.CAIRO_OPERATOR_SOURCE;
const CLOCK_MONOTONIC = c_.CLOCK_MONOTONIC;
const EAGAIN = c_.EAGAIN;
const EINTR = c_.EINTR;
const EXIT_FAILURE = c_.EXIT_FAILURE;
const EXIT_SUCCESS = c_.EXIT_SUCCESS;
const FILE = c_.FILE;
const MAP_SHARED = c_.MAP_SHARED;
const MFD_CLOEXEC = c_.MFD_CLOEXEC;
const PANGO_SCALE = c_.PANGO_SCALE;
const PANGO_STYLE_ITALIC = c_.PANGO_STYLE_ITALIC;
const PANGO_UNDERLINE_SINGLE = c_.PANGO_UNDERLINE_SINGLE;
const PANGO_WEIGHT_BOLD = c_.PANGO_WEIGHT_BOLD;
const PANGO_WRAP_CHAR = c_.PANGO_WRAP_CHAR;
const POLLIN = c_.POLLIN;
const PROT_READ = c_.PROT_READ;
const PROT_WRITE = c_.PROT_WRITE;
const PangoAttrList = c_.PangoAttrList;
const PangoAttribute = c_.PangoAttribute;
const PangoFontDescription = c_.PangoFontDescription;
const PangoLayout = c_.PangoLayout;
const SIGINT = c_.SIGINT;
const SIGTERM = c_.SIGTERM;
const WL_BUFFER_DESTROY = c_.WL_BUFFER_DESTROY;
const WL_COMPOSITOR_CREATE_SURFACE = c_.WL_COMPOSITOR_CREATE_SURFACE;
const WL_DISPLAY_GET_REGISTRY = c_.WL_DISPLAY_GET_REGISTRY;
const WL_KEYBOARD_KEY_STATE_PRESSED = c_.WL_KEYBOARD_KEY_STATE_PRESSED;
const WL_POINTER_BUTTON_STATE_PRESSED = c_.WL_POINTER_BUTTON_STATE_PRESSED;
const WL_REGISTRY_BIND = c_.WL_REGISTRY_BIND;
const WL_SEAT_CAPABILITY_KEYBOARD = c_.WL_SEAT_CAPABILITY_KEYBOARD;
const WL_SEAT_CAPABILITY_POINTER = c_.WL_SEAT_CAPABILITY_POINTER;
const WL_SEAT_GET_KEYBOARD = c_.WL_SEAT_GET_KEYBOARD;
const WL_SEAT_GET_POINTER = c_.WL_SEAT_GET_POINTER;
const WL_SHM_CREATE_POOL = c_.WL_SHM_CREATE_POOL;
const WL_SHM_FORMAT_ARGB8888 = c_.WL_SHM_FORMAT_ARGB8888;
const WL_SHM_POOL_CREATE_BUFFER = c_.WL_SHM_POOL_CREATE_BUFFER;
const WL_SHM_POOL_DESTROY = c_.WL_SHM_POOL_DESTROY;
const WL_SURFACE_ATTACH = c_.WL_SURFACE_ATTACH;
const WL_SURFACE_COMMIT = c_.WL_SURFACE_COMMIT;
const WL_SURFACE_DAMAGE_BUFFER = c_.WL_SURFACE_DAMAGE_BUFFER;
const WL_SURFACE_DESTROY = c_.WL_SURFACE_DESTROY;
const WL_SURFACE_SET_BUFFER_SCALE = c_.WL_SURFACE_SET_BUFFER_SCALE;
const ZWLR_LAYER_SHELL_V1_DESTROY = c_.ZWLR_LAYER_SHELL_V1_DESTROY;
const ZWLR_LAYER_SHELL_V1_GET_LAYER_SURFACE = c_.ZWLR_LAYER_SHELL_V1_GET_LAYER_SURFACE;
const ZWLR_LAYER_SHELL_V1_LAYER_BOTTOM = c_.ZWLR_LAYER_SHELL_V1_LAYER_BOTTOM;
const ZWLR_LAYER_SHELL_V1_LAYER_OVERLAY = c_.ZWLR_LAYER_SHELL_V1_LAYER_OVERLAY;
const ZWLR_LAYER_SHELL_V1_LAYER_TOP = c_.ZWLR_LAYER_SHELL_V1_LAYER_TOP;
const ZWLR_LAYER_SURFACE_V1_ACK_CONFIGURE = c_.ZWLR_LAYER_SURFACE_V1_ACK_CONFIGURE;
const ZWLR_LAYER_SURFACE_V1_ANCHOR_BOTTOM = c_.ZWLR_LAYER_SURFACE_V1_ANCHOR_BOTTOM;
const ZWLR_LAYER_SURFACE_V1_ANCHOR_LEFT = c_.ZWLR_LAYER_SURFACE_V1_ANCHOR_LEFT;
const ZWLR_LAYER_SURFACE_V1_ANCHOR_RIGHT = c_.ZWLR_LAYER_SURFACE_V1_ANCHOR_RIGHT;
const ZWLR_LAYER_SURFACE_V1_ANCHOR_TOP = c_.ZWLR_LAYER_SURFACE_V1_ANCHOR_TOP;
const ZWLR_LAYER_SURFACE_V1_DESTROY = c_.ZWLR_LAYER_SURFACE_V1_DESTROY;
const ZWLR_LAYER_SURFACE_V1_KEYBOARD_INTERACTIVITY_NONE = c_.ZWLR_LAYER_SURFACE_V1_KEYBOARD_INTERACTIVITY_NONE;
const ZWLR_LAYER_SURFACE_V1_SET_ANCHOR = c_.ZWLR_LAYER_SURFACE_V1_SET_ANCHOR;
const ZWLR_LAYER_SURFACE_V1_SET_EXCLUSIVE_ZONE = c_.ZWLR_LAYER_SURFACE_V1_SET_EXCLUSIVE_ZONE;
const ZWLR_LAYER_SURFACE_V1_SET_KEYBOARD_INTERACTIVITY = c_.ZWLR_LAYER_SURFACE_V1_SET_KEYBOARD_INTERACTIVITY;
const ZWLR_LAYER_SURFACE_V1_SET_SIZE = c_.ZWLR_LAYER_SURFACE_V1_SET_SIZE;
const __S_IEXEC = c_.__S_IEXEC;
const __S_IREAD = c_.__S_IREAD;
const __S_IWRITE = c_.__S_IWRITE;
const __errno_location = c_.__errno_location;
const __sigset_t = c_.__sigset_t;
const __ssize_t = c_.__ssize_t;
const __syscall_slong_t = c_.__syscall_slong_t;
const _exit = c_._exit;
const atoi = c_.atoi;
const cairo_create = c_.cairo_create;
const cairo_destroy = c_.cairo_destroy;
const cairo_fill = c_.cairo_fill;
const cairo_image_surface_create = c_.cairo_image_surface_create;
const cairo_image_surface_create_for_data = c_.cairo_image_surface_create_for_data;
const cairo_move_to = c_.cairo_move_to;
const cairo_paint = c_.cairo_paint;
const cairo_rectangle = c_.cairo_rectangle;
const cairo_scale = c_.cairo_scale;
const cairo_set_antialias = c_.cairo_set_antialias;
const cairo_set_line_width = c_.cairo_set_line_width;
const cairo_set_operator = c_.cairo_set_operator;
const cairo_set_source_rgba = c_.cairo_set_source_rgba;
const cairo_stroke = c_.cairo_stroke;
const cairo_surface_destroy = c_.cairo_surface_destroy;
const cairo_surface_flush = c_.cairo_surface_flush;
const cairo_surface_t = c_.cairo_surface_t;
const cairo_t = c_.cairo_t;
const calloc = c_.calloc;
const clock_gettime = c_.clock_gettime;
const close = c_.close;
const connect = c_.connect;
const execlp = c_.execlp;
const fchmod = c_.fchmod;
const fclose = c_.fclose;
const fdopen = c_.fdopen;
const fork = c_.fork;
const fprintf = c_.fprintf;
const free = c_.free;
const ftruncate = c_.ftruncate;
const g_object_unref = c_.g_object_unref;
const getline = c_.getline;
const getopt = c_.getopt;
const link = c_.link;
const malloc = c_.malloc;
const memcmp = c_.memcmp;
const memcpy = c_.memcpy;
const memfd_create = c_.memfd_create;
const memset = c_.memset;
const mkstemp = c_.mkstemp;
const mmap = c_.mmap;
const munmap = c_.munmap;
const pango_attr_background_new = c_.pango_attr_background_new;
const pango_attr_foreground_alpha_new = c_.pango_attr_foreground_alpha_new;
const pango_attr_foreground_new = c_.pango_attr_foreground_new;
const pango_attr_list_insert = c_.pango_attr_list_insert;
const pango_attr_list_new = c_.pango_attr_list_new;
const pango_attr_list_unref = c_.pango_attr_list_unref;
const pango_attr_style_new = c_.pango_attr_style_new;
const pango_attr_underline_new = c_.pango_attr_underline_new;
const pango_attr_weight_new = c_.pango_attr_weight_new;
const pango_cairo_create_layout = c_.pango_cairo_create_layout;
const pango_cairo_show_layout = c_.pango_cairo_show_layout;
const pango_font_description_free = c_.pango_font_description_free;
const pango_font_description_from_string = c_.pango_font_description_from_string;
const pango_layout_get_pixel_size = c_.pango_layout_get_pixel_size;
const pango_layout_set_attributes = c_.pango_layout_set_attributes;
const pango_layout_set_font_description = c_.pango_layout_set_font_description;
const pango_layout_set_single_paragraph_mode = c_.pango_layout_set_single_paragraph_mode;
const pango_layout_set_text = c_.pango_layout_set_text;
const pango_layout_set_width = c_.pango_layout_set_width;
const pango_layout_set_wrap = c_.pango_layout_set_wrap;
const pid_t = c_.pid_t;
const poll = c_.poll;
const read = c_.read;
const realloc = c_.realloc;
const sa_handler = c_.sa_handler;
const sigaction = c_.sigaction;
const sigemptyset = c_.sigemptyset;
const snprintf = c_.snprintf;
const strchr = c_.strchr;
const strcmp = c_.strcmp;
const strcpy = c_.strcpy;
const strdup = c_.strdup;
const strlen = c_.strlen;
const strncmp = c_.strncmp;
const struct_pollfd = c_.struct_pollfd;
const struct_sigaction = c_.struct_sigaction;
const struct_timespec = c_.struct_timespec;
const struct_wl_array = c_.struct_wl_array;
const struct_wl_buffer = c_.struct_wl_buffer;
const struct_wl_buffer_listener = c_.struct_wl_buffer_listener;
const struct_wl_compositor = c_.struct_wl_compositor;
const struct_wl_display = c_.struct_wl_display;
const struct_wl_interface = c_.struct_wl_interface;
const struct_wl_keyboard = c_.struct_wl_keyboard;
const struct_wl_keyboard_listener = c_.struct_wl_keyboard_listener;
const struct_wl_output = c_.struct_wl_output;
const struct_wl_output_listener = c_.struct_wl_output_listener;
const struct_wl_pointer = c_.struct_wl_pointer;
const struct_wl_pointer_listener = c_.struct_wl_pointer_listener;
const struct_wl_proxy = c_.struct_wl_proxy;
const struct_wl_registry = c_.struct_wl_registry;
const struct_wl_registry_listener = c_.struct_wl_registry_listener;
const struct_wl_seat = c_.struct_wl_seat;
const struct_wl_seat_listener = c_.struct_wl_seat_listener;
const struct_wl_shm = c_.struct_wl_shm;
const struct_wl_shm_pool = c_.struct_wl_shm_pool;
const struct_wl_surface = c_.struct_wl_surface;
const struct_zwlr_layer_shell_v1 = c_.struct_zwlr_layer_shell_v1;
const struct_zwlr_layer_surface_v1 = c_.struct_zwlr_layer_surface_v1;
const struct_zwlr_layer_surface_v1_listener = c_.struct_zwlr_layer_surface_v1_listener;
const truncate = c_.truncate;
const waitpid = c_.waitpid;
const wl_buffer = c_.wl_buffer;
const wl_display_connect = c_.wl_display_connect;
const wl_display_disconnect = c_.wl_display_disconnect;
const wl_display_dispatch = c_.wl_display_dispatch;
const wl_display_dispatch_pending = c_.wl_display_dispatch_pending;
const wl_display_flush = c_.wl_display_flush;
const wl_display_get_fd = c_.wl_display_get_fd;
const wl_display_roundtrip = c_.wl_display_roundtrip;
const wl_fixed_t = c_.wl_fixed_t;
const wl_list_init = c_.wl_list_init;
const wl_list_insert = c_.wl_list_insert;
const wl_list_remove = c_.wl_list_remove;
const wl_output = c_.wl_output;
const wl_proxy_add_listener = c_.wl_proxy_add_listener;
const wl_proxy_destroy = c_.wl_proxy_destroy;
const wl_proxy_get_version = c_.wl_proxy_get_version;
const wl_proxy_marshal_flags = c_.wl_proxy_marshal_flags;
const struct_wl_list = c_.struct_wl_list;

pub extern const wl_buffer_interface: struct_wl_interface;
pub extern const wl_compositor_interface: struct_wl_interface;
pub extern const wl_keyboard_interface: struct_wl_interface;
pub extern const wl_output_interface: struct_wl_interface;
pub extern const wl_pointer_interface: struct_wl_interface;
pub extern const wl_registry_interface: struct_wl_interface;
pub extern const wl_seat_interface: struct_wl_interface;
pub extern const wl_shm_interface: struct_wl_interface;
pub extern const wl_shm_pool_interface: struct_wl_interface;
pub extern const wl_surface_interface: struct_wl_interface;
pub extern const zwlr_layer_shell_v1_interface: struct_wl_interface;
pub extern const zwlr_layer_surface_v1_interface: struct_wl_interface;

pub const struct_nag_style = extern struct {
    fg: c_int = 0,
    truecolor: bool = false,
    rgb: u32 = 0,
    bg: c_int = 0,
    bg_true: bool = false,
    bg_rgb: u32 = 0,
    bold: bool = false,
    dim: bool = false,
    italic: bool = false,
    underline: bool = false,
};

pub const struct_nag_state = extern struct {
    display: ?*struct_wl_display = null,
    registry: ?*struct_wl_registry = null,
    compositor: ?*struct_wl_compositor = null,
    shm: ?*struct_wl_shm = null,
    layer_shell: ?*struct_zwlr_layer_shell_v1 = null,
    seat: ?*struct_wl_seat = null,
    pointer: ?*struct_wl_pointer = null,
    keyboard: ?*struct_wl_keyboard = null,
    outputs: struct_wl_list = @import("std").mem.zeroes(struct_wl_list),
    output: ?*struct_wl_output = null,
    output_name: [*c]u8 = null,
    surface: ?*struct_wl_surface = null,
    layer_surface: ?*struct_zwlr_layer_surface_v1 = null,
    width: u32 = 0,
    height: u32 = 0,
    scale: i32 = 0,
    anchor: u32 = 0,
    layer: u32 = 0,
    exclusive_zone: i32 = 0,
    message: [*c]u8 = null,
    details: [*c]u8 = null,
    type: [*c]const struct_nag_type = null,
    font: [*c]u8 = null,
    edge: enum_nag_edge = @import("std").mem.zeroes(enum_nag_edge),
    timeout_ms: c_int = 0,
    dismiss_text: [*c]u8 = null,
    buttons: [*c][*c]struct_nag_button = null,
    buttons_len: usize = 0,
    running: bool = false,
    configured: bool = false,
};

pub const struct_nag_button = extern struct {
    text: [*c]u8 = null,
    action: [*c]u8 = null,
    terminal: bool = false,
    dismiss: bool = false,
    x: c_int = 0,
    y: c_int = 0,
    width: c_int = 0,
    height: c_int = 0,
    outer_x: c_int = 0,
    outer_y: c_int = 0,
    outer_width: c_int = 0,
    outer_height: c_int = 0,
};

pub const NAG_EDGE_TOP: c_int = 0;

pub const NAG_EDGE_BOTTOM: c_int = 1;

pub const enum_nag_edge = c_uint;

pub const struct_nag_type = extern struct {
    background: u32 = 0,
    text: u32 = 0,
    button_background: u32 = 0,
    button_text: u32 = 0,
    border: u32 = 0,
    border_bottom: u32 = 0,
};

pub const type_error: struct_nag_type = struct_nag_type{
    .background = 538645759,
    .text = 3788617471,
    .button_background = 976431871,
    .button_text = 3788617471,
    .border = 4012452351,
    .border_bottom = 4012452351,
};

pub const type_warning: struct_nag_type = struct_nag_type{
    .background = 4289200383,
    .text = 255,
    .button_background = 4290838783,
    .button_text = 255,
    .border = 2876309759,
    .border_bottom = 2876309759,
};

pub const type_info: struct_nag_type = struct_nag_type{
    .background = 842150655,
    .text = 4294967295,
    .button_background = 858993663,
    .button_text = 4294967295,
    .border = 572662527,
    .border_bottom = 1145324799,
};

pub const struct_nag_output = extern struct {
    wl_output: ?*struct_wl_output = null,
    global_name: u32 = 0,
    name: [*c]u8 = null,
    scale: i32 = 0,
    link: struct_wl_list = @import("std").mem.zeroes(struct_wl_list),
};

pub const struct_nag_buffer = extern struct {
    wl_buffer: ?*struct_wl_buffer = null,
    data: ?*anyopaque = null,
    size: usize = 0,
    width: c_int = 0,
    height: c_int = 0,
    busy: bool = false,
    release: struct_wl_buffer_listener = @import("std").mem.zeroes(struct_wl_buffer_listener),
};

pub const output_listener: struct_wl_output_listener = struct_wl_output_listener{
    .geometry = nag_output_geometry,
    .mode = nag_output_mode,
    .done = nag_output_done,
    .scale = nag_output_scale,
    .name = nag_output_name,
    .description = nag_output_description,
};

pub const nag_palette: [16]u32 = [16]u32{
    640034559,
    3730397695,
    2228257535,
    3921238527,
    3921238527,
    3584549119,
    2782824191,
    3788617471,
    3334511871,
    4118050047,
    3018619903,
    4058423295,
    2747392255,
    3400320767,
    4058423295,
    4109693951,
};

pub const layer_surface_listener: struct_zwlr_layer_surface_v1_listener = struct_zwlr_layer_surface_v1_listener{
    .configure = nag_layer_configure,
    .closed = nag_layer_closed,
};

pub const pointer_listener: struct_wl_pointer_listener = struct_wl_pointer_listener{
    .enter = nag_pointer_enter,
    .leave = nag_pointer_leave,
    .motion = nag_pointer_motion,
    .button = nag_pointer_button,
    .axis = nag_pointer_axis,
    .frame = nag_pointer_frame,
    .axis_source = nag_pointer_axis_source,
    .axis_stop = nag_pointer_axis_stop,
    .axis_discrete = nag_pointer_axis_discrete,
    .axis_value120 = null,
    .axis_relative_direction = null,
    .warp = null,
};

pub const keyboard_listener: struct_wl_keyboard_listener = struct_wl_keyboard_listener{
    .keymap = nag_keyboard_keymap,
    .enter = nag_keyboard_enter,
    .leave = nag_keyboard_leave,
    .key = nag_keyboard_key,
    .modifiers = nag_keyboard_modifiers,
    .repeat_info = nag_keyboard_repeat_info,
};

pub const seat_listener: struct_wl_seat_listener = struct_wl_seat_listener{
    .capabilities = nag_seat_capabilities,
    .name = nag_seat_name,
};

pub const registry_listener: struct_wl_registry_listener = struct_wl_registry_listener{
    .global = nag_registry_global,
    .global_remove = nag_registry_global_remove,
};

pub const struct_nag_long_option = extern struct {
    name: [*c]const u8 = null,
    short_option: u8 = 0,
};

pub const nag_long_options: [14]struct_nag_long_option = [14]struct_nag_long_option{
    struct_nag_long_option{
        .name = "message",
        .short_option = 'm',
    },
    struct_nag_long_option{
        .name = "detailed-message",
        .short_option = 'l',
    },
    struct_nag_long_option{
        .name = "type",
        .short_option = 't',
    },
    struct_nag_long_option{
        .name = "edge",
        .short_option = 'e',
    },
    struct_nag_long_option{
        .name = "layer",
        .short_option = 'y',
    },
    struct_nag_long_option{
        .name = "output",
        .short_option = 'o',
    },
    struct_nag_long_option{
        .name = "font",
        .short_option = 'f',
    },
    struct_nag_long_option{
        .name = "dismiss-button",
        .short_option = 's',
    },
    struct_nag_long_option{
        .name = "button",
        .short_option = 'b',
    },
    struct_nag_long_option{
        .name = "button-no-terminal",
        .short_option = 'B',
    },
    struct_nag_long_option{
        .name = "button-dismiss",
        .short_option = 'z',
    },
    struct_nag_long_option{
        .name = "button-dismiss-no-terminal",
        .short_option = 'Z',
    },
    struct_nag_long_option{
        .name = "timeout",
        .short_option = 'T',
    },
    struct_nag_long_option{
        .name = "help",
        .short_option = 'h',
    },
};

pub const BTN_LEFT = @as(c_int, 0x110);

pub const NAG_NAMESPACE = "acwm-nag";

pub const NAG_MAX_LINES = @as(c_int, 4);

pub const nag_edge = enum_nag_edge;

pub const nag_type = struct_nag_type;

pub const nag_button = struct_nag_button;

pub const nag_output = struct_nag_output;

pub const nag_buffer = struct_nag_buffer;

pub const nag_state = struct_nag_state;

pub const nag_style = struct_nag_style;

pub const nag_long_option = struct_nag_long_option;

pub extern var optarg: [*c]u8;
pub extern var optind: c_int;
pub extern var stderr: ?*c_.FILE;
pub extern var stdin: ?*c_.FILE;

pub fn wl_fixed_to_double(arg_f: wl_fixed_t) callconv(.c) f64 {
    var f = arg_f;
    _ = &f;
    return @as(f64, @floatFromInt(f)) / @as(f64, 256.0);
}

pub fn wl_display_get_registry(arg_wl_display_1: ?*struct_wl_display) callconv(.c) ?*struct_wl_registry {
    var wl_display_1 = arg_wl_display_1;
    _ = &wl_display_1;
    var registry: ?*struct_wl_proxy = undefined;
    _ = &registry;
    registry = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_display_1)), WL_DISPLAY_GET_REGISTRY, &wl_registry_interface, wl_proxy_get_version(@ptrCast(@alignCast(wl_display_1))), 0, @as(?*anyopaque, null));
    return @ptrCast(@alignCast(registry));
}

pub fn wl_registry_add_listener(arg_wl_registry_1: ?*struct_wl_registry, arg_listener: [*c]const struct_wl_registry_listener, arg_data: ?*anyopaque) callconv(.c) c_int {
    var wl_registry_1 = arg_wl_registry_1;
    _ = &wl_registry_1;
    var listener = arg_listener;
    _ = &listener;
    var data = arg_data;
    _ = &data;
    return wl_proxy_add_listener(@ptrCast(@alignCast(wl_registry_1)), @ptrCast(@alignCast(@constCast(listener))), data);
}

pub fn wl_registry_destroy(arg_wl_registry_1: ?*struct_wl_registry) callconv(.c) void {
    var wl_registry_1 = arg_wl_registry_1;
    _ = &wl_registry_1;
    wl_proxy_destroy(@ptrCast(@alignCast(wl_registry_1)));
}

pub fn wl_registry_bind(arg_wl_registry_1: ?*struct_wl_registry, arg_name: u32, arg_interface: [*c]const struct_wl_interface, arg_version: u32) callconv(.c) ?*anyopaque {
    var wl_registry_1 = arg_wl_registry_1;
    _ = &wl_registry_1;
    var name = arg_name;
    _ = &name;
    var interface = arg_interface;
    _ = &interface;
    var version = arg_version;
    _ = &version;
    var id: ?*struct_wl_proxy = undefined;
    _ = &id;
    id = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_registry_1)), WL_REGISTRY_BIND, interface, version, 0, name, interface.*.name, version, @as(?*anyopaque, null));
    return @ptrCast(@alignCast(id));
}

pub fn wl_compositor_destroy(arg_wl_compositor_1: ?*struct_wl_compositor) callconv(.c) void {
    var wl_compositor_1 = arg_wl_compositor_1;
    _ = &wl_compositor_1;
    wl_proxy_destroy(@ptrCast(@alignCast(wl_compositor_1)));
}

pub fn wl_compositor_create_surface(arg_wl_compositor_1: ?*struct_wl_compositor) callconv(.c) ?*struct_wl_surface {
    var wl_compositor_1 = arg_wl_compositor_1;
    _ = &wl_compositor_1;
    var id: ?*struct_wl_proxy = undefined;
    _ = &id;
    id = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_compositor_1)), WL_COMPOSITOR_CREATE_SURFACE, &wl_surface_interface, wl_proxy_get_version(@ptrCast(@alignCast(wl_compositor_1))), 0, @as(?*anyopaque, null));
    return @ptrCast(@alignCast(id));
}

pub fn wl_shm_pool_create_buffer(arg_wl_shm_pool_1: ?*struct_wl_shm_pool, arg_offset: i32, arg_width: i32, arg_height: i32, arg_stride: i32, arg_format: u32) callconv(.c) ?*struct_wl_buffer {
    var wl_shm_pool_1 = arg_wl_shm_pool_1;
    _ = &wl_shm_pool_1;
    var offset = arg_offset;
    _ = &offset;
    var width = arg_width;
    _ = &width;
    var height = arg_height;
    _ = &height;
    var stride = arg_stride;
    _ = &stride;
    var format = arg_format;
    _ = &format;
    var id: ?*struct_wl_proxy = undefined;
    _ = &id;
    id = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_shm_pool_1)), WL_SHM_POOL_CREATE_BUFFER, &wl_buffer_interface, wl_proxy_get_version(@ptrCast(@alignCast(wl_shm_pool_1))), 0, @as(?*anyopaque, null), offset, width, height, stride, format);
    return @ptrCast(@alignCast(id));
}

pub fn wl_shm_pool_destroy(arg_wl_shm_pool_1: ?*struct_wl_shm_pool) callconv(.c) void {
    var wl_shm_pool_1 = arg_wl_shm_pool_1;
    _ = &wl_shm_pool_1;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_shm_pool_1)), WL_SHM_POOL_DESTROY, null, wl_proxy_get_version(@ptrCast(@alignCast(wl_shm_pool_1))), @bitCast(@as(c_int, @as(c_int, 1) << @intCast(@as(c_int, 0)))));
}

pub fn wl_shm_destroy(arg_wl_shm_1: ?*struct_wl_shm) callconv(.c) void {
    var wl_shm_1 = arg_wl_shm_1;
    _ = &wl_shm_1;
    wl_proxy_destroy(@ptrCast(@alignCast(wl_shm_1)));
}

pub fn wl_shm_create_pool(arg_wl_shm_1: ?*struct_wl_shm, arg_fd: i32, arg_size: i32) callconv(.c) ?*struct_wl_shm_pool {
    var wl_shm_1 = arg_wl_shm_1;
    _ = &wl_shm_1;
    var fd = arg_fd;
    _ = &fd;
    var size = arg_size;
    _ = &size;
    var id: ?*struct_wl_proxy = undefined;
    _ = &id;
    id = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_shm_1)), WL_SHM_CREATE_POOL, &wl_shm_pool_interface, wl_proxy_get_version(@ptrCast(@alignCast(wl_shm_1))), 0, @as(?*anyopaque, null), fd, size);
    return @ptrCast(@alignCast(id));
}

pub fn wl_buffer_add_listener(arg_wl_buffer_1: ?*struct_wl_buffer, arg_listener: [*c]const struct_wl_buffer_listener, arg_data: ?*anyopaque) callconv(.c) c_int {
    var wl_buffer_1 = arg_wl_buffer_1;
    _ = &wl_buffer_1;
    var listener = arg_listener;
    _ = &listener;
    var data = arg_data;
    _ = &data;
    return wl_proxy_add_listener(@ptrCast(@alignCast(wl_buffer_1)), @ptrCast(@alignCast(@constCast(listener))), data);
}

pub fn wl_buffer_destroy(arg_wl_buffer_1: ?*struct_wl_buffer) callconv(.c) void {
    var wl_buffer_1 = arg_wl_buffer_1;
    _ = &wl_buffer_1;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_buffer_1)), WL_BUFFER_DESTROY, null, wl_proxy_get_version(@ptrCast(@alignCast(wl_buffer_1))), @bitCast(@as(c_int, @as(c_int, 1) << @intCast(@as(c_int, 0)))));
}

pub fn wl_surface_destroy(arg_wl_surface_1: ?*struct_wl_surface) callconv(.c) void {
    var wl_surface_1 = arg_wl_surface_1;
    _ = &wl_surface_1;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_surface_1)), WL_SURFACE_DESTROY, null, wl_proxy_get_version(@ptrCast(@alignCast(wl_surface_1))), @bitCast(@as(c_int, @as(c_int, 1) << @intCast(@as(c_int, 0)))));
}

pub fn wl_surface_attach(arg_wl_surface_1: ?*struct_wl_surface, arg_buffer: ?*struct_wl_buffer, arg_x: i32, arg_y: i32) callconv(.c) void {
    var wl_surface_1 = arg_wl_surface_1;
    _ = &wl_surface_1;
    var buffer = arg_buffer;
    _ = &buffer;
    var x = arg_x;
    _ = &x;
    var y = arg_y;
    _ = &y;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_surface_1)), WL_SURFACE_ATTACH, null, wl_proxy_get_version(@ptrCast(@alignCast(wl_surface_1))), 0, buffer, x, y);
}

pub fn wl_surface_commit(arg_wl_surface_1: ?*struct_wl_surface) callconv(.c) void {
    var wl_surface_1 = arg_wl_surface_1;
    _ = &wl_surface_1;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_surface_1)), WL_SURFACE_COMMIT, null, wl_proxy_get_version(@ptrCast(@alignCast(wl_surface_1))), 0);
}

pub fn wl_surface_set_buffer_scale(arg_wl_surface_1: ?*struct_wl_surface, arg_scale: i32) callconv(.c) void {
    var wl_surface_1 = arg_wl_surface_1;
    _ = &wl_surface_1;
    var scale = arg_scale;
    _ = &scale;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_surface_1)), WL_SURFACE_SET_BUFFER_SCALE, null, wl_proxy_get_version(@ptrCast(@alignCast(wl_surface_1))), 0, scale);
}

pub fn wl_surface_damage_buffer(arg_wl_surface_1: ?*struct_wl_surface, arg_x: i32, arg_y: i32, arg_width: i32, arg_height: i32) callconv(.c) void {
    var wl_surface_1 = arg_wl_surface_1;
    _ = &wl_surface_1;
    var x = arg_x;
    _ = &x;
    var y = arg_y;
    _ = &y;
    var width = arg_width;
    _ = &width;
    var height = arg_height;
    _ = &height;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_surface_1)), WL_SURFACE_DAMAGE_BUFFER, null, wl_proxy_get_version(@ptrCast(@alignCast(wl_surface_1))), 0, x, y, width, height);
}

pub fn wl_seat_add_listener(arg_wl_seat_1: ?*struct_wl_seat, arg_listener: [*c]const struct_wl_seat_listener, arg_data: ?*anyopaque) callconv(.c) c_int {
    var wl_seat_1 = arg_wl_seat_1;
    _ = &wl_seat_1;
    var listener = arg_listener;
    _ = &listener;
    var data = arg_data;
    _ = &data;
    return wl_proxy_add_listener(@ptrCast(@alignCast(wl_seat_1)), @ptrCast(@alignCast(@constCast(listener))), data);
}

pub fn wl_seat_destroy(arg_wl_seat_1: ?*struct_wl_seat) callconv(.c) void {
    var wl_seat_1 = arg_wl_seat_1;
    _ = &wl_seat_1;
    wl_proxy_destroy(@ptrCast(@alignCast(wl_seat_1)));
}

pub fn wl_seat_get_pointer(arg_wl_seat_1: ?*struct_wl_seat) callconv(.c) ?*struct_wl_pointer {
    var wl_seat_1 = arg_wl_seat_1;
    _ = &wl_seat_1;
    var id: ?*struct_wl_proxy = undefined;
    _ = &id;
    id = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_seat_1)), WL_SEAT_GET_POINTER, &wl_pointer_interface, wl_proxy_get_version(@ptrCast(@alignCast(wl_seat_1))), 0, @as(?*anyopaque, null));
    return @ptrCast(@alignCast(id));
}

pub fn wl_seat_get_keyboard(arg_wl_seat_1: ?*struct_wl_seat) callconv(.c) ?*struct_wl_keyboard {
    var wl_seat_1 = arg_wl_seat_1;
    _ = &wl_seat_1;
    var id: ?*struct_wl_proxy = undefined;
    _ = &id;
    id = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_seat_1)), WL_SEAT_GET_KEYBOARD, &wl_keyboard_interface, wl_proxy_get_version(@ptrCast(@alignCast(wl_seat_1))), 0, @as(?*anyopaque, null));
    return @ptrCast(@alignCast(id));
}

pub fn wl_pointer_add_listener(arg_wl_pointer_1: ?*struct_wl_pointer, arg_listener: [*c]const struct_wl_pointer_listener, arg_data: ?*anyopaque) callconv(.c) c_int {
    var wl_pointer_1 = arg_wl_pointer_1;
    _ = &wl_pointer_1;
    var listener = arg_listener;
    _ = &listener;
    var data = arg_data;
    _ = &data;
    return wl_proxy_add_listener(@ptrCast(@alignCast(wl_pointer_1)), @ptrCast(@alignCast(@constCast(listener))), data);
}

pub fn wl_pointer_destroy(arg_wl_pointer_1: ?*struct_wl_pointer) callconv(.c) void {
    var wl_pointer_1 = arg_wl_pointer_1;
    _ = &wl_pointer_1;
    wl_proxy_destroy(@ptrCast(@alignCast(wl_pointer_1)));
}

pub fn wl_keyboard_add_listener(arg_wl_keyboard_1: ?*struct_wl_keyboard, arg_listener: [*c]const struct_wl_keyboard_listener, arg_data: ?*anyopaque) callconv(.c) c_int {
    var wl_keyboard_1 = arg_wl_keyboard_1;
    _ = &wl_keyboard_1;
    var listener = arg_listener;
    _ = &listener;
    var data = arg_data;
    _ = &data;
    return wl_proxy_add_listener(@ptrCast(@alignCast(wl_keyboard_1)), @ptrCast(@alignCast(@constCast(listener))), data);
}

pub fn wl_keyboard_destroy(arg_wl_keyboard_1: ?*struct_wl_keyboard) callconv(.c) void {
    var wl_keyboard_1 = arg_wl_keyboard_1;
    _ = &wl_keyboard_1;
    wl_proxy_destroy(@ptrCast(@alignCast(wl_keyboard_1)));
}

pub fn wl_output_add_listener(arg_wl_output_1: ?*struct_wl_output, arg_listener: [*c]const struct_wl_output_listener, arg_data: ?*anyopaque) callconv(.c) c_int {
    var wl_output_1 = arg_wl_output_1;
    _ = &wl_output_1;
    var listener = arg_listener;
    _ = &listener;
    var data = arg_data;
    _ = &data;
    return wl_proxy_add_listener(@ptrCast(@alignCast(wl_output_1)), @ptrCast(@alignCast(@constCast(listener))), data);
}

pub fn wl_output_destroy(arg_wl_output_1: ?*struct_wl_output) callconv(.c) void {
    var wl_output_1 = arg_wl_output_1;
    _ = &wl_output_1;
    wl_proxy_destroy(@ptrCast(@alignCast(wl_output_1)));
}

pub fn zwlr_layer_shell_v1_get_layer_surface(arg_zwlr_layer_shell_v1_1: ?*struct_zwlr_layer_shell_v1, arg_surface: ?*struct_wl_surface, arg_output: ?*struct_wl_output, arg_layer: u32, arg_namespace: [*c]const u8) callconv(.c) ?*struct_zwlr_layer_surface_v1 {
    var zwlr_layer_shell_v1_1 = arg_zwlr_layer_shell_v1_1;
    _ = &zwlr_layer_shell_v1_1;
    var surface = arg_surface;
    _ = &surface;
    var output = arg_output;
    _ = &output;
    var layer = arg_layer;
    _ = &layer;
    var namespace = arg_namespace;
    _ = &namespace;
    var id: ?*struct_wl_proxy = undefined;
    _ = &id;
    id = wl_proxy_marshal_flags(@ptrCast(@alignCast(zwlr_layer_shell_v1_1)), ZWLR_LAYER_SHELL_V1_GET_LAYER_SURFACE, &zwlr_layer_surface_v1_interface, wl_proxy_get_version(@ptrCast(@alignCast(zwlr_layer_shell_v1_1))), 0, @as(?*anyopaque, null), surface, output, layer, namespace);
    return @ptrCast(@alignCast(id));
}

pub fn zwlr_layer_shell_v1_destroy(arg_zwlr_layer_shell_v1_1: ?*struct_zwlr_layer_shell_v1) callconv(.c) void {
    var zwlr_layer_shell_v1_1 = arg_zwlr_layer_shell_v1_1;
    _ = &zwlr_layer_shell_v1_1;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(zwlr_layer_shell_v1_1)), ZWLR_LAYER_SHELL_V1_DESTROY, null, wl_proxy_get_version(@ptrCast(@alignCast(zwlr_layer_shell_v1_1))), @bitCast(@as(c_int, @as(c_int, 1) << @intCast(@as(c_int, 0)))));
}

pub fn zwlr_layer_surface_v1_add_listener(arg_zwlr_layer_surface_v1_1: ?*struct_zwlr_layer_surface_v1, arg_listener: [*c]const struct_zwlr_layer_surface_v1_listener, arg_data: ?*anyopaque) callconv(.c) c_int {
    var zwlr_layer_surface_v1_1 = arg_zwlr_layer_surface_v1_1;
    _ = &zwlr_layer_surface_v1_1;
    var listener = arg_listener;
    _ = &listener;
    var data = arg_data;
    _ = &data;
    return wl_proxy_add_listener(@ptrCast(@alignCast(zwlr_layer_surface_v1_1)), @ptrCast(@alignCast(@constCast(listener))), data);
}

pub fn zwlr_layer_surface_v1_set_size(arg_zwlr_layer_surface_v1_1: ?*struct_zwlr_layer_surface_v1, arg_width: u32, arg_height: u32) callconv(.c) void {
    var zwlr_layer_surface_v1_1 = arg_zwlr_layer_surface_v1_1;
    _ = &zwlr_layer_surface_v1_1;
    var width = arg_width;
    _ = &width;
    var height = arg_height;
    _ = &height;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(zwlr_layer_surface_v1_1)), ZWLR_LAYER_SURFACE_V1_SET_SIZE, null, wl_proxy_get_version(@ptrCast(@alignCast(zwlr_layer_surface_v1_1))), 0, width, height);
}

pub fn zwlr_layer_surface_v1_set_anchor(arg_zwlr_layer_surface_v1_1: ?*struct_zwlr_layer_surface_v1, arg_anchor: u32) callconv(.c) void {
    var zwlr_layer_surface_v1_1 = arg_zwlr_layer_surface_v1_1;
    _ = &zwlr_layer_surface_v1_1;
    var anchor = arg_anchor;
    _ = &anchor;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(zwlr_layer_surface_v1_1)), ZWLR_LAYER_SURFACE_V1_SET_ANCHOR, null, wl_proxy_get_version(@ptrCast(@alignCast(zwlr_layer_surface_v1_1))), 0, anchor);
}

pub fn zwlr_layer_surface_v1_set_exclusive_zone(arg_zwlr_layer_surface_v1_1: ?*struct_zwlr_layer_surface_v1, arg_zone: i32) callconv(.c) void {
    var zwlr_layer_surface_v1_1 = arg_zwlr_layer_surface_v1_1;
    _ = &zwlr_layer_surface_v1_1;
    var zone = arg_zone;
    _ = &zone;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(zwlr_layer_surface_v1_1)), ZWLR_LAYER_SURFACE_V1_SET_EXCLUSIVE_ZONE, null, wl_proxy_get_version(@ptrCast(@alignCast(zwlr_layer_surface_v1_1))), 0, zone);
}

pub fn zwlr_layer_surface_v1_set_keyboard_interactivity(arg_zwlr_layer_surface_v1_1: ?*struct_zwlr_layer_surface_v1, arg_keyboard_interactivity: u32) callconv(.c) void {
    var zwlr_layer_surface_v1_1 = arg_zwlr_layer_surface_v1_1;
    _ = &zwlr_layer_surface_v1_1;
    var keyboard_interactivity = arg_keyboard_interactivity;
    _ = &keyboard_interactivity;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(zwlr_layer_surface_v1_1)), ZWLR_LAYER_SURFACE_V1_SET_KEYBOARD_INTERACTIVITY, null, wl_proxy_get_version(@ptrCast(@alignCast(zwlr_layer_surface_v1_1))), 0, keyboard_interactivity);
}

pub fn zwlr_layer_surface_v1_ack_configure(arg_zwlr_layer_surface_v1_1: ?*struct_zwlr_layer_surface_v1, arg_serial: u32) callconv(.c) void {
    var zwlr_layer_surface_v1_1 = arg_zwlr_layer_surface_v1_1;
    _ = &zwlr_layer_surface_v1_1;
    var serial = arg_serial;
    _ = &serial;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(zwlr_layer_surface_v1_1)), ZWLR_LAYER_SURFACE_V1_ACK_CONFIGURE, null, wl_proxy_get_version(@ptrCast(@alignCast(zwlr_layer_surface_v1_1))), 0, serial);
}

pub fn zwlr_layer_surface_v1_destroy(arg_zwlr_layer_surface_v1_1: ?*struct_zwlr_layer_surface_v1) callconv(.c) void {
    var zwlr_layer_surface_v1_1 = arg_zwlr_layer_surface_v1_1;
    _ = &zwlr_layer_surface_v1_1;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(zwlr_layer_surface_v1_1)), ZWLR_LAYER_SURFACE_V1_DESTROY, null, wl_proxy_get_version(@ptrCast(@alignCast(zwlr_layer_surface_v1_1))), @bitCast(@as(c_int, @as(c_int, 1) << @intCast(@as(c_int, 0)))));
}

pub var nag: struct_nag_state = @import("std").mem.zeroes(struct_nag_state);

pub var nag_pointer_x: f64 = @floatFromInt(@as(c_int, 0));

pub var nag_pointer_y: f64 = @floatFromInt(@as(c_int, 0));

pub fn nag_signal(arg_signal_number: c_int) callconv(.c) void {
    var signal_number = arg_signal_number;
    _ = &signal_number;
    nag.running = false;
}

pub fn rgba_to_cairo(arg_color: u32, arg_r: [*c]f64, arg_g: [*c]f64, arg_b: [*c]f64, arg_a: [*c]f64) callconv(.c) void {
    var color = arg_color;
    _ = &color;
    var r = arg_r;
    _ = &r;
    var g = arg_g;
    _ = &g;
    var b = arg_b;
    _ = &b;
    var a = arg_a;
    _ = &a;
    r.* = @as(f64, @floatFromInt((color >> @intCast(@as(u32, 24))) & @as(u32, 255))) / @as(f64, 255.0);
    g.* = @as(f64, @floatFromInt((color >> @intCast(@as(u32, 16))) & @as(u32, 255))) / @as(f64, 255.0);
    b.* = @as(f64, @floatFromInt((color >> @intCast(@as(u32, 8))) & @as(u32, 255))) / @as(f64, 255.0);
    a.* = @as(f64, @floatFromInt(color & @as(u32, 255))) / @as(f64, 255.0);
}

pub fn nag_run_action(arg_button: [*c]struct_nag_button) callconv(.c) void {
    var button = arg_button;
    _ = &button;
    if (!(button != null)) return;
    if (button.*.dismiss) {
        nag.running = false;
    }
    if (!(button.*.action != null) or (@as(c_int, button.*.action[@as(c_int, 0)]) == @as(c_int, '\x00'))) return;
    var pid: pid_t = fork();
    _ = &pid;
    if (pid < @as(c_int, 0)) return;
    if (pid == @as(c_int, 0)) {
        var pid2: pid_t = fork();
        _ = &pid2;
        if (pid2 < @as(c_int, 0)) {
            _exit(EXIT_FAILURE);
        }
        if (pid2 == @as(c_int, 0)) {
            if (!button.*.terminal) {
                _ = execlp("sh", "sh", @constCast("-c"), button.*.action, @as([*c]u8, null));
                _exit(EXIT_FAILURE);
            }
            var script: [20:0]u8 = "/tmp/acwm-nag-XXXXXX".*;
            _ = &script;
            var fd: c_int = mkstemp(@ptrCast(@alignCast(&script)));
            _ = &fd;
            if (fd < @as(c_int, 0)) {
                _ = execlp("sh", "sh", @constCast("-c"), button.*.action, @as([*c]u8, null));
                _exit(EXIT_FAILURE);
            }
            var f: ?*FILE = fdopen(fd, "w");
            _ = &f;
            if (f == null) {
                _ = close(fd);
                _ = execlp("sh", "sh", @constCast("-c"), button.*.action, @as([*c]u8, null));
                _exit(EXIT_FAILURE);
            }
            _ = fprintf(f, "#!/bin/sh\nrm -f %s\n%s\n", @as([*c]u8, @ptrCast(@alignCast(&script))), button.*.action);
            _ = fchmod(fd, @bitCast(@as(c_int, (__S_IREAD | __S_IWRITE) | __S_IEXEC)));
            _ = fclose(f);
            var cmd: [4096]u8 = undefined;
            _ = &cmd;
            _ = snprintf(@ptrCast(@alignCast(&cmd)), @sizeOf(@TypeOf(cmd)), "term=\"$TERMINAL\"; if [ -z \"$term\" ]; then for t in foot alacritty kitty wezterm st xterm; do command -v \"$t\" >/dev/null 2>&1 && term=\"$t\" && break; done; fi; if [ -n \"$term\" ]; then exec \"$term\" -e %s; else exec sh %s; fi", @as([*c]u8, @ptrCast(@alignCast(&script))), @as([*c]u8, @ptrCast(@alignCast(&script))));
            _ = execlp("sh", "sh", @constCast("-c"), @as([*c]u8, @ptrCast(@alignCast(&cmd))), @as([*c]u8, null));
            _exit(EXIT_FAILURE);
        }
        _exit(EXIT_SUCCESS);
    }
    var status: c_int = undefined;
    _ = &status;
    _ = waitpid(pid, &status, 0);
}

pub fn handle_buffer_release(arg_data: ?*anyopaque, arg_wl_buffer_1: ?*struct_wl_buffer) callconv(.c) void {
    var data = arg_data;
    _ = &data;
    var wl_buffer_1 = arg_wl_buffer_1;
    _ = &wl_buffer_1;
    var buffer: [*c]struct_nag_buffer = @ptrCast(@alignCast(data));
    _ = &buffer;
    wl_buffer_destroy(buffer.*.wl_buffer);
    _ = munmap(buffer.*.data, buffer.*.size);
    free(@ptrCast(@alignCast(buffer)));
}

pub fn nag_output_name(arg_data: ?*anyopaque, arg_wl_output_1: ?*struct_wl_output, arg_name: [*c]const u8) callconv(.c) void {
    var data = arg_data;
    _ = &data;
    var wl_output_1 = arg_wl_output_1;
    _ = &wl_output_1;
    var name = arg_name;
    _ = &name;
    var output: [*c]struct_nag_output = @ptrCast(@alignCast(data));
    _ = &output;
    free(@ptrCast(@alignCast(output.*.name)));
    output.*.name = strdup(name);
}

pub fn nag_output_geometry(arg_data: ?*anyopaque, arg_wl_output_1: ?*struct_wl_output, arg_x: i32, arg_y: i32, arg_physical_width: i32, arg_physical_height: i32, arg_subpixel: i32, arg_make: [*c]const u8, arg_model: [*c]const u8, arg_transform: i32) callconv(.c) void {
    var data = arg_data;
    _ = &data;
    var wl_output_1 = arg_wl_output_1;
    _ = &wl_output_1;
    var x = arg_x;
    _ = &x;
    var y = arg_y;
    _ = &y;
    var physical_width = arg_physical_width;
    _ = &physical_width;
    var physical_height = arg_physical_height;
    _ = &physical_height;
    var subpixel = arg_subpixel;
    _ = &subpixel;
    var make = arg_make;
    _ = &make;
    var model = arg_model;
    _ = &model;
    var transform = arg_transform;
    _ = &transform;
}

pub fn nag_output_mode(arg_data: ?*anyopaque, arg_wl_output_1: ?*struct_wl_output, arg_flags: u32, arg_width: i32, arg_height: i32, arg_refresh: i32) callconv(.c) void {
    var data = arg_data;
    _ = &data;
    var wl_output_1 = arg_wl_output_1;
    _ = &wl_output_1;
    var flags = arg_flags;
    _ = &flags;
    var width = arg_width;
    _ = &width;
    var height = arg_height;
    _ = &height;
    var refresh = arg_refresh;
    _ = &refresh;
}

pub fn nag_output_done(arg_data: ?*anyopaque, arg_wl_output_1: ?*struct_wl_output) callconv(.c) void {
    var data = arg_data;
    _ = &data;
    var wl_output_1 = arg_wl_output_1;
    _ = &wl_output_1;
}

pub fn nag_output_scale(arg_data: ?*anyopaque, arg_wl_output_1: ?*struct_wl_output, arg_factor: i32) callconv(.c) void {
    var data = arg_data;
    _ = &data;
    var wl_output_1 = arg_wl_output_1;
    _ = &wl_output_1;
    var factor = arg_factor;
    _ = &factor;
    var output: [*c]struct_nag_output = @ptrCast(@alignCast(data));
    _ = &output;
    output.*.scale = if (factor > @as(c_int, 0)) factor else @as(c_int, 1);
}

pub fn nag_output_description(arg_data: ?*anyopaque, arg_wl_output_1: ?*struct_wl_output, arg_description: [*c]const u8) callconv(.c) void {
    var data = arg_data;
    _ = &data;
    var wl_output_1 = arg_wl_output_1;
    _ = &wl_output_1;
    var description = arg_description;
    _ = &description;
}

pub fn nag_create_shm_fd() callconv(.c) c_int {
    return memfd_create("acwm-nag", MFD_CLOEXEC);
}

pub fn nag_buffer_create(arg_width: c_int, arg_height: c_int) callconv(.c) [*c]struct_nag_buffer {
    var width = arg_width;
    _ = &width;
    var height = arg_height;
    _ = &height;
    var stride: c_int = width * @as(c_int, 4);
    _ = &stride;
    var size: c_int = stride * height;
    _ = &size;
    var fd: c_int = nag_create_shm_fd();
    _ = &fd;
    if (fd < @as(c_int, 0)) return null;
    if (ftruncate(fd, size) < @as(c_int, 0)) {
        _ = close(fd);
        return null;
    }
    var data: ?*anyopaque = mmap(null, @bitCast(@as(c_long, size)), PROT_READ | PROT_WRITE, MAP_SHARED, fd, 0);
    _ = &data;
    if (data == @as(?*anyopaque, @ptrFromInt(std.math.maxInt(usize)))) {
        _ = close(fd);
        return null;
    }
    var pool: ?*struct_wl_shm_pool = wl_shm_create_pool(nag.shm, fd, size);
    _ = &pool;
    var wl_buffer_1: ?*struct_wl_buffer = wl_shm_pool_create_buffer(pool, 0, width, height, stride, WL_SHM_FORMAT_ARGB8888);
    _ = &wl_buffer_1;
    wl_shm_pool_destroy(pool);
    _ = close(fd);
    if (!(wl_buffer_1 != null)) {
        _ = munmap(data, @bitCast(@as(c_long, size)));
        return null;
    }
    var buffer: [*c]struct_nag_buffer = undefined;
    buffer = @ptrCast(@alignCast(calloc(1, @sizeOf(@TypeOf(buffer.*)))));
    _ = &buffer;
    if (!(buffer != null)) {
        wl_buffer_destroy(wl_buffer_1);
        _ = munmap(data, @bitCast(@as(c_long, size)));
        return null;
    }
    buffer.*.wl_buffer = wl_buffer_1;
    buffer.*.data = data;
    buffer.*.size = @bitCast(@as(c_long, size));
    buffer.*.width = width;
    buffer.*.height = height;
    buffer.*.busy = true;
    buffer.*.release.release = handle_buffer_release;
    _ = wl_buffer_add_listener(wl_buffer_1, &buffer.*.release, @ptrCast(@alignCast(buffer)));
    return buffer;
}

pub fn nag_layout(arg_cr: ?*cairo_t, arg_text: [*c]const u8, arg_width: c_int) callconv(.c) ?*PangoLayout {
    var cr = arg_cr;
    _ = &cr;
    var text = arg_text;
    _ = &text;
    var width = arg_width;
    _ = &width;
    var layout: ?*PangoLayout = pango_cairo_create_layout(cr);
    _ = &layout;
    var desc: ?*PangoFontDescription = pango_font_description_from_string(if (nag.font != null) nag.font else @constCast("monospace 13"));
    _ = &desc;
    pango_layout_set_font_description(layout, desc);
    pango_font_description_free(desc);
    pango_layout_set_text(layout, if (text != null) text else @as([*c]const u8, @ptrCast(@alignCast(@constCast("")))), -@as(c_int, 1));
    pango_layout_set_wrap(layout, PANGO_WRAP_CHAR);
    pango_layout_set_single_paragraph_mode(layout, @intFromBool(false));
    if (width > @as(c_int, 0)) {
        pango_layout_set_width(layout, width * PANGO_SCALE);
    }
    return layout;
}

pub fn nag_color(arg_index_1: c_int) callconv(.c) u32 {
    var index_1 = arg_index_1;
    _ = &index_1;
    if (index_1 < @as(c_int, 0)) return 0;
    if (index_1 < @as(c_int, 16)) return nag_palette[@bitCast(@as(isize, @intCast(index_1)))];
    if (index_1 < @as(c_int, 232)) {
        var c: c_int = index_1 - @as(c_int, 16);
        _ = &c;
        var r: c_int = @divTrunc(c, @as(c_int, 36));
        _ = &r;
        var g: c_int = __helpers.signedRemainder(@divTrunc(c, @as(c_int, 6)), @as(c_int, 6));
        _ = &g;
        var b: c_int = __helpers.signedRemainder(c, @as(c_int, 6));
        _ = &b;
        r = if (r != 0) @as(c_int, 55) + (r * @as(c_int, 40)) else @as(c_int, 0);
        g = if (g != 0) @as(c_int, 55) + (g * @as(c_int, 40)) else @as(c_int, 0);
        b = if (b != 0) @as(c_int, 55) + (b * @as(c_int, 40)) else @as(c_int, 0);
        return @bitCast(@as(c_int, (((r << @intCast(@as(c_int, 24))) | (g << @intCast(@as(c_int, 16)))) | (b << @intCast(@as(c_int, 8)))) | @as(c_int, 255)));
    }
    var v: c_int = @as(c_int, 8) + ((index_1 - @as(c_int, 232)) * @as(c_int, 10));
    _ = &v;
    return @bitCast(@as(c_int, (((v << @intCast(@as(c_int, 24))) | (v << @intCast(@as(c_int, 16)))) | (v << @intCast(@as(c_int, 8)))) | @as(c_int, 255)));
}

pub fn nag_style_reset(arg_style: [*c]struct_nag_style) callconv(.c) void {
    var style = arg_style;
    _ = &style;
    style.*.fg = -@as(c_int, 1);
    style.*.truecolor = false;
    style.*.rgb = 0;
    style.*.bg = -@as(c_int, 1);
    style.*.bg_true = false;
    style.*.bg_rgb = 0;
    style.*.bold = false;
    style.*.dim = false;
    style.*.italic = false;
    style.*.underline = false;
}

pub fn nag_style_code(arg_style: [*c]struct_nag_style, arg_code: c_int) callconv(.c) void {
    var style = arg_style;
    _ = &style;
    var code = arg_code;
    _ = &code;
    if (code == @as(c_int, 0)) {
        nag_style_reset(style);
    } else if (code == @as(c_int, 1)) {
        style.*.bold = true;
    } else if (code == @as(c_int, 2)) {
        style.*.dim = true;
    } else if (code == @as(c_int, 3)) {
        style.*.italic = true;
    } else if (code == @as(c_int, 4)) {
        style.*.underline = true;
    } else if (code == @as(c_int, 22)) {
        style.*.bold = blk: {
            const tmp = false;
            style.*.dim = tmp;
            break :blk tmp;
        };
    } else if (code == @as(c_int, 23)) {
        style.*.italic = false;
    } else if (code == @as(c_int, 24)) {
        style.*.underline = false;
    } else if (code == @as(c_int, 39)) {
        style.*.fg = -@as(c_int, 1);
        style.*.truecolor = false;
    } else if (code == @as(c_int, 49)) {
        style.*.bg = -@as(c_int, 1);
        style.*.bg_true = false;
    } else if ((code >= @as(c_int, 30)) and (code <= @as(c_int, 37))) {
        style.*.fg = code - @as(c_int, 30);
    } else if ((code >= @as(c_int, 90)) and (code <= @as(c_int, 97))) {
        style.*.fg = (code - @as(c_int, 90)) + @as(c_int, 8);
    } else if ((code >= @as(c_int, 40)) and (code <= @as(c_int, 47))) {
        style.*.bg = code - @as(c_int, 40);
    } else if ((code >= @as(c_int, 100)) and (code <= @as(c_int, 107))) {
        style.*.bg = (code - @as(c_int, 100)) + @as(c_int, 8);
    }
}

pub fn nag_style_params(arg_style: [*c]struct_nag_style, arg_params: [*c]const u8) callconv(.c) void {
    var style = arg_style;
    _ = &style;
    var params = arg_params;
    _ = &params;
    var values: [64]c_int = undefined;
    _ = &values;
    var count: c_int = 0;
    _ = &count;
    var p: [*c]const u8 = params;
    _ = &p;
    while ((@as(c_int, p.*) != @as(c_int, '\x00')) and (count < @as(c_int, 64))) {
        values[
            @bitCast(@as(isize, @intCast(blk: {
                const ref = &count;
                const tmp = ref.*;
                ref.* += 1;
                break :blk tmp;
            })))
        ] = atoi(p);
        while ((@as(c_int, p.*) != @as(c_int, '\x00')) and (@as(c_int, p.*) != @as(c_int, ';'))) {
            p += 1;
        }
        if (@as(c_int, p.*) == @as(c_int, ';')) {
            p += 1;
        }
    }
    if (count == @as(c_int, 0)) {
        nag_style_reset(style);
        return;
    }
    {
        var i: c_int = 0;
        _ = &i;
        while (i < count) : (i += 1) {
            var code: c_int = values[@bitCast(@as(isize, @intCast(i)))];
            _ = &code;
            if (((code == @as(c_int, 38)) and ((i + @as(c_int, 2)) < count)) and (values[@bitCast(@as(isize, @intCast(i + @as(c_int, 1))))] == @as(c_int, 5))) {
                style.*.fg = values[@bitCast(@as(isize, @intCast(i + @as(c_int, 2))))];
                style.*.truecolor = false;
                i += 2;
            } else if (((code == @as(c_int, 38)) and ((i + @as(c_int, 4)) < count)) and (values[@bitCast(@as(isize, @intCast(i + @as(c_int, 1))))] == @as(c_int, 2))) {
                style.*.rgb = @bitCast(@as(c_int, (((values[@bitCast(@as(isize, @intCast(i + @as(c_int, 2))))] << @intCast(@as(c_int, 24))) | (values[@bitCast(@as(isize, @intCast(i + @as(c_int, 3))))] << @intCast(@as(c_int, 16)))) | (values[@bitCast(@as(isize, @intCast(i + @as(c_int, 4))))] << @intCast(@as(c_int, 8)))) | @as(c_int, 255)));
                style.*.truecolor = true;
                i += 4;
            } else if (((code == @as(c_int, 48)) and ((i + @as(c_int, 2)) < count)) and (values[@bitCast(@as(isize, @intCast(i + @as(c_int, 1))))] == @as(c_int, 5))) {
                style.*.bg = values[@bitCast(@as(isize, @intCast(i + @as(c_int, 2))))];
                style.*.bg_true = false;
                i += 2;
            } else if (((code == @as(c_int, 48)) and ((i + @as(c_int, 4)) < count)) and (values[@bitCast(@as(isize, @intCast(i + @as(c_int, 1))))] == @as(c_int, 2))) {
                style.*.bg_rgb = @bitCast(@as(c_int, (((values[@bitCast(@as(isize, @intCast(i + @as(c_int, 2))))] << @intCast(@as(c_int, 24))) | (values[@bitCast(@as(isize, @intCast(i + @as(c_int, 3))))] << @intCast(@as(c_int, 16)))) | (values[@bitCast(@as(isize, @intCast(i + @as(c_int, 4))))] << @intCast(@as(c_int, 8)))) | @as(c_int, 255)));
                style.*.bg_true = true;
                i += 4;
            } else {
                nag_style_code(style, code);
            }
        }
    }
}

pub fn nag_attr_emit(arg_list: ?*PangoAttrList, arg_style: [*c]const struct_nag_style, arg_start: c_int, arg_end: c_int) callconv(.c) void {
    var list = arg_list;
    _ = &list;
    var style = arg_style;
    _ = &style;
    var start = arg_start;
    _ = &start;
    var end = arg_end;
    _ = &end;
    if (end <= start) return;
    var attr: [*c]PangoAttribute = undefined;
    _ = &attr;
    if (style.*.truecolor or (style.*.fg >= @as(c_int, 0))) {
        var color: u32 = if (style.*.truecolor) style.*.rgb else nag_color(style.*.fg);
        _ = &color;
        attr = pango_attr_foreground_new(@truncate(((color >> @intCast(@as(u32, 24))) & @as(u32, 255)) *% @as(u32, 257)), @truncate(((color >> @intCast(@as(u32, 16))) & @as(u32, 255)) *% @as(u32, 257)), @truncate(((color >> @intCast(@as(u32, 8))) & @as(u32, 255)) *% @as(u32, 257)));
        attr.*.start_index = @bitCast(@as(c_int, start));
        attr.*.end_index = @bitCast(@as(c_int, end));
        pango_attr_list_insert(list, attr);
    }
    if (style.*.bg_true or (style.*.bg >= @as(c_int, 0))) {
        var color: u32 = if (style.*.bg_true) style.*.bg_rgb else nag_color(style.*.bg);
        _ = &color;
        attr = pango_attr_background_new(@truncate(((color >> @intCast(@as(u32, 24))) & @as(u32, 255)) *% @as(u32, 257)), @truncate(((color >> @intCast(@as(u32, 16))) & @as(u32, 255)) *% @as(u32, 257)), @truncate(((color >> @intCast(@as(u32, 8))) & @as(u32, 255)) *% @as(u32, 257)));
        attr.*.start_index = @bitCast(@as(c_int, start));
        attr.*.end_index = @bitCast(@as(c_int, end));
        pango_attr_list_insert(list, attr);
    }
    if (style.*.bold) {
        attr = pango_attr_weight_new(PANGO_WEIGHT_BOLD);
        attr.*.start_index = @bitCast(@as(c_int, start));
        attr.*.end_index = @bitCast(@as(c_int, end));
        pango_attr_list_insert(list, attr);
    }
    if (style.*.italic) {
        attr = pango_attr_style_new(PANGO_STYLE_ITALIC);
        attr.*.start_index = @bitCast(@as(c_int, start));
        attr.*.end_index = @bitCast(@as(c_int, end));
        pango_attr_list_insert(list, attr);
    }
    if (style.*.underline) {
        attr = pango_attr_underline_new(PANGO_UNDERLINE_SINGLE);
        attr.*.start_index = @bitCast(@as(c_int, start));
        attr.*.end_index = @bitCast(@as(c_int, end));
        pango_attr_list_insert(list, attr);
    }
    if (style.*.dim) {
        attr = pango_attr_foreground_alpha_new(24576);
        attr.*.start_index = @bitCast(@as(c_int, start));
        attr.*.end_index = @bitCast(@as(c_int, end));
        pango_attr_list_insert(list, attr);
    }
}

pub fn nag_ansi_skip(arg_text: [*c]const u8) callconv(.c) usize {
    var text = arg_text;
    _ = &text;
    if ((@as(c_int, @as(u8, text[@as(c_int, 0)])) != @as(c_int, 27)) or (@as(c_int, text[@as(c_int, 1)]) != @as(c_int, '['))) return 0;
    var i: usize = 2;
    _ = &i;
    while ((@as(c_int, text[i]) != @as(c_int, '\x00')) and !((@as(c_int, @as(u8, text[i])) >= @as(c_int, '@')) and (@as(c_int, @as(u8, text[i])) <= @as(c_int, '~')))) {
        i +%= 1;
    }
    if (@as(c_int, text[i]) == @as(c_int, '\x00')) return 0;
    return i +% @as(usize, 1);
}

pub fn nag_tag_match(arg_text: [*c]const u8, arg_length: [*c]c_int, arg_fg: [*c]u32, arg_bg: [*c]u32) callconv(.c) bool {
    var text = arg_text;
    _ = &text;
    var length = arg_length;
    _ = &length;
    var fg = arg_fg;
    _ = &fg;
    var bg = arg_bg;
    _ = &bg;
    const struct_unnamed_58 = extern struct {
        tag: [*c]const u8 = null,
        fg: u32 = 0,
        bg: u32 = 0,
    };
    _ = &struct_unnamed_58;
    const static_local_tags = struct {
        const tags: [4]struct_unnamed_58 = [4]struct_unnamed_58{
            struct_unnamed_58{
                .tag = "[ERROR]",
                .fg = 538645759,
                .bg = 4012452351,
            },
            struct_unnamed_58{
                .tag = "[WARN]",
                .fg = 538645759,
                .bg = 3940117503,
            },
            struct_unnamed_58{
                .tag = "[INFO]",
                .fg = 538645759,
                .bg = 1923076095,
            },
            struct_unnamed_58{
                .tag = "[DEBUG]",
                .fg = 538645759,
                .bg = 2330080511,
            },
        };
    };
    _ = &static_local_tags;
    {
        var i: usize = 0;
        _ = &i;
        while (i < (@sizeOf(@TypeOf(static_local_tags.tags)) / @sizeOf(@TypeOf(static_local_tags.tags[@as(c_int, 0)])))) : (i +%= 1) {
            var n: usize = strlen(static_local_tags.tags[i].tag);
            _ = &n;
            if (strncmp(text, static_local_tags.tags[i].tag, n) == @as(c_int, 0)) {
                length.* = @bitCast(@as(c_uint, @truncate(n)));
                fg.* = static_local_tags.tags[i].fg;
                bg.* = static_local_tags.tags[i].bg;
                return true;
            }
        }
    }
    return false;
}

pub fn nag_ansi_attrs(arg_text: [*c]const u8, arg_clean_out: [*c][*c]u8) callconv(.c) ?*PangoAttrList {
    var text = arg_text;
    _ = &text;
    var clean_out = arg_clean_out;
    _ = &clean_out;
    if (!(text != null)) {
        text = "";
    }
    var len: usize = strlen(text);
    _ = &len;
    var clean: [*c]u8 = @ptrCast(@alignCast(malloc(len +% @as(usize, 1))));
    _ = &clean;
    if (!(clean != null)) {
        clean_out.* = null;
        return null;
    }
    var list: ?*PangoAttrList = pango_attr_list_new();
    _ = &list;
    var style: struct_nag_style = undefined;
    _ = &style;
    nag_style_reset(&style);
    var offset: usize = 0;
    _ = &offset;
    var run_start: usize = 0;
    _ = &run_start;
    var p: [*c]const u8 = text;
    _ = &p;
    var line_start: bool = true;
    _ = &line_start;
    while (@as(c_int, p.*) != @as(c_int, '\x00')) {
        var skip: usize = nag_ansi_skip(p);
        _ = &skip;
        if (skip > @as(usize, 0)) {
            if (@as(c_int, p[skip -% @as(usize, 1)]) == @as(c_int, 'm')) {
                nag_attr_emit(list, &style, @bitCast(@as(c_uint, @truncate(run_start))), @bitCast(@as(c_uint, @truncate(offset))));
                var params: [64]u8 = undefined;
                _ = &params;
                var n: usize = skip -% @as(usize, 3);
                _ = &n;
                if (n >= @sizeOf(@TypeOf(params))) {
                    n = @sizeOf(@TypeOf(params)) -% @as(c_ulong, 1);
                }
                _ = memcpy(@ptrCast(@alignCast(@as([*c]u8, @ptrCast(@alignCast(&params))))), @ptrCast(@alignCast(p + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 2))))))), n);
                params[n] = '\x00';
                nag_style_params(&style, @ptrCast(@alignCast(&params)));
                run_start = offset;
            }
            p += skip;
            continue;
        }
        if (line_start) {
            var tag_len: c_int = 0;
            _ = &tag_len;
            var tag_fg: u32 = 0;
            _ = &tag_fg;
            var tag_bg: u32 = 0;
            _ = &tag_bg;
            if (nag_tag_match(p, &tag_len, &tag_fg, &tag_bg)) {
                var start: c_int = @bitCast(@as(c_uint, @truncate(offset)));
                _ = &start;
                {
                    var i: c_int = 0;
                    _ = &i;
                    while (i < tag_len) : (i += 1) {
                        clean[
                            blk: {
                                const ref = &offset;
                                const tmp = ref.*;
                                ref.* +%= 1;
                                break :blk tmp;
                            }
                        ] = p[@bitCast(@as(isize, @intCast(i)))];
                    }
                }
                p += @as(usize, @bitCast(@as(isize, @intCast(tag_len))));
                if (@as(c_int, p.*) == @as(c_int, ':')) {
                    clean[
                        blk: {
                            const ref = &offset;
                            const tmp = ref.*;
                            ref.* +%= 1;
                            break :blk tmp;
                        }
                    ] = (blk: {
                        const ref = &p;
                        const tmp = ref.*;
                        ref.* += 1;
                        break :blk tmp;
                    }).*;
                }
                var tag_style: struct_nag_style = undefined;
                _ = &tag_style;
                nag_style_reset(&tag_style);
                tag_style.truecolor = true;
                tag_style.rgb = tag_fg;
                tag_style.bg_true = true;
                tag_style.bg_rgb = tag_bg;
                tag_style.bold = true;
                nag_attr_emit(list, &tag_style, start, @bitCast(@as(c_uint, @truncate(offset))));
                run_start = offset;
                line_start = false;
                continue;
            }
            line_start = false;
        }
        if (@as(c_int, p.*) == @as(c_int, '\n')) {
            nag_attr_emit(list, &style, @bitCast(@as(c_uint, @truncate(run_start))), @bitCast(@as(c_uint, @truncate(offset))));
            clean[
                blk: {
                    const ref = &offset;
                    const tmp = ref.*;
                    ref.* +%= 1;
                    break :blk tmp;
                }
            ] = '\n';
            nag_style_reset(&style);
            run_start = offset;
            line_start = true;
            p += 1;
            continue;
        }
        clean[
            blk: {
                const ref = &offset;
                const tmp = ref.*;
                ref.* +%= 1;
                break :blk tmp;
            }
        ] = (blk: {
            const ref = &p;
            const tmp = ref.*;
            ref.* += 1;
            break :blk tmp;
        }).*;
    }
    nag_attr_emit(list, &style, @bitCast(@as(c_uint, @truncate(run_start))), @bitCast(@as(c_uint, @truncate(offset))));
    clean[offset] = '\x00';
    clean_out.* = clean;
    return list;
}

pub fn nag_layout_markup(arg_cr: ?*cairo_t, arg_text: [*c]const u8, arg_width: c_int) callconv(.c) ?*PangoLayout {
    var cr = arg_cr;
    _ = &cr;
    var text = arg_text;
    _ = &text;
    var width = arg_width;
    _ = &width;
    var clean: [*c]u8 = null;
    _ = &clean;
    var attrs: ?*PangoAttrList = nag_ansi_attrs(if (text != null) text else @as([*c]const u8, @ptrCast(@alignCast(@constCast("")))), &clean);
    _ = &attrs;
    var layout: ?*PangoLayout = pango_cairo_create_layout(cr);
    _ = &layout;
    var desc: ?*PangoFontDescription = pango_font_description_from_string(if (nag.font != null) nag.font else @constCast("monospace 13"));
    _ = &desc;
    pango_layout_set_font_description(layout, desc);
    pango_font_description_free(desc);
    pango_layout_set_text(layout, if (clean != null) clean else @constCast(""), -@as(c_int, 1));
    if (attrs != null) {
        pango_layout_set_attributes(layout, attrs);
    }
    pango_layout_set_wrap(layout, PANGO_WRAP_CHAR);
    pango_layout_set_single_paragraph_mode(layout, @intFromBool(false));
    if (width > @as(c_int, 0)) {
        pango_layout_set_width(layout, width * PANGO_SCALE);
    }
    if (attrs != null) {
        pango_attr_list_unref(attrs);
    }
    free(@ptrCast(@alignCast(clean)));
    return layout;
}

pub fn nag_text_height(arg_text: [*c]const u8) callconv(.c) c_int {
    var text = arg_text;
    _ = &text;
    var surface: ?*cairo_surface_t = cairo_image_surface_create(CAIRO_FORMAT_ARGB32, 1, 1);
    _ = &surface;
    var cr: ?*cairo_t = cairo_create(surface);
    _ = &cr;
    var layout: ?*PangoLayout = nag_layout_markup(cr, text, 0);
    _ = &layout;
    var w: c_int = 0;
    _ = &w;
    var h: c_int = 0;
    _ = &h;
    pango_layout_get_pixel_size(layout, &w, &h);
    g_object_unref(@ptrCast(@alignCast(layout)));
    cairo_destroy(cr);
    cairo_surface_destroy(surface);
    return h;
}

pub fn nag_compute_layout(arg_cairo_width: c_int) callconv(.c) void {
    var cairo_width = arg_cairo_width;
    _ = &cairo_width;
    const padding: c_int = 8;
    _ = &padding;
    var border: c_int = 3;
    _ = &border;
    var button_border: c_int = 3;
    _ = &button_border;
    var button_padding: c_int = 3;
    _ = &button_padding;
    var max_height: c_int = nag_text_height(nag.message) + (padding * @as(c_int, 2));
    _ = &max_height;
    {
        var i: usize = 0;
        _ = &i;
        while (i < nag.buttons_len) : (i +%= 1) {
            var button: [*c]struct_nag_button = nag.buttons[i];
            _ = &button;
            var surface: ?*cairo_surface_t = cairo_image_surface_create(CAIRO_FORMAT_ARGB32, 1, 1);
            _ = &surface;
            var cr: ?*cairo_t = cairo_create(surface);
            _ = &cr;
            var layout: ?*PangoLayout = nag_layout(cr, button.*.text, 0);
            _ = &layout;
            var text_w: c_int = 0;
            _ = &text_w;
            var text_h: c_int = 0;
            _ = &text_h;
            pango_layout_get_pixel_size(layout, &text_w, &text_h);
            g_object_unref(@ptrCast(@alignCast(layout)));
            cairo_destroy(cr);
            cairo_surface_destroy(surface);
            var ideal: c_int = ((text_h + (button_padding * @as(c_int, 2))) + (button_border * @as(c_int, 2))) + (border * @as(c_int, 2));
            _ = &ideal;
            if (ideal > max_height) {
                max_height = ideal;
            }
        }
    }
    nag.height = @bitCast(@as(c_int, max_height));
    if (nag.height < @as(u32, 1)) {
        nag.height = 1;
    }
}

pub fn nag_render() callconv(.c) void {
    if ((!(nag.surface != null) or (nag.width == @as(u32, 0))) or (nag.height == @as(u32, 0))) return;
    var scale: c_int = if (nag.scale > @as(c_int, 0)) nag.scale else @as(c_int, 1);
    _ = &scale;
    var buffer: [*c]struct_nag_buffer = nag_buffer_create(@bitCast(@as(c_uint, @truncate(nag.width *% @as(u32, @bitCast(@as(c_int, scale)))))), @bitCast(@as(c_uint, @truncate(nag.height *% @as(u32, @bitCast(@as(c_int, scale)))))));
    _ = &buffer;
    if (!(buffer != null)) return;
    var surface: ?*cairo_surface_t = cairo_image_surface_create_for_data(@ptrCast(@alignCast(buffer.*.data)), CAIRO_FORMAT_ARGB32, @bitCast(@as(c_uint, @truncate(nag.width *% @as(u32, @bitCast(@as(c_int, scale)))))), @bitCast(@as(c_uint, @truncate(nag.height *% @as(u32, @bitCast(@as(c_int, scale)))))), @bitCast(@as(c_uint, @truncate((nag.width *% @as(u32, @bitCast(@as(c_int, scale)))) *% @as(u32, 4)))));
    _ = &surface;
    var cr: ?*cairo_t = cairo_create(surface);
    _ = &cr;
    cairo_scale(cr, @floatFromInt(scale), @floatFromInt(scale));
    cairo_set_antialias(cr, CAIRO_ANTIALIAS_BEST);
    var r: f64 = undefined;
    _ = &r;
    var g: f64 = undefined;
    _ = &g;
    var b: f64 = undefined;
    _ = &b;
    var a: f64 = undefined;
    _ = &a;
    const padding: c_int = 8;
    _ = &padding;
    const border_thickness: c_int = 3;
    _ = &border_thickness;
    const button_border: c_int = 3;
    _ = &button_border;
    const button_padding: c_int = 3;
    _ = &button_padding;
    const button_gap: c_int = 20;
    _ = &button_gap;
    cairo_set_operator(cr, CAIRO_OPERATOR_SOURCE);
    rgba_to_cairo(nag.type.*.background, &r, &g, &b, &a);
    cairo_set_source_rgba(cr, r, g, b, a);
    cairo_paint(cr);
    var buttons_total: c_int = 0;
    _ = &buttons_total;
    {
        var i: usize = 0;
        _ = &i;
        while (i < nag.buttons_len) : (i +%= 1) {
            var tl: ?*PangoLayout = nag_layout(cr, nag.buttons[i].*.text, 0);
            _ = &tl;
            var tw: c_int = 0;
            _ = &tw;
            var th: c_int = 0;
            _ = &th;
            pango_layout_get_pixel_size(tl, &tw, &th);
            g_object_unref(@ptrCast(@alignCast(tl)));
            buttons_total += (tw + (button_padding * @as(c_int, 2))) + (button_border * @as(c_int, 2));
        }
    }
    if (nag.buttons_len > @as(usize, 1)) {
        buttons_total += @as(c_int, @bitCast(@as(c_uint, @truncate(nag.buttons_len -% @as(usize, 1))))) * button_gap;
    }
    var text_avail: c_int = (((@as(c_int, @bitCast(@as(c_uint, @truncate(nag.width)))) - (border_thickness * @as(c_int, 2))) - (padding * @as(c_int, 2))) - buttons_total) - @as(c_int, 24);
    _ = &text_avail;
    if (text_avail < @as(c_int, 32)) {
        text_avail = 32;
    }
    var char_w: c_int = 1;
    _ = &char_w;
    var measure: ?*PangoLayout = nag_layout(cr, "0000000000", 0);
    _ = &measure;
    var mw: c_int = 0;
    _ = &mw;
    var mh: c_int = 0;
    _ = &mh;
    pango_layout_get_pixel_size(measure, &mw, &mh);
    g_object_unref(@ptrCast(@alignCast(measure)));
    if (mw > @as(c_int, 0)) {
        char_w = @divTrunc(mw, @as(c_int, 10));
    }
    if (char_w < @as(c_int, 1)) {
        char_w = 1;
    }
    var display: [*c]u8 = nag_truncate_lines(nag.message, @divTrunc(text_avail, char_w));
    _ = &display;
    var text_w: c_int = 0;
    _ = &text_w;
    var text_h: c_int = 0;
    _ = &text_h;
    var layout: ?*PangoLayout = nag_layout_markup(cr, display, 0);
    _ = &layout;
    pango_layout_get_pixel_size(layout, &text_w, &text_h);
    rgba_to_cairo(nag.type.*.text, &r, &g, &b, &a);
    cairo_set_source_rgba(cr, r, g, b, a);
    cairo_move_to(cr, @floatFromInt(padding), @floatFromInt((nag.height -% @as(u32, @bitCast(@as(c_int, text_h)))) / @as(u32, 2)));
    pango_cairo_show_layout(cr, layout);
    g_object_unref(@ptrCast(@alignCast(layout)));
    free(@ptrCast(@alignCast(display)));
    var x: c_int = @bitCast(@as(c_uint, @truncate((nag.width -% @as(u32, @bitCast(@as(c_int, border_thickness)))) -% @as(u32, 8))));
    _ = &x;
    {
        var i: usize = 0;
        _ = &i;
        while (i < nag.buttons_len) : (i +%= 1) {
            var button: [*c]struct_nag_button = nag.buttons[i];
            _ = &button;
            layout = nag_layout(cr, button.*.text, 0);
            pango_layout_get_pixel_size(layout, &text_w, &text_h);
            g_object_unref(@ptrCast(@alignCast(layout)));
            button.*.x = (((x - button_border) - text_w) - (button_padding * @as(c_int, 2))) + @as(c_int, 1);
            button.*.width = text_w + (button_padding * @as(c_int, 2));
            button.*.height = text_h + (button_padding * @as(c_int, 2));
            button.*.y = @divTrunc(@as(c_int, @bitCast(@as(c_uint, @truncate(nag.height)))) - button.*.height, @as(c_int, 2));
            button.*.outer_x = button.*.x - button_border;
            button.*.outer_y = button.*.y - button_border;
            button.*.outer_width = button.*.width + (button_border * @as(c_int, 2));
            button.*.outer_height = button.*.height + (button_border * @as(c_int, 2));
            rgba_to_cairo(nag.type.*.border, &r, &g, &b, &a);
            cairo_set_source_rgba(cr, r, g, b, a);
            cairo_rectangle(cr, @floatFromInt(button.*.outer_x), @floatFromInt(button.*.outer_y), @floatFromInt(button.*.outer_width), @floatFromInt(button.*.outer_height));
            cairo_fill(cr);
            rgba_to_cairo(nag.type.*.button_background, &r, &g, &b, &a);
            cairo_set_source_rgba(cr, r, g, b, a);
            cairo_rectangle(cr, @floatFromInt(button.*.x), @floatFromInt(button.*.y), @floatFromInt(button.*.width), @floatFromInt(button.*.height));
            cairo_fill(cr);
            rgba_to_cairo(nag.type.*.button_text, &r, &g, &b, &a);
            cairo_set_source_rgba(cr, r, g, b, a);
            layout = nag_layout(cr, button.*.text, 0);
            cairo_move_to(cr, @floatFromInt(button.*.x + button_padding), @floatFromInt(button.*.y + button_padding));
            pango_cairo_show_layout(cr, layout);
            g_object_unref(@ptrCast(@alignCast(layout)));
            x = button.*.outer_x - button_gap;
        }
    }
    rgba_to_cairo(nag.type.*.border_bottom, &r, &g, &b, &a);
    cairo_set_source_rgba(cr, r, g, b, a);
    cairo_rectangle(cr, @floatFromInt(@as(c_int, 0)), @floatFromInt(nag.height -% @as(u32, @bitCast(@as(c_int, border_thickness)))), @floatFromInt(nag.width), @floatFromInt(border_thickness));
    cairo_fill(cr);
    rgba_to_cairo(nag.type.*.border, &r, &g, &b, &a);
    cairo_set_source_rgba(cr, r, g, b, a);
    cairo_set_line_width(cr, @floatFromInt(border_thickness));
    cairo_rectangle(cr, @as(f64, @floatFromInt(border_thickness)) / @as(f64, 2.0), @as(f64, @floatFromInt(border_thickness)) / @as(f64, 2.0), @floatFromInt(nag.width -% @as(u32, @bitCast(@as(c_int, border_thickness)))), @floatFromInt(nag.height -% @as(u32, @bitCast(@as(c_int, border_thickness)))));
    cairo_stroke(cr);
    cairo_destroy(cr);
    cairo_surface_flush(surface);
    wl_surface_set_buffer_scale(nag.surface, scale);
    wl_surface_attach(nag.surface, buffer.*.wl_buffer, 0, 0);
    wl_surface_damage_buffer(nag.surface, 0, 0, @bitCast(@as(c_uint, @truncate(nag.width *% @as(u32, @bitCast(@as(c_int, scale)))))), @bitCast(@as(c_uint, @truncate(nag.height *% @as(u32, @bitCast(@as(c_int, scale)))))));
    wl_surface_commit(nag.surface);
    cairo_surface_destroy(surface);
}

pub fn nag_layer_configure(arg_data: ?*anyopaque, arg_layer_surface: ?*struct_zwlr_layer_surface_v1, arg_serial: u32, arg_width: u32, arg_height: u32) callconv(.c) void {
    var data = arg_data;
    _ = &data;
    var layer_surface = arg_layer_surface;
    _ = &layer_surface;
    var serial = arg_serial;
    _ = &serial;
    var width = arg_width;
    _ = &width;
    var height = arg_height;
    _ = &height;
    zwlr_layer_surface_v1_ack_configure(layer_surface, serial);
    if ((nag.configured and (width == nag.width)) and (height == nag.height)) return;
    if (width > @as(u32, 0)) {
        nag.width = width;
    }
    if (height > @as(u32, 0)) {
        nag.height = height;
    }
    nag.configured = true;
    nag_render();
}

pub fn nag_layer_closed(arg_data: ?*anyopaque, arg_layer_surface: ?*struct_zwlr_layer_surface_v1) callconv(.c) void {
    var data = arg_data;
    _ = &data;
    var layer_surface = arg_layer_surface;
    _ = &layer_surface;
    nag.running = false;
}

pub fn nag_pointer_button(arg_data: ?*anyopaque, arg_pointer: ?*struct_wl_pointer, arg_serial: u32, arg_time_1: u32, arg_button: u32, arg_state: u32) callconv(.c) void {
    var data = arg_data;
    _ = &data;
    var pointer = arg_pointer;
    _ = &pointer;
    var serial = arg_serial;
    _ = &serial;
    var time_1 = arg_time_1;
    _ = &time_1;
    var button = arg_button;
    _ = &button;
    var state = arg_state;
    _ = &state;
    if ((button != @as(u32, BTN_LEFT)) or (state != @as(u32, WL_POINTER_BUTTON_STATE_PRESSED))) return;
    {
        var i: usize = 0;
        _ = &i;
        while (i < nag.buttons_len) : (i +%= 1) {
            var b: [*c]struct_nag_button = nag.buttons[i];
            _ = &b;
            if ((((nag_pointer_x < @as(f64, @floatFromInt(b.*.outer_x))) or (nag_pointer_x >= @as(f64, @floatFromInt(b.*.outer_x + b.*.outer_width)))) or (nag_pointer_y < @as(f64, @floatFromInt(b.*.outer_y)))) or (nag_pointer_y >= @as(f64, @floatFromInt(b.*.outer_y + b.*.outer_height)))) continue;
            nag_run_action(b);
            return;
        }
    }
}

pub fn nag_pointer_enter(arg_data: ?*anyopaque, arg_pointer: ?*struct_wl_pointer, arg_serial: u32, arg_surface: ?*struct_wl_surface, arg_sx: wl_fixed_t, arg_sy: wl_fixed_t) callconv(.c) void {
    var data = arg_data;
    _ = &data;
    var pointer = arg_pointer;
    _ = &pointer;
    var serial = arg_serial;
    _ = &serial;
    var surface = arg_surface;
    _ = &surface;
    var sx = arg_sx;
    _ = &sx;
    var sy = arg_sy;
    _ = &sy;
    nag_pointer_x = wl_fixed_to_double(sx);
    nag_pointer_y = wl_fixed_to_double(sy);
}

pub fn nag_pointer_leave(arg_data: ?*anyopaque, arg_pointer: ?*struct_wl_pointer, arg_serial: u32, arg_surface: ?*struct_wl_surface) callconv(.c) void {
    var data = arg_data;
    _ = &data;
    var pointer = arg_pointer;
    _ = &pointer;
    var serial = arg_serial;
    _ = &serial;
    var surface = arg_surface;
    _ = &surface;
}

pub fn nag_pointer_motion(arg_data: ?*anyopaque, arg_pointer: ?*struct_wl_pointer, arg_time_1: u32, arg_sx: wl_fixed_t, arg_sy: wl_fixed_t) callconv(.c) void {
    var data = arg_data;
    _ = &data;
    var pointer = arg_pointer;
    _ = &pointer;
    var time_1 = arg_time_1;
    _ = &time_1;
    var sx = arg_sx;
    _ = &sx;
    var sy = arg_sy;
    _ = &sy;
    nag_pointer_x = wl_fixed_to_double(sx);
    nag_pointer_y = wl_fixed_to_double(sy);
}

pub fn nag_pointer_axis(arg_data: ?*anyopaque, arg_pointer: ?*struct_wl_pointer, arg_time_1: u32, arg_axis: u32, arg_value: wl_fixed_t) callconv(.c) void {
    var data = arg_data;
    _ = &data;
    var pointer = arg_pointer;
    _ = &pointer;
    var time_1 = arg_time_1;
    _ = &time_1;
    var axis = arg_axis;
    _ = &axis;
    var value = arg_value;
    _ = &value;
}

pub fn nag_pointer_frame(arg_data: ?*anyopaque, arg_pointer: ?*struct_wl_pointer) callconv(.c) void {
    var data = arg_data;
    _ = &data;
    var pointer = arg_pointer;
    _ = &pointer;
}

pub fn nag_pointer_axis_source(arg_data: ?*anyopaque, arg_pointer: ?*struct_wl_pointer, arg_source: u32) callconv(.c) void {
    var data = arg_data;
    _ = &data;
    var pointer = arg_pointer;
    _ = &pointer;
    var source = arg_source;
    _ = &source;
}

pub fn nag_pointer_axis_stop(arg_data: ?*anyopaque, arg_pointer: ?*struct_wl_pointer, arg_time_1: u32, arg_axis: u32) callconv(.c) void {
    var data = arg_data;
    _ = &data;
    var pointer = arg_pointer;
    _ = &pointer;
    var time_1 = arg_time_1;
    _ = &time_1;
    var axis = arg_axis;
    _ = &axis;
}

pub fn nag_pointer_axis_discrete(arg_data: ?*anyopaque, arg_pointer: ?*struct_wl_pointer, arg_axis: u32, arg_discrete: i32) callconv(.c) void {
    var data = arg_data;
    _ = &data;
    var pointer = arg_pointer;
    _ = &pointer;
    var axis = arg_axis;
    _ = &axis;
    var discrete = arg_discrete;
    _ = &discrete;
}

pub fn nag_keyboard_keymap(arg_data: ?*anyopaque, arg_keyboard: ?*struct_wl_keyboard, arg_format: u32, arg_fd: i32, arg_size: u32) callconv(.c) void {
    var data = arg_data;
    _ = &data;
    var keyboard = arg_keyboard;
    _ = &keyboard;
    var format = arg_format;
    _ = &format;
    var fd = arg_fd;
    _ = &fd;
    var size = arg_size;
    _ = &size;
    _ = close(fd);
}

pub fn nag_keyboard_enter(arg_data: ?*anyopaque, arg_keyboard: ?*struct_wl_keyboard, arg_serial: u32, arg_surface: ?*struct_wl_surface, arg_keys: [*c]struct_wl_array) callconv(.c) void {
    var data = arg_data;
    _ = &data;
    var keyboard = arg_keyboard;
    _ = &keyboard;
    var serial = arg_serial;
    _ = &serial;
    var surface = arg_surface;
    _ = &surface;
    var keys = arg_keys;
    _ = &keys;
}

pub fn nag_keyboard_leave(arg_data: ?*anyopaque, arg_keyboard: ?*struct_wl_keyboard, arg_serial: u32, arg_surface: ?*struct_wl_surface) callconv(.c) void {
    var data = arg_data;
    _ = &data;
    var keyboard = arg_keyboard;
    _ = &keyboard;
    var serial = arg_serial;
    _ = &serial;
    var surface = arg_surface;
    _ = &surface;
}

pub fn nag_keyboard_key(arg_data: ?*anyopaque, arg_keyboard: ?*struct_wl_keyboard, arg_serial: u32, arg_time_1: u32, arg_key: u32, arg_state: u32) callconv(.c) void {
    var data = arg_data;
    _ = &data;
    var keyboard = arg_keyboard;
    _ = &keyboard;
    var serial = arg_serial;
    _ = &serial;
    var time_1 = arg_time_1;
    _ = &time_1;
    var key = arg_key;
    _ = &key;
    var state = arg_state;
    _ = &state;
    if (state != @as(u32, WL_KEYBOARD_KEY_STATE_PRESSED)) return;
    if (key == @as(u32, 1)) {
        nag.running = false;
    }
}

pub fn nag_keyboard_modifiers(arg_data: ?*anyopaque, arg_keyboard: ?*struct_wl_keyboard, arg_serial: u32, arg_mods_depressed: u32, arg_mods_latched: u32, arg_mods_locked: u32, arg_group: u32) callconv(.c) void {
    var data = arg_data;
    _ = &data;
    var keyboard = arg_keyboard;
    _ = &keyboard;
    var serial = arg_serial;
    _ = &serial;
    var mods_depressed = arg_mods_depressed;
    _ = &mods_depressed;
    var mods_latched = arg_mods_latched;
    _ = &mods_latched;
    var mods_locked = arg_mods_locked;
    _ = &mods_locked;
    var group = arg_group;
    _ = &group;
}

pub fn nag_keyboard_repeat_info(arg_data: ?*anyopaque, arg_keyboard: ?*struct_wl_keyboard, arg_rate: i32, arg_delay: i32) callconv(.c) void {
    var data = arg_data;
    _ = &data;
    var keyboard = arg_keyboard;
    _ = &keyboard;
    var rate = arg_rate;
    _ = &rate;
    var delay = arg_delay;
    _ = &delay;
}

pub fn nag_seat_capabilities(arg_data: ?*anyopaque, arg_seat: ?*struct_wl_seat, arg_capabilities: u32) callconv(.c) void {
    var data = arg_data;
    _ = &data;
    var seat = arg_seat;
    _ = &seat;
    var capabilities = arg_capabilities;
    _ = &capabilities;
    if (((capabilities & @as(u32, WL_SEAT_CAPABILITY_POINTER)) != 0) and (@as(u32, @bitCast(@as(c_int, @intFromBool(!(nag.pointer != null))))) != 0)) {
        nag.pointer = wl_seat_get_pointer(seat);
        _ = wl_pointer_add_listener(nag.pointer, &pointer_listener, null);
    }
    if (((capabilities & @as(u32, WL_SEAT_CAPABILITY_KEYBOARD)) != 0) and (@as(u32, @bitCast(@as(c_int, @intFromBool(!(nag.keyboard != null))))) != 0)) {
        nag.keyboard = wl_seat_get_keyboard(seat);
        _ = wl_keyboard_add_listener(nag.keyboard, &keyboard_listener, null);
    }
}

pub fn nag_seat_name(arg_data: ?*anyopaque, arg_seat: ?*struct_wl_seat, arg_name: [*c]const u8) callconv(.c) void {
    var data = arg_data;
    _ = &data;
    var seat = arg_seat;
    _ = &seat;
    var name = arg_name;
    _ = &name;
}

pub fn nag_registry_global(arg_data: ?*anyopaque, arg_registry: ?*struct_wl_registry, arg_name: u32, arg_interface: [*c]const u8, arg_version: u32) callconv(.c) void {
    var data = arg_data;
    _ = &data;
    var registry = arg_registry;
    _ = &registry;
    var name = arg_name;
    _ = &name;
    var interface = arg_interface;
    _ = &interface;
    var version = arg_version;
    _ = &version;
    if (strcmp(interface, wl_compositor_interface.name) == @as(c_int, 0)) {
        nag.compositor = @ptrCast(@alignCast(wl_registry_bind(registry, name, &wl_compositor_interface, 4)));
    } else if (strcmp(interface, wl_shm_interface.name) == @as(c_int, 0)) {
        nag.shm = @ptrCast(@alignCast(wl_registry_bind(registry, name, &wl_shm_interface, 1)));
    } else if (strcmp(interface, wl_seat_interface.name) == @as(c_int, 0)) {
        nag.seat = @ptrCast(@alignCast(wl_registry_bind(registry, name, &wl_seat_interface, 5)));
        if (nag.seat != null)
            _ = wl_seat_add_listener(nag.seat, &seat_listener, null);
    } else if (strcmp(interface, zwlr_layer_shell_v1_interface.name) == @as(c_int, 0)) {
        nag.layer_shell = @ptrCast(@alignCast(wl_registry_bind(registry, name, &zwlr_layer_shell_v1_interface, 4)));
    } else if (strcmp(interface, wl_output_interface.name) == @as(c_int, 0)) {
        var output: [*c]struct_nag_output = undefined;
        output = @ptrCast(@alignCast(calloc(1, @sizeOf(@TypeOf(output.*)))));
        _ = &output;
        if (!(output != null)) return;
        output.*.global_name = name;
        output.*.wl_output = @ptrCast(@alignCast(wl_registry_bind(registry, name, &wl_output_interface, 4)));
        // wl_proxy_add_listener aborts on a null proxy (OOM-only).
        if (output.*.wl_output != null)
            _ = wl_output_add_listener(output.*.wl_output, &output_listener, @ptrCast(@alignCast(output)));
        wl_list_insert(nag.outputs.prev, &output.*.link);
    }
}

pub fn nag_registry_global_remove(arg_data: ?*anyopaque, arg_registry: ?*struct_wl_registry, arg_name: u32) callconv(.c) void {
    var data = arg_data;
    _ = &data;
    var registry = arg_registry;
    _ = &registry;
    var name = arg_name;
    _ = &name;
}

pub fn nag_setup_surface() callconv(.c) void {
    nag.surface = wl_compositor_create_surface(nag.compositor);
    nag.layer_surface = zwlr_layer_shell_v1_get_layer_surface(nag.layer_shell, nag.surface, nag.output, nag.layer, "acwm-nag");
    _ = zwlr_layer_surface_v1_add_listener(nag.layer_surface, &layer_surface_listener, null);
    zwlr_layer_surface_v1_set_anchor(nag.layer_surface, nag.anchor);
    zwlr_layer_surface_v1_set_keyboard_interactivity(nag.layer_surface, ZWLR_LAYER_SURFACE_V1_KEYBOARD_INTERACTIVITY_NONE);
    nag_compute_layout(0);
    zwlr_layer_surface_v1_set_size(nag.layer_surface, 0, nag.height);
    zwlr_layer_surface_v1_set_exclusive_zone(nag.layer_surface, @bitCast(@as(c_uint, @truncate(nag.height))));
    wl_surface_commit(nag.surface);
}

pub fn nag_expand_long_options(arg_argv: [*c][*c]u8, arg_argc: [*c]c_int, arg_pool_out: [*c][*c]u8) callconv(.c) [*c][*c]u8 {
    var argv = arg_argv;
    _ = &argv;
    var argc = arg_argc;
    _ = &argc;
    var pool_out = arg_pool_out;
    _ = &pool_out;
    var capacity: c_int = (argc.* * @as(c_int, 2)) + @as(c_int, 1);
    _ = &capacity;
    var out: [*c][*c]u8 = undefined;
    out = @ptrCast(@alignCast(malloc(@as(usize, @bitCast(@as(c_long, capacity))) *% @sizeOf(@TypeOf(out.*)))));
    _ = &out;
    var pool: [*c]u8 = @ptrCast(@alignCast(malloc((@as(usize, @bitCast(@as(c_long, argc.*))) *% @as(usize, 3)) +% @as(usize, 1))));
    _ = &pool;
    if (!(out != null) or !(pool != null)) {
        free(@ptrCast(@alignCast(out)));
        free(@ptrCast(@alignCast(pool)));
        return null;
    }
    pool_out.* = pool;
    var n: c_int = 0;
    _ = &n;
    {
        var i: c_int = 0;
        _ = &i;
        while (i < argc.*) : (i += 1) {
            var arg: [*c]const u8 = argv[@bitCast(@as(isize, @intCast(i)))];
            _ = &arg;
            var value: [*c]const u8 = null;
            _ = &value;
            var short_option: u8 = '\x00';
            _ = &short_option;
            if ((((i > @as(c_int, 0)) and (@as(c_int, arg[@as(c_int, 0)]) == @as(c_int, '-'))) and (@as(c_int, arg[@as(c_int, 1)]) == @as(c_int, '-'))) and (@as(c_int, arg[@as(c_int, 2)]) != @as(c_int, '\x00'))) {
                var body: [*c]const u8 = arg + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 2)))));
                _ = &body;
                var eq: [*c]const u8 = @as([*c]const u8, @ptrCast(@alignCast(strchr(body, '='))));
                _ = &eq;
                var length: usize = if (eq != null) @as(usize, @bitCast(@as(c_long, @divExact(@as(c_long, @bitCast(@intFromPtr(eq) -% @intFromPtr(body))), @sizeOf(u8))))) else strlen(body);
                _ = &length;
                {
                    var j: usize = 0;
                    _ = &j;
                    while (j < (@sizeOf(@TypeOf(nag_long_options)) / @sizeOf(@TypeOf(nag_long_options[@as(c_int, 0)])))) : (j +%= 1) {
                        if ((strlen(nag_long_options[j].name) == length) and (memcmp(@ptrCast(@alignCast(nag_long_options[j].name)), @ptrCast(@alignCast(body)), length) == @as(c_int, 0))) {
                            short_option = nag_long_options[j].short_option;
                            break;
                        }
                    }
                }
                if (eq != null) {
                    value = eq + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))));
                }
            }
            if (@as(c_int, short_option) != @as(c_int, '\x00')) {
                pool[@as(c_int, 0)] = '-';
                pool[@as(c_int, 1)] = short_option;
                pool[@as(c_int, 2)] = '\x00';
                out[
                    @bitCast(@as(isize, @intCast(blk: {
                        const ref = &n;
                        const tmp = ref.*;
                        ref.* += 1;
                        break :blk tmp;
                    })))
                ] = pool;
                pool += @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 3)))));
                if (value != null) {
                    out[
                        @bitCast(@as(isize, @intCast(blk: {
                            const ref = &n;
                            const tmp = ref.*;
                            ref.* += 1;
                            break :blk tmp;
                        })))
                    ] = @ptrCast(@alignCast(@constCast(value)));
                }
                continue;
            }
            out[
                @bitCast(@as(isize, @intCast(blk: {
                    const ref = &n;
                    const tmp = ref.*;
                    ref.* += 1;
                    break :blk tmp;
                })))
            ] = argv[@bitCast(@as(isize, @intCast(i)))];
        }
    }
    out[@bitCast(@as(isize, @intCast(n)))] = null;
    argc.* = n;
    return out;
}

pub fn nag_add_button(arg_text: [*c]const u8, arg_action: [*c]const u8, arg_terminal: bool, arg_dismiss: bool) callconv(.c) void {
    var text = arg_text;
    _ = &text;
    var action = arg_action;
    _ = &action;
    var terminal = arg_terminal;
    _ = &terminal;
    var dismiss = arg_dismiss;
    _ = &dismiss;
    var button: [*c]struct_nag_button = undefined;
    button = @ptrCast(@alignCast(calloc(1, @sizeOf(@TypeOf(button.*)))));
    _ = &button;
    if (!(button != null)) return;
    button.*.text = strdup(text);
    button.*.action = @ptrCast(@alignCast(if (action != null) @as(?*anyopaque, @ptrCast(@alignCast(strdup(action)))) else @as(?*anyopaque, null)));
    button.*.terminal = terminal;
    button.*.dismiss = dismiss;
    var buttons: [*c][*c]struct_nag_button = @ptrCast(@alignCast(realloc(@ptrCast(@alignCast(nag.buttons)), (nag.buttons_len +% @as(usize, 1)) *% @sizeOf(@TypeOf(nag.buttons.*)))));
    _ = &buttons;
    if (!(buttons != null)) {
        free(@ptrCast(@alignCast(button.*.text)));
        free(@ptrCast(@alignCast(button.*.action)));
        free(@ptrCast(@alignCast(button)));
        return;
    }
    nag.buttons = buttons;
    nag.buttons[
        blk: {
            const ref = &nag.buttons_len;
            const tmp = ref.*;
            ref.* +%= 1;
            break :blk tmp;
        }
    ] = button;
}

pub fn nag_read_stdin() callconv(.c) [*c]u8 {
    var buffer: [*c]u8 = null;
    _ = &buffer;
    var length: usize = 0;
    _ = &length;
    var line: [*c]u8 = null;
    _ = &line;
    var line_size: usize = 0;
    _ = &line_size;
    while (getline(&line, &line_size, stdin) != @as(__ssize_t, -@as(c_int, 1))) {
        var n: usize = strlen(line);
        _ = &n;
        var next: [*c]u8 = @ptrCast(@alignCast(realloc(@ptrCast(@alignCast(buffer)), (length +% n) +% @as(usize, 1))));
        _ = &next;
        if (!(next != null)) break;
        buffer = next;
        _ = memcpy(@ptrCast(@alignCast(buffer + length)), @ptrCast(@alignCast(line)), n);
        length +%= n;
        buffer[length] = '\x00';
    }
    free(@ptrCast(@alignCast(line)));
    return buffer;
}

pub fn nag_limit_lines(arg_text: [*c]const u8, arg_max_lines: c_int) callconv(.c) [*c]u8 {
    var text = arg_text;
    _ = &text;
    var max_lines = arg_max_lines;
    _ = &max_lines;
    var lines: c_int = 1;
    _ = &lines;
    {
        var p: [*c]const u8 = text;
        _ = &p;
        while (@as(c_int, p.*) != @as(c_int, '\x00')) : (p += 1) if (@as(c_int, p.*) == @as(c_int, '\n')) {
            lines += 1;
        };
    }
    if (lines <= max_lines) return strdup(text);
    var keep: c_int = max_lines - @as(c_int, 1);
    _ = &keep;
    var out: [*c]u8 = @ptrCast(@alignCast(malloc(strlen(text) +% @as(usize, 64))));
    _ = &out;
    if (!(out != null)) return strdup(text);
    var o: usize = 0;
    _ = &o;
    var p: [*c]const u8 = text;
    _ = &p;
    {
        var i: c_int = 0;
        _ = &i;
        while ((i < keep) and (p != null)) : (i += 1) {
            var nl: [*c]const u8 = @as([*c]const u8, @ptrCast(@alignCast(strchr(p, '\n'))));
            _ = &nl;
            var len: usize = if (nl != null) @as(usize, @bitCast(@as(c_long, @divExact(@as(c_long, @bitCast(@intFromPtr(nl) -% @intFromPtr(p))), @sizeOf(u8))))) else strlen(p);
            _ = &len;
            _ = memcpy(@ptrCast(@alignCast(out + o)), @ptrCast(@alignCast(p)), len);
            o +%= len;
            out[
                blk: {
                    const ref = &o;
                    const tmp = ref.*;
                    ref.* +%= 1;
                    break :blk tmp;
                }
            ] = '\n';
            p = @ptrCast(@alignCast(if (nl != null) @as(?*const anyopaque, @ptrCast(@alignCast(nl + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))))))) else @as(?*const anyopaque, @ptrCast(@alignCast(@as(?*anyopaque, null))))));
        }
    }
    var summary: [64]u8 = undefined;
    _ = &summary;
    _ = snprintf(@ptrCast(@alignCast(&summary)), @sizeOf(@TypeOf(summary)), "\x1b[0m… (+%d more)", lines - keep);
    _ = strcpy(out + o, @ptrCast(@alignCast(&summary)));
    return out;
}

pub fn nag_truncate_lines(arg_text: [*c]const u8, arg_max_chars: c_int) callconv(.c) [*c]u8 {
    var text = arg_text;
    _ = &text;
    var max_chars = arg_max_chars;
    _ = &max_chars;
    if (!(text != null)) {
        text = "";
    }
    var out: [*c]u8 = @ptrCast(@alignCast(malloc((strlen(text) *% @as(usize, 4)) +% @as(usize, 64))));
    _ = &out;
    if (!(out != null)) return strdup(text);
    var o: usize = 0;
    _ = &o;
    var p: [*c]const u8 = text;
    _ = &p;
    while (true) {
        var nl: [*c]const u8 = @as([*c]const u8, @ptrCast(@alignCast(strchr(p, '\n'))));
        _ = &nl;
        var len: usize = if (nl != null) @as(usize, @bitCast(@as(c_long, @divExact(@as(c_long, @bitCast(@intFromPtr(nl) -% @intFromPtr(p))), @sizeOf(u8))))) else strlen(p);
        _ = &len;
        var codepoints: c_int = 0;
        _ = &codepoints;
        var cut: usize = len;
        _ = &cut;
        {
            var i: usize = 0;
            _ = &i;
            while (i < len) {
                var skip: usize = nag_ansi_skip(p + i);
                _ = &skip;
                if (skip > @as(usize, 0)) {
                    i +%= skip;
                    continue;
                }
                var c: u8 = p[i];
                _ = &c;
                if ((@as(c_int, c) & @as(c_int, 192)) != @as(c_int, 128)) {
                    if (codepoints == max_chars) {
                        cut = i;
                        break;
                    }
                    codepoints += 1;
                }
                i +%= 1;
            }
        }
        _ = memcpy(@ptrCast(@alignCast(out + o)), @ptrCast(@alignCast(p)), cut);
        o +%= cut;
        if (cut < len) {
            _ = memcpy(@ptrCast(@alignCast(out + o)), @ptrCast(@alignCast(@constCast("\x1b[0m…"))), 7);
            o +%= 7;
        }
        if (!(nl != null)) break;
        out[
            blk: {
                const ref = &o;
                const tmp = ref.*;
                ref.* +%= 1;
                break :blk tmp;
            }
        ] = '\n';
        p = nl + @as(usize, @bitCast(@as(isize, @intCast(@as(c_int, 1)))));
    }
    out[o] = '\x00';
    return out;
}

pub fn usage() callconv(.c) void {
    _ = fprintf(stderr, "Usage: acwm-nag [options]\n  -m, --message <text>              message text\n  -l, --detailed-message            read extra lines from stdin\n  -t, --type <error|warning|info>   color preset\n  -e, --edge <top|bottom>           edge to anchor to\n  -y, --layer <overlay|top|bottom>  layer to appear on\n  -o, --output <name>               output to show on\n  -f, --font <pango font>           font description\n  -s, --dismiss-button <text>       dismiss button text\n  -b, --button <text> <command>     terminal button\n  -B, --button-no-terminal ...      run directly\n  -z, --button-dismiss <text> <cmd> command then dismiss\n  -Z, --button-dismiss-no-terminal  run directly then dismiss\n  -T, --timeout <ms>                auto dismiss after ms (0 = never)\n  -h, --help                        show this help\n");
}

pub fn client_main(arg_argc: c_int, arg_argv: [*c][*c]u8) c_int {
    var argc = arg_argc;
    _ = &argc;
    var argv = arg_argv;
    _ = &argv;
    _ = memset(@ptrCast(@alignCast(&nag)), 0, @sizeOf(@TypeOf(nag)));
    wl_list_init(&nag.outputs);
    nag.type = &type_error;
    nag.layer = ZWLR_LAYER_SHELL_V1_LAYER_TOP;
    nag.anchor = @bitCast(@as(c_int, (ZWLR_LAYER_SURFACE_V1_ANCHOR_TOP | ZWLR_LAYER_SURFACE_V1_ANCHOR_LEFT) | ZWLR_LAYER_SURFACE_V1_ANCHOR_RIGHT));
    nag.dismiss_text = strdup("X");
    nag.font = strdup("monospace 13");
    nag.running = true;
    var long_pool: [*c]u8 = null;
    _ = &long_pool;
    var nag_argv: [*c][*c]u8 = nag_expand_long_options(argv, &argc, &long_pool);
    _ = &nag_argv;
    if (!(nag_argv != null)) return EXIT_FAILURE;
    argv = nag_argv;
    var option: c_int = undefined;
    _ = &option;
    while ((blk: {
        const tmp = getopt(argc, argv, "m:lt:e:y:o:f:s:b:B:z:Z:T:h");
        option = tmp;
        break :blk tmp;
    }) != -@as(c_int, 1)) {
        blk: {
            switch (option) {
                @as(c_int, 'm') => {
                    free(@ptrCast(@alignCast(nag.message)));
                    nag.message = strdup(optarg);
                    break :blk;
                },
                @as(c_int, 'l') => {
                    nag.details = nag_read_stdin();
                    break :blk;
                },
                @as(c_int, 't') => {
                    if (strcmp(optarg, "warning") == @as(c_int, 0)) {
                        nag.type = &type_warning;
                    } else if (strcmp(optarg, "info") == @as(c_int, 0)) {
                        nag.type = &type_info;
                    } else {
                        nag.type = &type_error;
                    }
                    break :blk;
                },
                @as(c_int, 'e') => {
                    if (strcmp(optarg, "bottom") == @as(c_int, 0)) {
                        nag.edge = NAG_EDGE_BOTTOM;
                        nag.anchor = @bitCast(@as(c_int, (ZWLR_LAYER_SURFACE_V1_ANCHOR_BOTTOM | ZWLR_LAYER_SURFACE_V1_ANCHOR_LEFT) | ZWLR_LAYER_SURFACE_V1_ANCHOR_RIGHT));
                    }
                    break :blk;
                },
                @as(c_int, 'y') => {
                    if (strcmp(optarg, "overlay") == @as(c_int, 0)) {
                        nag.layer = ZWLR_LAYER_SHELL_V1_LAYER_OVERLAY;
                    } else if (strcmp(optarg, "bottom") == @as(c_int, 0)) {
                        nag.layer = ZWLR_LAYER_SHELL_V1_LAYER_BOTTOM;
                    } else {
                        nag.layer = ZWLR_LAYER_SHELL_V1_LAYER_TOP;
                    }
                    break :blk;
                },
                @as(c_int, 'o') => {
                    free(@ptrCast(@alignCast(nag.output_name)));
                    nag.output_name = strdup(optarg);
                    break :blk;
                },
                @as(c_int, 'f') => {
                    free(@ptrCast(@alignCast(nag.font)));
                    nag.font = strdup(optarg);
                    break :blk;
                },
                @as(c_int, 's') => {
                    free(@ptrCast(@alignCast(nag.dismiss_text)));
                    nag.dismiss_text = strdup(optarg);
                    break :blk;
                },
                @as(c_int, 'b'), @as(c_int, 'B'), @as(c_int, 'z'), @as(c_int, 'Z') => {
                    {
                        var text: [*c]const u8 = optarg;
                        _ = &text;
                        var action: [*c]const u8 = null;
                        _ = &action;
                        if ((optind < argc) and (@as(c_int, argv[@bitCast(@as(isize, @intCast(optind)))][@as(c_int, 0)]) != @as(c_int, '-'))) {
                            action = argv[@bitCast(@as(isize, @intCast(optind)))];
                            optind += 1;
                        }
                        nag_add_button(text, action, (option == @as(c_int, 'b')) or (option == @as(c_int, 'z')), (option == @as(c_int, 'z')) or (option == @as(c_int, 'Z')));
                        break :blk;
                    }
                },
                @as(c_int, 'T') => {
                    nag.timeout_ms = atoi(optarg);
                    break :blk;
                },
                @as(c_int, 'h') => {
                    usage();
                    free(@ptrCast(@alignCast(nag_argv)));
                    free(@ptrCast(@alignCast(long_pool)));
                    return EXIT_SUCCESS;
                },
                else => {
                    usage();
                    free(@ptrCast(@alignCast(nag_argv)));
                    free(@ptrCast(@alignCast(long_pool)));
                    return EXIT_FAILURE;
                },
            }
        }
    }
    free(@ptrCast(@alignCast(nag_argv)));
    free(@ptrCast(@alignCast(long_pool)));
    if ((nag.details != null) and (@as(c_int, nag.details[@as(c_int, 0)]) != @as(c_int, '\x00'))) {
        var a: usize = if (nag.message != null) strlen(nag.message) else @as(usize, 0);
        _ = &a;
        var b: usize = strlen(nag.details);
        _ = &b;
        var combined: [*c]u8 = @ptrCast(@alignCast(malloc((a +% b) +% @as(usize, 2))));
        _ = &combined;
        if (combined != null) {
            if (nag.message != null) {
                _ = memcpy(@ptrCast(@alignCast(combined)), @ptrCast(@alignCast(nag.message)), a);
            }
            combined[a] = @bitCast(@as(i8, @truncate(if (a > @as(usize, 0)) @as(c_int, '\n') else @as(c_int, '\x00'))));
            _ = memcpy(@ptrCast(@alignCast((combined + a) + @as(usize, @bitCast(@as(isize, @intCast(if (a > @as(usize, 0)) @as(c_int, 1) else @as(c_int, 0))))))), @ptrCast(@alignCast(nag.details)), b);
            combined[(a +% b) +% @as(usize, @bitCast(@as(c_long, if (a > @as(usize, 0)) @as(c_int, 1) else @as(c_int, 0))))] = '\x00';
            free(@ptrCast(@alignCast(nag.message)));
            nag.message = combined;
        }
    }
    if ((nag.dismiss_text != null) and (@as(c_int, nag.dismiss_text[@as(c_int, 0)]) != @as(c_int, '\x00'))) {
        nag_add_button(nag.dismiss_text, null, false, true);
    }
    if (nag.message != null) {
        var n: usize = strlen(nag.message);
        _ = &n;
        while ((n > @as(usize, 0)) and ((((@as(c_int, nag.message[n -% @as(usize, 1)]) == @as(c_int, '\n')) or (@as(c_int, nag.message[n -% @as(usize, 1)]) == @as(c_int, '\r'))) or (@as(c_int, nag.message[n -% @as(usize, 1)]) == @as(c_int, ' '))) or (@as(c_int, nag.message[n -% @as(usize, 1)]) == @as(c_int, '\t')))) {
            nag.message[
                blk: {
                    const ref = &n;
                    ref.* -%= 1;
                    break :blk ref.*;
                }
            ] = '\x00';
        }
        var capped: [*c]u8 = nag_limit_lines(nag.message, NAG_MAX_LINES);
        _ = &capped;
        if (capped != null) {
            free(@ptrCast(@alignCast(nag.message)));
            nag.message = capped;
        }
    }
    var sa: struct_sigaction = struct_sigaction{
        .__sigaction_handler = union_unnamed_30{
            .sa_handler = nag_signal,
        },
        .sa_mask = @import("std").mem.zeroes(__sigset_t),
        .sa_flags = 0,
        .sa_restorer = null,
    };
    _ = &sa;
    _ = sigemptyset(&sa.sa_mask);
    _ = sigaction(SIGINT, &sa, null);
    _ = sigaction(SIGTERM, &sa, null);
    nag.display = wl_display_connect(null);
    if (!(nag.display != null)) {
        _ = fprintf(stderr, "acwm-nag: failed to connect to the compositor\n");
        return EXIT_FAILURE;
    }
    nag.registry = wl_display_get_registry(nag.display);
    _ = wl_registry_add_listener(nag.registry, &registry_listener, null);
    _ = wl_display_roundtrip(nag.display);
    _ = wl_display_roundtrip(nag.display);
    if ((!(nag.compositor != null) or !(nag.shm != null)) or !(nag.layer_shell != null)) {
        _ = fprintf(stderr, "acwm-nag: missing required globals\n");
        nag_destroy(&nag);
        return EXIT_FAILURE;
    }
    if (nag.output_name != null) {
        var output: [*c]struct_nag_output = undefined;
        _ = &output;
        {
            output = @ptrCast(@alignCast(@as([*c]u8, @ptrCast(@alignCast((&nag.outputs).*.next))) - @intFromPtr(&@as(*allowzero @TypeOf(output.*), @ptrFromInt(0)).link)));
            while ((&output.*.link) != (&nag.outputs)) : (output = @ptrCast(@alignCast(@as([*c]u8, @ptrCast(@alignCast(output.*.link.next))) - @intFromPtr(&@as(*allowzero @TypeOf(output.*), @ptrFromInt(0)).link)))) {
                if ((output.*.name != null) and (strcmp(output.*.name, nag.output_name) == @as(c_int, 0))) {
                    nag.output = output.*.wl_output;
                    if (output.*.scale > @as(c_int, 0)) {
                        nag.scale = output.*.scale;
                    }
                    break;
                }
            }
        }
    } else {
        var output: [*c]struct_nag_output = undefined;
        _ = &output;
        {
            output = @ptrCast(@alignCast(@as([*c]u8, @ptrCast(@alignCast((&nag.outputs).*.next))) - @intFromPtr(&@as(*allowzero @TypeOf(output.*), @ptrFromInt(0)).link)));
            while ((&output.*.link) != (&nag.outputs)) : (output = @ptrCast(@alignCast(@as([*c]u8, @ptrCast(@alignCast(output.*.link.next))) - @intFromPtr(&@as(*allowzero @TypeOf(output.*), @ptrFromInt(0)).link)))) {
                if (output.*.scale > nag.scale) {
                    nag.scale = output.*.scale;
                }
            }
        }
    }
    nag_setup_surface();
    var deadline_ms: i64 = 0;
    _ = &deadline_ms;
    if (nag.timeout_ms > @as(c_int, 0)) {
        var now: struct_timespec = undefined;
        _ = &now;
        _ = clock_gettime(CLOCK_MONOTONIC, &now);
        deadline_ms = ((now.tv_sec * @as(i64, 1000)) + @divTrunc(now.tv_nsec, @as(__syscall_slong_t, 1000000))) + @as(i64, nag.timeout_ms);
    }
    while (nag.running) {
        if (wl_display_dispatch_pending(nag.display) < @as(c_int, 0)) break;
        if ((wl_display_flush(nag.display) < @as(c_int, 0)) and (__errno_location().* != EAGAIN)) break;
        var pfd: struct_pollfd = struct_pollfd{
            .fd = wl_display_get_fd(nag.display),
            .events = POLLIN,
            .revents = 0,
        };
        _ = &pfd;
        var timeout: c_int = -@as(c_int, 1);
        _ = &timeout;
        if (nag.timeout_ms > @as(c_int, 0)) {
            var now: struct_timespec = undefined;
            _ = &now;
            _ = clock_gettime(CLOCK_MONOTONIC, &now);
            var now_ms: i64 = (now.tv_sec * @as(i64, 1000)) + @divTrunc(now.tv_nsec, @as(__syscall_slong_t, 1000000));
            _ = &now_ms;
            var remaining: i64 = deadline_ms - now_ms;
            _ = &remaining;
            if (remaining <= @as(i64, 0)) break;
            timeout = @truncate(remaining);
        }
        var ret: c_int = poll(&pfd, 1, timeout);
        _ = &ret;
        if (ret == @as(c_int, 0)) {
            break;
        } else if (ret < @as(c_int, 0)) {
            if (__errno_location().* == EINTR) continue;
            break;
        }
        if ((@as(c_int, pfd.revents) & POLLIN) != 0) {
            if (wl_display_dispatch(nag.display) < @as(c_int, 0)) break;
        }
    }
    nag_destroy(&nag);
    return EXIT_SUCCESS;
}

pub fn nag_destroy(arg_n: [*c]struct_nag_state) callconv(.c) void {
    var n = arg_n;
    _ = &n;
    if (n.*.layer_surface != null) {
        zwlr_layer_surface_v1_destroy(n.*.layer_surface);
        n.*.layer_surface = null;
    }
    if (n.*.surface != null) {
        wl_surface_destroy(n.*.surface);
        n.*.surface = null;
    }
    if (n.*.display != null) {
        _ = wl_display_flush(n.*.display);
    }
    if (n.*.pointer != null) {
        wl_pointer_destroy(n.*.pointer);
    }
    if (n.*.keyboard != null) {
        wl_keyboard_destroy(n.*.keyboard);
    }
    if (n.*.seat != null) {
        wl_seat_destroy(n.*.seat);
    }
    if (n.*.layer_shell != null) {
        zwlr_layer_shell_v1_destroy(n.*.layer_shell);
    }
    if (n.*.compositor != null) {
        wl_compositor_destroy(n.*.compositor);
    }
    if (n.*.shm != null) {
        wl_shm_destroy(n.*.shm);
    }
    if (n.*.registry != null) {
        wl_registry_destroy(n.*.registry);
    }
    var output: [*c]struct_nag_output = undefined;
    _ = &output;
    var tmp: [*c]struct_nag_output = undefined;
    _ = &tmp;
    {
        output = @ptrCast(@alignCast(@as([*c]u8, @ptrCast(@alignCast((&n.*.outputs).*.next))) - @intFromPtr(&@as(*allowzero @TypeOf(output.*), @ptrFromInt(0)).link)));
        tmp = @ptrCast(@alignCast(@as([*c]u8, @ptrCast(@alignCast(output.*.link.next))) - @intFromPtr(&@as(*allowzero @TypeOf(tmp.*), @ptrFromInt(0)).link)));
        while ((&output.*.link) != (&n.*.outputs)) : ({
            output = tmp;
            tmp = @ptrCast(@alignCast(@as([*c]u8, @ptrCast(@alignCast(output.*.link.next))) - @intFromPtr(&@as(*allowzero @TypeOf(tmp.*), @ptrFromInt(0)).link)));
        }) {
            wl_list_remove(&output.*.link);
            if (output.*.wl_output != null) {
                wl_output_destroy(output.*.wl_output);
            }
            free(@ptrCast(@alignCast(output.*.name)));
            free(@ptrCast(@alignCast(output)));
        }
    }
    {
        var i: usize = 0;
        _ = &i;
        while (i < n.*.buttons_len) : (i +%= 1) {
            var button: [*c]struct_nag_button = n.*.buttons[i];
            _ = &button;
            if (!(button != null)) continue;
            free(@ptrCast(@alignCast(button.*.text)));
            free(@ptrCast(@alignCast(button.*.action)));
            free(@ptrCast(@alignCast(button)));
        }
    }
    free(@ptrCast(@alignCast(n.*.buttons)));
    free(@ptrCast(@alignCast(n.*.message)));
    free(@ptrCast(@alignCast(n.*.details)));
    free(@ptrCast(@alignCast(n.*.font)));
    free(@ptrCast(@alignCast(n.*.dismiss_text)));
    free(@ptrCast(@alignCast(n.*.output_name)));
    if (n.*.display != null) {
        wl_display_disconnect(n.*.display);
    }
}

pub fn main(init: std.process.Init) u8 {
    const args = init.minimal.args.vector;
    const argv: [*c][*c]u8 = @ptrCast(@constCast(args.ptr));
    return @intCast(client_main(@intCast(args.len), argv));
}
