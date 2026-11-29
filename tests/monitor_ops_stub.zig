const std = @import("std");
const cc = @import("cc");
const ffi = @import("ffi");
const __helpers = std.zig.c_translation.helpers;
const __builtin = std.zig.c_translation.builtins;

const Client = cc.Client;
const Config = cc.Config;
const DecorateDrawData = cc.DecorateDrawData;
const KeyMode = cc.KeyMode;
const LayerSurface = cc.LayerSurface;
const Monitor = cc.Monitor;
const ResizeOpts = cc.ResizeOpts;
const enum_wl_output_transform = cc.enum_wl_output_transform;
const free = cc.free;
const memset = cc.memset;
const struct_AcwmServer = cc.struct_AcwmServer;
const struct_blur_data = cc.struct_blur_data;
const struct_timespec = cc.struct_timespec;
const struct_wl_list = cc.struct_wl_list;
const struct_wl_listener = cc.struct_wl_listener;
const struct_wl_signal = cc.struct_wl_signal;
const struct_wlr_box = cc.struct_wlr_box;
const struct_wlr_cursor = cc.struct_wlr_cursor;
const struct_wlr_input_device = cc.struct_wlr_input_device;
const struct_wlr_keyboard = cc.struct_wlr_keyboard;
const struct_wlr_output = cc.struct_wlr_output;
const struct_wlr_output_configuration_head_v1 = cc.struct_wlr_output_configuration_head_v1;
const struct_wlr_output_configuration_v1 = cc.struct_wlr_output_configuration_v1;
const struct_wlr_output_layout = cc.struct_wlr_output_layout;
const struct_wlr_output_layout_output = cc.struct_wlr_output_layout_output;
const struct_wlr_output_manager_v1 = ffi.struct_wlr_output_manager_v1;
const struct_wlr_output_mode = cc.struct_wlr_output_mode;
const struct_wlr_output_state = cc.struct_wlr_output_state;
const struct_wlr_scene_node = cc.struct_wlr_scene_node;
const struct_wlr_scene_optimized_blur = cc.struct_wlr_scene_optimized_blur;
const struct_wlr_scene_output = cc.struct_wlr_scene_output;
const struct_wlr_scene_rect = cc.struct_wlr_scene_rect;
const struct_wlr_scene_tree = cc.struct_wlr_scene_tree;
const struct_wlr_seat = cc.struct_wlr_seat;
const struct_wlr_session_lock_surface_v1 = cc.struct_wlr_session_lock_surface_v1;
const struct_wlr_surface = cc.struct_wlr_surface;
const struct_xkb_rule_names = cc.struct_xkb_rule_names;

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

pub export var stub_list_remove_calls: c_int = 0;

pub export fn wl_list_remove(arg_elm: [*c]struct_wl_list) void {
    var elm = arg_elm;
    _ = &elm;
    if ((elm.*.prev != null) and (elm.*.next != null)) {
        elm.*.prev.*.next = elm.*.next;
        elm.*.next.*.prev = elm.*.prev;
    }
    elm.*.next = elm;
    elm.*.prev = elm;
    stub_list_remove_calls += 1;
}

pub export var stub_monitor_close_calls: c_int = 0;

pub export fn monitor_close(arg_m: [*c]Monitor) void {
    var m = arg_m;
    _ = &m;
    _ = &m;
    stub_monitor_close_calls += 1;
}

pub export var stub_selected_calls: c_int = 0;

pub export var stub_selected_value: [*c]Monitor = null;

pub export fn set_selected_monitor(arg_m: [*c]Monitor) void {
    var m = arg_m;
    _ = &m;
    stub_selected_calls += 1;
    stub_selected_value = m;
    server.selected_monitor = m;
}

pub export var stub_dim_calls: c_int = 0;

pub export fn special_update_dim(arg_m: [*c]Monitor) void {
    var m = arg_m;
    _ = &m;
    _ = &m;
    stub_dim_calls += 1;
}

pub export var stub_arrange_layers_calls: c_int = 0;

pub export fn arrange_layers(arg_m: [*c]Monitor) void {
    var m = arg_m;
    _ = &m;
    _ = &m;
    stub_arrange_layers_calls += 1;
}

pub export var stub_arrange_calls: c_int = 0;

pub export fn arrange(arg_m: [*c]Monitor, arg_want_animation: bool, arg_from_view: bool) void {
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

pub export var stub_resize_calls: c_int = 0;

pub export var stub_resize_geo: struct_wlr_box = @import("std").mem.zeroes(struct_wlr_box);

pub export var stub_resize_interact: i32 = -@as(c_int, 1);

pub export fn resize(arg_c: [*c]Client, arg_geo: struct_wlr_box, arg_opts: ResizeOpts) void {
    var c = arg_c;
    _ = &c;
    var geo = arg_geo;
    _ = &geo;
    var opts = arg_opts;
    _ = &opts;
    _ = &c;
    stub_resize_calls += 1;
    stub_resize_geo = geo;
    stub_resize_interact = if (opts.interact) @as(c_int, 1) else @as(c_int, 0);
}

pub export var stub_focus_calls: c_int = 0;

pub export var stub_focus_client: [*c]Client = null;

pub export fn client_focus(arg_c: [*c]Client, arg_lift: i32) void {
    var c = arg_c;
    _ = &c;
    var lift = arg_lift;
    _ = &lift;
    _ = &lift;
    stub_focus_calls += 1;
    stub_focus_client = c;
}

pub export var stub_top_client: [*c]Client = null;

pub export fn client_focus_top(arg_m: [*c]Monitor) [*c]Client {
    var m = arg_m;
    _ = &m;
    _ = &m;
    return stub_top_client;
}

pub export var stub_notify_calls: c_int = 0;

pub export var stub_notify_surface: [*c]struct_wlr_surface = null;

pub export fn client_notify_enter(arg_s: [*c]struct_wlr_surface, arg_kb: [*c]struct_wlr_keyboard) void {
    var s = arg_s;
    _ = &s;
    var kb = arg_kb;
    _ = &kb;
    _ = &kb;
    stub_notify_calls += 1;
    stub_notify_surface = s;
}

pub export var stub_activate_calls: c_int = 0;

pub export fn client_activate_surface(arg_s: [*c]struct_wlr_surface, arg_activate: i32) void {
    var s = arg_s;
    _ = &s;
    var activate = arg_activate;
    _ = &activate;
    _ = &s;
    _ = &activate;
    stub_activate_calls += 1;
}

pub export var stub_change_mon_calls: c_int = 0;

pub export fn client_change_mon(arg_c: [*c]Client, arg_m: [*c]Monitor) void {
    var c = arg_c;
    _ = &c;
    var m = arg_m;
    _ = &m;
    _ = &c;
    _ = &m;
    stub_change_mon_calls += 1;
}

pub export var stub_reset_foreign_calls: c_int = 0;

pub export fn reset_foreign_tolevel(arg_c: [*c]Client, arg_oldmon: [*c]Monitor, arg_newmon: [*c]Monitor) void {
    var c = arg_c;
    _ = &c;
    var oldmon = arg_oldmon;
    _ = &oldmon;
    var newmon = arg_newmon;
    _ = &newmon;
    _ = &c;
    _ = &oldmon;
    _ = &newmon;
    stub_reset_foreign_calls += 1;
}

pub export var stub_size_per_calls: c_int = 0;

pub export fn set_size_per(arg_m: [*c]Monitor, arg_c: [*c]Client, arg_reset_proportion: bool) void {
    var m = arg_m;
    _ = &m;
    var c = arg_c;
    _ = &c;
    var reset_proportion = arg_reset_proportion;
    _ = &reset_proportion;
    _ = &m;
    _ = &c;
    _ = &reset_proportion;
    stub_size_per_calls += 1;
}

pub export var stub_xdg_update_calls: c_int = 0;

pub export fn xdg_output_update_all() void {
    stub_xdg_update_calls += 1;
}

pub export var stub_xwayland_primary_calls: c_int = 0;

pub export fn xwayland_primary_update() void {
    stub_xwayland_primary_calls += 1;
}

pub export var stub_xwayland_scale_calls: c_int = 0;

pub export fn xwayland_apply_scale(arg_c: [*c]Client) void {
    var c = arg_c;
    _ = &c;
    _ = &c;
    stub_xwayland_scale_calls += 1;
}

pub export var stub_enable_async_calls: c_int = 0;

pub export var stub_enable_async_value: bool = false;

pub export var stub_disable_async_calls: c_int = 0;

pub export fn enable_adaptive_sync(arg_m: [*c]Monitor, arg_state: [*c]struct_wlr_output_state) void {
    var m = arg_m;
    _ = &m;
    var state = arg_state;
    _ = &state;
    _ = &m;
    _ = &state;
    stub_enable_async_calls += 1;
    stub_enable_async_value = true;
}

pub export fn disable_adaptive_sync(arg_m: [*c]Monitor, arg_state: [*c]struct_wlr_output_state) void {
    var m = arg_m;
    _ = &m;
    var state = arg_state;
    _ = &state;
    _ = &m;
    _ = &state;
    stub_disable_async_calls += 1;
    stub_enable_async_value = false;
}

pub export var stub_acwm_commit_calls: c_int = 0;

pub export fn acwm_output_commit(arg_m: [*c]Monitor) bool {
    var m = arg_m;
    _ = &m;
    _ = &m;
    stub_acwm_commit_calls += 1;
    return true;
}

pub export var stub_scene_commit_calls: c_int = 0;

pub export fn acwm_scene_output_commit(arg_scene_output: [*c]struct_wlr_scene_output, arg_state: [*c]struct_wlr_output_state) bool {
    var scene_output = arg_scene_output;
    _ = &scene_output;
    var state = arg_state;
    _ = &state;
    _ = &scene_output;
    _ = &state;
    stub_scene_commit_calls += 1;
    return true;
}

pub export var stub_check_timeout_calls: c_int = 0;

pub export fn monitor_check_skip_frame_timeout(arg_m: [*c]Monitor) void {
    var m = arg_m;
    _ = &m;
    _ = &m;
    stub_check_timeout_calls += 1;
}

pub export var stub_stop_timer_calls: c_int = 0;

pub export fn monitor_stop_skip_frame_timer(arg_m: [*c]Monitor) void {
    var m = arg_m;
    _ = &m;
    _ = &m;
    stub_stop_timer_calls += 1;
}

pub export var stub_layer_draw_calls: c_int = 0;

pub export var stub_layer_draw_result: bool = false;

pub export fn layer_draw_frame(arg_l: [*c]LayerSurface) bool {
    var l = arg_l;
    _ = &l;
    _ = &l;
    stub_layer_draw_calls += 1;
    return stub_layer_draw_result;
}

pub export var stub_layer_fade_calls: c_int = 0;

pub export var stub_layer_fade_result: bool = false;

pub export fn layer_draw_fadeout_frame(arg_l: [*c]LayerSurface) bool {
    var l = arg_l;
    _ = &l;
    _ = &l;
    stub_layer_fade_calls += 1;
    if (stub_layer_fade_result) {
        free(@ptrCast(@alignCast(l)));
    }
    return stub_layer_fade_result;
}

pub export var stub_client_draw_calls: c_int = 0;

pub export var stub_client_draw_result: bool = false;

pub export fn client_draw_frame(arg_c: [*c]Client) bool {
    var c = arg_c;
    _ = &c;
    _ = &c;
    stub_client_draw_calls += 1;
    return stub_client_draw_result;
}

pub export var stub_client_fade_calls: c_int = 0;

pub export var stub_client_fade_result: bool = false;

pub export fn client_draw_fadeout_frame(arg_c: [*c]Client) bool {
    var c = arg_c;
    _ = &c;
    _ = &c;
    stub_client_fade_calls += 1;
    return stub_client_fade_result;
}

pub export var stub_client_surface_result: [*c]struct_wlr_surface = null;

pub export fn client_surface(arg_c: [*c]Client) [*c]struct_wlr_surface {
    var c = arg_c;
    _ = &c;
    _ = &c;
    return stub_client_surface_result;
}

pub export var stub_rendered_calls: c_int = 0;

pub export var stub_rendered_result: bool = false;

pub export fn client_is_rendered_on_mon(arg_c: [*c]Client, arg_m: [*c]Monitor) i32 {
    var c = arg_c;
    _ = &c;
    var m = arg_m;
    _ = &m;
    _ = &c;
    _ = &m;
    stub_rendered_calls += 1;
    return @intFromBool(stub_rendered_result);
}

pub export var stub_fresh_calls: c_int = 0;

pub export fn request_fresh_all_monitors() void {
    stub_fresh_calls += 1;
}

pub export var stub_config: struct_wlr_output_configuration_v1 = @import("std").mem.zeroes(struct_wlr_output_configuration_v1);

pub export var stub_heads: [8]struct_wlr_output_configuration_head_v1 = @import("std").mem.zeroes([8]struct_wlr_output_configuration_head_v1);

pub export var stub_head_next: c_int = 0;

pub export var stub_config_create_calls: c_int = 0;

pub export var stub_head_create_calls: c_int = 0;

pub export var stub_succeeded_calls: c_int = 0;

pub export var stub_failed_calls: c_int = 0;

pub export var stub_config_destroy_calls: c_int = 0;

pub export var stub_manager_set_calls: c_int = 0;

pub export fn wlr_output_configuration_v1_create() [*c]struct_wlr_output_configuration_v1 {
    stub_config_create_calls += 1;
    _ = memset(@ptrCast(@alignCast(&stub_config)), 0, @sizeOf(@TypeOf(stub_config)));
    stub_config.heads.next = &stub_config.heads;
    stub_config.heads.prev = &stub_config.heads;
    return &stub_config;
}

pub export fn wlr_output_configuration_head_v1_create(arg_config_1: [*c]struct_wlr_output_configuration_v1, arg_output: [*c]struct_wlr_output) [*c]struct_wlr_output_configuration_head_v1 {
    var config_1 = arg_config_1;
    _ = &config_1;
    var output = arg_output;
    _ = &output;
    _ = &config_1;
    var head: [*c]struct_wlr_output_configuration_head_v1 = &stub_heads[
        @bitCast(@as(isize, @intCast(blk: {
            const ref = &stub_head_next;
            const tmp = ref.*;
            ref.* += 1;
            break :blk tmp;
        })))
    ];
    _ = &head;
    _ = memset(@ptrCast(@alignCast(head)), 0, @sizeOf(@TypeOf(head.*)));
    head.*.state.output = output;
    stub_head_create_calls += 1;
    return head;
}

pub export fn wlr_output_configuration_v1_send_succeeded(arg_config_1: [*c]struct_wlr_output_configuration_v1) void {
    var config_1 = arg_config_1;
    _ = &config_1;
    _ = &config_1;
    stub_succeeded_calls += 1;
}

pub export fn wlr_output_configuration_v1_send_failed(arg_config_1: [*c]struct_wlr_output_configuration_v1) void {
    var config_1 = arg_config_1;
    _ = &config_1;
    _ = &config_1;
    stub_failed_calls += 1;
}

pub export fn wlr_output_configuration_v1_destroy(arg_config_1: [*c]struct_wlr_output_configuration_v1) void {
    var config_1 = arg_config_1;
    _ = &config_1;
    _ = &config_1;
    stub_config_destroy_calls += 1;
}

pub export fn wlr_output_manager_v1_set_configuration(arg_manager: [*c]struct_wlr_output_manager_v1, arg_config_1: [*c]struct_wlr_output_configuration_v1) void {
    var manager = arg_manager;
    _ = &manager;
    var config_1 = arg_config_1;
    _ = &config_1;
    _ = &manager;
    _ = &config_1;
    stub_manager_set_calls += 1;
}

pub export var stub_layout_remove_calls: c_int = 0;

pub export var stub_layout_add_calls: c_int = 0;

pub export var stub_layout_add_auto_calls: c_int = 0;

pub export var stub_layout_add_x: i32 = 0;

pub export var stub_layout_add_y: i32 = 0;

pub export var stub_box_result: struct_wlr_box = @import("std").mem.zeroes(struct_wlr_box);

pub export var stub_layout_has_output: bool = false;

pub export fn wlr_output_layout_remove(arg_layout: [*c]struct_wlr_output_layout, arg_output: [*c]struct_wlr_output) void {
    var layout = arg_layout;
    _ = &layout;
    var output = arg_output;
    _ = &output;
    _ = &layout;
    _ = &output;
    stub_layout_remove_calls += 1;
}

pub export fn wlr_output_layout_add_auto(arg_layout: [*c]struct_wlr_output_layout, arg_output: [*c]struct_wlr_output) [*c]struct_wlr_output_layout_output {
    var layout = arg_layout;
    _ = &layout;
    var output = arg_output;
    _ = &output;
    _ = &layout;
    _ = &output;
    stub_layout_add_auto_calls += 1;
    return null;
}

pub export fn wlr_output_layout_add(arg_layout: [*c]struct_wlr_output_layout, arg_output: [*c]struct_wlr_output, arg_x: i32, arg_y: i32) [*c]struct_wlr_output_layout_output {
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
    stub_layout_add_calls += 1;
    stub_layout_add_x = x;
    stub_layout_add_y = y;
    return null;
}

pub export fn wlr_output_layout_get(arg_layout: [*c]struct_wlr_output_layout, arg_reference: [*c]struct_wlr_output) [*c]struct_wlr_output_layout_output {
    var layout = arg_layout;
    _ = &layout;
    var reference = arg_reference;
    _ = &reference;
    _ = &layout;
    _ = &reference;
    return @ptrCast(@alignCast(if (stub_layout_has_output) @as(?*anyopaque, @ptrCast(@alignCast(@as([*c]struct_wlr_output_layout_output, @ptrFromInt(@as(usize, @intCast(@as(c_int, 4096)))))))) else @as(?*anyopaque, null)));
}

pub export fn wlr_output_layout_get_box(arg_layout: [*c]struct_wlr_output_layout, arg_reference: [*c]struct_wlr_output, arg_dest_box: [*c]struct_wlr_box) void {
    var layout = arg_layout;
    _ = &layout;
    var reference = arg_reference;
    _ = &reference;
    var dest_box = arg_dest_box;
    _ = &dest_box;
    _ = &layout;
    _ = &reference;
    dest_box.* = stub_box_result;
}

pub export var stub_scene_pos_calls: c_int = 0;

pub export var stub_scene_pos_x: i32 = 0;

pub export var stub_scene_pos_y: i32 = 0;

pub export var stub_rect_size_calls: c_int = 0;

pub export var stub_rect_size_w: i32 = 0;

pub export var stub_rect_size_h: i32 = 0;

pub export var stub_blur_size_calls: c_int = 0;

pub export var stub_blur_size_w: i32 = 0;

pub export var stub_blur_size_h: i32 = 0;

pub export var stub_scene_output_pos_calls: c_int = 0;

pub export var stub_frame_done_calls: c_int = 0;

pub export var stub_cursor_move_calls: c_int = 0;

pub export var stub_lock_configure_calls: c_int = 0;

pub export fn wlr_scene_node_set_position(arg_node: [*c]struct_wlr_scene_node, arg_x: i32, arg_y: i32) void {
    var node = arg_node;
    _ = &node;
    var x = arg_x;
    _ = &x;
    var y = arg_y;
    _ = &y;
    node.*.x = x;
    node.*.y = y;
    stub_scene_pos_calls += 1;
    stub_scene_pos_x = x;
    stub_scene_pos_y = y;
}

pub export fn wlr_scene_rect_set_size(arg_rect: [*c]struct_wlr_scene_rect, arg_width: c_int, arg_height: c_int) void {
    var rect = arg_rect;
    _ = &rect;
    var width = arg_width;
    _ = &width;
    var height = arg_height;
    _ = &height;
    _ = &rect;
    stub_rect_size_calls += 1;
    stub_rect_size_w = width;
    stub_rect_size_h = height;
}

pub export fn wlr_scene_optimized_blur_set_size(arg_blur: [*c]struct_wlr_scene_optimized_blur, arg_width: c_int, arg_height: c_int) void {
    var blur = arg_blur;
    _ = &blur;
    var width = arg_width;
    _ = &width;
    var height = arg_height;
    _ = &height;
    _ = &blur;
    stub_blur_size_calls += 1;
    stub_blur_size_w = width;
    stub_blur_size_h = height;
}

pub export fn wlr_scene_output_set_position(arg_scene_output: [*c]struct_wlr_scene_output, arg_x: i32, arg_y: i32) void {
    var scene_output = arg_scene_output;
    _ = &scene_output;
    var x = arg_x;
    _ = &x;
    var y = arg_y;
    _ = &y;
    _ = &scene_output;
    _ = &x;
    _ = &y;
    stub_scene_output_pos_calls += 1;
}

pub export fn wlr_scene_output_send_frame_done(arg_scene_output: [*c]struct_wlr_scene_output, arg_now: [*c]struct_timespec) void {
    var scene_output = arg_scene_output;
    _ = &scene_output;
    var now = arg_now;
    _ = &now;
    _ = &scene_output;
    _ = &now;
    stub_frame_done_calls += 1;
}

pub export fn wlr_cursor_move(arg_cursor: ?*struct_wlr_cursor, arg_device: [*c]struct_wlr_input_device, arg_delta_x: f64, arg_delta_y: f64) void {
    var cursor = arg_cursor;
    _ = &cursor;
    var device = arg_device;
    _ = &device;
    var delta_x = arg_delta_x;
    _ = &delta_x;
    var delta_y = arg_delta_y;
    _ = &delta_y;
    _ = &cursor;
    _ = &device;
    _ = &delta_x;
    _ = &delta_y;
    stub_cursor_move_calls += 1;
}

pub export fn wlr_session_lock_surface_v1_configure(arg_surface: [*c]struct_wlr_session_lock_surface_v1, arg_width: u32, arg_height: u32) u32 {
    var surface = arg_surface;
    _ = &surface;
    var width = arg_width;
    _ = &width;
    var height = arg_height;
    _ = &height;
    _ = &surface;
    _ = &width;
    _ = &height;
    stub_lock_configure_calls += 1;
    return 0;
}

pub export fn wlr_seat_get_keyboard(arg_seat: [*c]struct_wlr_seat) [*c]struct_wlr_keyboard {
    var seat = arg_seat;
    _ = &seat;
    _ = &seat;
    return null;
}

pub export var stub_test_result: bool = true;

pub export var stub_test_calls: c_int = 0;

pub export fn wlr_output_test_state(arg_output: [*c]struct_wlr_output, arg_state: [*c]const struct_wlr_output_state) bool {
    var output = arg_output;
    _ = &output;
    var state = arg_state;
    _ = &state;
    _ = &output;
    _ = &state;
    stub_test_calls += 1;
    return stub_test_result;
}

pub export var stub_commit_result: bool = true;

pub export var stub_commit_calls: c_int = 0;

pub export fn wlr_output_commit_state(arg_output: [*c]struct_wlr_output, arg_state: [*c]const struct_wlr_output_state) bool {
    var output = arg_output;
    _ = &output;
    var state = arg_state;
    _ = &state;
    _ = &output;
    _ = &state;
    stub_commit_calls += 1;
    return stub_commit_result;
}

pub export var stub_state_enabled_calls: c_int = 0;

pub export var stub_state_enabled: bool = false;

pub export var stub_state_mode_calls: c_int = 0;

pub export var stub_state_custom_calls: c_int = 0;

pub export var stub_state_transform_calls: c_int = 0;

pub export var stub_state_scale_calls: c_int = 0;

pub export var stub_state_finish_calls: c_int = 0;

pub export fn wlr_output_state_set_enabled(arg_state: [*c]struct_wlr_output_state, arg_enabled: bool) void {
    var state = arg_state;
    _ = &state;
    var enabled = arg_enabled;
    _ = &enabled;
    _ = &state;
    stub_state_enabled_calls += 1;
    stub_state_enabled = enabled;
}

pub export fn wlr_output_state_set_mode(arg_state: [*c]struct_wlr_output_state, arg_mode: [*c]struct_wlr_output_mode) void {
    var state = arg_state;
    _ = &state;
    var mode = arg_mode;
    _ = &mode;
    _ = &state;
    _ = &mode;
    stub_state_mode_calls += 1;
}

pub export fn wlr_output_state_set_custom_mode(arg_state: [*c]struct_wlr_output_state, arg_width: i32, arg_height: i32, arg_refresh: i32) void {
    var state = arg_state;
    _ = &state;
    var width = arg_width;
    _ = &width;
    var height = arg_height;
    _ = &height;
    var refresh = arg_refresh;
    _ = &refresh;
    _ = &state;
    _ = &width;
    _ = &height;
    _ = &refresh;
    stub_state_custom_calls += 1;
}

pub export fn wlr_output_state_set_transform(arg_state: [*c]struct_wlr_output_state, arg_transform: enum_wl_output_transform) void {
    var state = arg_state;
    _ = &state;
    var transform = arg_transform;
    _ = &transform;
    _ = &state;
    _ = &transform;
    stub_state_transform_calls += 1;
}

pub export fn wlr_output_state_set_scale(arg_state: [*c]struct_wlr_output_state, arg_scale: f32) void {
    var state = arg_state;
    _ = &state;
    var scale = arg_scale;
    _ = &scale;
    _ = &state;
    _ = &scale;
    stub_state_scale_calls += 1;
}

pub export fn wlr_output_state_finish(arg_state: [*c]struct_wlr_output_state) void {
    var state = arg_state;
    _ = &state;
    _ = &state;
    stub_state_finish_calls += 1;
}

pub export fn client_is_x11(arg_c: [*c]Client) i32 {
    var c = arg_c;
    _ = &c;
    _ = &c;
    return 0;
}
