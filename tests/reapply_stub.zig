const std = @import("std");
const cc = @import("cc");
const ffi = @import("ffi");
const __helpers = std.zig.c_translation.helpers;
const __builtin = std.zig.c_translation.builtins;

const Arg = cc.Arg;
const Client = cc.Client;
const Config = cc.Config;
const ConfigDeviceRule = cc.ConfigDeviceRule;
const ConfigMonitorRule = cc.ConfigMonitorRule;
const DecorateDrawData = cc.DecorateDrawData;
const InputDevice = cc.InputDevice;
const KeyMode = cc.KeyMode;
const KeyboardGroup = cc.KeyboardGroup;
const Layout = cc.Layout;
const Monitor = cc.Monitor;
const enum_ipc_watch_type = cc.enum_ipc_watch_type;
const snprintf = cc.snprintf;
const struct_AcwmServer = cc.struct_AcwmServer;
const struct_blur_data = cc.struct_blur_data;
const struct_libinput_device = cc.struct_libinput_device;
const struct_wl_display = cc.struct_wl_display;
const struct_wl_event_loop = cc.struct_wl_event_loop;
const struct_wl_event_source = cc.struct_wl_event_source;
const struct_wl_list = cc.struct_wl_list;
const struct_wl_listener = cc.struct_wl_listener;
const struct_wl_signal = cc.struct_wl_signal;
const struct_wlr_box = cc.struct_wlr_box;
const struct_wlr_cursor = cc.struct_wlr_cursor;
const struct_wlr_damage_ring = cc.struct_wlr_damage_ring;
const struct_wlr_input_device = cc.struct_wlr_input_device;
const struct_wlr_keyboard = cc.struct_wlr_keyboard;
const struct_wlr_keyboard_group = cc.struct_wlr_keyboard_group;
const struct_wlr_output = cc.struct_wlr_output;
const struct_wlr_output_layout = cc.struct_wlr_output_layout;
const struct_wlr_output_layout_output = cc.struct_wlr_output_layout_output;
const struct_wlr_output_state = cc.struct_wlr_output_state;
const struct_wlr_scene = cc.struct_wlr_scene;
const struct_wlr_scene_node = cc.struct_wlr_scene_node;
const struct_wlr_scene_optimized_blur = cc.struct_wlr_scene_optimized_blur;
const struct_wlr_scene_output = cc.struct_wlr_scene_output;
const struct_wlr_scene_rect = cc.struct_wlr_scene_rect;
const struct_wlr_scene_tree = cc.struct_wlr_scene_tree;
const struct_wlr_surface = cc.struct_wlr_surface;
const struct_wlr_xcursor_manager = cc.struct_wlr_xcursor_manager;
const struct_xkb_keymap = cc.struct_xkb_keymap;
const struct_xkb_rule_names = cc.struct_xkb_rule_names;
const wl_event_loop_timer_func_t = ffi.wl_event_loop_timer_func_t;

pub export var config: Config = Config{
    .animations = 0,
    .layer_animations = 0,
    .animation_type_open = 0,
    .animation_type_close = 0,
    .layer_animation_type_open = 0,
    .layer_animation_type_close = 0,
    .animation_fade_in = 0,
    .animation_fade_out = 0,
    .tag_animation_direction = 0,
    .zoom_initial_ratio = 0,
    .zoom_end_ratio = 0,
    .fadein_begin_opacity = 0,
    .fadeout_begin_opacity = 0,
    .animation_duration_move = 0,
    .animation_duration_open = 0,
    .animation_duration_tag = 0,
    .animation_duration_close = 0,
    .animation_duration_focus = 0,
    .animation_curve_move = @import("std").mem.zeroes([4]f64),
    .animation_curve_open = @import("std").mem.zeroes([4]f64),
    .animation_curve_tag = @import("std").mem.zeroes([4]f64),
    .animation_curve_close = @import("std").mem.zeroes([4]f64),
    .animation_curve_focus = @import("std").mem.zeroes([4]f64),
    .animation_curve_opafadein = @import("std").mem.zeroes([4]f64),
    .animation_curve_opafadeout = @import("std").mem.zeroes([4]f64),
    .scroller_structs = 0,
    .scroller_default_proportion = 0,
    .scroller_default_proportion_single = 0,
    .scroller_ignore_proportion_single = 0,
    .scroller_focus_center = 0,
    .scroller_prefer_center = 0,
    .scroller_prefer_overspread = 0,
    .edge_scroller_pointer_focus = 0,
    .edge_scroller_focus_allow_speed = 0,
    .focus_cross_monitor = 0,
    .focusdir_only_zone_overlap = 0,
    .exchange_cross_monitor = 0,
    .scratchpad_cross_monitor = 0,
    .focus_cross_tag = 0,
    .view_current_to_back = 0,
    .no_border_when_single = 0,
    .no_radius_when_single = 0,
    .monocle_no_border = 0,
    .monocle_no_gap = 0,
    .snap_distance = 0,
    .enable_floating_snap = 0,
    .float_full_to_top = 0,
    .drag_tile_to_tile = 0,
    .drag_tile_small = 0,
    .swipe_min_threshold = 0,
    .gesture_live = 0,
    .gesture_swipe_distance = 0,
    .gesture_swipe_cancel_ratio = 0,
    .gesture_swipe_min_speed_to_force = 0,
    .focused_opacity = 0,
    .unfocused_opacity = 0,
    .scroller_proportion_preset = null,
    .scroller_proportion_preset_count = 0,
    .circle_layout = null,
    .circle_layout_count = 0,
    .new_is_master = 0,
    .default_mfact = 0,
    .default_nmaster = 0,
    .tag_num = 0,
    .tag_gather = 0,
    .center_master_overspread = 0,
    .center_when_single_stack = 0,
    .dwindle_vsplit = 0,
    .dwindle_hsplit = 0,
    .dwindle_preserve_split = 0,
    .dwindle_smart_split = 0,
    .dwindle_smart_resize = 0,
    .dwindle_drop_simple_split = 0,
    .dwindle_manual_split = 0,
    .dwindle_split_ratio = 0,
    .hotarea_size = 0,
    .hotarea_corner = 0,
    .enable_hotarea = 0,
    .hotarea_disable_on_fullscreen = 0,
    .overviewgappi = 0,
    .overviewgappo = 0,
    .overcircle_center_ratio = 0,
    .jump_labels = null,
    .cursor_hide_timeout = 0,
    .cursor_hide_on_keypress = 0,
    .axis_bind_apply_timeout = 0,
    .focus_on_activate = 0,
    .idleinhibit_ignore_visible = 0,
    .idleinhibit_when_fullscreen = 0,
    .idle_after = 0,
    .idle_command = null,
    .resume_command = null,
    .sloppyfocus = 0,
    .warpcursor = 0,
    .drag_corner = 0,
    .drag_warp_cursor = 0,
    .enable_border_resize = 0,
    .border_resize_size = 0,
    .repeat_rate = 0,
    .repeat_delay = 0,
    .numlockon = 0,
    .send_events_mode = 0,
    .mouse_natural_scrolling = 0,
    .mouse_accel_profile = 0,
    .mouse_accel_speed = 0,
    .axis_scroll_factor = 0,
    .mouse_left_handed = 0,
    .mouse_middle_button_emulation = 0,
    .mouse_scroll_method = 0,
    .mouse_scroll_button = 0,
    .mouse_click_method = 0,
    .mouse_send_events_mode = 0,
    .trackpad_natural_scrolling = 0,
    .trackpad_accel_profile = 0,
    .trackpad_accel_speed = 0,
    .trackpad_scroll_factor = 0,
    .disable_trackpad = 0,
    .tap_to_click = 0,
    .tap_and_drag = 0,
    .drag_lock = 0,
    .button_map = 0,
    .trackpad_left_handed = 0,
    .trackpad_middle_button_emulation = 0,
    .trackpad_disable_while_typing = 0,
    .trackpad_scroll_method = 0,
    .trackpad_scroll_button = 0,
    .trackpad_click_method = 0,
    .trackpad_send_events_mode = 0,
    .touch_enable = 0,
    .touch_enable_mouse_emulation = 0,
    .blur = 0,
    .blur_layer = 0,
    .blur_optimized = 0,
    .border_radius = 0,
    .blur_params = @import("std").mem.zeroes(struct_blur_data),
    .shadows = 0,
    .shadow_only_floating = 0,
    .layer_shadows = 0,
    .shadows_size = 0,
    .shadows_blur = 0,
    .shadows_position_x = 0,
    .shadows_position_y = 0,
    .shadowscolor = @import("std").mem.zeroes([4]f32),
    .dim_enable = 0,
    .dim_focused_color = @import("std").mem.zeroes([4]f32),
    .dim_unfocused_color = @import("std").mem.zeroes([4]f32),
    .smartgaps = 0,
    .monocle_tab_mode = 0,
    .deck_tab_mode = 0,
    .gappih = 0,
    .gappiv = 0,
    .gappoh = 0,
    .gappov = 0,
    .special_gappih = 0,
    .special_gappiv = 0,
    .special_gappoh = 0,
    .special_gappov = 0,
    .borderpx = 0,
    .group_bar_height = 0,
    .tab_bar_height = 0,
    .bar_enable = 0,
    .bar_height = 0,
    .bar_top_gap = 0,
    .bar_lr_gap = 0,
    .bar_corner_radius = 0,
    .bar_battery_interval = 0,
    .bar_tray_icon_size = 0,
    .bar_clock_format = null,
    .bar_bg_color = @import("std").mem.zeroes([4]f32),
    .bardata = @import("std").mem.zeroes(DecorateDrawData),
    .always_show_group_bar = 0,
    .group_bar_close_button_enable = 0,
    .group_bar_button_size = 0,
    .group_bar_button_margin = 0,
    .group_bar_button_color = @import("std").mem.zeroes([4]f32),
    .scratchpad_width_ratio = 0,
    .scratchpad_height_ratio = 0,
    .special_dim = 0,
    .rootcolor = @import("std").mem.zeroes([4]f32),
    .bordercolor = @import("std").mem.zeroes([4]f32),
    .dropcolor = @import("std").mem.zeroes([4]f32),
    .splitcolor = @import("std").mem.zeroes([4]f32),
    .focuscolor = @import("std").mem.zeroes([4]f32),
    .maximizescreencolor = @import("std").mem.zeroes([4]f32),
    .urgentcolor = @import("std").mem.zeroes([4]f32),
    .scratchpadcolor = @import("std").mem.zeroes([4]f32),
    .globalcolor = @import("std").mem.zeroes([4]f32),
    .overlaycolor = @import("std").mem.zeroes([4]f32),
    .log_level = 0,
    .capslock = 0,
    .tag_rules = null,
    .tag_rules_count = 0,
    .layer_rules = null,
    .layer_rules_count = 0,
    .window_rules = null,
    .window_rules_count = 0,
    .monitor_rules = null,
    .monitor_rules_count = 0,
    .device_rules = null,
    .device_rules_count = 0,
    .key_bindings = null,
    .key_bindings_count = 0,
    .mouse_bindings = null,
    .mouse_bindings_count = 0,
    .axis_bindings = null,
    .axis_bindings_count = 0,
    .switch_bindings = null,
    .switch_bindings_count = 0,
    .gesture_bindings = null,
    .gesture_bindings_count = 0,
    .env = null,
    .env_count = 0,
    .vars = null,
    .vars_count = 0,
    .exec = null,
    .exec_count = 0,
    .exec_once = null,
    .exec_once_count = 0,
    .cursor_theme = null,
    .cursor_size = 0,
    .single_scratchpad = 0,
    .xwayland_persistence = 0,
    .xwayland_ignore_scale = 0,
    .syncobj_enable = 0,
    .tag_carousel = 0,
    .allow_tearing = 0,
    .allow_shortcuts_inhibit = 0,
    .disable_middle_paste = 0,
    .allow_lock_transparent = 0,
    .auto_reload_config = 0,
    .xkb_rules = @import("std").mem.zeroes(struct_xkb_rule_names),
    .xkb_rules_rules = @import("std").mem.zeroes([128]u8),
    .xkb_rules_model = @import("std").mem.zeroes([128]u8),
    .xkb_rules_layout = @import("std").mem.zeroes([128]u8),
    .xkb_rules_variant = @import("std").mem.zeroes([128]u8),
    .xkb_rules_options = @import("std").mem.zeroes([128]u8),
    .keymode = @import("std").mem.zeroes([28]u8),
    .ctx = null,
    .keymap = null,
    .jumplabeldata = @import("std").mem.zeroes(DecorateDrawData),
    .groupbardata = @import("std").mem.zeroes(DecorateDrawData),
    .tabbardata = @import("std").mem.zeroes(DecorateDrawData),
    .hdr_depth = 0,
};

pub export var server: struct_AcwmServer = struct_AcwmServer{
    .display = null,
    .event_loop = null,
    .backend = null,
    .headless_backend = null,
    .pending_headless_output_name = null,
    .scene = null,
    .layers = @import("std").mem.zeroes([20][*c]struct_wlr_scene_tree),
    .layers_wrap = @import("std").mem.zeroes([20][*c]struct_wlr_scene_tree),
    .renderer = null,
    .allocator = null,
    .compositor = null,
    .xdg_shell = null,
    .decoration_manager = null,
    .clients = @import("std").mem.zeroes(struct_wl_list),
    .focus_stack = @import("std").mem.zeroes(struct_wl_list),
    .fadeout_clients = @import("std").mem.zeroes(struct_wl_list),
    .fadeout_layers = @import("std").mem.zeroes(struct_wl_list),
    .idle_notifier = null,
    .idle_inhibit_manager = null,
    .layer_shell = null,
    .output_manager = null,
    .virtual_keyboard_manager = null,
    .keyboard_shortcuts_inhibit = null,
    .virtual_pointer_manager = null,
    .power_manager = null,
    .ext_image_copy_capture_manager = null,
    .pointer_gestures = null,
    .drm_lease_manager = null,
    .print_status_manager = null,
    .cursor = null,
    .cursor_manager = null,
    .session = null,
    .root_bg = null,
    .session_lock_manager = null,
    .locked_bg = null,
    .current_lock = null,
    .drag_icon = null,
    .cursor_shape_manager = null,
    .pointer_constraints = null,
    .relative_pointer_manager = null,
    .active_constraint = null,
    .foreign_toplevel_manager = null,
    .tearing_control = null,
    .tearing_new_object_listener = @import("std").mem.zeroes(struct_wl_listener),
    .input_method_manager = null,
    .text_input_manager = null,
    .input_method_relay = null,
    .ext_workspace_manager = null,
    .ext_workspace_commit_listener = @import("std").mem.zeroes(struct_wl_listener),
    .seat = null,
    .keyboard_group = null,
    .last_active_keyboard = null,
    .input_devices = @import("std").mem.zeroes(struct_wl_list),
    .seat_devices = @import("std").mem.zeroes(struct_wl_list),
    .standalone_keyboards = @import("std").mem.zeroes(struct_wl_list),
    .virtual_keyboards = @import("std").mem.zeroes(struct_wl_list),
    .keyboard_shortcut_inhibitors = @import("std").mem.zeroes(struct_wl_list),
    .cursor_mode = 0,
    .tablet_manager = null,
    .tablets = @import("std").mem.zeroes(struct_wl_list),
    .tablet_pads = @import("std").mem.zeroes(struct_wl_list),
    .tablet_tool_axis_listener = @import("std").mem.zeroes(struct_wl_listener),
    .tablet_tool_button_listener = @import("std").mem.zeroes(struct_wl_listener),
    .tablet_tool_proximity_listener = @import("std").mem.zeroes(struct_wl_listener),
    .tablet_tool_tip_listener = @import("std").mem.zeroes(struct_wl_listener),
    .touch_points = @import("std").mem.zeroes(struct_wl_list),
    .cursor_touch_down_listener = @import("std").mem.zeroes(struct_wl_listener),
    .cursor_touch_up_listener = @import("std").mem.zeroes(struct_wl_listener),
    .cursor_touch_cancel_listener = @import("std").mem.zeroes(struct_wl_listener),
    .cursor_touch_motion_listener = @import("std").mem.zeroes(struct_wl_listener),
    .cursor_touch_frame_listener = @import("std").mem.zeroes(struct_wl_listener),
    .grab_client = null,
    .drop_client = null,
    .resize_edge = 0,
    .hover_resize_edge = 0,
    .hover_resize_floating = false,
    .grab_is_border_resize = false,
    .grab_offset_x = 0,
    .grab_offset_y = 0,
    .grab_pointer_x = 0,
    .grab_pointer_y = 0,
    .drag_begin_cursor_x = 0,
    .drag_begin_cursor_y = 0,
    .start_drag_window = false,
    .last_apply_drag_time = 0,
    .group_bar_drag_pending = false,
    .group_bar_drag_client = null,
    .group_bar_drag_x = 0,
    .group_bar_drag_y = 0,
    .group_bar_hover = null,
    .drop_to_group = false,
    .output_layout = null,
    .scene_geometry = @import("std").mem.zeroes(struct_wlr_box),
    .monitors = @import("std").mem.zeroes(struct_wl_list),
    .selected_monitor = null,
    .scene_layout = null,
    .enable_gaps = 0,
    .axis_apply_time = 0,
    .axis_apply_dir = 0,
    .scroller_focus_lock = 0,
    .gesture_drive_mon = null,
    .gesture_drive_active = false,
    .swipe_fingers = 0,
    .swipe_dx = 0,
    .swipe_dy = 0,
    .render_border = false,
    .chvt_backup_tag = 0,
    .allow_frame_scheduling = false,
    .chvt_backup_monitor_name = @import("std").mem.zeroes([32]u8),
    .cursor_hidden = false,
    .tag_combo = false,
    .cli_config_path = @import("std").mem.zeroes([1024]u8),
    .active_capture_count = 0,
    .cli_debug_log = false,
    .last_hold_keycode = 0,
    .tagmask = 0,
    .next_client_id = 0,
    .session_locked = 0,
    .locked_modifiers = 0,
    .exclusive_focus = null,
    .child_pid = 0,
    .baked_points_move = null,
    .baked_points_open = null,
    .baked_points_tag = null,
    .baked_points_close = null,
    .baked_points_focus = null,
    .baked_points_opafadein = null,
    .baked_points_opafadeout = null,
    .hide_cursor_source = null,
    .keep_idle_inhibit_source = null,
    .idle_check_source = null,
    .last_activity_ms = 0,
    .idle_triggered = false,
    .idle_inhibited = false,
    .key_mode = @import("std").mem.zeroes(KeyMode),
    .print_status_signal = @import("std").mem.zeroes(struct_wl_signal),
    .print_status_listener = @import("std").mem.zeroes(struct_wl_listener),
    .cursor_axis_listener = @import("std").mem.zeroes(struct_wl_listener),
    .cursor_button_listener = @import("std").mem.zeroes(struct_wl_listener),
    .cursor_frame_listener = @import("std").mem.zeroes(struct_wl_listener),
    .cursor_motion_listener = @import("std").mem.zeroes(struct_wl_listener),
    .cursor_motion_absolute_listener = @import("std").mem.zeroes(struct_wl_listener),
    .gpu_reset_listener = @import("std").mem.zeroes(struct_wl_listener),
    .recreate_renderer_source = null,
    .layout_change_listener = @import("std").mem.zeroes(struct_wl_listener),
    .new_idle_inhibitor_listener = @import("std").mem.zeroes(struct_wl_listener),
    .new_input_device_listener = @import("std").mem.zeroes(struct_wl_listener),
    .new_virtual_keyboard_listener = @import("std").mem.zeroes(struct_wl_listener),
    .new_virtual_pointer_listener = @import("std").mem.zeroes(struct_wl_listener),
    .new_pointer_constraint_listener = @import("std").mem.zeroes(struct_wl_listener),
    .new_output_listener = @import("std").mem.zeroes(struct_wl_listener),
    .new_xdg_toplevel_listener = @import("std").mem.zeroes(struct_wl_listener),
    .new_xdg_popup_listener = @import("std").mem.zeroes(struct_wl_listener),
    .new_xdg_decoration_listener = @import("std").mem.zeroes(struct_wl_listener),
    .new_layer_surface_listener = @import("std").mem.zeroes(struct_wl_listener),
    .output_manager_apply_listener = @import("std").mem.zeroes(struct_wl_listener),
    .output_manager_test_listener = @import("std").mem.zeroes(struct_wl_listener),
    .output_power_manager_set_mode_listener = @import("std").mem.zeroes(struct_wl_listener),
    .ext_image_copy_capture_manager_new_session_listener = @import("std").mem.zeroes(struct_wl_listener),
    .request_cursor_listener = @import("std").mem.zeroes(struct_wl_listener),
    .request_set_psel_listener = @import("std").mem.zeroes(struct_wl_listener),
    .request_set_sel_listener = @import("std").mem.zeroes(struct_wl_listener),
    .request_set_cursor_shape_listener = @import("std").mem.zeroes(struct_wl_listener),
    .request_start_drag_listener = @import("std").mem.zeroes(struct_wl_listener),
    .start_drag_listener = @import("std").mem.zeroes(struct_wl_listener),
    .new_session_lock_listener = @import("std").mem.zeroes(struct_wl_listener),
    .drm_lease_request_listener = @import("std").mem.zeroes(struct_wl_listener),
    .keyboard_shortcuts_inhibit_new_inhibitor_listener = @import("std").mem.zeroes(struct_wl_listener),
    .last_cursor_surface_destroy_listener = @import("std").mem.zeroes(struct_wl_listener),
    .ext_foreign_toplevel_image_capture_source_manager = null,
    .new_foreign_toplevel_capture_listener = @import("std").mem.zeroes(struct_wl_listener),
    .foreign_toplevel_list = null,
    .xwayland = null,
    .sync_keymap = null,
    .new_xwayland_surface_listener = @import("std").mem.zeroes(struct_wl_listener),
    .xwayland_ready_listener = @import("std").mem.zeroes(struct_wl_listener),
};

pub export var layouts: [14]Layout = [1]Layout{
    Layout{
        .symbol = null,
        .arrange = null,
        .predict = null,
        .name = null,
        .id = 0,
    },
} ++ @as([13]Layout, @splat(@import("std").mem.zeroes(Layout)));

pub export var stub_spawn_calls: c_int = 0;

pub export var stub_spawn_arg: [256]u8 = [1]u8{
    0,
} ++ @as([255]u8, @splat(0));

pub export var stub_configure_pointer_calls: c_int = 0;

pub export var stub_client_property_calls: c_int = 0;

pub export var stub_arrange_calls: c_int = 0;

pub export var stub_parse_config_calls: c_int = 0;

pub export var stub_reset_option_calls: c_int = 0;

pub export var stub_update_seat_calls: c_int = 0;

pub export var stub_primary_selection_calls: c_int = 0;

pub export var stub_bar_reload_calls: c_int = 0;

pub export var stub_printstatus_calls: c_int = 0;

pub export var stub_watcher_update_calls: c_int = 0;

pub export var stub_idle_rearm_calls: c_int = 0;

pub export var stub_sync_workspaces_calls: c_int = 0;

pub export var stub_regex_result: c_int = 1;

pub export var stub_monitor_matches: c_int = 1;

pub export var stub_apply_rule_calls: c_int = 0;

pub export var stub_commit_result: c_int = 1;

pub export var stub_device_rule_present: c_int = 0;

pub export var stub_rule_has_keyboard: c_int = 0;

pub export var stub_standalone_created: c_int = 0;

pub export fn spawn_shell(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    stub_spawn_calls += 1;
    if ((arg != null) and (arg.*.v != null)) {
        _ = snprintf(@ptrCast(@alignCast(&stub_spawn_arg)), @sizeOf(@TypeOf(stub_spawn_arg)), "%s", arg.*.v);
    }
    return 0;
}

pub export fn client_set_group_config(arg_c: ?*Client) void {
    var c = arg_c;
    _ = &c;
    _ = &c;
    stub_client_property_calls += 1;
}

pub export fn client_apply_tab_bar_config(arg_c: ?*Client) void {
    var c = arg_c;
    _ = &c;
    _ = &c;
}

pub export fn configure_pointer(arg_d: ?*struct_wlr_input_device, arg_dev: ?*struct_libinput_device) void {
    var d = arg_d;
    _ = &d;
    var dev = arg_dev;
    _ = &dev;
    _ = &d;
    _ = &dev;
    stub_configure_pointer_calls += 1;
}

pub export fn init_baked_points() void {}

pub export fn pointer_cursor_activity() void {}

pub export fn reset_keyboard_layout() void {}

pub export fn arrange(arg_m: ?*Monitor, arg_want_animation: bool, arg_from_view: bool) void {
    var m = arg_m;
    _ = &m;
    var want_animation = arg_want_animation;
    _ = &want_animation;
    var from_view = arg_from_view;
    _ = &from_view;
    _ = &m;
    _ = &want_animation;
    _ = &from_view;
    stub_arrange_calls += 1;
}

pub export fn monitor_matches_rule(arg_m: ?*Monitor, arg_rule: [*c]const ConfigMonitorRule) bool {
    var m = arg_m;
    _ = &m;
    var rule = arg_rule;
    _ = &rule;
    _ = &m;
    _ = &rule;
    return stub_monitor_matches != @as(c_int, 0);
}

pub export fn apply_rule_to_state(arg_m: ?*Monitor, arg_rule: [*c]const ConfigMonitorRule, arg_state: [*c]struct_wlr_output_state) bool {
    var m = arg_m;
    _ = &m;
    var rule = arg_rule;
    _ = &rule;
    var state = arg_state;
    _ = &state;
    _ = &m;
    _ = &rule;
    _ = &state;
    stub_apply_rule_calls += 1;
    return true;
}

pub export fn acwm_scene_output_commit(arg_so: [*c]struct_wlr_scene_output, arg_state: [*c]struct_wlr_output_state) bool {
    var so = arg_so;
    _ = &so;
    var state = arg_state;
    _ = &state;
    _ = &so;
    _ = &state;
    return stub_commit_result != @as(c_int, 0);
}

pub export fn output_state_setup_hdr(arg_m: ?*Monitor, arg_silent: bool, arg_state: [*c]struct_wlr_output_state) void {
    var m = arg_m;
    _ = &m;
    var silent = arg_silent;
    _ = &silent;
    var state = arg_state;
    _ = &state;
    _ = &m;
    _ = &silent;
    _ = &state;
}

pub export fn output_enable_hdr(arg_m: ?*Monitor, arg_state: [*c]struct_wlr_output_state, arg_enabled: bool, arg_force: bool) void {
    var m = arg_m;
    _ = &m;
    var state = arg_state;
    _ = &state;
    var enabled = arg_enabled;
    _ = &enabled;
    var force = arg_force;
    _ = &force;
    _ = &m;
    _ = &state;
    _ = &enabled;
    _ = &force;
}

pub export fn handle_output_layout_change(arg_listener: [*c]struct_wl_listener, arg_data: ?*anyopaque) void {
    var listener = arg_listener;
    _ = &listener;
    var data = arg_data;
    _ = &data;
    _ = &listener;
    _ = &data;
}

pub export fn find_device_rule(arg_device: ?*struct_wlr_input_device) [*c]ConfigDeviceRule {
    var device = arg_device;
    _ = &device;
    _ = &device;
    if (!(stub_device_rule_present != 0)) return null;
    const static_local_rule = struct {
        var rule: ConfigDeviceRule = @import("std").mem.zeroes(ConfigDeviceRule);
    };
    _ = &static_local_rule;
    return &static_local_rule.rule;
}

pub export fn device_rule_has_keyboard_settings(arg_rule: [*c]ConfigDeviceRule) bool {
    var rule = arg_rule;
    _ = &rule;
    _ = &rule;
    return stub_rule_has_keyboard != @as(c_int, 0);
}

pub export fn create_standalone_keyboard(arg_input_dev: ?*InputDevice, arg_keyboard: ?*struct_wlr_keyboard, arg_rule: [*c]ConfigDeviceRule) void {
    var input_dev = arg_input_dev;
    _ = &input_dev;
    var keyboard = arg_keyboard;
    _ = &keyboard;
    var rule = arg_rule;
    _ = &rule;
    _ = &input_dev;
    _ = &keyboard;
    _ = &rule;
    stub_standalone_created += 1;
}

pub export fn standalone_keyboard_apply_config(arg_group: ?*KeyboardGroup, arg_rule: [*c]ConfigDeviceRule) void {
    var group = arg_group;
    _ = &group;
    var rule = arg_rule;
    _ = &rule;
    _ = &group;
    _ = &rule;
}

pub export fn handle_standalone_keyboard_destroy(arg_listener: [*c]struct_wl_listener, arg_data: ?*anyopaque) void {
    var listener = arg_listener;
    _ = &listener;
    var data = arg_data;
    _ = &data;
    _ = &listener;
    _ = &data;
}

pub export fn update_seat_capabilities() void {
    stub_update_seat_calls += 1;
}

pub export fn apply_primary_selection() void {
    stub_primary_selection_calls += 1;
}

pub export fn bar_config_reload() void {
    stub_bar_reload_calls += 1;
}

pub export fn printstatus(arg_type: enum_ipc_watch_type) void {
    var @"type" = arg_type;
    _ = &@"type";
    _ = &@"type";
    stub_printstatus_calls += 1;
}

pub export fn config_watcher_update() void {
    stub_watcher_update_calls += 1;
}

pub export fn rearm_idle_check() void {
    stub_idle_rearm_calls += 1;
}

pub export fn regex_match(arg_pattern_mb: [*c]const u8, arg_str_mb: [*c]const u8) i32 {
    var pattern_mb = arg_pattern_mb;
    _ = &pattern_mb;
    var str_mb = arg_str_mb;
    _ = &str_mb;
    _ = &pattern_mb;
    _ = &str_mb;
    return stub_regex_result;
}

pub export fn sync_workspaces_to_tag_num(arg_m: ?*Monitor) void {
    var m = arg_m;
    _ = &m;
    _ = &m;
    stub_sync_workspaces_calls += 1;
}

pub export fn pointer_hide_cursor(arg_data: ?*anyopaque) i32 {
    var data = arg_data;
    _ = &data;
    _ = &data;
    return 0;
}

pub export fn config_error_nag_update() void {}

pub export fn parse_config() bool {
    stub_parse_config_calls += 1;
    return stub_parse_config_result;
}

pub export var stub_parse_config_result: bool = true;

pub export fn wlr_scene_rect_set_color(arg_rect: [*c]struct_wlr_scene_rect, arg_color: [*c]const f32) void {
    var rect = arg_rect;
    _ = &rect;
    var color = arg_color;
    _ = &color;
    _ = &rect;
    _ = &color;
}

pub export fn wlr_scene_optimized_blur_create(arg_parent: [*c]struct_wlr_scene_tree, arg_width: c_int, arg_height: c_int) [*c]struct_wlr_scene_optimized_blur {
    var parent = arg_parent;
    _ = &parent;
    var width = arg_width;
    _ = &width;
    var height = arg_height;
    _ = &height;
    _ = &parent;
    _ = &width;
    _ = &height;
    const static_local_blur = struct {
        var blur: struct_wlr_scene_optimized_blur = @import("std").mem.zeroes(struct_wlr_scene_optimized_blur);
    };
    _ = &static_local_blur;
    return &static_local_blur.blur;
}

pub export fn wlr_scene_node_destroy(arg_node: [*c]struct_wlr_scene_node) void {
    var node = arg_node;
    _ = &node;
    _ = &node;
}

pub export fn wlr_scene_node_reparent(arg_node: [*c]struct_wlr_scene_node, arg_parent: [*c]struct_wlr_scene_tree) void {
    var node = arg_node;
    _ = &node;
    var parent = arg_parent;
    _ = &parent;
    _ = &node;
    _ = &parent;
}

pub export fn wlr_scene_node_set_position(arg_node: [*c]struct_wlr_scene_node, arg_x: c_int, arg_y: c_int) void {
    var node = arg_node;
    _ = &node;
    var x = arg_x;
    _ = &x;
    var y = arg_y;
    _ = &y;
    _ = &node;
    _ = &x;
    _ = &y;
}

pub export fn wlr_scene_optimized_blur_set_size(arg_blur: [*c]struct_wlr_scene_optimized_blur, arg_width: c_int, arg_height: c_int) void {
    var blur = arg_blur;
    _ = &blur;
    var width = arg_width;
    _ = &width;
    var height = arg_height;
    _ = &height;
    _ = &blur;
    _ = &width;
    _ = &height;
}

pub export fn wlr_scene_set_blur_data(arg_scene: [*c]struct_wlr_scene, arg_num_passes: c_int, arg_radius: c_int, arg_noise: f32, arg_brightness: f32, arg_contrast: f32, arg_saturation: f32) void {
    var scene = arg_scene;
    _ = &scene;
    var num_passes = arg_num_passes;
    _ = &num_passes;
    var radius = arg_radius;
    _ = &radius;
    var noise = arg_noise;
    _ = &noise;
    var brightness = arg_brightness;
    _ = &brightness;
    var contrast = arg_contrast;
    _ = &contrast;
    var saturation = arg_saturation;
    _ = &saturation;
    _ = &scene;
    _ = &num_passes;
    _ = &radius;
    _ = &noise;
    _ = &brightness;
    _ = &contrast;
    _ = &saturation;
}

pub export fn wlr_input_device_is_libinput(arg_device: ?*struct_wlr_input_device) bool {
    var device = arg_device;
    _ = &device;
    _ = &device;
    return true;
}

pub export fn wlr_output_state_set_enabled(arg_state: [*c]struct_wlr_output_state, arg_enabled: bool) void {
    var state = arg_state;
    _ = &state;
    var enabled = arg_enabled;
    _ = &enabled;
    state.*.enabled = enabled;
}

pub export fn wlr_output_layout_add_auto(arg_layout: ?*struct_wlr_output_layout, arg_output: [*c]struct_wlr_output) ?*struct_wlr_output_layout_output {
    var layout = arg_layout;
    _ = &layout;
    var output = arg_output;
    _ = &output;
    _ = &layout;
    _ = &output;
    return null;
}

pub export fn wlr_output_layout_add(arg_layout: ?*struct_wlr_output_layout, arg_output: [*c]struct_wlr_output, arg_x: c_int, arg_y: c_int) ?*struct_wlr_output_layout_output {
    var layout = arg_layout;
    _ = &layout;
    var output = arg_output;
    _ = &output;
    var x = arg_x;
    _ = &x;
    var y = arg_y;
    _ = &y;
    _ = &layout;
    _ = &output;
    _ = &x;
    _ = &y;
    return null;
}

pub export fn wlr_damage_ring_add_whole(arg_ring: [*c]struct_wlr_damage_ring) void {
    var ring = arg_ring;
    _ = &ring;
    _ = &ring;
}

pub export fn wlr_output_schedule_frame(arg_output: [*c]struct_wlr_output) void {
    var output = arg_output;
    _ = &output;
    _ = &output;
}

pub export fn wlr_output_effective_resolution(arg_output: [*c]struct_wlr_output, arg_width: [*c]c_int, arg_height: [*c]c_int) void {
    var output = arg_output;
    _ = &output;
    var width = arg_width;
    _ = &width;
    var height = arg_height;
    _ = &height;
    _ = &output;
    if (width != null) {
        width.* = 1920;
    }
    if (height != null) {
        height.* = 1080;
    }
}

pub export fn wlr_cursor_unset_image(arg_cursor: ?*struct_wlr_cursor) void {
    var cursor = arg_cursor;
    _ = &cursor;
    _ = &cursor;
}

pub export fn wlr_cursor_set_surface(arg_cursor: ?*struct_wlr_cursor, arg_surface: ?*struct_wlr_surface, arg_hotspot_x: i32, arg_hotspot_y: i32) void {
    var cursor = arg_cursor;
    _ = &cursor;
    var surface = arg_surface;
    _ = &surface;
    var hotspot_x = arg_hotspot_x;
    _ = &hotspot_x;
    var hotspot_y = arg_hotspot_y;
    _ = &hotspot_y;
    _ = &cursor;
    _ = &surface;
    _ = &hotspot_x;
    _ = &hotspot_y;
}

pub export fn wlr_cursor_set_xcursor(arg_cursor: ?*struct_wlr_cursor, arg_manager: ?*struct_wlr_xcursor_manager, arg_name: [*c]const u8) void {
    var cursor = arg_cursor;
    _ = &cursor;
    var manager = arg_manager;
    _ = &manager;
    var name = arg_name;
    _ = &name;
    _ = &cursor;
    _ = &manager;
    _ = &name;
}

pub export fn wlr_xcursor_manager_destroy(arg_manager: ?*struct_wlr_xcursor_manager) void {
    var manager = arg_manager;
    _ = &manager;
    _ = &manager;
}

pub export fn wlr_xcursor_manager_create(arg_name: [*c]const u8, arg_size: u32) ?*struct_wlr_xcursor_manager {
    var name = arg_name;
    _ = &name;
    var size = arg_size;
    _ = &size;
    _ = &name;
    _ = &size;
    return null;
}

pub export fn wlr_xcursor_manager_load(arg_manager: ?*struct_wlr_xcursor_manager, arg_scale: f32) void {
    var manager = arg_manager;
    _ = &manager;
    var scale = arg_scale;
    _ = &scale;
    _ = &manager;
    _ = &scale;
}

pub export fn wl_event_loop_add_timer(arg_loop: ?*struct_wl_event_loop, arg_func: wl_event_loop_timer_func_t, arg_data: ?*anyopaque) ?*struct_wl_event_source {
    var loop = arg_loop;
    _ = &loop;
    var func = arg_func;
    _ = &func;
    var data = arg_data;
    _ = &data;
    _ = &loop;
    _ = &func;
    _ = &data;
    return null;
}

pub export fn wl_display_get_event_loop(arg_display: ?*struct_wl_display) ?*struct_wl_event_loop {
    var display = arg_display;
    _ = &display;
    _ = &display;
    return null;
}

pub export fn wl_event_source_timer_update(arg_source: ?*struct_wl_event_source, arg_ms: c_int) c_int {
    var source = arg_source;
    _ = &source;
    var ms = arg_ms;
    _ = &ms;
    _ = &source;
    _ = &ms;
    return 0;
}

pub export fn wl_event_source_remove(arg_source: ?*struct_wl_event_source) c_int {
    var source = arg_source;
    _ = &source;
    _ = &source;
    return 0;
}

pub export fn wlr_keyboard_set_repeat_info(arg_kb: ?*struct_wlr_keyboard, arg_rate: i32, arg_delay: i32) void {
    var kb = arg_kb;
    _ = &kb;
    var rate = arg_rate;
    _ = &rate;
    var delay = arg_delay;
    _ = &delay;
    _ = &kb;
    _ = &rate;
    _ = &delay;
}

pub export fn wlr_keyboard_set_keymap(arg_kb: ?*struct_wlr_keyboard, arg_keymap: ?*struct_xkb_keymap) bool {
    var kb = arg_kb;
    _ = &kb;
    var keymap = arg_keymap;
    _ = &keymap;
    _ = &kb;
    _ = &keymap;
    return true;
}

pub export fn wlr_keyboard_notify_modifiers(arg_keyboard: ?*struct_wlr_keyboard, arg_mods_depressed: u32, arg_mods_latched: u32, arg_mods_locked: u32, arg_group: u32) void {
    var keyboard = arg_keyboard;
    _ = &keyboard;
    var mods_depressed = arg_mods_depressed;
    _ = &mods_depressed;
    var mods_latched = arg_mods_latched;
    _ = &mods_latched;
    var mods_locked = arg_mods_locked;
    _ = &mods_locked;
    var group = arg_group;
    _ = &group;
    _ = &keyboard;
    _ = &mods_depressed;
    _ = &mods_latched;
    _ = &mods_locked;
    _ = &group;
}

pub export fn wlr_keyboard_group_remove_keyboard(arg_group: ?*struct_wlr_keyboard_group, arg_keyboard: ?*struct_wlr_keyboard) bool {
    var group = arg_group;
    _ = &group;
    var keyboard = arg_keyboard;
    _ = &keyboard;
    _ = &group;
    _ = &keyboard;
    return true;
}

pub export fn wlr_keyboard_group_add_keyboard(arg_group: ?*struct_wlr_keyboard_group, arg_keyboard: ?*struct_wlr_keyboard) bool {
    var group = arg_group;
    _ = &group;
    var keyboard = arg_keyboard;
    _ = &keyboard;
    _ = &group;
    _ = &keyboard;
    return true;
}
