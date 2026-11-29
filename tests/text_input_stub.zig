const std = @import("std");
const cc = @import("cc");
const ffi = @import("ffi");
const __helpers = std.zig.c_translation.helpers;
const __builtin = std.zig.c_translation.builtins;

const Config = cc.Config;
const DecorateDrawData = cc.DecorateDrawData;
const KeyMode = cc.KeyMode;
const Monitor = cc.Monitor;
const calloc = cc.calloc;
const struct_AcwmServer = cc.struct_AcwmServer;
const struct_Monitor = cc.struct_Monitor;
const struct_blur_data = cc.struct_blur_data;
const struct_wl_client = cc.struct_wl_client;
const struct_wl_list = cc.struct_wl_list;
const struct_wl_listener = cc.struct_wl_listener;
const struct_wl_resource = cc.struct_wl_resource;
const struct_wl_signal = cc.struct_wl_signal;
const struct_wlr_box = cc.struct_wlr_box;
const struct_wlr_input_device = cc.struct_wlr_input_device;
const struct_wlr_input_method_keyboard_grab_v2 = cc.struct_wlr_input_method_keyboard_grab_v2;
const struct_wlr_input_method_v2 = cc.struct_wlr_input_method_v2;
const struct_wlr_input_popup_surface_v2 = cc.struct_wlr_input_popup_surface_v2;
const struct_wlr_keyboard = cc.struct_wlr_keyboard;
const struct_wlr_keyboard_modifiers = cc.struct_wlr_keyboard_modifiers;
const struct_wlr_layer_surface_v1 = cc.struct_wlr_layer_surface_v1;
const struct_wlr_output = cc.struct_wlr_output;
const struct_wlr_output_layout = cc.struct_wlr_output_layout;
const struct_wlr_scene_node = cc.struct_wlr_scene_node;
const struct_wlr_scene_tree = cc.struct_wlr_scene_tree;
const struct_wlr_seat = cc.struct_wlr_seat;
const struct_wlr_surface = cc.struct_wlr_surface;
const struct_wlr_text_input_v3 = cc.struct_wlr_text_input_v3;
const struct_wlr_virtual_keyboard_v1 = cc.struct_wlr_virtual_keyboard_v1;
const struct_wlr_xdg_positioner_rules = cc.struct_wlr_xdg_positioner_rules;
const struct_wlr_xdg_surface = cc.struct_wlr_xdg_surface;
const struct_xkb_rule_names = cc.struct_xkb_rule_names;

pub export var stub_surface: struct_wlr_surface = @import("std").mem.zeroes(struct_wlr_surface);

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

pub export fn wl_list_init(arg_l: [*c]struct_wl_list) void {
    var l = arg_l;
    _ = &l;
    l.*.next = l;
    l.*.prev = l;
}

pub export fn wl_list_insert(arg_l: [*c]struct_wl_list, arg_e: [*c]struct_wl_list) void {
    var l = arg_l;
    _ = &l;
    var e = arg_e;
    _ = &e;
    e.*.next = e;
    e.*.prev = e;
    if (l != null) {
        e.*.next = l.*.next;
        e.*.prev = l;
        l.*.next.*.prev = e;
        l.*.next = e;
    }
}

pub export fn wl_list_remove(arg_e: [*c]struct_wl_list) void {
    var e = arg_e;
    _ = &e;
    if ((e.*.prev != null) and (e.*.next != null)) {
        e.*.prev.*.next = e.*.next;
        e.*.next.*.prev = e.*.prev;
    }
    e.*.next = e;
    e.*.prev = e;
}

pub export fn ecalloc(arg_n: usize, arg_s: usize) ?*anyopaque {
    var n = arg_n;
    _ = &n;
    var s = arg_s;
    _ = &s;
    return calloc(n, s);
}

pub export var stub_client: ?*struct_wl_client = @ptrFromInt(@as(usize, @intCast(@as(c_int, 4096))));

pub export fn wl_resource_get_client(arg_r: [*c]struct_wl_resource) ?*struct_wl_client {
    var r = arg_r;
    _ = &r;
    _ = &r;
    return stub_client;
}

pub export var stub_vk: struct_wlr_virtual_keyboard_v1 = @import("std").mem.zeroes(struct_wlr_virtual_keyboard_v1);

pub export var stub_virtual_keyboard: [*c]struct_wlr_virtual_keyboard_v1 = null;

pub export fn wlr_input_device_get_virtual_keyboard(arg_d: [*c]struct_wlr_input_device) [*c]struct_wlr_virtual_keyboard_v1 {
    var d = arg_d;
    _ = &d;
    _ = &d;
    return stub_virtual_keyboard;
}

pub export var stub_set_kb_calls: c_int = 0;

pub export var stub_send_mods_calls: c_int = 0;

pub export var stub_send_key_calls: c_int = 0;

pub export fn wlr_input_method_keyboard_grab_v2_set_keyboard(arg_g: [*c]struct_wlr_input_method_keyboard_grab_v2, arg_k: [*c]struct_wlr_keyboard) void {
    var g = arg_g;
    _ = &g;
    var k = arg_k;
    _ = &k;
    _ = &g;
    _ = &k;
    stub_set_kb_calls += 1;
}

pub export fn wlr_input_method_keyboard_grab_v2_send_modifiers(arg_g: [*c]struct_wlr_input_method_keyboard_grab_v2, arg_m: [*c]struct_wlr_keyboard_modifiers) void {
    var g = arg_g;
    _ = &g;
    var m = arg_m;
    _ = &m;
    _ = &g;
    _ = &m;
    stub_send_mods_calls += 1;
}

pub export fn wlr_input_method_keyboard_grab_v2_send_key(arg_g: [*c]struct_wlr_input_method_keyboard_grab_v2, arg_t: u32, arg_k: u32, arg_s: u32) void {
    var g = arg_g;
    _ = &g;
    var t = arg_t;
    _ = &t;
    var k = arg_k;
    _ = &k;
    var s = arg_s;
    _ = &s;
    _ = &g;
    _ = &t;
    _ = &k;
    _ = &s;
    stub_send_key_calls += 1;
}

pub export var stub_activate_calls: c_int = 0;

pub export var stub_deactivate_calls: c_int = 0;

pub export var stub_im_done_calls: c_int = 0;

pub export var stub_unavailable_calls: c_int = 0;

pub export fn wlr_input_method_v2_send_activate(arg_m: [*c]struct_wlr_input_method_v2) void {
    var m = arg_m;
    _ = &m;
    _ = &m;
    stub_activate_calls += 1;
}

pub export fn wlr_input_method_v2_send_deactivate(arg_m: [*c]struct_wlr_input_method_v2) void {
    var m = arg_m;
    _ = &m;
    _ = &m;
    stub_deactivate_calls += 1;
}

pub export fn wlr_input_method_v2_send_done(arg_m: [*c]struct_wlr_input_method_v2) void {
    var m = arg_m;
    _ = &m;
    _ = &m;
    stub_im_done_calls += 1;
}

pub export fn wlr_input_method_v2_send_unavailable(arg_m: [*c]struct_wlr_input_method_v2) void {
    var m = arg_m;
    _ = &m;
    _ = &m;
    stub_unavailable_calls += 1;
}

pub export var stub_surrounding_calls: c_int = 0;

pub export var stub_cause_calls: c_int = 0;

pub export var stub_content_calls: c_int = 0;

pub export fn wlr_input_method_v2_send_surrounding_text(arg_m: [*c]struct_wlr_input_method_v2, arg_t: [*c]const u8, arg_c: u32, arg_a: u32) void {
    var m = arg_m;
    _ = &m;
    var t = arg_t;
    _ = &t;
    var c = arg_c;
    _ = &c;
    var a = arg_a;
    _ = &a;
    _ = &m;
    _ = &t;
    _ = &c;
    _ = &a;
    stub_surrounding_calls += 1;
}

pub export fn wlr_input_method_v2_send_text_change_cause(arg_m: [*c]struct_wlr_input_method_v2, arg_c: u32) void {
    var m = arg_m;
    _ = &m;
    var c = arg_c;
    _ = &c;
    _ = &m;
    _ = &c;
    stub_cause_calls += 1;
}

pub export fn wlr_input_method_v2_send_content_type(arg_m: [*c]struct_wlr_input_method_v2, arg_h: u32, arg_p: u32) void {
    var m = arg_m;
    _ = &m;
    var h = arg_h;
    _ = &h;
    var p = arg_p;
    _ = &p;
    _ = &m;
    _ = &h;
    _ = &p;
    stub_content_calls += 1;
}

pub export var stub_preedit_calls: c_int = 0;

pub export var stub_commit_calls: c_int = 0;

pub export var stub_delete_calls: c_int = 0;

pub export var stub_ti_done_calls: c_int = 0;

pub export var stub_leave_calls: c_int = 0;

pub export var stub_enter_calls: c_int = 0;

pub export fn wlr_text_input_v3_send_preedit_string(arg_i: [*c]struct_wlr_text_input_v3, arg_t: [*c]const u8, arg_b: i32, arg_e: i32) void {
    var i = arg_i;
    _ = &i;
    var t = arg_t;
    _ = &t;
    var b = arg_b;
    _ = &b;
    var e = arg_e;
    _ = &e;
    _ = &i;
    _ = &t;
    _ = &b;
    _ = &e;
    stub_preedit_calls += 1;
}

pub export fn wlr_text_input_v3_send_commit_string(arg_i: [*c]struct_wlr_text_input_v3, arg_t: [*c]const u8) void {
    var i = arg_i;
    _ = &i;
    var t = arg_t;
    _ = &t;
    _ = &i;
    _ = &t;
    stub_commit_calls += 1;
}

pub export fn wlr_text_input_v3_send_delete_surrounding_text(arg_i: [*c]struct_wlr_text_input_v3, arg_b: u32, arg_a: u32) void {
    var i = arg_i;
    _ = &i;
    var b = arg_b;
    _ = &b;
    var a = arg_a;
    _ = &a;
    _ = &i;
    _ = &b;
    _ = &a;
    stub_delete_calls += 1;
}

pub export fn wlr_text_input_v3_send_done(arg_i: [*c]struct_wlr_text_input_v3) void {
    var i = arg_i;
    _ = &i;
    _ = &i;
    stub_ti_done_calls += 1;
}

pub export fn wlr_text_input_v3_send_leave(arg_i: [*c]struct_wlr_text_input_v3) void {
    var i = arg_i;
    _ = &i;
    i.*.focused_surface = null;
    stub_leave_calls += 1;
}

pub export fn wlr_text_input_v3_send_enter(arg_i: [*c]struct_wlr_text_input_v3, arg_s: [*c]struct_wlr_surface) void {
    var i = arg_i;
    _ = &i;
    var s = arg_s;
    _ = &s;
    i.*.focused_surface = s;
    stub_enter_calls += 1;
}

pub export var stub_seat_mods_calls: c_int = 0;

pub export fn wlr_seat_keyboard_notify_modifiers(arg_s: [*c]struct_wlr_seat, arg_m: [*c]const struct_wlr_keyboard_modifiers) void {
    var s = arg_s;
    _ = &s;
    var m = arg_m;
    _ = &m;
    _ = &s;
    _ = &m;
    stub_seat_mods_calls += 1;
}

pub export var stub_seat_kb: [*c]struct_wlr_keyboard = null;

pub export fn wlr_seat_get_keyboard(arg_s: [*c]struct_wlr_seat) [*c]struct_wlr_keyboard {
    var s = arg_s;
    _ = &s;
    _ = &s;
    return stub_seat_kb;
}

pub export var stub_xdg: [*c]struct_wlr_xdg_surface = null;

pub export fn wlr_xdg_surface_try_from_wlr_surface(arg_s: [*c]struct_wlr_surface) [*c]struct_wlr_xdg_surface {
    var s = arg_s;
    _ = &s;
    _ = &s;
    return stub_xdg;
}

pub export var stub_layer: ?*struct_wlr_layer_surface_v1 = null;

pub export fn wlr_layer_surface_v1_try_from_wlr_surface(arg_s: [*c]struct_wlr_surface) ?*struct_wlr_layer_surface_v1 {
    var s = arg_s;
    _ = &s;
    _ = &s;
    return stub_layer;
}

pub export var stub_coords_calls: c_int = 0;

pub export var stub_coord_x: i32 = 0;

pub export var stub_coord_y: i32 = 0;

pub export fn wlr_scene_node_coords(arg_n: [*c]struct_wlr_scene_node, arg_x: [*c]i32, arg_y: [*c]i32) bool {
    var n = arg_n;
    _ = &n;
    var x = arg_x;
    _ = &x;
    var y = arg_y;
    _ = &y;
    _ = &n;
    stub_coords_calls += 1;
    x.* = stub_coord_x;
    y.* = stub_coord_y;
    return true;
}

pub export var stub_pos_calls: c_int = 0;

pub export var stub_pos_x: i32 = 0;

pub export var stub_pos_y: i32 = 0;

pub export fn wlr_scene_node_set_position(arg_n: [*c]struct_wlr_scene_node, arg_x: i32, arg_y: i32) void {
    var n = arg_n;
    _ = &n;
    var x = arg_x;
    _ = &x;
    var y = arg_y;
    _ = &y;
    _ = &n;
    stub_pos_calls += 1;
    stub_pos_x = x;
    stub_pos_y = y;
}

pub export var stub_raise_calls: c_int = 0;

pub export var stub_destroy_node_calls: c_int = 0;

pub export fn wlr_scene_node_raise_to_top(arg_n: [*c]struct_wlr_scene_node) void {
    var n = arg_n;
    _ = &n;
    _ = &n;
    stub_raise_calls += 1;
}

pub export fn wlr_scene_node_destroy(arg_n: [*c]struct_wlr_scene_node) void {
    var n = arg_n;
    _ = &n;
    _ = &n;
    stub_destroy_node_calls += 1;
}

pub export var stub_tree: struct_wlr_scene_tree = @import("std").mem.zeroes(struct_wlr_scene_tree);

pub export fn wlr_scene_tree_create(arg_p: [*c]struct_wlr_scene_tree) [*c]struct_wlr_scene_tree {
    var p = arg_p;
    _ = &p;
    _ = &p;
    return &stub_tree;
}

pub export var stub_subtree: struct_wlr_scene_tree = @import("std").mem.zeroes(struct_wlr_scene_tree);

pub export fn wlr_scene_subsurface_tree_create(arg_p: [*c]struct_wlr_scene_tree, arg_s: [*c]struct_wlr_surface) [*c]struct_wlr_scene_tree {
    var p = arg_p;
    _ = &p;
    var s = arg_s;
    _ = &s;
    _ = &p;
    _ = &s;
    return &stub_subtree;
}

pub export fn wlr_output_layout_get_box(arg_l: [*c]struct_wlr_output_layout, arg_o: [*c]struct_wlr_output, arg_b: [*c]struct_wlr_box) void {
    var l = arg_l;
    _ = &l;
    var o = arg_o;
    _ = &o;
    var b = arg_b;
    _ = &b;
    _ = &l;
    _ = &o;
    b.*.x = 0;
    b.*.y = 0;
    b.*.width = 1000;
    b.*.height = 800;
}

pub export fn wlr_xdg_positioner_rules_get_geometry(arg_r: [*c]const struct_wlr_xdg_positioner_rules, arg_b: [*c]struct_wlr_box) void {
    var r = arg_r;
    _ = &r;
    var b = arg_b;
    _ = &b;
    b.*.x = r.*.anchor_rect.x;
    b.*.y = r.*.anchor_rect.y + r.*.anchor_rect.height;
    b.*.width = r.*.size.width;
    b.*.height = r.*.size.height;
}

pub export fn wlr_xdg_positioner_rules_unconstrain_box(arg_r: [*c]const struct_wlr_xdg_positioner_rules, arg_bounds: [*c]const struct_wlr_box, arg_box: [*c]struct_wlr_box) void {
    var r = arg_r;
    _ = &r;
    var bounds = arg_bounds;
    _ = &bounds;
    var box = arg_box;
    _ = &box;
    _ = &r;
    if ((box.*.x + box.*.width) > bounds.*.width) {
        box.*.x = bounds.*.width - box.*.width;
    }
}

pub export var stub_rect_calls: c_int = 0;

pub export var stub_rect: struct_wlr_box = @import("std").mem.zeroes(struct_wlr_box);

pub export fn wlr_input_popup_surface_v2_send_text_input_rectangle(arg_p: [*c]struct_wlr_input_popup_surface_v2, arg_r: [*c]struct_wlr_box) void {
    var p = arg_p;
    _ = &p;
    var r = arg_r;
    _ = &r;
    _ = &p;
    stub_rect_calls += 1;
    stub_rect = r.*;
}

pub export var stub_nearest: [*c]struct_Monitor = null;

pub export fn get_monitor_nearest_to(arg_x: i32, arg_y: i32) [*c]Monitor {
    var x = arg_x;
    _ = &x;
    var y = arg_y;
    _ = &y;
    _ = &x;
    _ = &y;
    return stub_nearest;
}

pub export var stub_scene_set_calls: c_int = 0;

pub export fn acwm_scene_node_set(arg_n: [*c]struct_wlr_scene_node, arg_t: u32, arg_o: ?*anyopaque) bool {
    var n = arg_n;
    _ = &n;
    var t = arg_t;
    _ = &t;
    var o = arg_o;
    _ = &o;
    _ = &n;
    _ = &t;
    _ = &o;
    stub_scene_set_calls += 1;
    return true;
}
