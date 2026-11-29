const std = @import("std");
const cc_ = @import("cc");
const ffi_ = @import("ffi");
const __helpers = std.zig.c_translation.helpers;
const __builtin = std.zig.c_translation.builtins;

const Arg = cc_.Arg;
const Client = cc_.Client;
const Config = cc_.Config;
const DecorateDrawData = cc_.DecorateDrawData;
const KeyMode = cc_.KeyMode;
const Monitor = cc_.Monitor;
const WLR_COLOR_ENCODING_NONE = cc_.WLR_COLOR_ENCODING_NONE;
const WLR_COLOR_NAMED_PRIMARIES_SRGB = cc_.WLR_COLOR_NAMED_PRIMARIES_SRGB;
const WLR_COLOR_RANGE_NONE = cc_.WLR_COLOR_RANGE_NONE;
const WLR_COLOR_TRANSFER_FUNCTION_GAMMA22 = cc_.WLR_COLOR_TRANSFER_FUNCTION_GAMMA22;
const calloc = cc_.calloc;
const clockid_t = cc_.clockid_t;
const enum_wl_output_transform = cc_.enum_wl_output_transform;
const enum_wlr_color_encoding = cc_.enum_wlr_color_encoding;
const enum_wlr_color_named_primaries = cc_.enum_wlr_color_named_primaries;
const enum_wlr_color_range = cc_.enum_wlr_color_range;
const enum_wlr_color_transfer_function = cc_.enum_wlr_color_transfer_function;
const enum_wlr_scale_filter_mode = cc_.enum_wlr_scale_filter_mode;
const enum_wp_color_manager_v1_primaries = cc_.enum_wp_color_manager_v1_primaries;
const enum_wp_color_manager_v1_transfer_function = cc_.enum_wp_color_manager_v1_transfer_function;
const enum_wp_color_representation_surface_v1_coefficients = ffi_.enum_wp_color_representation_surface_v1_coefficients;
const enum_wp_color_representation_surface_v1_range = ffi_.enum_wp_color_representation_surface_v1_range;
const struct_AcwmServer = cc_.struct_AcwmServer;
const struct_blur_data = cc_.struct_blur_data;
const struct_timespec = cc_.struct_timespec;
const struct_wl_event_loop = cc_.struct_wl_event_loop;
const struct_wl_list = cc_.struct_wl_list;
const struct_wl_listener = cc_.struct_wl_listener;
const struct_wl_signal = cc_.struct_wl_signal;
const struct_wlr_alpha_modifier_surface_v1_state = cc_.struct_wlr_alpha_modifier_surface_v1_state;
const struct_wlr_box = cc_.struct_wlr_box;
const struct_wlr_buffer = cc_.struct_wlr_buffer;
const struct_wlr_color_representation_v1_surface_state = cc_.struct_wlr_color_representation_v1_surface_state;
const struct_wlr_fbox = cc_.struct_wlr_fbox;
const struct_wlr_image_description_v1_data = cc_.struct_wlr_image_description_v1_data;
const struct_wlr_linux_drm_syncobj_surface_v1_state = cc_.struct_wlr_linux_drm_syncobj_surface_v1_state;
const struct_wlr_output = cc_.struct_wlr_output;
const struct_wlr_scene_buffer = cc_.struct_wlr_scene_buffer;
const struct_wlr_scene_buffer_set_buffer_options = cc_.struct_wlr_scene_buffer_set_buffer_options;
const struct_wlr_scene_node = cc_.struct_wlr_scene_node;
const struct_wlr_scene_rect = cc_.struct_wlr_scene_rect;
const struct_wlr_scene_tree = cc_.struct_wlr_scene_tree;
const struct_wlr_surface = cc_.struct_wlr_surface;
const struct_xkb_rule_names = cc_.struct_xkb_rule_names;
const wlr_surface_iterator_func_t = ffi_.wlr_surface_iterator_func_t;

const struct_wlr_drm_syncobj_timeline_19 = cc_.struct_wlr_drm_syncobj_timeline;
const zeroes = std.mem.zeroes;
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

pub export fn get_tags_first_tag(arg_t: u32) u32 {
    var t = arg_t;
    _ = &t;
    _ = &t;
    return 1;
}

pub export var stub_surface: struct_wlr_surface = @import("std").mem.zeroes(struct_wlr_surface);

pub export fn client_surface(arg_c: [*c]Client) [*c]struct_wlr_surface {
    var c = arg_c;
    _ = &c;
    _ = &c;
    return &stub_surface;
}

pub export var stub_clip_calls: c_int = 0;

pub export var stub_clip: struct_wlr_box = @import("std").mem.zeroes(struct_wlr_box);

pub export fn client_get_clip(arg_c: [*c]Client, arg_b: [*c]struct_wlr_box) void {
    var c = arg_c;
    _ = &c;
    var b = arg_b;
    _ = &b;
    _ = &c;
    stub_clip_calls += 1;
    b.* = stub_clip;
}

pub export var stub_unmanaged: c_int = 0;

pub export var stub_x11popup: c_int = 0;

pub export var stub_x11: c_int = 0;

pub export fn client_is_unmanaged(arg_c: [*c]Client) i32 {
    var c = arg_c;
    _ = &c;
    _ = &c;
    return stub_unmanaged;
}

pub export fn client_is_x11_popup(arg_c: [*c]Client) i32 {
    var c = arg_c;
    _ = &c;
    _ = &c;
    return stub_x11popup;
}

pub export fn client_is_x11(arg_c: [*c]Client) i32 {
    var c = arg_c;
    _ = &c;
    _ = &c;
    return stub_x11;
}

pub export var stub_frame_calls: c_int = 0;

pub export fn client_send_frame_done(arg_c: [*c]Client, arg_n: [*c]const struct_timespec) void {
    var c = arg_c;
    _ = &c;
    var n = arg_n;
    _ = &n;
    _ = &c;
    _ = &n;
    stub_frame_calls += 1;
}

pub export var stub_focus_calls: c_int = 0;

pub export fn client_focus(arg_c: [*c]Client, arg_lift: i32) void {
    var c = arg_c;
    _ = &c;
    var lift = arg_lift;
    _ = &lift;
    _ = &c;
    _ = &lift;
    stub_focus_calls += 1;
}

pub export var stub_view_calls: c_int = 0;

pub export fn client_view_on_monitor(arg_a: [*c]const Arg, arg_an: bool, arg_m: [*c]Monitor, arg_fr: bool) void {
    var a = arg_a;
    _ = &a;
    var an = arg_an;
    _ = &an;
    var m = arg_m;
    _ = &m;
    var fr = arg_fr;
    _ = &fr;
    _ = &a;
    _ = &an;
    _ = &m;
    _ = &fr;
    stub_view_calls += 1;
}

pub export var stub_tree: [32]struct_wlr_scene_tree = @import("std").mem.zeroes([32]struct_wlr_scene_tree);

pub export var stub_tree_idx: c_int = 0;

pub export fn wlr_scene_tree_create(arg_p: [*c]struct_wlr_scene_tree) [*c]struct_wlr_scene_tree {
    var p = arg_p;
    _ = &p;
    _ = &p;
    return &stub_tree[
        @bitCast(@as(isize, @intCast(__helpers.signedRemainder(blk: {
            const ref = &stub_tree_idx;
            const tmp = ref.*;
            ref.* += 1;
            break :blk tmp;
        }, @as(c_int, 32)))))
    ];
}

pub export var stub_rect: [32]struct_wlr_scene_rect = @import("std").mem.zeroes([32]struct_wlr_scene_rect);

pub export var stub_rect_idx: c_int = 0;

pub export fn wlr_scene_rect_create(arg_p: [*c]struct_wlr_scene_tree, arg_w: i32, arg_h: i32, arg_col: [*c]const f32) [*c]struct_wlr_scene_rect {
    var p = arg_p;
    _ = &p;
    var w = arg_w;
    _ = &w;
    var h = arg_h;
    _ = &h;
    var col = arg_col;
    _ = &col;
    _ = &p;
    _ = &w;
    _ = &h;
    _ = &col;
    return &stub_rect[
        @bitCast(@as(isize, @intCast(__helpers.signedRemainder(blk: {
            const ref = &stub_rect_idx;
            const tmp = ref.*;
            ref.* += 1;
            break :blk tmp;
        }, @as(c_int, 32)))))
    ];
}

pub export var stub_rect_size_calls: c_int = 0;

pub export var stub_rect_color_calls: c_int = 0;

pub export fn wlr_scene_rect_set_size(arg_r: [*c]struct_wlr_scene_rect, arg_w: i32, arg_h: i32) void {
    var r = arg_r;
    _ = &r;
    var w = arg_w;
    _ = &w;
    var h = arg_h;
    _ = &h;
    _ = &r;
    _ = &w;
    _ = &h;
    stub_rect_size_calls += 1;
}

pub export fn wlr_scene_rect_set_color(arg_r: [*c]struct_wlr_scene_rect, arg_c: [*c]const f32) void {
    var r = arg_r;
    _ = &r;
    var c = arg_c;
    _ = &c;
    _ = &r;
    _ = &c;
    stub_rect_color_calls += 1;
}

pub export var stub_buffer: [32]struct_wlr_scene_buffer = @import("std").mem.zeroes([32]struct_wlr_scene_buffer);

pub export var stub_buffer_idx: c_int = 0;

pub export fn wlr_scene_buffer_create(arg_p: [*c]struct_wlr_scene_tree, arg_b: [*c]struct_wlr_buffer) [*c]struct_wlr_scene_buffer {
    var p = arg_p;
    _ = &p;
    var b = arg_b;
    _ = &b;
    _ = &p;
    _ = &b;
    return &stub_buffer[
        @bitCast(@as(isize, @intCast(__helpers.signedRemainder(blk: {
            const ref = &stub_buffer_idx;
            const tmp = ref.*;
            ref.* += 1;
            break :blk tmp;
        }, @as(c_int, 32)))))
    ];
}

pub export var stub_filter_calls: c_int = 0;

pub export var stub_source_calls: c_int = 0;

pub export var stub_dest_calls: c_int = 0;

pub export var stub_transform_calls: c_int = 0;

pub export var stub_opacity_calls: c_int = 0;

pub export var stub_tf_calls: c_int = 0;

pub export var stub_prim_calls: c_int = 0;

pub export var stub_enc_calls: c_int = 0;

pub export var stub_range_calls: c_int = 0;

pub export var stub_setbuf_calls: c_int = 0;

pub export fn wlr_scene_buffer_set_filter_mode(arg_b: [*c]struct_wlr_scene_buffer, arg_m: enum_wlr_scale_filter_mode) void {
    var b = arg_b;
    _ = &b;
    var m = arg_m;
    _ = &m;
    _ = &b;
    _ = &m;
    stub_filter_calls += 1;
}

pub export fn wlr_scene_buffer_set_source_box(arg_b: [*c]struct_wlr_scene_buffer, arg_f: [*c]const struct_wlr_fbox) void {
    var b = arg_b;
    _ = &b;
    var f = arg_f;
    _ = &f;
    _ = &b;
    _ = &f;
    stub_source_calls += 1;
}

pub export fn wlr_scene_buffer_set_dest_size(arg_b: [*c]struct_wlr_scene_buffer, arg_w: i32, arg_h: i32) void {
    var b = arg_b;
    _ = &b;
    var w = arg_w;
    _ = &w;
    var h = arg_h;
    _ = &h;
    _ = &b;
    _ = &w;
    _ = &h;
    stub_dest_calls += 1;
}

pub export fn wlr_scene_buffer_set_transform(arg_b: [*c]struct_wlr_scene_buffer, arg_t: enum_wl_output_transform) void {
    var b = arg_b;
    _ = &b;
    var t = arg_t;
    _ = &t;
    _ = &b;
    _ = &t;
    stub_transform_calls += 1;
}

pub export fn wlr_scene_buffer_set_opacity(arg_b: [*c]struct_wlr_scene_buffer, arg_o: f32) void {
    var b = arg_b;
    _ = &b;
    var o = arg_o;
    _ = &o;
    _ = &b;
    _ = &o;
    stub_opacity_calls += 1;
}

pub export fn wlr_scene_buffer_set_transfer_function(arg_b: [*c]struct_wlr_scene_buffer, arg_t: enum_wlr_color_transfer_function) void {
    var b = arg_b;
    _ = &b;
    var t = arg_t;
    _ = &t;
    _ = &b;
    _ = &t;
    stub_tf_calls += 1;
}

pub export fn wlr_scene_buffer_set_primaries(arg_b: [*c]struct_wlr_scene_buffer, arg_p: enum_wlr_color_named_primaries) void {
    var b = arg_b;
    _ = &b;
    var p = arg_p;
    _ = &p;
    _ = &b;
    _ = &p;
    stub_prim_calls += 1;
}

pub export fn wlr_scene_buffer_set_color_encoding(arg_b: [*c]struct_wlr_scene_buffer, arg_e: enum_wlr_color_encoding) void {
    var b = arg_b;
    _ = &b;
    var e = arg_e;
    _ = &e;
    _ = &b;
    _ = &e;
    stub_enc_calls += 1;
}

pub export fn wlr_scene_buffer_set_color_range(arg_b: [*c]struct_wlr_scene_buffer, arg_r: enum_wlr_color_range) void {
    var b = arg_b;
    _ = &b;
    var r = arg_r;
    _ = &r;
    _ = &b;
    _ = &r;
    stub_range_calls += 1;
}

pub export fn wlr_scene_buffer_set_buffer(arg_b: [*c]struct_wlr_scene_buffer, arg_buf: [*c]struct_wlr_buffer) void {
    var b = arg_b;
    _ = &b;
    var buf = arg_buf;
    _ = &buf;
    _ = &b;
    _ = &buf;
    stub_setbuf_calls += 1;
}

pub export fn wlr_scene_buffer_set_buffer_with_options(arg_b: [*c]struct_wlr_scene_buffer, arg_buf: [*c]struct_wlr_buffer, arg_o: [*c]const struct_wlr_scene_buffer_set_buffer_options) void {
    var b = arg_b;
    _ = &b;
    var buf = arg_buf;
    _ = &buf;
    var o = arg_o;
    _ = &o;
    _ = &b;
    _ = &buf;
    _ = &o;
    stub_setbuf_calls += 1;
}

pub export var stub_pos_calls: c_int = 0;

pub export fn wlr_scene_node_set_position(arg_n: [*c]struct_wlr_scene_node, arg_x: i32, arg_y: i32) void {
    var n = arg_n;
    _ = &n;
    var x = arg_x;
    _ = &x;
    var y = arg_y;
    _ = &y;
    _ = &n;
    _ = &x;
    _ = &y;
    stub_pos_calls += 1;
}

pub export var stub_node_destroy_calls: c_int = 0;

pub export fn wlr_scene_node_destroy(arg_n: [*c]struct_wlr_scene_node) void {
    var n = arg_n;
    _ = &n;
    _ = &n;
    stub_node_destroy_calls += 1;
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

pub export var stub_for_each_calls: c_int = 0;

pub export fn wlr_surface_for_each_surface(arg_s: [*c]struct_wlr_surface, arg_f: wlr_surface_iterator_func_t, arg_d: ?*anyopaque) void {
    var s = arg_s;
    _ = &s;
    var f = arg_f;
    _ = &f;
    var d = arg_d;
    _ = &d;
    _ = &s;
    stub_for_each_calls += 1;
    if (f != null) {
        f.?(&stub_surface, 0, 0, d);
    }
}

pub export var stub_source_box: struct_wlr_fbox = @import("std").mem.zeroes(struct_wlr_fbox);

pub export fn wlr_surface_get_buffer_source_box(arg_s: [*c]struct_wlr_surface, arg_b: [*c]struct_wlr_fbox) void {
    var s = arg_s;
    _ = &s;
    var b = arg_b;
    _ = &b;
    _ = &s;
    b.* = stub_source_box;
}

pub export var stub_surface_frame_calls: c_int = 0;

pub export fn wlr_surface_send_frame_done(arg_s: [*c]struct_wlr_surface, arg_w: [*c]const struct_timespec) void {
    var s = arg_s;
    _ = &s;
    var w = arg_w;
    _ = &w;
    _ = &s;
    _ = &w;
    stub_surface_frame_calls += 1;
}

pub export fn wlr_alpha_modifier_v1_get_surface_state(arg_s: [*c]struct_wlr_surface) ?*const struct_wlr_alpha_modifier_surface_v1_state {
    var s = arg_s;
    _ = &s;
    _ = &s;
    return null;
}

pub export fn wlr_surface_get_image_description_v1_data(arg_s: [*c]struct_wlr_surface) [*c]const struct_wlr_image_description_v1_data {
    var s = arg_s;
    _ = &s;
    _ = &s;
    return null;
}

pub export fn wlr_color_manager_v1_transfer_function_to_wlr(arg_t: enum_wp_color_manager_v1_transfer_function) enum_wlr_color_transfer_function {
    var t = arg_t;
    _ = &t;
    _ = &t;
    return WLR_COLOR_TRANSFER_FUNCTION_GAMMA22;
}

pub export fn wlr_color_manager_v1_primaries_to_wlr(arg_p: enum_wp_color_manager_v1_primaries) enum_wlr_color_named_primaries {
    var p = arg_p;
    _ = &p;
    _ = &p;
    return WLR_COLOR_NAMED_PRIMARIES_SRGB;
}

pub export fn wlr_color_representation_v1_get_surface_state(arg_s: [*c]struct_wlr_surface) [*c]const struct_wlr_color_representation_v1_surface_state {
    var s = arg_s;
    _ = &s;
    _ = &s;
    return null;
}

pub export fn wlr_color_representation_v1_color_encoding_to_wlr(arg_c: enum_wp_color_representation_surface_v1_coefficients) enum_wlr_color_encoding {
    var c = arg_c;
    _ = &c;
    _ = &c;
    return WLR_COLOR_ENCODING_NONE;
}

pub export fn wlr_color_representation_v1_color_range_to_wlr(arg_r: enum_wp_color_representation_surface_v1_range) enum_wlr_color_range {
    var r = arg_r;
    _ = &r;
    _ = &r;
    return WLR_COLOR_RANGE_NONE;
}

pub export fn wlr_linux_drm_syncobj_v1_get_surface_state(arg_s: [*c]struct_wlr_surface) ?*struct_wlr_linux_drm_syncobj_surface_v1_state {
    var s = arg_s;
    _ = &s;
    _ = &s;
    return null;
}

pub export fn wlr_linux_drm_syncobj_v1_state_add_release_point(arg_st: ?*struct_wlr_linux_drm_syncobj_surface_v1_state, arg_t: ?*struct_wlr_drm_syncobj_timeline_19, arg_p: u64, arg_l: ?*struct_wl_event_loop) bool {
    var st = arg_st;
    _ = &st;
    var t = arg_t;
    _ = &t;
    var p = arg_p;
    _ = &p;
    var l = arg_l;
    _ = &l;
    _ = &st;
    _ = &t;
    _ = &p;
    _ = &l;
    return true;
}

pub export fn wlr_presentation_surface_scanned_out_on_output(arg_s: [*c]struct_wlr_surface, arg_o: [*c]struct_wlr_output) void {
    var s = arg_s;
    _ = &s;
    var o = arg_o;
    _ = &o;
    _ = &s;
    _ = &o;
}

pub export fn wlr_presentation_surface_textured_on_output(arg_s: [*c]struct_wlr_surface, arg_o: [*c]struct_wlr_output) void {
    var s = arg_s;
    _ = &s;
    var o = arg_o;
    _ = &o;
    _ = &s;
    _ = &o;
}

pub export var stub_contains: bool = true;

pub export fn wlr_box_contains_point(arg_b: [*c]const struct_wlr_box, arg_x: f64, arg_y: f64) bool {
    var b = arg_b;
    _ = &b;
    var x = arg_x;
    _ = &x;
    var y = arg_y;
    _ = &y;
    _ = &b;
    _ = &x;
    _ = &y;
    return stub_contains;
}

pub export fn clock_gettime(arg_id: clockid_t, arg_tp: [*c]struct_timespec) c_int {
    var id = arg_id;
    _ = &id;
    var tp = arg_tp;
    _ = &tp;
    _ = &id;
    tp.*.tv_sec = 1;
    tp.*.tv_nsec = 0;
    return 0;
}
