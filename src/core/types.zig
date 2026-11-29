const std = @import("std");
const c = @import("ffi");
const __helpers = std.zig.c_translation.helpers;

const EXT_WORKSPACE_HANDLE_V1_WORKSPACE_CAPABILITIES_ACTIVATE = c.EXT_WORKSPACE_HANDLE_V1_WORKSPACE_CAPABILITIES_ACTIVATE;
const EXT_WORKSPACE_HANDLE_V1_WORKSPACE_CAPABILITIES_DEACTIVATE = c.EXT_WORKSPACE_HANDLE_V1_WORKSPACE_CAPABILITIES_DEACTIVATE;
const PangoContext = c.PangoContext;
const PangoLayout = c.PangoLayout;
const WLR_MODIFIER_ALT = c.WLR_MODIFIER_ALT;
const WL_MAX_MESSAGE_SIZE = c.WL_MAX_MESSAGE_SIZE;
const cairo_surface_t = c.cairo_surface_t;
const cairo_t = c.cairo_t;
const div = c.div;
const enum_wp_cursor_shape_device_v1_shape = c.enum_wp_cursor_shape_device_v1_shape;
const pid_t = c.pid_t;
const struct_blur_data = c.struct_blur_data;
const struct_fx_corner_radii = c.struct_fx_corner_radii;
const struct_libinput_device = c.struct_libinput_device;
const struct_wl_display = c.struct_wl_display;
const struct_wl_event_loop = c.struct_wl_event_loop;
const struct_wl_event_source = c.struct_wl_event_source;
const struct_wl_list = c.struct_wl_list;
const struct_wl_listener = c.struct_wl_listener;
const struct_wl_resource = c.struct_wl_resource;
const struct_wl_signal = c.struct_wl_signal;
const struct_wlr_allocator = c.struct_wlr_allocator;
const struct_wlr_backend = c.struct_wlr_backend;
const struct_wlr_box = c.struct_wlr_box;
const struct_wlr_buffer = c.struct_wlr_buffer;
const struct_wlr_color_transform = c.struct_wlr_color_transform;
const struct_wlr_compositor = c.struct_wlr_compositor;
const struct_wlr_cursor = c.struct_wlr_cursor;
const struct_wlr_cursor_shape_manager_v1 = c.struct_wlr_cursor_shape_manager_v1;
const struct_wlr_drm_lease_v1_manager = c.struct_wlr_drm_lease_v1_manager;
const struct_wlr_ext_foreign_toplevel_handle_v1 = c.struct_wlr_ext_foreign_toplevel_handle_v1;
const struct_wlr_ext_foreign_toplevel_image_capture_source_manager_v1 = c.struct_wlr_ext_foreign_toplevel_image_capture_source_manager_v1;
const struct_wlr_ext_foreign_toplevel_list_v1 = c.struct_wlr_ext_foreign_toplevel_list_v1;
const struct_wlr_ext_image_capture_source_v1 = c.struct_wlr_ext_image_capture_source_v1;
const struct_wlr_ext_image_copy_capture_manager_v1 = c.struct_wlr_ext_image_copy_capture_manager_v1;
const struct_wlr_ext_workspace_group_handle_v1 = c.struct_wlr_ext_workspace_group_handle_v1;
const struct_wlr_ext_workspace_handle_v1 = c.struct_wlr_ext_workspace_handle_v1;
const struct_wlr_ext_workspace_manager_v1 = c.struct_wlr_ext_workspace_manager_v1;
const struct_wlr_foreign_toplevel_handle_v1 = c.struct_wlr_foreign_toplevel_handle_v1;
const struct_wlr_foreign_toplevel_manager_v1 = c.struct_wlr_foreign_toplevel_manager_v1;
const struct_wlr_idle_inhibit_manager_v1 = c.struct_wlr_idle_inhibit_manager_v1;
const struct_wlr_idle_notifier_v1 = c.struct_wlr_idle_notifier_v1;
const struct_wlr_input_device = c.struct_wlr_input_device;
const struct_wlr_input_method_manager_v2 = c.struct_wlr_input_method_manager_v2;
const struct_wlr_input_method_v2 = c.struct_wlr_input_method_v2;
const struct_wlr_input_popup_surface_v2 = c.struct_wlr_input_popup_surface_v2;
const struct_wlr_keyboard = c.struct_wlr_keyboard;
const struct_wlr_keyboard_group = c.struct_wlr_keyboard_group;
const struct_wlr_keyboard_modifiers = c.struct_wlr_keyboard_modifiers;
const struct_wlr_keyboard_shortcuts_inhibit_manager_v1 = c.struct_wlr_keyboard_shortcuts_inhibit_manager_v1;
const struct_wlr_keyboard_shortcuts_inhibitor_v1 = c.struct_wlr_keyboard_shortcuts_inhibitor_v1;
const struct_wlr_layer_shell_v1 = c.struct_wlr_layer_shell_v1;
const struct_wlr_layer_surface_v1 = c.struct_wlr_layer_surface_v1;
const struct_wlr_output = c.struct_wlr_output;
const struct_wlr_output_layout = c.struct_wlr_output_layout;
const struct_wlr_output_layout_output = c.struct_wlr_output_layout_output;
const struct_wlr_output_manager_v1 = c.struct_wlr_output_manager_v1;
const struct_wlr_output_power_manager_v1 = c.struct_wlr_output_power_manager_v1;
const struct_wlr_output_state = c.struct_wlr_output_state;
const struct_wlr_pointer_constraint_v1 = c.struct_wlr_pointer_constraint_v1;
const struct_wlr_pointer_constraints_v1 = c.struct_wlr_pointer_constraints_v1;
const struct_wlr_pointer_gestures_v1 = c.struct_wlr_pointer_gestures_v1;
const struct_wlr_relative_pointer_manager_v1 = c.struct_wlr_relative_pointer_manager_v1;
const struct_wlr_renderer = c.struct_wlr_renderer;
const struct_wlr_scene = c.struct_wlr_scene;
const struct_wlr_scene_blur = c.struct_wlr_scene_blur;
const struct_wlr_scene_buffer = c.struct_wlr_scene_buffer;
const struct_wlr_scene_layer_surface_v1 = c.struct_wlr_scene_layer_surface_v1;
const struct_wlr_scene_optimized_blur = c.struct_wlr_scene_optimized_blur;
const struct_wlr_scene_output = c.struct_wlr_scene_output;
const struct_wlr_scene_output_layout = c.struct_wlr_scene_output_layout;
const struct_wlr_scene_rect = c.struct_wlr_scene_rect;
const struct_wlr_scene_shadow = c.struct_wlr_scene_shadow;
const struct_wlr_scene_surface = c.struct_wlr_scene_surface;
const struct_wlr_scene_tree = c.struct_wlr_scene_tree;
const struct_wlr_seat = c.struct_wlr_seat;
const struct_wlr_session = c.struct_wlr_session;
const struct_wlr_session_lock_manager_v1 = c.struct_wlr_session_lock_manager_v1;
const struct_wlr_session_lock_surface_v1 = c.struct_wlr_session_lock_surface_v1;
const struct_wlr_session_lock_v1 = c.struct_wlr_session_lock_v1;
const struct_wlr_surface = c.struct_wlr_surface;
const struct_wlr_switch = c.struct_wlr_switch;
const struct_wlr_tablet_manager_v2 = c.struct_wlr_tablet_manager_v2;
const struct_wlr_tablet_v2_tablet = c.struct_wlr_tablet_v2_tablet;
const struct_wlr_tablet_v2_tablet_pad = c.struct_wlr_tablet_v2_tablet_pad;
const struct_wlr_tablet_v2_tablet_tool = c.struct_wlr_tablet_v2_tablet_tool;
const struct_wlr_tearing_control_manager_v1 = c.struct_wlr_tearing_control_manager_v1;
const struct_wlr_tearing_control_v1 = c.struct_wlr_tearing_control_v1;
const struct_wlr_text_input_manager_v3 = c.struct_wlr_text_input_manager_v3;
const struct_wlr_text_input_v3 = c.struct_wlr_text_input_v3;
const struct_wlr_virtual_keyboard_manager_v1 = c.struct_wlr_virtual_keyboard_manager_v1;
const struct_wlr_virtual_pointer_manager_v1 = c.struct_wlr_virtual_pointer_manager_v1;
const struct_wlr_xcursor_manager = c.struct_wlr_xcursor_manager;
const struct_wlr_xdg_activation_token_v1 = c.struct_wlr_xdg_activation_token_v1;
const struct_wlr_xdg_decoration_manager_v1 = c.struct_wlr_xdg_decoration_manager_v1;
const struct_wlr_xdg_popup = c.struct_wlr_xdg_popup;
const struct_wlr_xdg_shell = c.struct_wlr_xdg_shell;
const struct_wlr_xdg_surface = c.struct_wlr_xdg_surface;
const struct_wlr_xdg_toplevel_decoration_v1 = c.struct_wlr_xdg_toplevel_decoration_v1;
// Fall back to an empty stand-in when the xwayland headers are excluded
// (-Dxwayland=false): pointer fields stay valid, and the guarded code
// paths are comptime-excluded by build_options.xwayland.
const struct_wlr_xwayland = if (@hasDecl(c, "struct_wlr_xwayland")) c.struct_wlr_xwayland else struct {};
const struct_wlr_xwayland_surface = if (@hasDecl(c, "struct_wlr_xwayland_surface")) c.struct_wlr_xwayland_surface else struct {};
const struct_xkb_context = c.struct_xkb_context;
const struct_xkb_keymap = c.struct_xkb_keymap;
const struct_xkb_rule_names = c.struct_xkb_rule_names;
const xkb_keysym_t = c.xkb_keysym_t;

pub const ACWM_CONFIG_ERROR_NAG_H = @as(c_int, 1);

pub const ACWM_CONFIG_ERROR_STORE_H = @as(c_int, 1);

pub const ACWM_DRAW_DIM_NODE_H = "";

pub const ACWM_INPUT_EVENT_CODES_H = "";

pub const ACWM_LOG_H = "";

pub const ACWM_MAX_WAYLAND_STRING = WL_MAX_MESSAGE_SIZE - @as(c_int, 13);

pub const ACWM_RENDER_BIT_DEPTH_10: c_int = 2;

pub const ACWM_RENDER_BIT_DEPTH_8: c_int = 1;

pub const ACWM_RENDER_BIT_DEPTH_DEFAULT: c_int = 0;

pub const ACWM_XDG_OUTPUT_DESCRIPTION_MUTABLE_SINCE_VERSION = @as(c_int, 3);

pub const ACWM_XDG_OUTPUT_DONE_DEPRECATED_SINCE_VERSION = @as(c_int, 3);

pub const ACWM_XDG_OUTPUT_MANAGER_VERSION = @as(c_int, 3);

pub const ALLDIR: c_int = 5;

pub const ANIM_TYPE_FADE: c_int = 1;

pub const ANIM_TYPE_NONE: c_int = 0;

pub const ANIM_TYPE_SLIDE: c_int = 2;

pub const ANIM_TYPE_UNKNOWN: c_int = 4;

pub const ANIM_TYPE_UNSET: c_int = -1;

pub const ANIM_TYPE_ZOOM: c_int = 3;

pub const AcwmBar = struct_AcwmBar;

pub const AcwmBarDecoration = struct_AcwmBarDecoration;

pub const AcwmDimNode = struct_AcwmDimNode;

pub const AcwmJumpLabel = struct_AcwmJumpLabel;

pub const AcwmSceneNode = struct_AcwmSceneNode;

pub const AcwmServer = struct_AcwmServer;

pub const AcwmXDGOutput = struct_AcwmXDGOutput;

pub const AcwmXDGOutputResource = struct_AcwmXDGOutputResource;

pub const Arg = struct_Arg;

pub const AxisBinding = extern struct {
    mod: u32 = 0,
    dir: u32 = 0,
    func: ?*const fn ([*c]const Arg) callconv(.c) i32 = null,
    arg: Arg = @import("std").mem.zeroes(Arg),
    mode: [28]u8 = @import("std").mem.zeroes([28]u8),
    iscommonmode: bool = false,
    isdefaultmode: bool = false,
    line_number: c_int = 0,
    file_index: c_int = 0,
};

pub const AxisDown: c_int = 1;

pub const AxisLeft: c_int = 2;

pub const AxisRight: c_int = 3;

pub const AxisUp: c_int = 0;

pub const BAKED_POINTS_COUNT = @as(c_int, 256);

pub const BOTTOM_LEFT: c_int = 2;

pub const BOTTOM_RIGHT: c_int = 3;

pub const BTN_BACK = @as(c_int, 0x116);

pub const BTN_EXTRA = @as(c_int, 0x114);

pub const BTN_FORWARD = @as(c_int, 0x115);

pub const BTN_LEFT = @as(c_int, 0x110);

pub const BTN_MIDDLE = @as(c_int, 0x112);

pub const BTN_RIGHT = @as(c_int, 0x111);

pub const BTN_SIDE = @as(c_int, 0x113);

pub const BTN_TASK = @as(c_int, 0x117);

pub const BarButton = struct_BarButton;

pub const BarNodeTypeSpecial: c_int = 1111577089;

pub const BarNodeTypeTag: c_int = 1111577088;

pub const BarNodeTypeTray: c_int = 1111577090;

pub const BarTrayIcon = struct_BarTrayIcon;

pub const BindingConflictMeta = extern struct {
    mode: [*c]const u8 = null,
    iscommonmode: bool = false,
    file_index: c_int = 0,
    line_number: c_int = 0,
};

pub const BindingMetaFunc = ?*const fn (elem: ?*const anyopaque, meta: [*c]BindingConflictMeta) callconv(.c) void;

pub const BufferData = extern struct {
    width_scale: f32 = 0,
    height_scale: f32 = 0,
    width: i32 = 0,
    height: i32 = 0,
    corner_location: struct_fx_corner_radii = @import("std").mem.zeroes(struct_fx_corner_radii),
    should_scale: bool = false,
};

pub const CENTER_TILE: c_int = 5;

pub const CLOSE: c_int = 3;

pub const CONFIG_FORMAT_CONF: c_int = 0;

pub const CONFIG_FORMAT_TOML: c_int = 1;

pub const Client = struct_Client;

pub const Config = extern struct {
    animations: i32 = 0,
    layer_animations: i32 = 0,
    animation_type_open: i32 = 0,
    animation_type_close: i32 = 0,
    layer_animation_type_open: i32 = 0,
    layer_animation_type_close: i32 = 0,
    animation_fade_in: i32 = 0,
    animation_fade_out: i32 = 0,
    tag_animation_direction: i32 = 0,
    zoom_initial_ratio: f32 = 0,
    zoom_end_ratio: f32 = 0,
    fadein_begin_opacity: f32 = 0,
    fadeout_begin_opacity: f32 = 0,
    animation_duration_move: u32 = 0,
    animation_duration_open: u32 = 0,
    animation_duration_tag: u32 = 0,
    animation_duration_close: u32 = 0,
    animation_duration_focus: u32 = 0,
    animation_curve_move: [4]f64 = @import("std").mem.zeroes([4]f64),
    animation_curve_open: [4]f64 = @import("std").mem.zeroes([4]f64),
    animation_curve_tag: [4]f64 = @import("std").mem.zeroes([4]f64),
    animation_curve_close: [4]f64 = @import("std").mem.zeroes([4]f64),
    animation_curve_focus: [4]f64 = @import("std").mem.zeroes([4]f64),
    animation_curve_opafadein: [4]f64 = @import("std").mem.zeroes([4]f64),
    animation_curve_opafadeout: [4]f64 = @import("std").mem.zeroes([4]f64),
    scroller_structs: i32 = 0,
    scroller_default_proportion: f32 = 0,
    scroller_default_proportion_single: f32 = 0,
    scroller_ignore_proportion_single: i32 = 0,
    scroller_focus_center: i32 = 0,
    scroller_prefer_center: i32 = 0,
    scroller_prefer_overspread: i32 = 0,
    edge_scroller_pointer_focus: i32 = 0,
    edge_scroller_focus_allow_speed: f64 = 0,
    focus_cross_monitor: i32 = 0,
    focusdir_only_zone_overlap: i32 = 0,
    exchange_cross_monitor: i32 = 0,
    scratchpad_cross_monitor: i32 = 0,
    focus_cross_tag: i32 = 0,
    view_current_to_back: i32 = 0,
    no_border_when_single: i32 = 0,
    no_radius_when_single: i32 = 0,
    monocle_no_border: i32 = 0,
    monocle_no_gap: i32 = 0,
    snap_distance: i32 = 0,
    enable_floating_snap: i32 = 0,
    float_full_to_top: i32 = 0,
    drag_tile_to_tile: i32 = 0,
    drag_tile_small: i32 = 0,
    swipe_min_threshold: u32 = 0,
    gesture_live: i32 = 0,
    gesture_swipe_distance: u32 = 0,
    gesture_swipe_cancel_ratio: f64 = 0,
    gesture_swipe_min_speed_to_force: f64 = 0,
    focused_opacity: f32 = 0,
    unfocused_opacity: f32 = 0,
    scroller_proportion_preset: [*c]f32 = null,
    scroller_proportion_preset_count: i32 = 0,
    circle_layout: [*c][*c]u8 = null,
    circle_layout_count: i32 = 0,
    new_is_master: u32 = 0,
    default_mfact: f32 = 0,
    default_nmaster: u32 = 0,
    tag_num: i32 = 0,
    tag_gather: i32 = 0,
    center_master_overspread: i32 = 0,
    center_when_single_stack: i32 = 0,
    dwindle_vsplit: i32 = 0,
    dwindle_hsplit: i32 = 0,
    dwindle_preserve_split: i32 = 0,
    dwindle_smart_split: i32 = 0,
    dwindle_smart_resize: i32 = 0,
    dwindle_drop_simple_split: i32 = 0,
    dwindle_manual_split: i32 = 0,
    dwindle_split_ratio: f32 = 0,
    hotarea_size: i32 = 0,
    hotarea_corner: i32 = 0,
    enable_hotarea: i32 = 0,
    hotarea_disable_on_fullscreen: i32 = 0,
    overviewgappi: i32 = 0,
    overviewgappo: i32 = 0,
    overcircle_center_ratio: f32 = 0,
    jump_labels: [*c]u8 = null,
    cursor_hide_timeout: u32 = 0,
    cursor_hide_on_keypress: u32 = 0,
    axis_bind_apply_timeout: u32 = 0,
    focus_on_activate: u32 = 0,
    idleinhibit_ignore_visible: i32 = 0,
    idleinhibit_when_fullscreen: i32 = 0,
    idle_after: i32 = 0,
    idle_command: [*c]u8 = null,
    resume_command: [*c]u8 = null,
    sloppyfocus: i32 = 0,
    warpcursor: i32 = 0,
    drag_corner: i32 = 0,
    drag_warp_cursor: i32 = 0,
    enable_border_resize: i32 = 0,
    border_resize_size: i32 = 0,
    repeat_rate: i32 = 0,
    repeat_delay: i32 = 0,
    numlockon: u32 = 0,
    send_events_mode: u32 = 0,
    mouse_natural_scrolling: i32 = 0,
    mouse_accel_profile: u32 = 0,
    mouse_accel_speed: f64 = 0,
    axis_scroll_factor: f64 = 0,
    mouse_left_handed: i32 = 0,
    mouse_middle_button_emulation: i32 = 0,
    mouse_scroll_method: u32 = 0,
    mouse_scroll_button: u32 = 0,
    mouse_click_method: u32 = 0,
    mouse_send_events_mode: u32 = 0,
    trackpad_natural_scrolling: i32 = 0,
    trackpad_accel_profile: u32 = 0,
    trackpad_accel_speed: f64 = 0,
    trackpad_scroll_factor: f64 = 0,
    disable_trackpad: i32 = 0,
    tap_to_click: i32 = 0,
    tap_and_drag: i32 = 0,
    drag_lock: i32 = 0,
    button_map: u32 = 0,
    trackpad_left_handed: i32 = 0,
    trackpad_middle_button_emulation: i32 = 0,
    trackpad_disable_while_typing: i32 = 0,
    trackpad_scroll_method: u32 = 0,
    trackpad_scroll_button: u32 = 0,
    trackpad_click_method: u32 = 0,
    trackpad_send_events_mode: u32 = 0,
    touch_enable: i32 = 0,
    touch_enable_mouse_emulation: i32 = 0,
    blur: i32 = 0,
    blur_layer: i32 = 0,
    blur_optimized: i32 = 0,
    border_radius: i32 = 0,
    blur_params: struct_blur_data = @import("std").mem.zeroes(struct_blur_data),
    shadows: i32 = 0,
    shadow_only_floating: i32 = 0,
    layer_shadows: i32 = 0,
    shadows_size: u32 = 0,
    shadows_blur: f32 = 0,
    shadows_position_x: i32 = 0,
    shadows_position_y: i32 = 0,
    shadowscolor: [4]f32 = @import("std").mem.zeroes([4]f32),
    dim_enable: i32 = 0,
    dim_focused_color: [4]f32 = @import("std").mem.zeroes([4]f32),
    dim_unfocused_color: [4]f32 = @import("std").mem.zeroes([4]f32),
    smartgaps: i32 = 0,
    monocle_tab_mode: i32 = 0,
    deck_tab_mode: i32 = 0,
    gappih: u32 = 0,
    gappiv: u32 = 0,
    gappoh: u32 = 0,
    gappov: u32 = 0,
    special_gappih: u32 = 0,
    special_gappiv: u32 = 0,
    special_gappoh: u32 = 0,
    special_gappov: u32 = 0,
    borderpx: u32 = 0,
    group_bar_height: u32 = 0,
    tab_bar_height: u32 = 0,
    bar_enable: i32 = 0,
    bar_height: u32 = 0,
    bar_top_gap: u32 = 0,
    bar_lr_gap: u32 = 0,
    bar_corner_radius: u32 = 0,
    bar_battery_interval: u32 = 0,
    bar_tray_icon_size: u32 = 0,
    bar_clock_format: [*c]u8 = null,
    bar_bg_color: [4]f32 = @import("std").mem.zeroes([4]f32),
    bardata: DecorateDrawData = @import("std").mem.zeroes(DecorateDrawData),
    always_show_group_bar: i32 = 0,
    group_bar_close_button_enable: i32 = 0,
    group_bar_button_size: u32 = 0,
    group_bar_button_margin: u32 = 0,
    group_bar_button_color: [4]f32 = @import("std").mem.zeroes([4]f32),
    scratchpad_width_ratio: f32 = 0,
    scratchpad_height_ratio: f32 = 0,
    special_dim: f32 = 0,
    rootcolor: [4]f32 = @import("std").mem.zeroes([4]f32),
    bordercolor: [4]f32 = @import("std").mem.zeroes([4]f32),
    dropcolor: [4]f32 = @import("std").mem.zeroes([4]f32),
    splitcolor: [4]f32 = @import("std").mem.zeroes([4]f32),
    focuscolor: [4]f32 = @import("std").mem.zeroes([4]f32),
    maximizescreencolor: [4]f32 = @import("std").mem.zeroes([4]f32),
    urgentcolor: [4]f32 = @import("std").mem.zeroes([4]f32),
    scratchpadcolor: [4]f32 = @import("std").mem.zeroes([4]f32),
    globalcolor: [4]f32 = @import("std").mem.zeroes([4]f32),
    overlaycolor: [4]f32 = @import("std").mem.zeroes([4]f32),
    log_level: i32 = 0,
    capslock: u32 = 0,
    tag_rules: [*c]ConfigTagRule = null,
    tag_rules_count: i32 = 0,
    layer_rules: [*c]ConfigLayerRule = null,
    layer_rules_count: i32 = 0,
    window_rules: [*c]ConfigWinRule = null,
    window_rules_count: i32 = 0,
    monitor_rules: [*c]ConfigMonitorRule = null,
    monitor_rules_count: i32 = 0,
    device_rules: [*c]ConfigDeviceRule = null,
    device_rules_count: i32 = 0,
    key_bindings: [*c]KeyBinding = null,
    key_bindings_count: i32 = 0,
    mouse_bindings: [*c]MouseBinding = null,
    mouse_bindings_count: i32 = 0,
    axis_bindings: [*c]AxisBinding = null,
    axis_bindings_count: i32 = 0,
    switch_bindings: [*c]SwitchBinding = null,
    switch_bindings_count: i32 = 0,
    gesture_bindings: [*c]GestureBinding = null,
    gesture_bindings_count: i32 = 0,
    env: [*c][*c]ConfigEnv = null,
    env_count: i32 = 0,
    vars: [*c][*c]ConfigVar = null,
    vars_count: i32 = 0,
    exec: [*c][*c]u8 = null,
    exec_count: i32 = 0,
    exec_once: [*c][*c]u8 = null,
    exec_once_count: i32 = 0,
    cursor_theme: [*c]u8 = null,
    cursor_size: u32 = 0,
    single_scratchpad: i32 = 0,
    xwayland_persistence: i32 = 0,
    xwayland_ignore_scale: i32 = 0,
    syncobj_enable: i32 = 0,
    tag_carousel: i32 = 0,
    allow_tearing: i32 = 0,
    allow_shortcuts_inhibit: i32 = 0,
    disable_middle_paste: i32 = 0,
    allow_lock_transparent: i32 = 0,
    auto_reload_config: i32 = 0,
    xkb_rules: struct_xkb_rule_names = @import("std").mem.zeroes(struct_xkb_rule_names),
    xkb_rules_rules: [128]u8 = @import("std").mem.zeroes([128]u8),
    xkb_rules_model: [128]u8 = @import("std").mem.zeroes([128]u8),
    xkb_rules_layout: [128]u8 = @import("std").mem.zeroes([128]u8),
    xkb_rules_variant: [128]u8 = @import("std").mem.zeroes([128]u8),
    xkb_rules_options: [128]u8 = @import("std").mem.zeroes([128]u8),
    keymode: [28]u8 = @import("std").mem.zeroes([28]u8),
    ctx: ?*struct_xkb_context = null,
    keymap: ?*struct_xkb_keymap = null,
    jumplabeldata: DecorateDrawData = @import("std").mem.zeroes(DecorateDrawData),
    groupbardata: DecorateDrawData = @import("std").mem.zeroes(DecorateDrawData),
    tabbardata: DecorateDrawData = @import("std").mem.zeroes(DecorateDrawData),
    hdr_depth: i32 = 0,
};

pub const ConfigDeviceRule = extern struct {
    name: [*c]u8 = null,
    type: [32]u8 = @import("std").mem.zeroes([32]u8),
    repeat_rate: i32 = 0,
    repeat_delay: i32 = 0,
    kb_rules: [128]u8 = @import("std").mem.zeroes([128]u8),
    kb_model: [128]u8 = @import("std").mem.zeroes([128]u8),
    kb_layout: [128]u8 = @import("std").mem.zeroes([128]u8),
    kb_variant: [128]u8 = @import("std").mem.zeroes([128]u8),
    kb_options: [128]u8 = @import("std").mem.zeroes([128]u8),
    natural_scrolling: i32 = 0,
    accel_profile: i32 = 0,
    accel_speed: f64 = 0,
    left_handed: i32 = 0,
    middle_button_emulation: i32 = 0,
    scroll_method: u32 = 0,
    scroll_button: u32 = 0,
    click_method: u32 = 0,
    send_events_mode: u32 = 0,
    tap_to_click: i32 = 0,
    tap_and_drag: i32 = 0,
    drag_lock: i32 = 0,
    button_map: u32 = 0,
    disable_while_typing: i32 = 0,
    monitor: [128]u8 = @import("std").mem.zeroes([128]u8),
    map_focus_monitor: i32 = 0,
};

pub const ConfigEnv = extern struct {
    type: [*c]u8 = null,
    value: [*c]u8 = null,
};

pub const ConfigFileFormat = c_uint;

pub const ConfigLayerRule = extern struct {
    layer_name: [*c]u8 = null,
    animation_type_open: i32 = 0,
    animation_type_close: i32 = 0,
    shield_when_capture: i32 = 0,
    no_blur: i32 = 0,
    no_animation: i32 = 0,
    no_shadow: i32 = 0,
};

pub const ConfigMonitorRule = extern struct {
    name: [*c]const u8 = null,
    make: [*c]u8 = null,
    model: [*c]u8 = null,
    serial: [*c]u8 = null,
    rr: i32 = 0,
    scale: f32 = 0,
    x: i32 = 0,
    y: i32 = 0,
    width: i32 = 0,
    height: i32 = 0,
    refresh: f32 = 0,
    vrr: i32 = 0,
    custom: i32 = 0,
    hdr: i32 = 0,
    hdr_min_lum: f32 = 0,
    hdr_max_lum: f32 = 0,
    hdr_max_avg_lum: f32 = 0,
    hdr_force: i32 = 0,
    icc: [*c]u8 = null,
    disable: i32 = 0,
    primary: i32 = 0,
};

pub const ConfigTagRule = extern struct {
    id: i32 = 0,
    id_wildcard: bool = false,
    layout_name: [*c]u8 = null,
    monitor_name: [*c]u8 = null,
    monitor_make: [*c]u8 = null,
    monitor_model: [*c]u8 = null,
    monitor_serial: [*c]u8 = null,
    mfact: f32 = 0,
    nmaster: i32 = 0,
    scroller_default_proportion: f32 = 0,
    scroller_default_proportion_single: f32 = 0,
    scroller_ignore_proportion_single: i32 = 0,
    no_render_border: i32 = 0,
    open_as_floating: i32 = 0,
    no_hide: i32 = 0,
};

pub const ConfigVar = extern struct {
    name: [*c]u8 = null,
    value: [*c]u8 = null,
};

pub const ConfigWinRule = extern struct {
    id: [*c]const u8 = null,
    title: [*c]const u8 = null,
    is_once: i32 = 0,
    is_once_applied: i32 = 0,
    tags: u32 = 0,
    isfloating: i32 = 0,
    isfullscreen: i32 = 0,
    isfakefullscreen: i32 = 0,
    scroller_proportion: f32 = 0,
    animation_type_open: i32 = 0,
    animation_type_close: i32 = 0,
    no_border: i32 = 0,
    no_shadow: i32 = 0,
    no_radius: i32 = 0,
    no_animation: i32 = 0,
    isopensilent: i32 = 0,
    istagsilent: i32 = 0,
    isnamedscratchpad: i32 = 0,
    isunglobal: i32 = 0,
    isglobal: i32 = 0,
    isoverlay: i32 = 0,
    shield_when_capture: i32 = 0,
    allow_shortcuts_inhibit: i32 = 0,
    ignore_maximize: i32 = 0,
    ignore_minimize: i32 = 0,
    no_size_hint: i32 = 0,
    idleinhibit_when_focus: i32 = 0,
    vrr_only_fullscreen: i32 = 0,
    force_render: i32 = 0,
    activation_bypass: i32 = 0,
    monitor: [*c]u8 = null,
    offsetx: i32 = 0,
    offsety: i32 = 0,
    width: f32 = 0,
    height: f32 = 0,
    no_focus: i32 = 0,
    no_fade_in: i32 = 0,
    no_fade_out: i32 = 0,
    no_force_center: i32 = 0,
    isterm: i32 = 0,
    allow_csd: i32 = 0,
    force_fakemaximize: i32 = 0,
    force_tiled_state: i32 = 0,
    force_tearing: i32 = 0,
    no_swallow: i32 = 0,
    confine_pointer: i32 = 0,
    no_blur: i32 = 0,
    focused_opacity: f32 = 0,
    unfocused_opacity: f32 = 0,
    scroller_proportion_single: f32 = 0,
    passmod: u32 = 0,
    keysym: xkb_keysym_t = 0,
    globalkeybinding: KeyBinding = @import("std").mem.zeroes(KeyBinding),
};

pub const CurMove: c_int = 2;

pub const CurNormal: c_int = 0;

pub const CurPressed: c_int = 1;

pub const CurResize: c_int = 3;

pub const DECK: c_int = 4;

pub const DOWN: c_int = 1;

pub const DWINDLE: c_int = 11;

pub const DecorateDrawData = extern struct {
    fg_color: [4]f32 = @import("std").mem.zeroes([4]f32),
    bg_color: [4]f32 = @import("std").mem.zeroes([4]f32),
    focus_fg_color: [4]f32 = @import("std").mem.zeroes([4]f32),
    focus_bg_color: [4]f32 = @import("std").mem.zeroes([4]f32),
    border_color: [4]f32 = @import("std").mem.zeroes([4]f32),
    border_width: i32 = 0,
    corner_radius: i32 = 0,
    padding_x: i32 = 0,
    padding_y: i32 = 0,
    font_desc: [*c]const u8 = null,
};

pub const DwindleNode = struct_DwindleNode;

pub const EXT_WORKSPACE_ENABLE_CAPS = EXT_WORKSPACE_HANDLE_V1_WORKSPACE_CAPABILITIES_ACTIVATE | EXT_WORKSPACE_HANDLE_V1_WORKSPACE_CAPABILITIES_DEACTIVATE;

pub const FAIR: c_int = 12;

pub const FOCUS: c_int = 5;

pub const FOLD: c_int = 1;

pub const FORCE: c_int = 0;

pub const FuncType = ?*const fn ([*c]const Arg) callconv(.c) i32;

pub const GRID: c_int = 2;

pub const GestureBinding = extern struct {
    mod: u32 = 0,
    motion: u32 = 0,
    fingers_count: u32 = 0,
    func: ?*const fn ([*c]const Arg) callconv(.c) i32 = null,
    arg: Arg = @import("std").mem.zeroes(Arg),
    mode: [28]u8 = @import("std").mem.zeroes([28]u8),
    iscommonmode: bool = false,
    isdefaultmode: bool = false,
    line_number: c_int = 0,
    file_index: c_int = 0,
};

pub const GroupBar: c_int = 6;

pub const HORIZONTAL: c_int = 1;

pub const INVALIDFOLD: c_int = 2;

pub const IPC_WATCH_ALL_CLIENTS: c_int = 32;

pub const IPC_WATCH_ALL_MONITORS: c_int = 8;

pub const IPC_WATCH_ALL_TAGS: c_int = 16;

pub const IPC_WATCH_ARRANGGE = ((((((IPC_WATCH_MONITOR | IPC_WATCH_CLIENT) | IPC_WATCH_TAGS) | IPC_WATCH_ALL_MONITORS) | IPC_WATCH_ALL_TAGS) | IPC_WATCH_ALL_CLIENTS) | IPC_WATCH_LAST_OPEN_SURFACE) | IPC_WATCH_FOCUSING_CLIENT;

pub const IPC_WATCH_CLIENT: c_int = 2;

pub const IPC_WATCH_DEVICE: c_int = 1024;

pub const IPC_WATCH_FOCUSING_CLIENT: c_int = 512;

pub const IPC_WATCH_KB_LAYOUT: c_int = 128;

pub const IPC_WATCH_KEYMODE: c_int = 64;

pub const IPC_WATCH_LAST_OPEN_SURFACE: c_int = 256;

pub const IPC_WATCH_MONITOR: c_int = 1;

pub const IPC_WATCH_NONE: c_int = 0;

pub const IPC_WATCH_TAGS: c_int = 4;

pub const InputDevice = struct_InputDevice;

pub const KEYBOARD_MAX_KEYSYMS = @as(c_int, 8);

pub const KEY_TYPE_CODE: c_int = 0;

pub const KEY_TYPE_SYM: c_int = 1;

pub const KeyBinding = extern struct {
    mod: u32 = 0,
    keysymcode: KeySymCode = @import("std").mem.zeroes(KeySymCode),
    func: ?*const fn ([*c]const Arg) callconv(.c) i32 = null,
    arg: Arg = @import("std").mem.zeroes(Arg),
    mode: [28]u8 = @import("std").mem.zeroes([28]u8),
    iscommonmode: bool = false,
    isdefaultmode: bool = false,
    islockapply: bool = false,
    isreleaseapply: bool = false,
    ispassapply: bool = false,
    isallowconflict: bool = false,
    line_number: c_int = 0,
    file_index: c_int = 0,
};

pub const KeyMode = struct_KeyMode;

pub const KeySymCode = extern struct {
    keysym: xkb_keysym_t = 0,
    keycode: MultiKeycode = @import("std").mem.zeroes(MultiKeycode),
    type: i32 = 0,
    unresolved: bool = false,
};

pub const KeyboardGroup = struct_KeyboardGroup;

pub const KeyboardShortcutsInhibitor = struct_KeyboardShortcutsInhibitor;

pub const LEFT: c_int = 2;

pub const LastCursor = struct_LastCursor;

pub const LayerShell: c_int = 1;

pub const LayerSurface = struct_LayerSurface;

pub const Layout = struct_Layout;

pub const LayoutContext = struct_LayoutContext;

pub const LyrBar: c_int = 19;

pub const LyrBg: c_int = 0;

pub const LyrBlock: c_int = 18;

pub const LyrBlur: c_int = 1;

pub const LyrBottom: c_int = 2;

pub const LyrFadeOut: c_int = 15;

pub const LyrFloat: c_int = 5;

pub const LyrFullscreen: c_int = 7;

pub const LyrIMPopup: c_int = 17;

pub const LyrMaximize: c_int = 4;

pub const LyrOverlay: c_int = 8;

pub const LyrSpecialDim: c_int = 9;

pub const LyrSpecialFloat: c_int = 13;

pub const LyrSpecialFullscreen: c_int = 14;

pub const LyrSpecialMaximize: c_int = 11;

pub const LyrSpecialOverlay: c_int = 16;

pub const LyrSpecialTile: c_int = 10;

pub const LyrSpecialTop: c_int = 12;

pub const LyrTile: c_int = 3;

pub const LyrTop: c_int = 6;

pub const MODKEY = WLR_MODIFIER_ALT;

pub const MONOCLE: c_int = 3;

pub const MON_NEXT: c_int = -2;

pub const MON_PREV: c_int = -1;

pub const MOVE: c_int = 2;

pub const Monitor = struct_Monitor;

pub const MouseBinding = extern struct {
    mod: u32 = 0,
    button: u32 = 0,
    func: ?*const fn ([*c]const Arg) callconv(.c) i32 = null,
    arg: Arg = @import("std").mem.zeroes(Arg),
    mode: [28]u8 = @import("std").mem.zeroes([28]u8),
    iscommonmode: bool = false,
    isdefaultmode: bool = false,
    line_number: c_int = 0,
    file_index: c_int = 0,
};

pub const MultiKeycode = extern struct {
    keycode1: u32 = 0,
    keycode2: u32 = 0,
    keycode3: u32 = 0,
};

pub const NEXT: c_int = 1;

pub const NONE: c_int = 0;

pub const NUM_LAYERS: c_int = 20;

pub const NUM_TYPE_DEFAULT: c_int = 2;

pub const NUM_TYPE_MINUS: c_int = 0;

pub const NUM_TYPE_PLUS: c_int = 1;

pub const NetLast: c_int = 4;

pub const NetWMWindowTypeDialog: c_int = 0;

pub const NetWMWindowTypeSplash: c_int = 1;

pub const NetWMWindowTypeToolbar: c_int = 2;

pub const NetWMWindowTypeUtility: c_int = 3;

pub const OPAFADEIN: c_int = 6;

pub const OPAFADEOUT: c_int = 7;

pub const OPEN: c_int = 1;

pub const OVERCIRCLE_CURRENT_NEXT: c_int = 3;

pub const OVERCIRCLE_CURRENT_PREV: c_int = 2;

pub const OVERCIRCLE_NEXT: c_int = 1;

pub const OVERCIRCLE_PREV: c_int = 0;

pub const OVERVIEW: c_int = 8;

pub const OvLayoutItem = extern struct {
    c: [*c]Client = null,
    orig_w: f32 = 0,
    orig_h: f32 = 0,
    area: f32 = 0,
};

pub const OvPlacedRect = extern struct {
    x: f32 = 0,
    y: f32 = 0,
    w: f32 = 0,
    h: f32 = 0,
};

pub const OvPoint = extern struct {
    x: f32 = 0,
    y: f32 = 0,
};

pub const PERTAG_SLOTS = tag_num_MAX + @as(c_int, 1);

pub const PREV: c_int = 0;

pub const Pertag = struct_Pertag;

pub const PointerConstraint = struct_PointerConstraint;

pub const Popup = struct_Popup;

pub const RIGHT: c_int = 3;

pub const RIGHT_TILE: c_int = 10;

pub const ResizeOpts = struct_ResizeOpts;

pub const SCROLLER: c_int = 1;

pub const SHORTCUTS_INHIBIT_DISABLE: c_int = 0;

pub const SHORTCUTS_INHIBIT_ENABLE: c_int = 1;

pub const STATE_DISABLED: c_int = 2;

pub const STATE_ENABLED: c_int = 1;

pub const STATE_UNSPECIFIED: c_int = 0;

pub const SWIPE_DOWN: c_int = 1;

pub const SWIPE_LEFT: c_int = 2;

pub const SWIPE_RIGHT: c_int = 3;

pub const SWIPE_UP: c_int = 0;

pub const SW_ALL_MON: c_int = 2;

pub const SW_ALL_TAG: c_int = 1;

pub const SW_ASPECT_MAX = __helpers.div(@as(f32, 12.0), @as(f32, 5.0));

pub const SW_ASPECT_MIN = __helpers.div(@as(f32, 9.0), @as(f32, 16.0));

pub const SW_CURRENT_TAG: c_int = 0;

pub const SW_GAP = @as(c_int, 14);

pub const SW_MARGIN = @as(c_int, 28);

pub const SW_PAD = @as(c_int, 6);

pub const SW_PANEL_FRAC = @as(f32, 0.8);

pub const SW_TILE_FRAC = @as(f32, 0.25);

pub const ScrollerStackNode = struct_ScrollerStackNode;

pub const SessionLock = struct_SessionLock;

pub const Snapshot: c_int = 3;

pub const SnapshotMetadata = struct_SnapshotMetadata;

pub const Switch = struct_Switch;

pub const SwitchBinding = extern struct {
    fold: u32 = 0,
    func: ?*const fn ([*c]const Arg) callconv(.c) i32 = null,
    arg: Arg = @import("std").mem.zeroes(Arg),
    mode: [28]u8 = @import("std").mem.zeroes([28]u8),
    iscommonmode: bool = false,
    isdefaultmode: bool = false,
    line_number: c_int = 0,
    file_index: c_int = 0,
};

pub const TAG: c_int = 4;

pub const TAG0_MASK = @as(c_uint, 1) << @as(c_int, 31);

pub const TEARING_DISABLED: c_int = 0;

pub const TEARING_ENABLED: c_int = 1;

pub const TEARING_FULLSCREEN_ONLY: c_int = 2;

pub const TILE: c_int = 0;

pub const TOP_LEFT: c_int = 0;

pub const TOP_RIGHT: c_int = 1;

pub const TabBar: c_int = 7;

pub const Tablet = struct_Tablet;

pub const TabletPad = struct_TabletPad;

pub const TabletTool = struct_TabletTool;

pub const TagScrollerState = struct_TagScrollerState;

pub const UNDIR: c_int = 4;

pub const UNFOLD: c_int = 0;

pub const UNFORCE: c_int = 1;

pub const UP: c_int = 0;

pub const VERTICAL: c_int = 0;

pub const VERTICAL_DECK: c_int = 9;

pub const VERTICAL_FAIR: c_int = 13;

pub const VERTICAL_GRID: c_int = 8;

pub const VERTICAL_SCROLLER: c_int = 6;

pub const VERTICAL_TILE: c_int = 7;

pub const WLR_USE_UNSTABLE = @as(c_int, 1);

pub const X11: c_int = 2;

pub const XDGShell: c_int = 0;

pub const XdgImPopup: c_int = 5;

pub const XdgPopup: c_int = 4;

pub const __ACWM_BAR_BAR_H__ = "";

pub const __ACWM_COMMON_SCENE_NODE_H__ = @as(c_int, 1);

pub const __ACWM_COMMON_TYPES_H__ = @as(c_int, 1);

pub const __ACWM_CONFIG_WATCHER_H__ = @as(c_int, 1);

pub const __ACWM_C_TRANSLATION_UNIT_H__ = "";

pub const __ACWM_SERVER_H__ = @as(c_int, 1);

pub const __ANIMATION_CLIENT_H__ = @as(c_int, 1);

pub const __ANIMATION_COMMON_H__ = @as(c_int, 1);

pub const __BIND_H__ = @as(c_int, 1);

pub const __COMMON_UTIL_H__ = @as(c_int, 1);

pub const __CONFIG_INTERNAL_H__ = @as(c_int, 1);

pub const __CONFIG_PARSE_H__ = @as(c_int, 1);

pub const __CONFIG_PRESET_H__ = @as(c_int, 1);

pub const __DEVICE_H__ = "";

pub const __DWINDLE_H__ = "";

pub const __EXT_PROTOCOL_FOREIGN_TOPLEVEL_H__ = @as(c_int, 1);

pub const __EXT_PROTOCOL_HDR_H__ = @as(c_int, 1);

pub const __EXT_PROTOCOL_TEARING_H__ = @as(c_int, 1);

pub const __EXT_PROTOCOL_TEXT_INPUT_H__ = @as(c_int, 1);

pub const __EXT_PROTOCOL_WORKSPACE_H__ = @as(c_int, 1);

pub const __EXT_PROTOCOL_XDG_ACTIVATION_H__ = @as(c_int, 1);

pub const __EXT_PROTOCOL_XDG_OUTPUT_H__ = @as(c_int, 1);

pub const __HORIZONTAL_H__ = "";

pub const __INPUT_POINTER_H__ = "";

pub const __INPUT_SWITCH_H__ = @as(c_int, 1);

pub const __INPUT_TABLET_H__ = @as(c_int, 1);

pub const __INPUT_TRACKPAD_H__ = @as(c_int, 1);

pub const __KEYBOARD_H__ = "";

pub const __LAYOUT_LAYOUT_H__ = @as(c_int, 1);

pub const __LAYOUT_OVERVIEW_H__ = @as(c_int, 1);

pub const __LAYOUT_SCROLL_H__ = @as(c_int, 1);

pub const __LAYOUT_VERTICAL_H__ = @as(c_int, 1);

pub const __MANAGE_CLIENT_H__ = @as(c_int, 1);

pub const __MANAGE_LAYER_H__ = @as(c_int, 1);

pub const __MANAGE_MISC_H__ = @as(c_int, 1);

pub const __MANAGE_MONITOR_H__ = @as(c_int, 1);

pub const __MANAGE_XWAYLAND_PRIMARY_H__ = "";

pub const __SWITCHER_SWITCHER_H__ = @as(c_int, 1);

pub const __TOUCH_H__ = "";

pub const ___IPC_H__ = "";

pub const acwm_animation = struct_acwm_animation;

pub const acwm_dim_buffer = struct_acwm_dim_buffer;

pub const acwm_input_method_popup = struct_acwm_input_method_popup;

pub const acwm_input_method_relay = struct_acwm_input_method_relay;

pub const acwm_opacity_animation = struct_acwm_opacity_animation;

pub const acwm_text_buffer = struct_acwm_text_buffer;

pub const acwm_text_measure = struct_acwm_text_measure;

pub const acwm_xdg_activation_token = struct_acwm_xdg_activation_token;

pub const animation_type = enum_animation_type;

pub const default_jump_labels: [*c]const u8 = @extern([*c]const u8, .{
    .name = "default_jump_labels",
});

pub const dvec2 = struct_dvec2;

pub const enum_animation_type = c_int;

pub const enum_ipc_watch_type = c_uint;

pub const enum_render_bit_depth = c_uint;

pub const enum_seat_config_shortcuts_inhibit = c_uint;

pub const enum_tearing_mode = c_uint;

pub const ipc_client_state = struct_ipc_client_state;

pub const ipc_watch_client = struct_ipc_watch_client;

pub const ipc_watch_type = enum_ipc_watch_type;

pub const ivec2 = struct_ivec2;

pub const jump_label_node_H = "";

pub const render_bit_depth = enum_render_bit_depth;

pub const seat_config_shortcuts_inhibit = enum_seat_config_shortcuts_inhibit;

pub const struct_AcwmBar = extern struct {
    mon: [*c]Monitor = null,
    tree: [*c]struct_wlr_scene_tree = null,
    bg: [*c]struct_wlr_scene_rect = null,
    tags: [*c][*c]AcwmJumpLabel = null,
    tag_btns: [*c]BarButton = null,
    tag_count: i32 = 0,
    battery: [*c]AcwmJumpLabel = null,
    clock: [*c]AcwmJumpLabel = null,
    tray_icons: [*c]BarTrayIcon = null,
    tray_icon_count: i32 = 0,
    tray_icon_capacity: i32 = 0,
};

pub const struct_AcwmBarDecoration = extern struct {
    type: u32 = 0,
    is_tab: bool = false,
    scene: [*c]struct_wlr_scene_tree = null,
    border: [*c]struct_wlr_scene_rect = null,
    bg: [*c]struct_wlr_scene_rect = null,
    scene_buffer: [*c]struct_wlr_scene_buffer = null,
    buffer: [*c]struct_acwm_text_buffer = null,
    node_data: ?*anyopaque = null,
    measure: struct_acwm_text_measure = @import("std").mem.zeroes(struct_acwm_text_measure),
    fg_color: [4]f32 = @import("std").mem.zeroes([4]f32),
    bg_color: [4]f32 = @import("std").mem.zeroes([4]f32),
    focus_fg_color: [4]f32 = @import("std").mem.zeroes([4]f32),
    focus_bg_color: [4]f32 = @import("std").mem.zeroes([4]f32),
    border_color: [4]f32 = @import("std").mem.zeroes([4]f32),
    border_width: i32 = 0,
    corner_radius: i32 = 0,
    padding_x: i32 = 0,
    padding_y: i32 = 0,
    font_desc: [*c]u8 = null,
    target_width: i32 = 0,
    target_height: i32 = 0,
    cached_text: [*c]u8 = null,
    cached_font_desc: [*c]u8 = null,
    cached_scale: f32 = 0,
    cached_fg_color: [4]f32 = @import("std").mem.zeroes([4]f32),
    cached_focused: bool = false,
    cached_clip_pixel_w: i32 = 0,
    surface_pixel_w: i32 = 0,
    surface_pixel_h: i32 = 0,
    focused: bool = false,
    last_text: [*c]u8 = null,
    last_scale: f32 = 0,
    text_logical_w: i32 = 0,
    text_logical_h: i32 = 0,
    logical_width: i32 = 0,
    logical_height: i32 = 0,
    close_buffer: [*c]struct_wlr_scene_buffer = null,
    close_texture: [*c]struct_acwm_text_buffer = null,
    close_enabled: bool = false,
    close_hover: bool = false,
    close_size: i32 = 0,
    close_margin: i32 = 0,
    close_color: [4]f32 = @import("std").mem.zeroes([4]f32),
    close_hover_color: [4]f32 = @import("std").mem.zeroes([4]f32),
    close_x_color: [4]f32 = @import("std").mem.zeroes([4]f32),
    close_cached_size: i32 = 0,
    close_cached_scale: f32 = 0,
    close_cached_hover: bool = false,
    close_cached_valid: bool = false,
};

pub const struct_AcwmDimNode = extern struct {
    scene_buffer: [*c]struct_wlr_scene_buffer = null,
    buffer: [*c]struct_acwm_dim_buffer = null,
    color: [4]f32 = @import("std").mem.zeroes([4]f32),
};

pub const struct_AcwmJumpLabel = extern struct {
    scene: [*c]struct_wlr_scene_tree = null,
    border: [*c]struct_wlr_scene_rect = null,
    bg: [*c]struct_wlr_scene_rect = null,
    scene_buffer: [*c]struct_wlr_scene_buffer = null,
    buffer: [*c]struct_acwm_text_buffer = null,
    measure: struct_acwm_text_measure = @import("std").mem.zeroes(struct_acwm_text_measure),
    fg_color: [4]f32 = @import("std").mem.zeroes([4]f32),
    bg_color: [4]f32 = @import("std").mem.zeroes([4]f32),
    focus_fg_color: [4]f32 = @import("std").mem.zeroes([4]f32),
    focus_bg_color: [4]f32 = @import("std").mem.zeroes([4]f32),
    border_color: [4]f32 = @import("std").mem.zeroes([4]f32),
    border_width: i32 = 0,
    corner_radius: i32 = 0,
    padding_x: i32 = 0,
    padding_y: i32 = 0,
    font_desc: [*c]u8 = null,
    cached_text: [*c]u8 = null,
    cached_font_desc: [*c]u8 = null,
    cached_scale: f32 = 0,
    cached_fg_color: [4]f32 = @import("std").mem.zeroes([4]f32),
    cached_focused: bool = false,
    surface_pixel_w: i32 = 0,
    surface_pixel_h: i32 = 0,
    focused: bool = false,
    text_logical_w: i32 = 0,
    text_logical_h: i32 = 0,
    logical_width: i32 = 0,
    logical_height: i32 = 0,
};

pub const struct_AcwmSceneNode = extern struct {
    type: u32 = 0,
    owner: ?*anyopaque = null,
    ignore_hit: bool = false,
    destroy: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
};

pub const struct_AcwmServer = extern struct {
    display: ?*struct_wl_display = null,
    event_loop: ?*struct_wl_event_loop = null,
    backend: [*c]struct_wlr_backend = null,
    headless_backend: [*c]struct_wlr_backend = null,
    pending_headless_output_name: [*c]const u8 = null,
    scene: [*c]struct_wlr_scene = null,
    layers: [20][*c]struct_wlr_scene_tree = @import("std").mem.zeroes([20][*c]struct_wlr_scene_tree),
    layers_wrap: [20][*c]struct_wlr_scene_tree = @import("std").mem.zeroes([20][*c]struct_wlr_scene_tree),
    renderer: [*c]struct_wlr_renderer = null,
    allocator: [*c]struct_wlr_allocator = null,
    compositor: [*c]struct_wlr_compositor = null,
    xdg_shell: [*c]struct_wlr_xdg_shell = null,
    decoration_manager: [*c]struct_wlr_xdg_decoration_manager_v1 = null,
    clients: struct_wl_list = @import("std").mem.zeroes(struct_wl_list),
    focus_stack: struct_wl_list = @import("std").mem.zeroes(struct_wl_list),
    fadeout_clients: struct_wl_list = @import("std").mem.zeroes(struct_wl_list),
    fadeout_layers: struct_wl_list = @import("std").mem.zeroes(struct_wl_list),
    idle_notifier: [*c]struct_wlr_idle_notifier_v1 = null,
    idle_inhibit_manager: [*c]struct_wlr_idle_inhibit_manager_v1 = null,
    layer_shell: [*c]struct_wlr_layer_shell_v1 = null,
    output_manager: [*c]struct_wlr_output_manager_v1 = null,
    virtual_keyboard_manager: [*c]struct_wlr_virtual_keyboard_manager_v1 = null,
    keyboard_shortcuts_inhibit: [*c]struct_wlr_keyboard_shortcuts_inhibit_manager_v1 = null,
    virtual_pointer_manager: [*c]struct_wlr_virtual_pointer_manager_v1 = null,
    power_manager: [*c]struct_wlr_output_power_manager_v1 = null,
    ext_image_copy_capture_manager: [*c]struct_wlr_ext_image_copy_capture_manager_v1 = null,
    pointer_gestures: [*c]struct_wlr_pointer_gestures_v1 = null,
    drm_lease_manager: [*c]struct_wlr_drm_lease_v1_manager = null,
    print_status_manager: ?*struct_acwm_print_status_manager_356 = null,
    cursor: [*c]struct_wlr_cursor = null,
    cursor_manager: [*c]struct_wlr_xcursor_manager = null,
    session: [*c]struct_wlr_session = null,
    root_bg: [*c]struct_wlr_scene_rect = null,
    session_lock_manager: [*c]struct_wlr_session_lock_manager_v1 = null,
    locked_bg: [*c]struct_wlr_scene_rect = null,
    current_lock: [*c]struct_wlr_session_lock_v1 = null,
    drag_icon: [*c]struct_wlr_scene_tree = null,
    cursor_shape_manager: [*c]struct_wlr_cursor_shape_manager_v1 = null,
    pointer_constraints: [*c]struct_wlr_pointer_constraints_v1 = null,
    relative_pointer_manager: [*c]struct_wlr_relative_pointer_manager_v1 = null,
    active_constraint: [*c]struct_wlr_pointer_constraint_v1 = null,
    foreign_toplevel_manager: [*c]struct_wlr_foreign_toplevel_manager_v1 = null,
    tearing_control: [*c]struct_wlr_tearing_control_manager_v1 = null,
    tearing_new_object_listener: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    input_method_manager: [*c]struct_wlr_input_method_manager_v2 = null,
    text_input_manager: [*c]struct_wlr_text_input_manager_v3 = null,
    input_method_relay: [*c]struct_acwm_input_method_relay = null,
    ext_workspace_manager: [*c]struct_wlr_ext_workspace_manager_v1 = null,
    ext_workspace_commit_listener: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    seat: [*c]struct_wlr_seat = null,
    keyboard_group: [*c]KeyboardGroup = null,
    last_active_keyboard: [*c]struct_wlr_keyboard = null,
    input_devices: struct_wl_list = @import("std").mem.zeroes(struct_wl_list),
    seat_devices: struct_wl_list = @import("std").mem.zeroes(struct_wl_list),
    standalone_keyboards: struct_wl_list = @import("std").mem.zeroes(struct_wl_list),
    virtual_keyboards: struct_wl_list = @import("std").mem.zeroes(struct_wl_list),
    keyboard_shortcut_inhibitors: struct_wl_list = @import("std").mem.zeroes(struct_wl_list),
    cursor_mode: u32 = 0,
    tablet_manager: [*c]struct_wlr_tablet_manager_v2 = null,
    tablets: struct_wl_list = @import("std").mem.zeroes(struct_wl_list),
    tablet_pads: struct_wl_list = @import("std").mem.zeroes(struct_wl_list),
    tablet_tool_axis_listener: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    tablet_tool_button_listener: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    tablet_tool_proximity_listener: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    tablet_tool_tip_listener: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    touch_points: struct_wl_list = @import("std").mem.zeroes(struct_wl_list),
    cursor_touch_down_listener: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    cursor_touch_up_listener: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    cursor_touch_cancel_listener: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    cursor_touch_motion_listener: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    cursor_touch_frame_listener: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    grab_client: [*c]Client = null,
    drop_client: [*c]Client = null,
    resize_edge: u32 = 0,
    hover_resize_edge: u32 = 0,
    hover_resize_floating: bool = false,
    grab_is_border_resize: bool = false,
    grab_offset_x: i32 = 0,
    grab_offset_y: i32 = 0,
    grab_pointer_x: f64 = 0,
    grab_pointer_y: f64 = 0,
    drag_begin_cursor_x: i32 = 0,
    drag_begin_cursor_y: i32 = 0,
    start_drag_window: bool = false,
    last_apply_drag_time: u32 = 0,
    group_bar_drag_pending: bool = false,
    group_bar_drag_client: [*c]Client = null,
    group_bar_drag_x: f64 = 0,
    group_bar_drag_y: f64 = 0,
    group_bar_hover: [*c]AcwmBarDecoration = null,
    drop_to_group: bool = false,
    output_layout: [*c]struct_wlr_output_layout = null,
    scene_geometry: struct_wlr_box = @import("std").mem.zeroes(struct_wlr_box),
    monitors: struct_wl_list = @import("std").mem.zeroes(struct_wl_list),
    selected_monitor: [*c]Monitor = null,
    scene_layout: ?*struct_wlr_scene_output_layout = null,
    enable_gaps: i32 = 0,
    axis_apply_time: u32 = 0,
    axis_apply_dir: i32 = 0,
    scroller_focus_lock: i32 = 0,
    gesture_drive_mon: [*c]struct_Monitor = null,
    gesture_drive_active: bool = false,
    swipe_fingers: u32 = 0,
    swipe_dx: f64 = 0,
    swipe_dy: f64 = 0,
    render_border: bool = false,
    chvt_backup_tag: u32 = 0,
    allow_frame_scheduling: bool = false,
    chvt_backup_monitor_name: [32]u8 = @import("std").mem.zeroes([32]u8),
    cursor_hidden: bool = false,
    tag_combo: bool = false,
    cli_config_path: [1024]u8 = @import("std").mem.zeroes([1024]u8),
    active_capture_count: c_int = 0,
    cli_debug_log: bool = false,
    last_hold_keycode: u32 = 0,
    tagmask: u32 = 0,
    next_client_id: u32 = 0,
    session_locked: i32 = 0,
    locked_modifiers: u32 = 0,
    exclusive_focus: ?*anyopaque = null,
    child_pid: pid_t = 0,
    baked_points_move: [*c]struct_dvec2 = null,
    baked_points_open: [*c]struct_dvec2 = null,
    baked_points_tag: [*c]struct_dvec2 = null,
    baked_points_close: [*c]struct_dvec2 = null,
    baked_points_focus: [*c]struct_dvec2 = null,
    baked_points_opafadein: [*c]struct_dvec2 = null,
    baked_points_opafadeout: [*c]struct_dvec2 = null,
    hide_cursor_source: ?*struct_wl_event_source = null,
    keep_idle_inhibit_source: ?*struct_wl_event_source = null,
    idle_check_source: ?*struct_wl_event_source = null,
    last_activity_ms: i64 = 0,
    idle_triggered: bool = false,
    idle_inhibited: bool = false,
    key_mode: KeyMode = @import("std").mem.zeroes(KeyMode),
    print_status_signal: struct_wl_signal = @import("std").mem.zeroes(struct_wl_signal),
    print_status_listener: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    cursor_axis_listener: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    cursor_button_listener: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    cursor_frame_listener: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    cursor_motion_listener: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    cursor_motion_absolute_listener: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    gpu_reset_listener: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    recreate_renderer_source: ?*struct_wl_event_source = null,
    layout_change_listener: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    new_idle_inhibitor_listener: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    new_input_device_listener: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    new_virtual_keyboard_listener: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    new_virtual_pointer_listener: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    new_pointer_constraint_listener: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    new_output_listener: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    new_xdg_toplevel_listener: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    new_xdg_popup_listener: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    new_xdg_decoration_listener: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    new_layer_surface_listener: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    output_manager_apply_listener: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    output_manager_test_listener: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    output_power_manager_set_mode_listener: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    ext_image_copy_capture_manager_new_session_listener: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    request_cursor_listener: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    request_set_psel_listener: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    request_set_sel_listener: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    request_set_cursor_shape_listener: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    request_start_drag_listener: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    start_drag_listener: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    new_session_lock_listener: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    drm_lease_request_listener: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    keyboard_shortcuts_inhibit_new_inhibitor_listener: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    last_cursor_surface_destroy_listener: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    ext_foreign_toplevel_image_capture_source_manager: [*c]struct_wlr_ext_foreign_toplevel_image_capture_source_manager_v1 = null,
    new_foreign_toplevel_capture_listener: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    foreign_toplevel_list: [*c]struct_wlr_ext_foreign_toplevel_list_v1 = null,
    xwayland: [*c]struct_wlr_xwayland = null,
    sync_keymap: ?*struct_wl_event_source = null,
    new_xwayland_surface_listener: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    xwayland_ready_listener: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
};

pub const struct_AcwmTrayItem_366 = opaque {};

pub const struct_AcwmXDGOutput = extern struct {
    link: struct_wl_list = @import("std").mem.zeroes(struct_wl_list),
    wlr_output: [*c]struct_wlr_output = null,
    layout_output: [*c]struct_wlr_output_layout_output = null,
    layout_output_destroy: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    resources: struct_wl_list = @import("std").mem.zeroes(struct_wl_list),
    unnamed_0: struct_unnamed_398 = @import("std").mem.zeroes(struct_unnamed_398),
    last_lx: i32 = 0,
    last_ly: i32 = 0,
    last_lw: i32 = 0,
    last_lh: i32 = 0,
    sent: bool = false,
    last_px: i32 = 0,
    last_py: i32 = 0,
    last_pw: i32 = 0,
    last_ph: i32 = 0,
    xwl_sent: bool = false,
};

pub const struct_AcwmXDGOutputResource = extern struct {
    resource: [*c]struct_wl_resource = null,
    link: struct_wl_list = @import("std").mem.zeroes(struct_wl_list),
};

pub const struct_Arg = extern struct {
    i: i32 = 0,
    i2: i32 = 0,
    f: f32 = 0,
    f2: f32 = 0,
    v: [*c]u8 = null,
    v2: [*c]u8 = null,
    v3: [*c]u8 = null,
    ui: u32 = 0,
    ui2: u32 = 0,
    tc: [*c]Client = null,
};

pub const struct_BarButton = extern struct {
    type: u32 = 0,
    tag: i32 = 0,
    item: ?*anyopaque = null,
};

pub const struct_BarTrayIcon = extern struct {
    btn: BarButton = @import("std").mem.zeroes(BarButton),
    item: ?*struct_AcwmTrayItem_366 = null,
    node: [*c]struct_wlr_scene_buffer = null,
};

pub const struct_Client = extern struct {
    type: u32 = 0,
    geom: struct_wlr_box = @import("std").mem.zeroes(struct_wlr_box),
    pending: struct_wlr_box = @import("std").mem.zeroes(struct_wlr_box),
    float_geom: struct_wlr_box = @import("std").mem.zeroes(struct_wlr_box),
    animainit_geom: struct_wlr_box = @import("std").mem.zeroes(struct_wlr_box),
    overview_backup_geom: struct_wlr_box = @import("std").mem.zeroes(struct_wlr_box),
    current: struct_wlr_box = @import("std").mem.zeroes(struct_wlr_box),
    drag_begin_geom: struct_wlr_box = @import("std").mem.zeroes(struct_wlr_box),
    mon: [*c]Monitor = null,
    scene: [*c]struct_wlr_scene_tree = null,
    border: [*c]struct_wlr_scene_rect = null,
    droparea: [*c]struct_wlr_scene_rect = null,
    splitindicator: [4][*c]struct_wlr_scene_rect = @import("std").mem.zeroes([4][*c]struct_wlr_scene_rect),
    shadow: [*c]struct_wlr_scene_shadow = null,
    shield: [*c]struct_wlr_scene_rect = null,
    blur: [*c]struct_wlr_scene_blur = null,
    scene_surface: [*c]struct_wlr_scene_tree = null,
    image_capture_tree: [*c]struct_wlr_scene_tree = null,
    image_capture_scene: [*c]struct_wlr_scene = null,
    image_capture_source: [*c]struct_wlr_ext_image_capture_source_v1 = null,
    image_capture_scene_surface: [*c]struct_wlr_scene_surface = null,
    overview_scene_surface: [*c]struct_wlr_scene_tree = null,
    jump_label_node: [*c]AcwmJumpLabel = null,
    dim_node: [*c]AcwmDimNode = null,
    link: struct_wl_list = @import("std").mem.zeroes(struct_wl_list),
    flink: struct_wl_list = @import("std").mem.zeroes(struct_wl_list),
    fadeout_link: struct_wl_list = @import("std").mem.zeroes(struct_wl_list),
    surface: union_unnamed_368 = @import("std").mem.zeroes(union_unnamed_368),
    commit: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    map: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    maximize: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    minimize: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    unmap: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    destroy: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    set_title: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    fullscreen: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    activate: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    associate: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    dissociate: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    configure: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    set_hints: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    set_geometry: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    commmitx11: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    xwl_root_buffer: [*c]struct_wlr_scene_buffer = null,
    xwayland_scale: f32 = 0,
    xwl_clip: struct_wlr_box = @import("std").mem.zeroes(struct_wlr_box),
    xwl_clip_active: bool = false,
    xwl_req_x: i32 = 0,
    xwl_req_y: i32 = 0,
    xwl_req_w: i32 = 0,
    xwl_req_h: i32 = 0,
    xwl_req_valid: bool = false,
    bw: u32 = 0,
    tags: u32 = 0,
    oldtags: u32 = 0,
    dirty: bool = false,
    xdg_geo_x: i32 = 0,
    xdg_geo_y: i32 = 0,
    configure_serial: u32 = 0,
    foreign_toplevel: [*c]struct_wlr_foreign_toplevel_handle_v1 = null,
    isfloating: i32 = 0,
    isurgent: i32 = 0,
    isfullscreen: i32 = 0,
    isfakefullscreen: i32 = 0,
    need_float_size_reduce: i32 = 0,
    isminimized: i32 = 0,
    isoverlay: i32 = 0,
    no_size_hint: i32 = 0,
    ignore_maximize: i32 = 0,
    ignore_minimize: i32 = 0,
    idleinhibit_when_focus: i32 = 0,
    vrr_only_fullscreen: i32 = 0,
    force_render: i32 = 0,
    activation_bypass: i32 = 0,
    ismaximizescreen: i32 = 0,
    overview_backup_bw: i32 = 0,
    fullscreen_backup_x: i32 = 0,
    fullscreen_backup_y: i32 = 0,
    fullscreen_backup_w: i32 = 0,
    fullscreen_backup_h: i32 = 0,
    overview_isfullscreenbak: i32 = 0,
    overview_ismaximizescreenbak: i32 = 0,
    overview_isfloatingbak: i32 = 0,
    ov_card_tree: [*c]struct_wlr_scene_tree = null,
    ov_card_surfaces: struct_wl_list = @import("std").mem.zeroes(struct_wl_list),
    decoration: [*c]struct_wlr_xdg_toplevel_decoration_v1 = null,
    foreign_activate_request: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    foreign_fullscreen_request: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    foreign_close_request: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    foreign_destroy: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    foreign_minimize_request: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    foreign_maximize_request: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    set_decoration_mode: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    destroy_decoration: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    animation_type_open: i32 = 0,
    animation_type_close: i32 = 0,
    is_in_scratchpad: i32 = 0,
    iscustomsize: i32 = 0,
    iscustompos: i32 = 0,
    iscustom_scroller_proportion: i32 = 0,
    iscustom_scroller_proportion_single: i32 = 0,
    isglobal: i32 = 0,
    no_border: i32 = 0,
    no_shadow: i32 = 0,
    no_radius: i32 = 0,
    no_animation: i32 = 0,
    isopensilent: i32 = 0,
    istagsilent: i32 = 0,
    iskilling: i32 = 0,
    isnamedscratchpad: i32 = 0,
    shield_when_capture: i32 = 0,
    is_pending_open_animation: bool = false,
    is_restoring_from_ov: bool = false,
    scroller_proportion: f32 = 0,
    scroller_stack_proportion: f32 = 0,
    scroller_old_stack_proportion: f32 = 0,
    need_output_flush: bool = false,
    animation: struct_acwm_animation = @import("std").mem.zeroes(struct_acwm_animation),
    opacity_animation: struct_acwm_opacity_animation = @import("std").mem.zeroes(struct_acwm_opacity_animation),
    isterm: i32 = 0,
    no_swallow: i32 = 0,
    allow_csd: i32 = 0,
    force_fakemaximize: i32 = 0,
    force_tiled_state: i32 = 0,
    pid: pid_t = 0,
    swallowdby: [*c]Client = null,
    swallowing: [*c]Client = null,
    is_clip_to_hide: bool = false,
    drag_to_tile: bool = false,
    scratchpad_switching_mon: bool = false,
    scratchpad_tagin: bool = false,
    fake_no_border: bool = false,
    no_focus: i32 = 0,
    no_fade_in: i32 = 0,
    no_fade_out: i32 = 0,
    no_force_center: i32 = 0,
    isunglobal: i32 = 0,
    focused_opacity: f32 = 0,
    unfocused_opacity: f32 = 0,
    oldmonname: [128]u8 = @import("std").mem.zeroes([128]u8),
    no_blur: i32 = 0,
    blur_opacity: f32 = 0,
    ext_foreign_toplevel: [*c]struct_wlr_ext_foreign_toplevel_handle_v1 = null,
    master_mfact_per: f64 = 0,
    master_inner_per: f64 = 0,
    stack_inner_per: f64 = 0,
    master_size_weight: f64 = 0,
    stack_size_weight: f64 = 0,
    old_master_mfact_per: f64 = 0,
    old_master_inner_per: f64 = 0,
    old_stack_inner_per: f64 = 0,
    old_scroller_pproportion: f64 = 0,
    ismaster: bool = false,
    old_ismaster: bool = false,
    cursor_in_upper_half: bool = false,
    cursor_in_left_half: bool = false,
    isleftstack: bool = false,
    tearing_hint: i32 = 0,
    force_tearing: i32 = 0,
    confine_pointer: i32 = 0,
    allow_shortcuts_inhibit: i32 = 0,
    scroller_proportion_single: f32 = 0,
    isfocusing: bool = false,
    jump_char: u8 = 0,
    jump_keycodes: MultiKeycode = @import("std").mem.zeroes(MultiKeycode),
    enable_drop_area_draw: bool = false,
    drop_direction: i32 = 0,
    drag_tile_float_backup_geom: struct_wlr_box = @import("std").mem.zeroes(struct_wlr_box),
    grid_col_per: f32 = 0,
    grid_row_per: f32 = 0,
    old_grid_col_per: f32 = 0,
    old_grid_row_per: f32 = 0,
    grid_col_idx: i32 = 0,
    grid_row_idx: i32 = 0,
    id: u32 = 0,
    group_bar: [*c]AcwmBarDecoration = null,
    group_prev: [*c]Client = null,
    group_next: [*c]Client = null,
    is_group_focus: bool = false,
    tab_bar: [*c]AcwmBarDecoration = null,
    tab_prev: [*c]Client = null,
    tab_next: [*c]Client = null,
    is_tab_focus: bool = false,
    is_tab_hidden: bool = false,
    tag_visible: bool = false,
    snapshot_temp_visible: bool = false,
    is_surface_hidden: bool = false,
};

pub const struct_DwindleNode = extern struct {
    is_split: bool = false,
    split_h: bool = false,
    split_locked: bool = false,
    custom_leaf_split_h: bool = false,
    ratio: f32 = 0,
    drag_init_ratio: f32 = 0,
    container_x: i32 = 0,
    container_y: i32 = 0,
    container_w: i32 = 0,
    container_h: i32 = 0,
    parent: [*c]DwindleNode = null,
    first: [*c]DwindleNode = null,
    second: [*c]DwindleNode = null,
    client: [*c]Client = null,
};

pub const struct_InputDevice = extern struct {
    link: struct_wl_list = @import("std").mem.zeroes(struct_wl_list),
    wlr_device: [*c]struct_wlr_input_device = null,
    libinput_device: ?*struct_libinput_device = null,
    destroy_listener: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    device_data: ?*anyopaque = null,
    standalone: bool = false,
    key_watch: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
};

pub const struct_KeyMode = extern struct {
    mode: [28]u8 = @import("std").mem.zeroes([28]u8),
    isdefault: bool = false,
};

pub const struct_KeyboardGroup = extern struct {
    wlr_group: [*c]struct_wlr_keyboard_group = null,
    keyboard: [*c]struct_wlr_keyboard = null,
    virtual_keyboard: [*c]struct_wlr_keyboard = null,
    prev_seat_keyboard: [*c]struct_wlr_keyboard = null,
    nsyms: i32 = 0,
    keysyms: [8]xkb_keysym_t = @import("std").mem.zeroes([8]xkb_keysym_t),
    mods: u32 = 0,
    keycode: u32 = 0,
    key_repeat_source: ?*struct_wl_event_source = null,
    modifiers: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    key: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    destroy: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    layout_index: u32 = 0,
    link: struct_wl_list = @import("std").mem.zeroes(struct_wl_list),
};

pub const struct_KeyboardShortcutsInhibitor = extern struct {
    inhibitor: [*c]struct_wlr_keyboard_shortcuts_inhibitor_v1 = null,
    destroy: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    link: struct_wl_list = @import("std").mem.zeroes(struct_wl_list),
};

pub const struct_LastCursor = extern struct {
    shape: enum_wp_cursor_shape_device_v1_shape = @import("std").mem.zeroes(enum_wp_cursor_shape_device_v1_shape),
    surface: [*c]struct_wlr_surface = null,
    hotspot_x: i32 = 0,
    hotspot_y: i32 = 0,
};

pub const struct_LayerSurface = extern struct {
    type: u32 = 0,
    geom: struct_wlr_box = @import("std").mem.zeroes(struct_wlr_box),
    current: struct_wlr_box = @import("std").mem.zeroes(struct_wlr_box),
    pending: struct_wlr_box = @import("std").mem.zeroes(struct_wlr_box),
    animainit_geom: struct_wlr_box = @import("std").mem.zeroes(struct_wlr_box),
    mon: [*c]Monitor = null,
    scene: [*c]struct_wlr_scene_tree = null,
    popups: [*c]struct_wlr_scene_tree = null,
    shield: [*c]struct_wlr_scene_rect = null,
    shadow: [*c]struct_wlr_scene_shadow = null,
    blur: [*c]struct_wlr_scene_blur = null,
    scene_layer: [*c]struct_wlr_scene_layer_surface_v1 = null,
    link: struct_wl_list = @import("std").mem.zeroes(struct_wl_list),
    fadeout_link: struct_wl_list = @import("std").mem.zeroes(struct_wl_list),
    mapped: i32 = 0,
    layer_surface: [*c]struct_wlr_layer_surface_v1 = null,
    destroy: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    map: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    unmap: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    surface_commit: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    animation: struct_acwm_animation = @import("std").mem.zeroes(struct_acwm_animation),
    dirty: bool = false,
    no_blur: i32 = 0,
    no_animation: i32 = 0,
    no_shadow: i32 = 0,
    animation_type_open: i32 = 0,
    animation_type_close: i32 = 0,
    shield_when_capture: bool = false,
    need_output_flush: bool = false,
    being_unmapped: bool = false,
};

pub const struct_Layout = extern struct {
    symbol: [*c]const u8 = null,
    arrange: ?*const fn ([*c]Monitor) callconv(.c) void = null,
    predict: ?*const fn (m: [*c]Monitor, c: [*c]Client, out: [*c]struct_wlr_box) callconv(.c) bool = null,
    name: [*c]const u8 = null,
    id: u32 = 0,
};

pub const struct_LayoutContext = extern struct {
    probe: [*c]Client = null,
    out: [*c]struct_wlr_box = null,
};

pub const struct_Monitor = extern struct {
    link: struct_wl_list = @import("std").mem.zeroes(struct_wl_list),
    wlr_output: [*c]struct_wlr_output = null,
    scene_output: [*c]struct_wlr_scene_output = null,
    pending: struct_wlr_output_state = @import("std").mem.zeroes(struct_wlr_output_state),
    frame: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    destroy: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    request_state: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    destroy_lock_surface: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    lock_surface: [*c]struct_wlr_session_lock_surface_v1 = null,
    skip_frame_timeout: ?*struct_wl_event_source = null,
    m: struct_wlr_box = @import("std").mem.zeroes(struct_wlr_box),
    w: struct_wlr_box = @import("std").mem.zeroes(struct_wlr_box),
    layers: [4]struct_wl_list = @import("std").mem.zeroes([4]struct_wl_list),
    seltags: u32 = 0,
    tagset: [2]u32 = @import("std").mem.zeroes([2]u32),
    skiping_frame: bool = false,
    resizing_count_pending: u32 = 0,
    resizing_count_current: u32 = 0,
    gappih: i32 = 0,
    gappiv: i32 = 0,
    gappoh: i32 = 0,
    gappov: i32 = 0,
    special_gappih: i32 = 0,
    special_gappiv: i32 = 0,
    special_gappoh: i32 = 0,
    special_gappov: i32 = 0,
    pertag: [*c]Pertag = null,
    ovbk_current_tagset: u32 = 0,
    ovbk_prev_tagset: u32 = 0,
    sel: [*c]Client = null,
    prevsel: [*c]Client = null,
    isoverview: i32 = 0,
    is_jump_mode: i32 = 0,
    is_in_hotarea: i32 = 0,
    ov_normal_mode: i32 = 0,
    ov_tab_layout: i32 = 0,
    only_sleep: i32 = 0,
    special_empty_view: bool = false,
    visible_clients: u32 = 0,
    visible_tiling_clients: u32 = 0,
    visible_scroll_tiling_clients: u32 = 0,
    visible_fake_tiling_clients: u32 = 0,
    hide_clients: u32 = 0,
    blur: [*c]struct_wlr_scene_optimized_blur = null,
    special_dim_rect: [*c]struct_wlr_scene_rect = null,
    last_open_surface: [256]u8 = @import("std").mem.zeroes([256]u8),
    ext_group: [*c]struct_wlr_ext_workspace_group_handle_v1 = null,
    iscleanuping: bool = false,
    carousel_anim_dir: i8 = 0,
    vrr_global_enable: bool = false,
    is_vrr_enabling: bool = false,
    hdr_enable: bool = false,
    prefer_disable: bool = false,
    is_hdr_enabling: bool = false,
    hdr_min_lum: f32 = 0,
    hdr_max_lum: f32 = 0,
    hdr_max_avg_lum: f32 = 0,
    hdr_force: bool = false,
    icc_transform: ?*struct_wlr_color_transform = null,
    icc_path: [4096]u8 = @import("std").mem.zeroes([4096]u8),
    bar: [*c]struct_AcwmBar = null,
};

pub const struct_Pertag = extern struct {
    curtag: u32 = 0,
    prevtag: u32 = 0,
    nmasters: [32]i32 = @import("std").mem.zeroes([32]i32),
    mfacts: [32]f32 = @import("std").mem.zeroes([32]f32),
    no_hide: [32]i32 = @import("std").mem.zeroes([32]i32),
    no_render_border: [32]i32 = @import("std").mem.zeroes([32]i32),
    open_as_floating: [32]i32 = @import("std").mem.zeroes([32]i32),
    scroller_default_proportion: [32]f32 = @import("std").mem.zeroes([32]f32),
    scroller_default_proportion_single: [32]f32 = @import("std").mem.zeroes([32]f32),
    scroller_ignore_proportion_single: [32]i32 = @import("std").mem.zeroes([32]i32),
    dwindle_root: [32][*c]struct_DwindleNode = @import("std").mem.zeroes([32][*c]struct_DwindleNode),
    config_ltidxs: [32][*c]const Layout = @import("std").mem.zeroes([32][*c]const Layout),
    ltidxs: [32][*c]const Layout = @import("std").mem.zeroes([32][*c]const Layout),
    scroller_state: [32][*c]struct_TagScrollerState = @import("std").mem.zeroes([32][*c]struct_TagScrollerState),
};

pub const struct_PointerConstraint = extern struct {
    constraint: [*c]struct_wlr_pointer_constraint_v1 = null,
    destroy: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    commit: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
};

pub const struct_Popup = extern struct {
    type: u32 = 0,
    wlr_popup: [*c]struct_wlr_xdg_popup = null,
    destroy: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    commit: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    reposition: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
};

pub const struct_ResizeOpts = extern struct {
    interact: bool = false,
    skip_ov_enter_anim: bool = false,
    force_configure: bool = false,
    drag_edge: u32 = 0,
};

pub const struct_ScrollerStackNode = extern struct {
    client: [*c]Client = null,
    scroller_proportion: f32 = 0,
    scroller_stack_proportion: f32 = 0,
    scroller_stack_weight: f32 = 0,
    scroller_proportion_single: f32 = 0,
    next_in_stack: [*c]struct_ScrollerStackNode = null,
    prev_in_stack: [*c]struct_ScrollerStackNode = null,
    all_next: [*c]struct_ScrollerStackNode = null,
};

pub const struct_SessionLock = opaque {};

pub const struct_SnapshotMetadata = extern struct {
    type: u32 = 0,
    orig_width: i32 = 0,
    orig_height: i32 = 0,
    is_subsurface: bool = false,
    destroy: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
};

pub const struct_Switch = extern struct {
    link: struct_wl_list = @import("std").mem.zeroes(struct_wl_list),
    wlr_switch: [*c]struct_wlr_switch = null,
    toggle: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    input_dev: [*c]InputDevice = null,
};

pub const struct_Tablet = extern struct {
    tablet_v2: [*c]struct_wlr_tablet_v2_tablet = null,
    destroy: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    device: [*c]struct_wlr_input_device = null,
    link: struct_wl_list = @import("std").mem.zeroes(struct_wl_list),
};

pub const struct_TabletPad = extern struct {
    pad_v2: [*c]struct_wlr_tablet_v2_tablet_pad = null,
    device: [*c]struct_wlr_input_device = null,
    tablet: [*c]struct_Tablet = null,
    tablet_destroy: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    attach: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    destroy: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    link: struct_wl_list = @import("std").mem.zeroes(struct_wl_list),
};

pub const struct_TabletTool = extern struct {
    tool_v2: [*c]struct_wlr_tablet_v2_tablet_tool = null,
    tablet: [*c]struct_Tablet = null,
    curr_surface: [*c]struct_wlr_surface = null,
    destroy: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    surface_destroy: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    set_cursor: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    tilt_x: f64 = 0,
    tilt_y: f64 = 0,
};

pub const struct_TagScrollerState = extern struct {
    all_first: [*c]struct_ScrollerStackNode = null,
    count: c_int = 0,
};

pub const struct_acwm_animation = extern struct {
    should_animate: bool = false,
    running: bool = false,
    tagining: bool = false,
    tagouted: bool = false,
    tagouting: bool = false,
    begin_fade_in: bool = false,
    tag_from_rule: bool = false,
    overining: bool = false,
    overview_enter_anim_set: bool = false,
    time_started: u32 = 0,
    duration: u32 = 0,
    initial: struct_wlr_box = @import("std").mem.zeroes(struct_wlr_box),
    current: struct_wlr_box = @import("std").mem.zeroes(struct_wlr_box),
    action: i32 = 0,
};

pub const struct_acwm_dim_buffer = extern struct {
    base: struct_wlr_buffer = @import("std").mem.zeroes(struct_wlr_buffer),
    surface: ?*cairo_surface_t = null,
};

pub const struct_acwm_input_method_popup = extern struct {
    type: u32 = 0,
    popup_surface: [*c]struct_wlr_input_popup_surface_v2 = null,
    tree: [*c]struct_wlr_scene_tree = null,
    scene_surface: [*c]struct_wlr_scene_tree = null,
    relay: [*c]struct_acwm_input_method_relay = null,
    link: struct_wl_list = @import("std").mem.zeroes(struct_wl_list),
    destroy: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    commit: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
};

pub const struct_acwm_input_method_relay = extern struct {
    text_inputs: struct_wl_list = @import("std").mem.zeroes(struct_wl_list),
    input_method: [*c]struct_wlr_input_method_v2 = null,
    focused_surface: [*c]struct_wlr_surface = null,
    forwarded_modifiers: struct_wlr_keyboard_modifiers = @import("std").mem.zeroes(struct_wlr_keyboard_modifiers),
    active_text_input: [*c]struct_text_input = null,
    popups: struct_wl_list = @import("std").mem.zeroes(struct_wl_list),
    popup_tree: [*c]struct_wlr_scene_tree = null,
    new_text_input: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    new_input_method: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    input_method_commit: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    input_method_grab_keyboard: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    input_method_destroy: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    input_method_new_popup_surface: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    keyboard_grab_destroy: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    focused_surface_destroy: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
};

pub const struct_acwm_opacity_animation = extern struct {
    running: bool = false,
    current_opacity: f32 = 0,
    target_opacity: f32 = 0,
    initial_opacity: f32 = 0,
    time_started: u32 = 0,
    duration: u32 = 0,
    current_border_color: [4]f32 = @import("std").mem.zeroes([4]f32),
    target_border_color: [4]f32 = @import("std").mem.zeroes([4]f32),
    initial_border_color: [4]f32 = @import("std").mem.zeroes([4]f32),
    current_dim_color: [4]f32 = @import("std").mem.zeroes([4]f32),
    target_dim_color: [4]f32 = @import("std").mem.zeroes([4]f32),
    initial_dim_color: [4]f32 = @import("std").mem.zeroes([4]f32),
};

pub const struct_acwm_print_status_manager_356 = opaque {};

pub const struct_acwm_text_buffer = extern struct {
    base: struct_wlr_buffer = @import("std").mem.zeroes(struct_wlr_buffer),
    surface: ?*cairo_surface_t = null,
};

pub const struct_acwm_text_measure = extern struct {
    surface: ?*cairo_surface_t = null,
    cr: ?*cairo_t = null,
    context: ?*PangoContext = null,
    layout: ?*PangoLayout = null,
    scale: f32 = 0,
};

pub const struct_acwm_xdg_activation_token = extern struct {
    destroy: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    wlr_token: [*c]struct_wlr_xdg_activation_token_v1 = null,
    had_focused_surface: bool = false,
    internal: bool = false,
};

pub const struct_dvec2 = extern struct {
    x: f64 = 0,
    y: f64 = 0,
};

pub const struct_ipc_client_state = extern struct {
    fd: c_int = 0,
    source: ?*struct_wl_event_source = null,
    loop: ?*struct_wl_event_loop = null,
    buf: [*c]u8 = null,
    buf_len: usize = 0,
    buf_cap: usize = 0,
};

pub const struct_ipc_watch_client = extern struct {
    link: struct_wl_list = @import("std").mem.zeroes(struct_wl_list),
    fd: c_int = 0,
    source: ?*struct_wl_event_source = null,
    type: enum_ipc_watch_type = @import("std").mem.zeroes(enum_ipc_watch_type),
    target: union_unnamed_404 = @import("std").mem.zeroes(union_unnamed_404),
};

pub const struct_ivec2 = extern struct {
    x: i32 = 0,
    y: i32 = 0,
    width: i32 = 0,
    height: i32 = 0,
};

pub const struct_switcher_state = extern struct {
    mon: [*c]Monitor = null,
    tree: [*c]struct_wlr_scene_tree = null,
    bg: [*c]struct_wlr_scene_rect = null,
    tiles: [*c][*c]struct_switcher_tile = null,
    count: c_int = 0,
    index: c_int = 0,
    tile_h: c_int = 0,
    scope: c_int = 0,
};

pub const struct_switcher_surface = extern struct {
    tile: [*c]struct_switcher_tile = null,
    surface: [*c]struct_wlr_surface = null,
    buffer: [*c]struct_wlr_scene_buffer = null,
    sx: c_int = 0,
    sy: c_int = 0,
    is_root: bool = false,
    commit: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    destroy: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    output_sample: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    frame_done: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    link: struct_wl_list = @import("std").mem.zeroes(struct_wl_list),
};

pub const struct_switcher_tile = extern struct {
    c: [*c]Client = null,
    tree: [*c]struct_wlr_scene_tree = null,
    frame: [*c]struct_wlr_scene_rect = null,
    content: [*c]struct_wlr_scene_tree = null,
    surfaces: struct_wl_list = @import("std").mem.zeroes(struct_wl_list),
    cw: c_int = 0,
    row: c_int = 0,
};

pub const struct_tearing_controller = extern struct {
    tearing_control: [*c]struct_wlr_tearing_control_v1 = null,
    set_hint: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    destroy: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
};

pub const struct_text_input = extern struct {
    relay: [*c]struct_acwm_input_method_relay = null,
    input: [*c]struct_wlr_text_input_v3 = null,
    link: struct_wl_list = @import("std").mem.zeroes(struct_wl_list),
    enable: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    commit: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    disable: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
    destroy: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
};

pub const struct_wayland_string = extern struct {
    data: [4084]u8 = @import("std").mem.zeroes([4084]u8),
};

pub const struct_workspace = extern struct {
    link: struct_wl_list = @import("std").mem.zeroes(struct_wl_list),
    tag: u32 = 0,
    m: [*c]Monitor = null,
    ext_workspace: [*c]struct_wlr_ext_workspace_handle_v1 = null,
    commit: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
};

pub const switcher_state = struct_switcher_state;

pub const switcher_surface = struct_switcher_surface;

pub const switcher_tile = struct_switcher_tile;

pub const tag_num_MAX = @as(c_int, 31);

pub const tearing_controller = struct_tearing_controller;

pub const tearing_mode = enum_tearing_mode;

pub const text_input = struct_text_input;

pub const wayland_string = struct_wayland_string;

pub const workspace = struct_workspace;

const struct_unnamed_398 = extern struct {
    description: struct_wl_listener = @import("std").mem.zeroes(struct_wl_listener),
};

const union_unnamed_368 = extern union {
    xdg: [*c]struct_wlr_xdg_surface,
    xwayland: [*c]struct_wlr_xwayland_surface,
};

const union_unnamed_404 = extern union {
    monitor: struct_unnamed_405,
    client: struct_unnamed_406,
    tags: struct_unnamed_407,
};

const struct_unnamed_405 = extern struct {
    name: [64]u8 = @import("std").mem.zeroes([64]u8),
};

const struct_unnamed_406 = extern struct {
    id: u32 = 0,
};

const struct_unnamed_407 = extern struct {
    mon_name: [64]u8 = @import("std").mem.zeroes([64]u8),
};
