const std = @import("std");
const cc_ = @import("cc");
const ffi_ = @import("ffi");
const __helpers = std.zig.c_translation.helpers;
const __builtin = std.zig.c_translation.builtins;

const AcwmSceneNode = cc_.AcwmSceneNode;
const Client = cc_.Client;
const Config = cc_.Config;
const DecorateDrawData = cc_.DecorateDrawData;
const KeyMode = cc_.KeyMode;
const LayerSurface = cc_.LayerSurface;
const Monitor = cc_.Monitor;
const calloc = cc_.calloc;
const enum_ipc_watch_type = cc_.enum_ipc_watch_type;
const link = cc_.link;
const memcpy = cc_.memcpy;
const memset = cc_.memset;
const struct_AcwmServer = cc_.struct_AcwmServer;
const struct_acwm_input_method_relay = cc_.struct_acwm_input_method_relay;
const struct_blur_data = cc_.struct_blur_data;
const struct_wl_list = cc_.struct_wl_list;
const struct_wl_listener = cc_.struct_wl_listener;
const struct_wl_signal = cc_.struct_wl_signal;
const struct_wlr_box = cc_.struct_wlr_box;
const struct_wlr_input_device = cc_.struct_wlr_input_device;
const struct_wlr_keyboard = cc_.struct_wlr_keyboard;
const struct_wlr_keyboard_modifiers = cc_.struct_wlr_keyboard_modifiers;
const struct_wlr_layer_surface_v1 = cc_.struct_wlr_layer_surface_v1;
const struct_wlr_scene_blur = cc_.struct_wlr_scene_blur;
const struct_wlr_scene_buffer = cc_.struct_wlr_scene_buffer;
const struct_wlr_scene_layer_surface_v1 = cc_.struct_wlr_scene_layer_surface_v1;
const struct_wlr_scene_node = cc_.struct_wlr_scene_node;
const struct_wlr_scene_optimized_blur = cc_.struct_wlr_scene_optimized_blur;
const struct_wlr_scene_rect = cc_.struct_wlr_scene_rect;
const struct_wlr_scene_shadow = cc_.struct_wlr_scene_shadow;
const struct_wlr_scene_surface = cc_.struct_wlr_scene_surface;
const struct_wlr_scene_tree = cc_.struct_wlr_scene_tree;
const struct_wlr_seat = cc_.struct_wlr_seat;
const struct_wlr_surface = cc_.struct_wlr_surface;
const struct_wlr_xdg_popup = cc_.struct_wlr_xdg_popup;
const struct_wlr_xdg_surface = cc_.struct_wlr_xdg_surface;
const struct_xkb_rule_names = cc_.struct_xkb_rule_names;
const wlr_scene_buffer_iterator_func_t = ffi_.wlr_scene_buffer_iterator_func_t;
const xkb_led_index_t = ffi_.xkb_led_index_t;
const xkb_mod_index_t = ffi_.xkb_mod_index_t;
const xkb_state = ffi_.xkb_state;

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

pub export fn ecalloc(arg_nmemb: usize, arg_size: usize) ?*anyopaque {
    var nmemb = arg_nmemb;
    _ = &nmemb;
    var size = arg_size;
    _ = &size;
    return calloc(nmemb, size);
}

pub export var stub_list_insert_calls: c_int = 0;

pub export var stub_list_remove_calls: c_int = 0;

pub export var stub_last_listener: [*c]struct_wl_listener = null;

pub export fn wl_list_insert(arg_list: [*c]struct_wl_list, arg_elm: [*c]struct_wl_list) void {
    var list = arg_list;
    _ = &list;
    var elm = arg_elm;
    _ = &elm;
    elm.*.next = elm;
    elm.*.prev = elm;
    if (list != null) {
        elm.*.next = list.*.next;
        elm.*.prev = list;
        list.*.next.*.prev = elm;
        list.*.next = elm;
    }
    stub_list_insert_calls += 1;
    stub_last_listener = @ptrCast(@alignCast(@as([*c]u8, @ptrCast(@alignCast(elm))) - @intFromPtr(&@as(*allowzero struct_wl_listener, @ptrFromInt(0)).link)));
}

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

pub export var stub_enable_calls: c_int = 0;

pub export var stub_enabled_value: c_int = -@as(c_int, 1);

pub export var stub_position_calls: c_int = 0;

pub export var stub_pos_x: i32 = 0;

pub export var stub_pos_y: i32 = 0;

pub export var stub_reparent_calls: c_int = 0;

pub export var stub_destroy_calls: c_int = 0;

pub export var stub_raise_calls: c_int = 0;

pub export var stub_lower_calls: c_int = 0;

pub export var stub_coords_calls: c_int = 0;

pub export var stub_coords_x: i32 = 0;

pub export var stub_coords_y: i32 = 0;

pub export var stub_for_each_calls: c_int = 0;

pub export var stub_invoke_for_each: c_int = 0;

pub export var stub_scene_surface_result: [*c]struct_wlr_scene_surface = null;

pub export var stub_for_each_buffer: struct_wlr_scene_buffer = @import("std").mem.zeroes(struct_wlr_scene_buffer);

pub export var stub_configure_calls: c_int = 0;

pub export var stub_usable_area: struct_wlr_box = @import("std").mem.zeroes(struct_wlr_box);

pub export var stub_full_area: struct_wlr_box = @import("std").mem.zeroes(struct_wlr_box);

pub export fn wlr_scene_node_set_enabled(arg_node: [*c]struct_wlr_scene_node, arg_enabled: bool) void {
    var node = arg_node;
    _ = &node;
    var enabled = arg_enabled;
    _ = &enabled;
    node.*.enabled = enabled;
    stub_enable_calls += 1;
    stub_enabled_value = if (enabled) @as(c_int, 1) else @as(c_int, 0);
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
    stub_position_calls += 1;
    stub_pos_x = x;
    stub_pos_y = y;
}

pub export fn wlr_scene_node_reparent(arg_node: [*c]struct_wlr_scene_node, arg_parent: [*c]struct_wlr_scene_tree) void {
    var node = arg_node;
    _ = &node;
    var parent = arg_parent;
    _ = &parent;
    node.*.parent = parent;
    stub_reparent_calls += 1;
}

pub export fn wlr_scene_node_destroy(arg_node: [*c]struct_wlr_scene_node) void {
    var node = arg_node;
    _ = &node;
    _ = &node;
    stub_destroy_calls += 1;
}

pub export fn wlr_scene_node_raise_to_top(arg_node: [*c]struct_wlr_scene_node) void {
    var node = arg_node;
    _ = &node;
    _ = &node;
    stub_raise_calls += 1;
}

pub export fn wlr_scene_node_lower_to_bottom(arg_node: [*c]struct_wlr_scene_node) void {
    var node = arg_node;
    _ = &node;
    _ = &node;
    stub_lower_calls += 1;
}

pub export fn wlr_scene_node_coords(arg_node: [*c]struct_wlr_scene_node, arg_lx: [*c]c_int, arg_ly: [*c]c_int) bool {
    var node = arg_node;
    _ = &node;
    var lx = arg_lx;
    _ = &lx;
    var ly = arg_ly;
    _ = &ly;
    _ = &node;
    stub_coords_calls += 1;
    if (lx != null) {
        lx.* = stub_coords_x;
    }
    if (ly != null) {
        ly.* = stub_coords_y;
    }
    return true;
}

pub export fn wlr_scene_node_for_each_buffer(arg_node: [*c]struct_wlr_scene_node, arg_iterator: wlr_scene_buffer_iterator_func_t, arg_user_data: ?*anyopaque) void {
    var node = arg_node;
    _ = &node;
    var iterator = arg_iterator;
    _ = &iterator;
    var user_data = arg_user_data;
    _ = &user_data;
    _ = &node;
    stub_for_each_calls += 1;
    if ((stub_invoke_for_each != 0) and (iterator != null)) {
        iterator.?(&stub_for_each_buffer, 0, 0, user_data);
    }
}

pub export fn wlr_scene_surface_try_from_buffer(arg_buffer: [*c]struct_wlr_scene_buffer) [*c]struct_wlr_scene_surface {
    var buffer = arg_buffer;
    _ = &buffer;
    _ = &buffer;
    return stub_scene_surface_result;
}

pub export var stub_scene_node_set_calls: c_int = 0;

pub export fn acwm_scene_node_set(arg_node: [*c]struct_wlr_scene_node, arg_type: u32, arg_owner: ?*anyopaque) [*c]AcwmSceneNode {
    var node = arg_node;
    _ = &node;
    var @"type" = arg_type;
    _ = &@"type";
    var owner = arg_owner;
    _ = &owner;
    node.*.data = owner;
    stub_scene_node_set_calls += 1;
    return null;
}

pub export var stub_layer_trees: [8]struct_wlr_scene_tree = @import("std").mem.zeroes([8]struct_wlr_scene_tree);

pub export var stub_scene_layers: [8]struct_wlr_scene_layer_surface_v1 = @import("std").mem.zeroes([8]struct_wlr_scene_layer_surface_v1);

pub export var stub_scene_layer_next: c_int = 0;

pub export var stub_scene_layer_create_calls: c_int = 0;

pub export var stub_plain_trees: [8]struct_wlr_scene_tree = @import("std").mem.zeroes([8]struct_wlr_scene_tree);

pub export var stub_plain_tree_next: c_int = 0;

pub export var stub_tree_create_calls: c_int = 0;

pub export var stub_xdg_trees: [8]struct_wlr_scene_tree = @import("std").mem.zeroes([8]struct_wlr_scene_tree);

pub export var stub_xdg_tree_next: c_int = 0;

pub export var stub_xdg_surface_create_calls: c_int = 0;

pub export var stub_rects: [8]struct_wlr_scene_rect = @import("std").mem.zeroes([8]struct_wlr_scene_rect);

pub export var stub_rect_next: c_int = 0;

pub export var stub_rect_create_calls: c_int = 0;

pub export var stub_rect_color: [4]f32 = @import("std").mem.zeroes([4]f32);

pub export var stub_shadows: [8]struct_wlr_scene_shadow = @import("std").mem.zeroes([8]struct_wlr_scene_shadow);

pub export var stub_shadow_next: c_int = 0;

pub export var stub_shadow_create_calls: c_int = 0;

pub export var stub_shadow_corner: c_int = 0;

pub export var stub_shadow_blur: f32 = @floatFromInt(@as(c_int, 0));

pub export var stub_shadow_color: [4]f32 = @import("std").mem.zeroes([4]f32);

pub export var stub_blurs: [8]struct_wlr_scene_blur = @import("std").mem.zeroes([8]struct_wlr_scene_blur);

pub export var stub_blur_next: c_int = 0;

pub export var stub_blur_create_calls: c_int = 0;

pub export fn wlr_scene_layer_surface_v1_create(arg_parent: [*c]struct_wlr_scene_tree, arg_layer_surface: ?*struct_wlr_layer_surface_v1) [*c]struct_wlr_scene_layer_surface_v1 {
    var parent = arg_parent;
    _ = &parent;
    var layer_surface = arg_layer_surface;
    _ = &layer_surface;
    _ = &parent;
    _ = &layer_surface;
    var s: [*c]struct_wlr_scene_layer_surface_v1 = &stub_scene_layers[@bitCast(@as(isize, @intCast(stub_scene_layer_next)))];
    _ = &s;
    var t: [*c]struct_wlr_scene_tree = &stub_layer_trees[@bitCast(@as(isize, @intCast(stub_scene_layer_next)))];
    _ = &t;
    stub_scene_layer_next += 1;
    _ = memset(@ptrCast(@alignCast(s)), 0, @sizeOf(@TypeOf(s.*)));
    _ = memset(@ptrCast(@alignCast(t)), 0, @sizeOf(@TypeOf(t.*)));
    s.*.tree = t;
    s.*.layer_surface = layer_surface;
    stub_scene_layer_create_calls += 1;
    return s;
}

pub export fn wlr_scene_layer_surface_v1_configure(arg_scene_layer: [*c]struct_wlr_scene_layer_surface_v1, arg_full_area: [*c]const struct_wlr_box, arg_usable_area: [*c]struct_wlr_box) void {
    var scene_layer = arg_scene_layer;
    _ = &scene_layer;
    var full_area = arg_full_area;
    _ = &full_area;
    var usable_area = arg_usable_area;
    _ = &usable_area;
    _ = &scene_layer;
    stub_configure_calls += 1;
    stub_full_area = full_area.*;
    stub_usable_area = usable_area.*;
}

pub export fn wlr_scene_tree_create(arg_parent: [*c]struct_wlr_scene_tree) [*c]struct_wlr_scene_tree {
    var parent = arg_parent;
    _ = &parent;
    _ = &parent;
    var t: [*c]struct_wlr_scene_tree = &stub_plain_trees[
        @bitCast(@as(isize, @intCast(blk: {
            const ref = &stub_plain_tree_next;
            const tmp = ref.*;
            ref.* += 1;
            break :blk tmp;
        })))
    ];
    _ = &t;
    _ = memset(@ptrCast(@alignCast(t)), 0, @sizeOf(@TypeOf(t.*)));
    stub_tree_create_calls += 1;
    return t;
}

pub export fn wlr_scene_xdg_surface_create(arg_parent: [*c]struct_wlr_scene_tree, arg_xdg_surface: [*c]struct_wlr_xdg_surface) [*c]struct_wlr_scene_tree {
    var parent = arg_parent;
    _ = &parent;
    var xdg_surface = arg_xdg_surface;
    _ = &xdg_surface;
    _ = &parent;
    _ = &xdg_surface;
    var t: [*c]struct_wlr_scene_tree = &stub_xdg_trees[
        @bitCast(@as(isize, @intCast(blk: {
            const ref = &stub_xdg_tree_next;
            const tmp = ref.*;
            ref.* += 1;
            break :blk tmp;
        })))
    ];
    _ = &t;
    _ = memset(@ptrCast(@alignCast(t)), 0, @sizeOf(@TypeOf(t.*)));
    stub_xdg_surface_create_calls += 1;
    return t;
}

pub export fn wlr_scene_rect_create(arg_parent: [*c]struct_wlr_scene_tree, arg_width: c_int, arg_height: c_int, arg_color: [*c]const f32) [*c]struct_wlr_scene_rect {
    var parent = arg_parent;
    _ = &parent;
    var width = arg_width;
    _ = &width;
    var height = arg_height;
    _ = &height;
    var color = arg_color;
    _ = &color;
    _ = &parent;
    _ = &width;
    _ = &height;
    var r: [*c]struct_wlr_scene_rect = &stub_rects[
        @bitCast(@as(isize, @intCast(blk: {
            const ref = &stub_rect_next;
            const tmp = ref.*;
            ref.* += 1;
            break :blk tmp;
        })))
    ];
    _ = &r;
    _ = memset(@ptrCast(@alignCast(r)), 0, @sizeOf(@TypeOf(r.*)));
    _ = memcpy(@ptrCast(@alignCast(@as([*c]f32, @ptrCast(@alignCast(&stub_rect_color))))), @ptrCast(@alignCast(color)), @sizeOf(@TypeOf(stub_rect_color)));
    stub_rect_create_calls += 1;
    return r;
}

pub export fn wlr_scene_shadow_create(arg_parent: [*c]struct_wlr_scene_tree, arg_width: c_int, arg_height: c_int, arg_corner_radius: c_int, arg_blur_sigma: f32, arg_color: [*c]const f32) [*c]struct_wlr_scene_shadow {
    var parent = arg_parent;
    _ = &parent;
    var width = arg_width;
    _ = &width;
    var height = arg_height;
    _ = &height;
    var corner_radius = arg_corner_radius;
    _ = &corner_radius;
    var blur_sigma = arg_blur_sigma;
    _ = &blur_sigma;
    var color = arg_color;
    _ = &color;
    _ = &parent;
    _ = &width;
    _ = &height;
    var s: [*c]struct_wlr_scene_shadow = &stub_shadows[
        @bitCast(@as(isize, @intCast(blk: {
            const ref = &stub_shadow_next;
            const tmp = ref.*;
            ref.* += 1;
            break :blk tmp;
        })))
    ];
    _ = &s;
    _ = memset(@ptrCast(@alignCast(s)), 0, @sizeOf(@TypeOf(s.*)));
    stub_shadow_corner = corner_radius;
    stub_shadow_blur = blur_sigma;
    _ = memcpy(@ptrCast(@alignCast(@as([*c]f32, @ptrCast(@alignCast(&stub_shadow_color))))), @ptrCast(@alignCast(color)), @sizeOf(@TypeOf(stub_shadow_color)));
    stub_shadow_create_calls += 1;
    return s;
}

pub export fn wlr_scene_blur_create(arg_parent: [*c]struct_wlr_scene_tree, arg_width: c_int, arg_height: c_int) [*c]struct_wlr_scene_blur {
    var parent = arg_parent;
    _ = &parent;
    var width = arg_width;
    _ = &width;
    var height = arg_height;
    _ = &height;
    _ = &parent;
    _ = &width;
    _ = &height;
    var b: [*c]struct_wlr_scene_blur = &stub_blurs[
        @bitCast(@as(isize, @intCast(blk: {
            const ref = &stub_blur_next;
            const tmp = ref.*;
            ref.* += 1;
            break :blk tmp;
        })))
    ];
    _ = &b;
    _ = memset(@ptrCast(@alignCast(b)), 0, @sizeOf(@TypeOf(b.*)));
    stub_blur_create_calls += 1;
    return b;
}

pub export var stub_mask_source_calls: c_int = 0;

pub export var stub_blur_size_calls: c_int = 0;

pub export var stub_blur_size_w: c_int = 0;

pub export var stub_blur_size_h: c_int = 0;

pub export var stub_bottom_layer_calls: c_int = 0;

pub export var stub_bottom_layer_value: bool = false;

pub export var stub_dirty_calls: c_int = 0;

pub export fn wlr_scene_blur_set_transparency_mask_source(arg_blur: [*c]struct_wlr_scene_blur, arg_source: [*c]struct_wlr_scene_buffer) void {
    var blur = arg_blur;
    _ = &blur;
    var source = arg_source;
    _ = &source;
    _ = &blur;
    _ = &source;
    stub_mask_source_calls += 1;
}

pub export fn wlr_scene_blur_set_size(arg_blur: [*c]struct_wlr_scene_blur, arg_width: c_int, arg_height: c_int) void {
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

pub export fn wlr_scene_blur_set_should_only_blur_bottom_layer(arg_blur: [*c]struct_wlr_scene_blur, arg_value: bool) void {
    var blur = arg_blur;
    _ = &blur;
    var value = arg_value;
    _ = &value;
    _ = &blur;
    stub_bottom_layer_calls += 1;
    stub_bottom_layer_value = value;
}

pub export fn wlr_scene_optimized_blur_mark_dirty(arg_blur: [*c]struct_wlr_scene_optimized_blur) void {
    var blur = arg_blur;
    _ = &blur;
    _ = &blur;
    stub_dirty_calls += 1;
}

pub export var stub_popup_unconstrain_calls: c_int = 0;

pub export var stub_constraint_box: struct_wlr_box = @import("std").mem.zeroes(struct_wlr_box);

pub export var stub_popup_try_result: [*c]struct_wlr_xdg_popup = null;

pub export var stub_popup_destroy_calls: c_int = 0;

pub export fn wlr_xdg_popup_try_from_wlr_surface(arg_surface: [*c]struct_wlr_surface) [*c]struct_wlr_xdg_popup {
    var surface = arg_surface;
    _ = &surface;
    _ = &surface;
    return stub_popup_try_result;
}

pub export fn wlr_xdg_popup_unconstrain_from_box(arg_popup: [*c]struct_wlr_xdg_popup, arg_toplevel_space_box: [*c]const struct_wlr_box) void {
    var popup = arg_popup;
    _ = &popup;
    var toplevel_space_box = arg_toplevel_space_box;
    _ = &toplevel_space_box;
    _ = &popup;
    stub_popup_unconstrain_calls += 1;
    stub_constraint_box = toplevel_space_box.*;
}

pub export fn wlr_xdg_popup_destroy(arg_popup: [*c]struct_wlr_xdg_popup) void {
    var popup = arg_popup;
    _ = &popup;
    _ = &popup;
    stub_popup_destroy_calls += 1;
}

pub export var stub_layer_destroy_calls: c_int = 0;

pub export fn wlr_layer_surface_v1_destroy(arg_surface: ?*struct_wlr_layer_surface_v1) void {
    var surface = arg_surface;
    _ = &surface;
    _ = &surface;
    stub_layer_destroy_calls += 1;
}

pub export fn wlr_box_equal(arg_a: [*c]const struct_wlr_box, arg_b: [*c]const struct_wlr_box) bool {
    var a = arg_a;
    _ = &a;
    var b = arg_b;
    _ = &b;
    return (((a.*.x == b.*.x) and (a.*.y == b.*.y)) and (a.*.width == b.*.width)) and (a.*.height == b.*.height);
}

pub export var stub_regex_match: c_int = 0;

pub export var stub_regex_calls: c_int = 0;

pub export fn regex_match(arg_pattern_mb: [*c]const u8, arg_str_mb: [*c]const u8) i32 {
    var pattern_mb = arg_pattern_mb;
    _ = &pattern_mb;
    var str_mb = arg_str_mb;
    _ = &str_mb;
    _ = &pattern_mb;
    _ = &str_mb;
    stub_regex_calls += 1;
    return if (stub_regex_match != 0) @as(c_int, 1) else @as(c_int, 0);
}

pub export var stub_bar_strip: c_int = 0;

pub export fn bar_strip_height() i32 {
    return stub_bar_strip;
}

pub export var stub_bar_layout_calls: c_int = 0;

pub export fn bar_monitor_layout(arg_m: [*c]Monitor) void {
    var m = arg_m;
    _ = &m;
    _ = &m;
    stub_bar_layout_calls += 1;
}

pub export var stub_printstatus_calls: c_int = 0;

pub export fn printstatus(arg_type: enum_ipc_watch_type) void {
    var @"type" = arg_type;
    _ = &@"type";
    _ = &@"type";
    stub_printstatus_calls += 1;
}

pub export var stub_client_focus_calls: c_int = 0;

pub export var stub_last_focus: [*c]Client = null;

pub export var stub_last_lift: i32 = -@as(c_int, 1);

pub export var stub_top_client: [*c]Client = null;

pub export fn client_focus(arg_c: [*c]Client, arg_lift: i32) void {
    var c = arg_c;
    _ = &c;
    var lift = arg_lift;
    _ = &lift;
    stub_client_focus_calls += 1;
    stub_last_focus = c;
    stub_last_lift = lift;
}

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

pub export var stub_keyboard: struct_wlr_keyboard = struct_wlr_keyboard{
    .base = struct_wlr_input_device{
        .type = 0,
        .name = null,
        .events = @import("std").mem.zeroes(@TypeOf(@as(struct_wlr_input_device, undefined).events)),
        .data = null,
    },
    .impl = null,
    .group = null,
    .keymap_string = null,
    .keymap_size = 0,
    .keymap_fd = 0,
    .keymap = null,
    .xkb_state = null,
    .led_indexes = @import("std").mem.zeroes([5]xkb_led_index_t),
    .mod_indexes = @import("std").mem.zeroes([8]xkb_mod_index_t),
    .leds = 0,
    .keycodes = @import("std").mem.zeroes([32]u32),
    .num_keycodes = 0,
    .modifiers = @import("std").mem.zeroes(struct_wlr_keyboard_modifiers),
    .repeat_info = @import("std").mem.zeroes(@TypeOf(@as(struct_wlr_keyboard, undefined).repeat_info)),
    .events = @import("std").mem.zeroes(@TypeOf(@as(struct_wlr_keyboard, undefined).events)),
    .data = null,
};

pub export fn wlr_seat_get_keyboard(arg_seat: [*c]struct_wlr_seat) [*c]struct_wlr_keyboard {
    var seat = arg_seat;
    _ = &seat;
    _ = &seat;
    return &stub_keyboard;
}

pub export var stub_toplevel_kind: c_int = 1;

pub export var stub_toplevel_client: [*c]Client = null;

pub export var stub_toplevel_layer: [*c]LayerSurface = null;

pub export fn toplevel_from_wlr_surface(arg_s: [*c]struct_wlr_surface, arg_pc: [*c][*c]Client, arg_pl: [*c][*c]LayerSurface) i32 {
    var s = arg_s;
    _ = &s;
    var pc = arg_pc;
    _ = &pc;
    var pl = arg_pl;
    _ = &pl;
    _ = &s;
    if (pc != null) {
        pc.* = stub_toplevel_client;
    }
    if (pl != null) {
        pl.* = stub_toplevel_layer;
    }
    return stub_toplevel_kind;
}

pub export var stub_relay_calls: c_int = 0;

pub export fn acwm_im_relay_set_focus(arg_relay: [*c]struct_acwm_input_method_relay, arg_surface: [*c]struct_wlr_surface) void {
    var relay = arg_relay;
    _ = &relay;
    var surface = arg_surface;
    _ = &surface;
    _ = &relay;
    _ = &surface;
    stub_relay_calls += 1;
}

pub export var stub_scale_calls: c_int = 0;

pub export var stub_scale: f32 = @floatFromInt(@as(c_int, 0));

pub export fn client_set_scale(arg_s: [*c]struct_wlr_surface, arg_scale: f32) void {
    var s = arg_s;
    _ = &s;
    var scale = arg_scale;
    _ = &scale;
    _ = &s;
    stub_scale_calls += 1;
    stub_scale = scale;
}

pub export var stub_pointer_calls: c_int = 0;

pub export fn pointer_process_motion(arg_time_1: u32, arg_device: [*c]struct_wlr_input_device, arg_dx: f64, arg_dy: f64, arg_dx_unaccel: f64, arg_dy_unaccel: f64) void {
    var time_1 = arg_time_1;
    _ = &time_1;
    var device = arg_device;
    _ = &device;
    var dx = arg_dx;
    _ = &dx;
    var dy = arg_dy;
    _ = &dy;
    var dx_unaccel = arg_dx_unaccel;
    _ = &dx_unaccel;
    var dy_unaccel = arg_dy_unaccel;
    _ = &dy_unaccel;
    _ = &time_1;
    _ = &device;
    _ = &dx;
    _ = &dy;
    _ = &dx_unaccel;
    _ = &dy_unaccel;
    stub_pointer_calls += 1;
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

pub export var stub_blur_layer_calls: c_int = 0;

pub export var stub_blur_layer: u32 = 0;

pub export var stub_blur_on_wallpaper: bool = false;

pub export fn blur_layer_on_wallpaper(arg_layer: u32) bool {
    var layer = arg_layer;
    _ = &layer;
    stub_blur_layer_calls += 1;
    stub_blur_layer = layer;
    return stub_blur_on_wallpaper;
}

pub export var stub_fadeout_calls: c_int = 0;

pub export fn init_fadeout_layers(arg_l: [*c]LayerSurface) void {
    var l = arg_l;
    _ = &l;
    _ = &l;
    stub_fadeout_calls += 1;
}

pub export var stub_pending_calls: c_int = 0;

pub export fn layer_set_pending_state(arg_l: [*c]LayerSurface) void {
    var l = arg_l;
    _ = &l;
    _ = &l;
    stub_pending_calls += 1;
}

pub export var stub_target_box: struct_wlr_box = @import("std").mem.zeroes(struct_wlr_box);

pub export var stub_target_calls: c_int = 0;

pub export fn get_layer_target_geometry(arg_l: [*c]LayerSurface, arg_target_box: [*c]struct_wlr_box) void {
    var l = arg_l;
    _ = &l;
    var target_box = arg_target_box;
    _ = &target_box;
    _ = &l;
    stub_target_calls += 1;
    target_box.* = stub_target_box;
}
