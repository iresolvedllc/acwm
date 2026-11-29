const std = @import("std");
const cc = @import("cc");
const ffi = @import("ffi");
const __helpers = std.zig.c_translation.helpers;
const __builtin = std.zig.c_translation.builtins;

const AcwmBarDecoration = cc.AcwmBarDecoration;
const AcwmDimNode = cc.AcwmDimNode;
const Client = cc.Client;
const Config = cc.Config;
const DecorateDrawData = cc.DecorateDrawData;
const DwindleNode = cc.DwindleNode;
const KeyMode = cc.KeyMode;
const LayerSurface = cc.LayerSurface;
const Monitor = cc.Monitor;
const __syscall_slong_t = ffi.__syscall_slong_t;
const __time_t = ffi.__time_t;
const calloc = cc.calloc;
const clockid_t = cc.clockid_t;
const memcpy = cc.memcpy;
const struct_AcwmServer = cc.struct_AcwmServer;
const struct_blur_data = cc.struct_blur_data;
const struct_clipped_region = cc.struct_clipped_region;
const struct_fx_corner_radii = cc.struct_fx_corner_radii;
const struct_ivec2 = cc.struct_ivec2;
const struct_timespec = cc.struct_timespec;
const struct_wl_list = cc.struct_wl_list;
const struct_wl_listener = cc.struct_wl_listener;
const struct_wl_signal = cc.struct_wl_signal;
const struct_wlr_box = cc.struct_wlr_box;
const struct_wlr_scene_blur = cc.struct_wlr_scene_blur;
const struct_wlr_scene_buffer = cc.struct_wlr_scene_buffer;
const struct_wlr_scene_node = cc.struct_wlr_scene_node;
const struct_wlr_scene_rect = cc.struct_wlr_scene_rect;
const struct_wlr_scene_shadow = cc.struct_wlr_scene_shadow;
const struct_wlr_scene_surface = cc.struct_wlr_scene_surface;
const struct_wlr_scene_tree = cc.struct_wlr_scene_tree;
const struct_wlr_seat = cc.struct_wlr_seat;
const struct_wlr_subsurface = cc.struct_wlr_subsurface;
const struct_wlr_surface = cc.struct_wlr_surface;
const struct_wlr_xdg_popup = cc.struct_wlr_xdg_popup;
const struct_wlr_xwayland_surface = cc.struct_wlr_xwayland_surface;
const struct_xkb_rule_names = cc.struct_xkb_rule_names;
const truncate = ffi.truncate;
const wlr_scene_buffer_iterator_func_t = ffi.wlr_scene_buffer_iterator_func_t;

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

pub export var stub_gesture: c_int = 0;

pub export fn client_gesture_driven(arg_c: [*c]const Client) bool {
    var c = arg_c;
    _ = &c;
    _ = &c;
    return stub_gesture != @as(c_int, 0);
}

pub export var stub_scroller: c_int = 0;

pub export fn is_scroller_layout(arg_m: [*c]Monitor) bool {
    var m = arg_m;
    _ = &m;
    _ = &m;
    return stub_scroller != @as(c_int, 0);
}

pub export var stub_tag: u32 = 0;

pub export fn get_mon_curtag(arg_m: [*c]const Monitor) u32 {
    var m = arg_m;
    _ = &m;
    _ = &m;
    return stub_tag;
}

pub export var stub_card_radii_calls: c_int = 0;

pub export var stub_card_radii: struct_fx_corner_radii = @import("std").mem.zeroes(struct_fx_corner_radii);

pub export fn overview_card_set_corner_radii(arg_c: [*c]Client, arg_corners: struct_fx_corner_radii) void {
    var c = arg_c;
    _ = &c;
    var corners = arg_corners;
    _ = &corners;
    _ = &c;
    stub_card_radii_calls += 1;
    stub_card_radii = corners;
}

pub export var stub_rect_w: c_int = -@as(c_int, 1);

pub export var stub_rect_h: c_int = -@as(c_int, 1);

pub export var stub_rect_call_count: c_int = 0;

pub export var stub_rect_call_w: [16]c_int = @import("std").mem.zeroes([16]c_int);

pub export var stub_rect_call_h: [16]c_int = @import("std").mem.zeroes([16]c_int);

pub export fn wlr_scene_rect_set_size(arg_rect: [*c]struct_wlr_scene_rect, arg_width: c_int, arg_height: c_int) void {
    var rect = arg_rect;
    _ = &rect;
    var width = arg_width;
    _ = &width;
    var height = arg_height;
    _ = &height;
    _ = &rect;
    stub_rect_w = width;
    stub_rect_h = height;
    if (stub_rect_call_count < @as(c_int, 16)) {
        stub_rect_call_w[@bitCast(@as(isize, @intCast(stub_rect_call_count)))] = width;
        stub_rect_call_h[@bitCast(@as(isize, @intCast(stub_rect_call_count)))] = height;
    }
    stub_rect_call_count += 1;
}

pub export var stub_dest_size_calls: c_int = 0;

pub export var stub_dest_w: c_int = 0;

pub export var stub_dest_h: c_int = 0;

pub export fn wlr_scene_buffer_set_dest_size(arg_buffer: [*c]struct_wlr_scene_buffer, arg_width: c_int, arg_height: c_int) void {
    var buffer = arg_buffer;
    _ = &buffer;
    var width = arg_width;
    _ = &width;
    var height = arg_height;
    _ = &height;
    _ = &buffer;
    stub_dest_size_calls += 1;
    stub_dest_w = width;
    stub_dest_h = height;
}

pub export var stub_buffer_radii_calls: c_int = 0;

pub export var stub_buffer_radii: struct_fx_corner_radii = @import("std").mem.zeroes(struct_fx_corner_radii);

pub export fn wlr_scene_buffer_set_corner_radii(arg_buffer: [*c]struct_wlr_scene_buffer, arg_radii: struct_fx_corner_radii) void {
    var buffer = arg_buffer;
    _ = &buffer;
    var radii = arg_radii;
    _ = &radii;
    _ = &buffer;
    stub_buffer_radii_calls += 1;
    stub_buffer_radii = radii;
}

pub export var stub_blur_radii_calls: c_int = 0;

pub export var stub_blur_radii: struct_fx_corner_radii = @import("std").mem.zeroes(struct_fx_corner_radii);

pub export fn wlr_scene_blur_set_corner_radii(arg_blur: [*c]struct_wlr_scene_blur, arg_radii: struct_fx_corner_radii) void {
    var blur = arg_blur;
    _ = &blur;
    var radii = arg_radii;
    _ = &radii;
    _ = &blur;
    stub_blur_radii_calls += 1;
    stub_blur_radii = radii;
}

pub export var stub_for_each_calls: c_int = 0;

pub export var stub_iterate: c_int = 0;

pub export var stub_scene_buffer: [*c]struct_wlr_scene_buffer = null;

pub export fn wlr_scene_node_for_each_buffer(arg_node: [*c]struct_wlr_scene_node, arg_iterator: wlr_scene_buffer_iterator_func_t, arg_user_data: ?*anyopaque) void {
    var node = arg_node;
    _ = &node;
    var iterator = arg_iterator;
    _ = &iterator;
    var user_data = arg_user_data;
    _ = &user_data;
    _ = &node;
    stub_for_each_calls += 1;
    if (stub_iterate != 0) {
        iterator.?(stub_scene_buffer, 0, 0, user_data);
    }
}

pub export var stub_scene_surface: [*c]struct_wlr_scene_surface = null;

pub export fn wlr_scene_surface_try_from_buffer(arg_buffer: [*c]struct_wlr_scene_buffer) [*c]struct_wlr_scene_surface {
    var buffer = arg_buffer;
    _ = &buffer;
    _ = &buffer;
    return stub_scene_surface;
}

pub export var stub_subsurface: ?*struct_wlr_subsurface = null;

pub export fn wlr_subsurface_try_from_wlr_surface(arg_surface: ?*struct_wlr_surface) ?*struct_wlr_subsurface {
    var surface = arg_surface;
    _ = &surface;
    _ = &surface;
    return stub_subsurface;
}

pub export var stub_popup: ?*struct_wlr_xdg_popup = null;

pub export fn wlr_xdg_popup_try_from_wlr_surface(arg_surface: ?*struct_wlr_surface) ?*struct_wlr_xdg_popup {
    var surface = arg_surface;
    _ = &surface;
    _ = &surface;
    return stub_popup;
}

pub export var stub_xwayland_surface: ?*struct_wlr_xwayland_surface = null;

pub export fn wlr_xwayland_surface_try_from_wlr_surface(arg_surface: ?*struct_wlr_surface) ?*struct_wlr_xwayland_surface {
    var surface = arg_surface;
    _ = &surface;
    _ = &surface;
    return stub_xwayland_surface;
}

pub export var stub_surface: ?*struct_wlr_surface = null;

pub export fn client_surface(arg_c: [*c]Client) ?*struct_wlr_surface {
    var c = arg_c;
    _ = &c;
    _ = &c;
    return stub_surface;
}

pub export var stub_hit_no_border: c_int = 0;

pub export fn check_hit_no_border(arg_c: [*c]Client) bool {
    var c = arg_c;
    _ = &c;
    _ = &c;
    return stub_hit_no_border != @as(c_int, 0);
}

pub export var stub_wants_group_bar: c_int = 0;

pub export fn client_wants_group_bar(arg_c: [*c]Client) bool {
    var c = arg_c;
    _ = &c;
    _ = &c;
    return stub_wants_group_bar != @as(c_int, 0);
}

pub export var stub_group_head: [*c]Client = null;

pub export fn client_group_head(arg_c: [*c]Client) [*c]Client {
    var c = arg_c;
    _ = &c;
    return if (@as(?*anyopaque, @ptrCast(@alignCast(stub_group_head))) != @as(?*anyopaque, null)) stub_group_head else c;
}

pub export var stub_tab_visible_calls: c_int = 0;

pub export fn client_check_tab_node_visible(arg_c: [*c]Client) void {
    var c = arg_c;
    _ = &c;
    _ = &c;
    stub_tab_visible_calls += 1;
}

pub export var stub_visibility_calls: c_int = 0;

pub export fn client_update_visibility(arg_c: [*c]Client) void {
    var c = arg_c;
    _ = &c;
    _ = &c;
    stub_visibility_calls += 1;
}

pub export var stub_client_tag: u32 = 0;

pub export fn get_client_tag_idx(arg_c: [*c]const Client) u32 {
    var c = arg_c;
    _ = &c;
    _ = &c;
    return stub_client_tag;
}

pub export var stub_dnode: ?*DwindleNode = null;

pub export fn dwindle_find_leaf(arg_node: ?*DwindleNode, arg_c: [*c]Client) ?*DwindleNode {
    var node = arg_node;
    _ = &node;
    var c = arg_c;
    _ = &c;
    _ = &node;
    _ = &c;
    return stub_dnode;
}

pub export var stub_dim_enabled_calls: c_int = 0;

pub export var stub_dim_enabled_value: c_int = -@as(c_int, 1);

pub export var stub_dim_radius_calls: c_int = 0;

pub export var stub_dim_radius: c_int = -@as(c_int, 1);

pub export var stub_dim_box_calls: c_int = 0;

pub export var stub_dim_box: [4]c_int = @import("std").mem.zeroes([4]c_int);

pub export fn acwm_dim_node_set_enabled(arg_node: [*c]AcwmDimNode, arg_enabled: bool) void {
    var node = arg_node;
    _ = &node;
    var enabled = arg_enabled;
    _ = &enabled;
    _ = &node;
    stub_dim_enabled_calls += 1;
    stub_dim_enabled_value = if (enabled) @as(c_int, 1) else @as(c_int, 0);
}

pub export fn acwm_dim_node_set_radius(arg_node: [*c]AcwmDimNode, arg_radius: i32) void {
    var node = arg_node;
    _ = &node;
    var radius = arg_radius;
    _ = &radius;
    _ = &node;
    stub_dim_radius_calls += 1;
    stub_dim_radius = radius;
}

pub export fn acwm_dim_node_set_box(arg_node: [*c]AcwmDimNode, arg_x: i32, arg_y: i32, arg_width: i32, arg_height: i32) void {
    var node = arg_node;
    _ = &node;
    var x = arg_x;
    _ = &x;
    var y = arg_y;
    _ = &y;
    var width = arg_width;
    _ = &width;
    var height = arg_height;
    _ = &height;
    _ = &node;
    stub_dim_box_calls += 1;
    stub_dim_box[@as(c_int, 0)] = x;
    stub_dim_box[@as(c_int, 1)] = y;
    stub_dim_box[@as(c_int, 2)] = width;
    stub_dim_box[@as(c_int, 3)] = height;
}

pub export var stub_bar_size_calls: c_int = 0;

pub export var stub_bar_w: c_int = 0;

pub export var stub_bar_h: c_int = 0;

pub export fn acwm_bar_decoration_set_size(arg_node: [*c]AcwmBarDecoration, arg_width: i32, arg_height: i32) void {
    var node = arg_node;
    _ = &node;
    var width = arg_width;
    _ = &width;
    var height = arg_height;
    _ = &height;
    _ = &node;
    stub_bar_size_calls += 1;
    stub_bar_w = width;
    stub_bar_h = height;
}

pub export var stub_node_enabled_calls: c_int = 0;

pub export var stub_node_enabled_value: c_int = -@as(c_int, 1);

pub export var stub_node_enabled_ptr: [*c]struct_wlr_scene_node = null;

pub export fn wlr_scene_node_set_enabled(arg_node: [*c]struct_wlr_scene_node, arg_enabled: bool) void {
    var node = arg_node;
    _ = &node;
    var enabled = arg_enabled;
    _ = &enabled;
    stub_node_enabled_calls += 1;
    stub_node_enabled_value = if (enabled) @as(c_int, 1) else @as(c_int, 0);
    stub_node_enabled_ptr = node;
    if (node != null) {
        node.*.enabled = enabled;
    }
}

pub export var stub_node_pos_calls: c_int = 0;

pub export var stub_pos_node: [24][*c]struct_wlr_scene_node = @import("std").mem.zeroes([24][*c]struct_wlr_scene_node);

pub export var stub_pos_x: [24]i32 = @import("std").mem.zeroes([24]i32);

pub export var stub_pos_y: [24]i32 = @import("std").mem.zeroes([24]i32);

pub export fn wlr_scene_node_set_position(arg_node: [*c]struct_wlr_scene_node, arg_x: c_int, arg_y: c_int) void {
    var node = arg_node;
    _ = &node;
    var x = arg_x;
    _ = &x;
    var y = arg_y;
    _ = &y;
    if (stub_node_pos_calls < @as(c_int, 24)) {
        stub_pos_node[@bitCast(@as(isize, @intCast(stub_node_pos_calls)))] = node;
        stub_pos_x[@bitCast(@as(isize, @intCast(stub_node_pos_calls)))] = x;
        stub_pos_y[@bitCast(@as(isize, @intCast(stub_node_pos_calls)))] = y;
    }
    stub_node_pos_calls += 1;
}

pub export var stub_lower_calls: c_int = 0;

pub export var stub_raise_calls: c_int = 0;

pub export fn wlr_scene_node_lower_to_bottom(arg_node: [*c]struct_wlr_scene_node) void {
    var node = arg_node;
    _ = &node;
    _ = &node;
    stub_lower_calls += 1;
}

pub export fn wlr_scene_node_raise_to_top(arg_node: [*c]struct_wlr_scene_node) void {
    var node = arg_node;
    _ = &node;
    _ = &node;
    stub_raise_calls += 1;
}

pub export var stub_shadow_size_calls: c_int = 0;

pub export var stub_shadow_w: c_int = 0;

pub export var stub_shadow_h: c_int = 0;

pub export fn wlr_scene_shadow_set_size(arg_shadow: [*c]struct_wlr_scene_shadow, arg_width: c_int, arg_height: c_int) void {
    var shadow = arg_shadow;
    _ = &shadow;
    var width = arg_width;
    _ = &width;
    var height = arg_height;
    _ = &height;
    _ = &shadow;
    stub_shadow_size_calls += 1;
    stub_shadow_w = width;
    stub_shadow_h = height;
}

pub export var stub_shadow_clip_calls: c_int = 0;

pub export var stub_shadow_clip: struct_clipped_region = @import("std").mem.zeroes(struct_clipped_region);

pub export fn wlr_scene_shadow_set_clipped_region(arg_shadow: [*c]struct_wlr_scene_shadow, arg_region: struct_clipped_region) void {
    var shadow = arg_shadow;
    _ = &shadow;
    var region = arg_region;
    _ = &region;
    _ = &shadow;
    stub_shadow_clip_calls += 1;
    stub_shadow_clip = region;
}

pub export var stub_rect_corner_calls: c_int = 0;

pub export var stub_rect_corners: struct_fx_corner_radii = @import("std").mem.zeroes(struct_fx_corner_radii);

pub export fn wlr_scene_rect_set_corner_radii(arg_rect: [*c]struct_wlr_scene_rect, arg_radii: struct_fx_corner_radii) void {
    var rect = arg_rect;
    _ = &rect;
    var radii = arg_radii;
    _ = &radii;
    _ = &rect;
    stub_rect_corner_calls += 1;
    stub_rect_corners = radii;
}

pub export var stub_rect_clip_calls: c_int = 0;

pub export var stub_rect_clip: struct_clipped_region = @import("std").mem.zeroes(struct_clipped_region);

pub export fn wlr_scene_rect_set_clipped_region(arg_rect: [*c]struct_wlr_scene_rect, arg_region: struct_clipped_region) void {
    var rect = arg_rect;
    _ = &rect;
    var region = arg_region;
    _ = &region;
    _ = &rect;
    stub_rect_clip_calls += 1;
    stub_rect_clip = region;
}

pub export var stub_blur_size_calls: c_int = 0;

pub export var stub_blur_w: c_int = 0;

pub export var stub_blur_h: c_int = 0;

pub export fn wlr_scene_blur_set_size(arg_blur: [*c]struct_wlr_scene_blur, arg_width: c_int, arg_height: c_int) void {
    var blur = arg_blur;
    _ = &blur;
    var width = arg_width;
    _ = &width;
    var height = arg_height;
    _ = &height;
    _ = &blur;
    stub_blur_size_calls += 1;
    stub_blur_w = width;
    stub_blur_h = height;
}

pub export fn wlr_box_intersection(arg_dest: [*c]struct_wlr_box, arg_box_a: [*c]const struct_wlr_box, arg_box_b: [*c]const struct_wlr_box) bool {
    var dest = arg_dest;
    _ = &dest;
    var box_a = arg_box_a;
    _ = &box_a;
    var box_b = arg_box_b;
    _ = &box_b;
    var x1: c_int = if (box_a.*.x > box_b.*.x) box_a.*.x else box_b.*.x;
    _ = &x1;
    var y1_1: c_int = if (box_a.*.y > box_b.*.y) box_a.*.y else box_b.*.y;
    _ = &y1_1;
    var x2: c_int = if ((box_a.*.x + box_a.*.width) < (box_b.*.x + box_b.*.width)) box_a.*.x + box_a.*.width else box_b.*.x + box_b.*.width;
    _ = &x2;
    var y2: c_int = if ((box_a.*.y + box_a.*.height) < (box_b.*.y + box_b.*.height)) box_a.*.y + box_a.*.height else box_b.*.y + box_b.*.height;
    _ = &y2;
    if ((x2 <= x1) or (y2 <= y1_1)) {
        dest.*.x = blk: {
            const tmp = blk_1: {
                const tmp_2 = blk_2: {
                    const tmp_3 = @as(c_int, 0);
                    dest.*.height = tmp_3;
                    break :blk_2 tmp_3;
                };
                dest.*.width = tmp_2;
                break :blk_1 tmp_2;
            };
            dest.*.y = tmp;
            break :blk tmp;
        };
        return false;
    }
    dest.*.x = x1;
    dest.*.y = y1_1;
    dest.*.width = x2 - x1;
    dest.*.height = y2 - y1_1;
    return true;
}

pub export var stub_get_clip_calls: c_int = 0;

pub export var stub_clip: struct_wlr_box = struct_wlr_box{
    .x = 0,
    .y = 0,
    .width = 100,
    .height = 80,
};

pub export fn client_get_clip(arg_c: [*c]Client, arg_clip: [*c]struct_wlr_box) void {
    var c = arg_c;
    _ = &c;
    var clip = arg_clip;
    _ = &clip;
    _ = &c;
    stub_get_clip_calls += 1;
    clip.* = stub_clip;
}

pub export var stub_get_geometry_calls: c_int = 0;

pub export var stub_geometry: struct_wlr_box = struct_wlr_box{
    .x = 0,
    .y = 0,
    .width = 100,
    .height = 80,
};

pub export fn client_get_geometry(arg_c: [*c]Client, arg_geom: [*c]struct_wlr_box) void {
    var c = arg_c;
    _ = &c;
    var geom = arg_geom;
    _ = &geom;
    _ = &c;
    stub_get_geometry_calls += 1;
    geom.* = stub_geometry;
}

pub export var stub_is_x11: c_int = 0;

pub export fn client_is_x11(arg_c: [*c]Client) i32 {
    var c = arg_c;
    _ = &c;
    _ = &c;
    return stub_is_x11;
}

pub export var stub_xwayland_clip_calls: c_int = 0;

pub export var stub_xwayland_clip: struct_wlr_box = @import("std").mem.zeroes(struct_wlr_box);

pub export fn client_update_xwayland_clip(arg_c: [*c]Client, arg_clip: [*c]struct_wlr_box) void {
    var c = arg_c;
    _ = &c;
    var clip = arg_clip;
    _ = &clip;
    _ = &c;
    stub_xwayland_clip_calls += 1;
    stub_xwayland_clip = clip.*;
}

pub export var stub_xwayland_dest_calls: c_int = 0;

pub export fn client_update_xwayland_dest_size(arg_c: [*c]Client) void {
    var c = arg_c;
    _ = &c;
    _ = &c;
    stub_xwayland_dest_calls += 1;
}

pub export var stub_unmanaged: c_int = 0;

pub export fn client_is_unmanaged(arg_c: [*c]Client) i32 {
    var c = arg_c;
    _ = &c;
    _ = &c;
    return stub_unmanaged;
}

pub export var stub_border_color_calls: c_int = 0;

pub export var stub_border_color: [4]f32 = @import("std").mem.zeroes([4]f32);

pub export fn client_set_border_color(arg_c: [*c]Client, arg_color: [*c]const f32) void {
    var c = arg_c;
    _ = &c;
    var color = arg_color;
    _ = &color;
    _ = &c;
    stub_border_color_calls += 1;
    _ = memcpy(@ptrCast(@alignCast(@as([*c]f32, @ptrCast(@alignCast(&stub_border_color))))), @ptrCast(@alignCast(color)), @sizeOf(@TypeOf(stub_border_color)));
}

pub export var stub_overview_layout_calls: c_int = 0;

pub export fn overview_layout_card(arg_c: [*c]Client) void {
    var c = arg_c;
    _ = &c;
    _ = &c;
    stub_overview_layout_calls += 1;
}

pub export var stub_overview_destroy_calls: c_int = 0;

pub export fn overview_destroy_card(arg_c: [*c]Client) void {
    var c = arg_c;
    _ = &c;
    _ = &c;
    stub_overview_destroy_calls += 1;
}

pub export var stub_tabbar_calls: c_int = 0;

pub export fn client_draw_tabbar(arg_c: [*c]Client, arg_offsets: struct_ivec2) void {
    var c = arg_c;
    _ = &c;
    var offsets = arg_offsets;
    _ = &offsets;
    _ = &c;
    _ = &offsets;
    stub_tabbar_calls += 1;
}

pub export var stub_pointer_client: [*c]Client = null;

pub export var stub_node_sx: f64 = @floatFromInt(@as(c_int, 1));

pub export var stub_node_sy: f64 = @floatFromInt(@as(c_int, 2));

pub export var stub_node_at_point_calls: c_int = 0;

pub export fn node_at_point(arg_x: f64, arg_y: f64, arg_psurface: [*c]?*struct_wlr_surface, arg_pc: [*c][*c]Client, arg_pl: [*c]?*LayerSurface, arg_bar: [*c][*c]AcwmBarDecoration, arg_nx: [*c]f64, arg_ny: [*c]f64) void {
    var x = arg_x;
    _ = &x;
    var y = arg_y;
    _ = &y;
    var psurface = arg_psurface;
    _ = &psurface;
    var pc = arg_pc;
    _ = &pc;
    var pl = arg_pl;
    _ = &pl;
    var bar = arg_bar;
    _ = &bar;
    var nx = arg_nx;
    _ = &nx;
    var ny = arg_ny;
    _ = &ny;
    _ = &x;
    _ = &y;
    _ = &psurface;
    _ = &pl;
    _ = &bar;
    stub_node_at_point_calls += 1;
    if (pc != null) {
        pc.* = stub_pointer_client;
    }
    if (nx != null) {
        nx.* = stub_node_sx;
    }
    if (ny != null) {
        ny.* = stub_node_sy;
    }
}

pub export var stub_opacity_calls: c_int = 0;

pub export var stub_opacity: f64 = @floatFromInt(@as(c_int, 0));

pub export fn scene_buffer_apply_opacity(arg_buffer: [*c]struct_wlr_scene_buffer, arg_sx: i32, arg_sy: i32, arg_data: ?*anyopaque) void {
    var buffer = arg_buffer;
    _ = &buffer;
    var sx = arg_sx;
    _ = &sx;
    var sy = arg_sy;
    _ = &sy;
    var data = arg_data;
    _ = &data;
    _ = &buffer;
    _ = &sx;
    _ = &sy;
    stub_opacity_calls += 1;
    if (data != null) {
        stub_opacity = @as([*c]f64, @ptrCast(@alignCast(data))).*;
    }
}

pub export var stub_curve: f64 = @floatFromInt(-@as(c_int, 1));

pub export fn find_animation_curve_at(arg_t: f64, arg_type: i32) f64 {
    var t = arg_t;
    _ = &t;
    var @"type" = arg_type;
    _ = &@"type";
    _ = &@"type";
    if (stub_curve >= @as(f64, @floatFromInt(@as(c_int, 0)))) return stub_curve;
    return if (t >= @as(f64, 1.0)) @as(f64, 1.0) else if (t < @as(f64, 0.0)) @as(f64, 0.0) else t;
}

pub export var stub_now_ms: u32 = 0;

pub export var stub_clock_calls: c_int = 0;

pub export fn clock_gettime(arg_clk: clockid_t, arg_ts: [*c]struct_timespec) c_int {
    var clk = arg_clk;
    _ = &clk;
    var ts = arg_ts;
    _ = &ts;
    _ = &clk;
    stub_clock_calls += 1;
    ts.*.tv_sec = stub_now_ms / @as(u32, 1000);
    ts.*.tv_nsec = (stub_now_ms % @as(u32, 1000)) *% @as(u32, 1000000);
    return 0;
}

pub export fn timespec_to_ms(arg_ts: [*c]struct_timespec) u32 {
    var ts = arg_ts;
    _ = &ts;
    return @bitCast(@as(c_int, @truncate((ts.*.tv_sec * @as(__time_t, 1000)) + @divTrunc(ts.*.tv_nsec, @as(__syscall_slong_t, 1000000)))));
}

pub export var stub_get_now_ms: u32 = 1000;

pub export fn get_now_in_ms() u32 {
    return stub_get_now_ms;
}

pub export var stub_fresh_monitors_calls: c_int = 0;

pub export fn request_fresh_all_monitors() void {
    stub_fresh_monitors_calls += 1;
}

pub export fn ecalloc(arg_nmemb: usize, arg_size: usize) ?*anyopaque {
    var nmemb = arg_nmemb;
    _ = &nmemb;
    var size = arg_size;
    _ = &size;
    return calloc(nmemb, size);
}

pub export var stub_surface_clip_calls: c_int = 0;

pub export var stub_surface_clip: struct_wlr_box = @import("std").mem.zeroes(struct_wlr_box);

pub export fn wlr_scene_subsurface_tree_set_clip(arg_node: [*c]struct_wlr_scene_node, arg_clip: [*c]const struct_wlr_box) void {
    var node = arg_node;
    _ = &node;
    var clip = arg_clip;
    _ = &clip;
    _ = &node;
    stub_surface_clip_calls += 1;
    stub_surface_clip = clip.*;
}

pub export var stub_tree_destroy_calls: c_int = 0;

pub export fn wlr_scene_node_destroy(arg_node: [*c]struct_wlr_scene_node) void {
    var node = arg_node;
    _ = &node;
    _ = &node;
    stub_tree_destroy_calls += 1;
}

pub export var stub_snapshot_calls: c_int = 0;

pub export var stub_snapshot_tree: [*c]struct_wlr_scene_tree = null;

pub export fn wlr_scene_tree_snapshot(arg_node: [*c]struct_wlr_scene_node, arg_parent: [*c]struct_wlr_scene_tree) [*c]struct_wlr_scene_tree {
    var node = arg_node;
    _ = &node;
    var parent = arg_parent;
    _ = &parent;
    _ = &node;
    _ = &parent;
    stub_snapshot_calls += 1;
    return stub_snapshot_tree;
}

pub export var stub_pointer_enter_calls: c_int = 0;

pub export fn wlr_seat_pointer_notify_enter(arg_seat: ?*struct_wlr_seat, arg_surface: ?*struct_wlr_surface, arg_sx: f64, arg_sy: f64) void {
    var seat = arg_seat;
    _ = &seat;
    var surface = arg_surface;
    _ = &surface;
    var sx = arg_sx;
    _ = &sx;
    var sy = arg_sy;
    _ = &sy;
    _ = &seat;
    _ = &surface;
    _ = &sx;
    _ = &sy;
    stub_pointer_enter_calls += 1;
}

pub export var stub_bounds_calls: c_int = 0;

pub export var stub_bounds: struct_wlr_box = @import("std").mem.zeroes(struct_wlr_box);

pub export fn client_apply_bounds(arg_c: [*c]Client, arg_bbox: [*c]struct_wlr_box) void {
    var c = arg_c;
    _ = &c;
    var bbox = arg_bbox;
    _ = &bbox;
    _ = &c;
    stub_bounds_calls += 1;
    stub_bounds = bbox.*;
}

pub export var stub_size_bound_calls: c_int = 0;

pub export fn client_set_size_bound(arg_c: [*c]Client) void {
    var c = arg_c;
    _ = &c;
    _ = &c;
    stub_size_bound_calls += 1;
}

pub export var stub_set_size_calls: c_int = 0;

pub export var stub_set_size_w: u32 = 0;

pub export var stub_set_size_h: u32 = 0;

pub export var stub_set_size_force: c_int = 0;

pub export var stub_configure_serial: u32 = 0;

pub export fn client_set_size(arg_c: [*c]Client, arg_width: u32, arg_height: u32, arg_force_configure: bool) u32 {
    var c = arg_c;
    _ = &c;
    var width = arg_width;
    _ = &width;
    var height = arg_height;
    _ = &height;
    var force_configure = arg_force_configure;
    _ = &force_configure;
    _ = &c;
    stub_set_size_calls += 1;
    stub_set_size_w = width;
    stub_set_size_h = height;
    stub_set_size_force = if (force_configure) @as(c_int, 1) else @as(c_int, 0);
    return stub_configure_serial;
}

pub export var stub_border_color_update_calls: c_int = 0;

pub export fn client_update_border_color(arg_c: [*c]Client) void {
    var c = arg_c;
    _ = &c;
    _ = &c;
    stub_border_color_update_calls += 1;
}

pub export fn wlr_box_equal(arg_a: [*c]const struct_wlr_box, arg_b: [*c]const struct_wlr_box) bool {
    var a = arg_a;
    _ = &a;
    var b = arg_b;
    _ = &b;
    return (((a.*.x == b.*.x) and (a.*.y == b.*.y)) and (a.*.width == b.*.width)) and (a.*.height == b.*.height);
}

pub export var stub_get_border_color: [4]f32 = [4]f32{
    0.1,
    0.2,
    0.3,
    1.0,
};

pub export var stub_get_dim_color: [4]f32 = [4]f32{
    0.4,
    0.5,
    0.6,
    1.0,
};

pub export fn get_border_color(arg_c: [*c]Client) [*c]f32 {
    var c = arg_c;
    _ = &c;
    _ = &c;
    return @ptrCast(@alignCast(&stub_get_border_color));
}

pub export fn get_dim_color(arg_c: [*c]Client) [*c]f32 {
    var c = arg_c;
    _ = &c;
    _ = &c;
    return @ptrCast(@alignCast(&stub_get_dim_color));
}

pub export var stub_set_opacity_calls: c_int = 0;

pub export var stub_set_opacity_value: f32 = @floatFromInt(-@as(c_int, 1));

pub export fn client_set_opacity(arg_c: [*c]Client, arg_opacity: f64) void {
    var c = arg_c;
    _ = &c;
    var opacity = arg_opacity;
    _ = &opacity;
    _ = &c;
    stub_set_opacity_calls += 1;
    stub_set_opacity_value = @floatCast(opacity);
}

pub export var stub_state_colors_calls: c_int = 0;

pub export var stub_state_border: [4]f32 = @import("std").mem.zeroes([4]f32);

pub export var stub_state_dim: [4]f32 = @import("std").mem.zeroes([4]f32);

pub export fn client_set_state_colors(arg_c: [*c]Client, arg_border_color: [*c]const f32, arg_dim_color: [*c]const f32) void {
    var c = arg_c;
    _ = &c;
    var border_color = arg_border_color;
    _ = &border_color;
    var dim_color = arg_dim_color;
    _ = &dim_color;
    _ = &c;
    stub_state_colors_calls += 1;
    _ = memcpy(@ptrCast(@alignCast(@as([*c]f32, @ptrCast(@alignCast(&stub_state_border))))), @ptrCast(@alignCast(border_color)), @sizeOf(@TypeOf(stub_state_border)));
    _ = memcpy(@ptrCast(@alignCast(@as([*c]f32, @ptrCast(@alignCast(&stub_state_dim))))), @ptrCast(@alignCast(dim_color)), @sizeOf(@TypeOf(stub_state_dim)));
}

pub export var stub_blur_strength_calls: c_int = 0;

pub export var stub_blur_alpha_calls: c_int = 0;

pub export var stub_blur_strength: f32 = @floatFromInt(-@as(c_int, 1));

pub export var stub_blur_alpha: f32 = @floatFromInt(-@as(c_int, 1));

pub export fn wlr_scene_blur_set_strength(arg_blur: [*c]struct_wlr_scene_blur, arg_strength: f32) void {
    var blur = arg_blur;
    _ = &blur;
    var strength = arg_strength;
    _ = &strength;
    _ = &blur;
    stub_blur_strength_calls += 1;
    stub_blur_strength = strength;
}

pub export fn wlr_scene_blur_set_alpha(arg_blur: [*c]struct_wlr_scene_blur, arg_alpha: f32) void {
    var blur = arg_blur;
    _ = &blur;
    var alpha = arg_alpha;
    _ = &alpha;
    _ = &blur;
    stub_blur_alpha_calls += 1;
    stub_blur_alpha = alpha;
}

pub export var stub_blur_wallpaper: c_int = 0;

pub export fn client_blur_uses_wallpaper(arg_c: [*c]Client) bool {
    var c = arg_c;
    _ = &c;
    _ = &c;
    return stub_blur_wallpaper != @as(c_int, 0);
}

pub export var stub_force_render_result: c_int = 0;

pub export fn client_force_render(arg_c: [*c]Client) bool {
    var c = arg_c;
    _ = &c;
    _ = &c;
    return stub_force_render_result != @as(c_int, 0);
}
