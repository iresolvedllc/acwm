const std = @import("std");
const cc = @import("cc");
const ffi = @import("ffi");
const __helpers = std.zig.c_translation.helpers;
const __builtin = std.zig.c_translation.builtins;

const Config = cc.Config;
const ConfigMonitorRule = cc.ConfigMonitorRule;
const DecorateDrawData = cc.DecorateDrawData;
const KeyMode = cc.KeyMode;
const Layout = cc.Layout;
const Monitor = cc.Monitor;
const WLR_OUTPUT_STATE_ADAPTIVE_SYNC_ENABLED = cc.WLR_OUTPUT_STATE_ADAPTIVE_SYNC_ENABLED;
const WLR_OUTPUT_STATE_ENABLED = cc.WLR_OUTPUT_STATE_ENABLED;
const WLR_OUTPUT_STATE_MODE = cc.WLR_OUTPUT_STATE_MODE;
const WLR_OUTPUT_STATE_MODE_CUSTOM = cc.WLR_OUTPUT_STATE_MODE_CUSTOM;
const WLR_OUTPUT_STATE_MODE_FIXED = cc.WLR_OUTPUT_STATE_MODE_FIXED;
const WLR_OUTPUT_STATE_SCALE = cc.WLR_OUTPUT_STATE_SCALE;
const WLR_OUTPUT_STATE_TRANSFORM = cc.WLR_OUTPUT_STATE_TRANSFORM;
const calloc = cc.calloc;
const enum_ipc_watch_type = cc.enum_ipc_watch_type;
const enum_wl_output_transform = cc.enum_wl_output_transform;
const memcpy = cc.memcpy;
const memset = cc.memset;
const strcmp = cc.strcmp;
const struct_AcwmServer = cc.struct_AcwmServer;
const struct_blur_data = cc.struct_blur_data;
const struct_wl_display = cc.struct_wl_display;
const struct_wl_event_loop = cc.struct_wl_event_loop;
const struct_wl_event_source = cc.struct_wl_event_source;
const struct_wl_list = cc.struct_wl_list;
const struct_wl_listener = cc.struct_wl_listener;
const struct_wl_signal = cc.struct_wl_signal;
const struct_wlr_allocator = ffi.struct_wlr_allocator;
const struct_wlr_box = cc.struct_wlr_box;
const struct_wlr_color_transform = cc.struct_wlr_color_transform;
const struct_wlr_drm_lease_v1_manager = ffi.struct_wlr_drm_lease_v1_manager;
const struct_wlr_ext_workspace_group_handle_v1 = cc.struct_wlr_ext_workspace_group_handle_v1;
const struct_wlr_ext_workspace_manager_v1 = cc.struct_wlr_ext_workspace_manager_v1;
const struct_wlr_output = cc.struct_wlr_output;
const struct_wlr_output_layout = cc.struct_wlr_output_layout;
const struct_wlr_output_layout_output = cc.struct_wlr_output_layout_output;
const struct_wlr_output_mode = cc.struct_wlr_output_mode;
const struct_wlr_output_state = cc.struct_wlr_output_state;
const struct_wlr_renderer = cc.struct_wlr_renderer;
const struct_wlr_scene = cc.struct_wlr_scene;
const struct_wlr_scene_node = cc.struct_wlr_scene_node;
const struct_wlr_scene_optimized_blur = cc.struct_wlr_scene_optimized_blur;
const struct_wlr_scene_output = cc.struct_wlr_scene_output;
const struct_wlr_scene_output_layout = ffi.struct_wlr_scene_output_layout;
const struct_wlr_scene_output_state_options = cc.struct_wlr_scene_output_state_options;
const struct_wlr_scene_rect = cc.struct_wlr_scene_rect;
const struct_wlr_scene_tree = cc.struct_wlr_scene_tree;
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

pub export var layouts: [14]Layout = [1]Layout{
    Layout{
        .symbol = null,
        .arrange = null,
        .predict = null,
        .name = null,
        .id = 0,
    },
} ++ @as([13]Layout, @splat(@import("std").mem.zeroes(Layout)));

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

pub export var stub_list_calls: c_int = 0;

pub export fn wl_list_init(arg_list: [*c]struct_wl_list) void {
    var list = arg_list;
    _ = &list;
    list.*.next = list;
    list.*.prev = list;
    stub_list_calls += 1;
}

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
    stub_list_calls += 1;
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
}

pub export var stub_headless: bool = false;

pub export var stub_set_name_calls: c_int = 0;

pub export var stub_last_name: [*c]const u8 = null;

pub export var stub_init_render: bool = true;

pub export var stub_init_render_calls: c_int = 0;

pub export var stub_lease_offer_calls: c_int = 0;

pub export fn wlr_output_is_headless(arg_output: [*c]struct_wlr_output) bool {
    var output = arg_output;
    _ = &output;
    _ = &output;
    return stub_headless;
}

pub export fn wlr_output_set_name(arg_output: [*c]struct_wlr_output, arg_name: [*c]const u8) void {
    var output = arg_output;
    _ = &output;
    var name = arg_name;
    _ = &name;
    _ = &output;
    stub_set_name_calls += 1;
    stub_last_name = name;
}

pub export fn wlr_output_init_render(arg_output: [*c]struct_wlr_output, arg_allocator: ?*struct_wlr_allocator, arg_renderer: [*c]struct_wlr_renderer) bool {
    var output = arg_output;
    _ = &output;
    var allocator = arg_allocator;
    _ = &allocator;
    var renderer = arg_renderer;
    _ = &renderer;
    _ = &output;
    _ = &allocator;
    _ = &renderer;
    stub_init_render_calls += 1;
    return stub_init_render;
}

pub export fn wlr_drm_lease_v1_manager_offer_output(arg_manager: [*c]struct_wlr_drm_lease_v1_manager, arg_output: [*c]struct_wlr_output) bool {
    var manager = arg_manager;
    _ = &manager;
    var output = arg_output;
    _ = &output;
    _ = &manager;
    _ = &output;
    stub_lease_offer_calls += 1;
    return true;
}

pub export var stub_preferred_mode: struct_wlr_output_mode = @import("std").mem.zeroes(struct_wlr_output_mode);

pub export var stub_has_preferred: bool = false;

pub export fn wlr_output_preferred_mode(arg_output: [*c]struct_wlr_output) [*c]struct_wlr_output_mode {
    var output = arg_output;
    _ = &output;
    _ = &output;
    return @ptrCast(@alignCast(if (stub_has_preferred) @as(?*anyopaque, @ptrCast(@alignCast(&stub_preferred_mode))) else @as(?*anyopaque, null)));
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

pub export var stub_state_init_calls: c_int = 0;

pub export var stub_state_finish_calls: c_int = 0;

pub export var stub_state_enabled_calls: c_int = 0;

pub export var stub_state_scale_calls: c_int = 0;

pub export var stub_state_transform_calls: c_int = 0;

pub export var stub_state_adaptive_calls: c_int = 0;

pub export var stub_state_mode_calls: c_int = 0;

pub export var stub_state_custom_calls: c_int = 0;

pub export fn wlr_output_state_init(arg_state: [*c]struct_wlr_output_state) void {
    var state = arg_state;
    _ = &state;
    _ = memset(@ptrCast(@alignCast(state)), 0, @sizeOf(@TypeOf(state.*)));
    stub_state_init_calls += 1;
}

pub export fn wlr_output_state_finish(arg_state: [*c]struct_wlr_output_state) void {
    var state = arg_state;
    _ = &state;
    _ = &state;
    stub_state_finish_calls += 1;
}

pub export fn wlr_output_state_set_enabled(arg_state: [*c]struct_wlr_output_state, arg_enabled: bool) void {
    var state = arg_state;
    _ = &state;
    var enabled = arg_enabled;
    _ = &enabled;
    state.*.committed |= WLR_OUTPUT_STATE_ENABLED;
    state.*.enabled = enabled;
    stub_state_enabled_calls += 1;
}

pub export fn wlr_output_state_set_scale(arg_state: [*c]struct_wlr_output_state, arg_scale: f32) void {
    var state = arg_state;
    _ = &state;
    var scale = arg_scale;
    _ = &scale;
    state.*.committed |= WLR_OUTPUT_STATE_SCALE;
    state.*.scale = scale;
    stub_state_scale_calls += 1;
}

pub export fn wlr_output_state_set_transform(arg_state: [*c]struct_wlr_output_state, arg_transform: enum_wl_output_transform) void {
    var state = arg_state;
    _ = &state;
    var transform = arg_transform;
    _ = &transform;
    state.*.committed |= WLR_OUTPUT_STATE_TRANSFORM;
    state.*.transform = transform;
    stub_state_transform_calls += 1;
}

pub export fn wlr_output_state_set_adaptive_sync_enabled(arg_state: [*c]struct_wlr_output_state, arg_enabled: bool) void {
    var state = arg_state;
    _ = &state;
    var enabled = arg_enabled;
    _ = &enabled;
    state.*.committed |= WLR_OUTPUT_STATE_ADAPTIVE_SYNC_ENABLED;
    state.*.adaptive_sync_enabled = enabled;
    stub_state_adaptive_calls += 1;
}

pub export fn wlr_output_state_set_mode(arg_state: [*c]struct_wlr_output_state, arg_mode: [*c]struct_wlr_output_mode) void {
    var state = arg_state;
    _ = &state;
    var mode = arg_mode;
    _ = &mode;
    state.*.committed |= WLR_OUTPUT_STATE_MODE;
    state.*.mode_type = WLR_OUTPUT_STATE_MODE_FIXED;
    state.*.mode = mode;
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
    state.*.committed |= WLR_OUTPUT_STATE_MODE;
    state.*.mode_type = WLR_OUTPUT_STATE_MODE_CUSTOM;
    state.*.custom_mode.width = width;
    state.*.custom_mode.height = height;
    state.*.custom_mode.refresh = refresh;
    stub_state_custom_calls += 1;
}

pub export var stub_scene_output: struct_wlr_scene_output = @import("std").mem.zeroes(struct_wlr_scene_output);

pub export var stub_scene_output_create_calls: c_int = 0;

pub export fn wlr_scene_output_create(arg_scene: [*c]struct_wlr_scene, arg_output: [*c]struct_wlr_output) [*c]struct_wlr_scene_output {
    var scene = arg_scene;
    _ = &scene;
    var output = arg_output;
    _ = &output;
    _ = &scene;
    _ = memset(@ptrCast(@alignCast(&stub_scene_output)), 0, @sizeOf(@TypeOf(stub_scene_output)));
    stub_scene_output.output = output;
    stub_scene_output_create_calls += 1;
    return &stub_scene_output;
}

pub export var stub_build_calls: c_int = 0;

pub export var stub_build_transform: ?*struct_wlr_color_transform = null;

pub export fn wlr_scene_output_build_state(arg_scene_output: [*c]struct_wlr_scene_output, arg_state: [*c]struct_wlr_output_state, arg_options: [*c]const struct_wlr_scene_output_state_options) bool {
    var scene_output = arg_scene_output;
    _ = &scene_output;
    var state = arg_state;
    _ = &state;
    var options = arg_options;
    _ = &options;
    _ = &scene_output;
    _ = &state;
    stub_build_calls += 1;
    stub_build_transform = @ptrCast(@alignCast(if (options != null) @as(?*anyopaque, @ptrCast(@alignCast(options.*.color_transform))) else @as(?*anyopaque, null)));
    return true;
}

pub export var stub_layout_output: [*c]struct_wlr_output_layout_output = null;

pub export var stub_add_auto_calls: c_int = 0;

pub export var stub_add_calls: c_int = 0;

pub export var stub_add_x: i32 = 0;

pub export var stub_add_y: i32 = 0;

pub export var stub_box_result: struct_wlr_box = @import("std").mem.zeroes(struct_wlr_box);

pub export fn wlr_output_layout_add_auto(arg_layout: [*c]struct_wlr_output_layout, arg_output: [*c]struct_wlr_output) [*c]struct_wlr_output_layout_output {
    var layout = arg_layout;
    _ = &layout;
    var output = arg_output;
    _ = &output;
    _ = &layout;
    _ = &output;
    stub_add_auto_calls += 1;
    return stub_layout_output;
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
    stub_add_calls += 1;
    stub_add_x = x;
    stub_add_y = y;
    return stub_layout_output;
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

pub export var stub_scene_layout_add_calls: c_int = 0;

pub export fn wlr_scene_output_layout_add_output(arg_sol: ?*struct_wlr_scene_output_layout, arg_lo: [*c]struct_wlr_output_layout_output, arg_so: [*c]struct_wlr_scene_output) void {
    var sol = arg_sol;
    _ = &sol;
    var lo = arg_lo;
    _ = &lo;
    var so = arg_so;
    _ = &so;
    _ = &sol;
    _ = &lo;
    _ = &so;
    stub_scene_layout_add_calls += 1;
}

pub export var stub_blur_create_calls: c_int = 0;

pub export var stub_blur_size_calls: c_int = 0;

pub export var stub_blur_w: i32 = 0;

pub export var stub_blur_h: i32 = 0;

pub export var stub_scene_pos_calls: c_int = 0;

pub export var stub_scene_x: i32 = 0;

pub export var stub_scene_y: i32 = 0;

pub export var stub_reparent_calls: c_int = 0;

pub export var stub_blur: struct_wlr_scene_optimized_blur = @import("std").mem.zeroes(struct_wlr_scene_optimized_blur);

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
    stub_blur_create_calls += 1;
    return &stub_blur;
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
    stub_blur_w = width;
    stub_blur_h = height;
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
    stub_scene_pos_calls += 1;
    stub_scene_x = x;
    stub_scene_y = y;
}

pub export fn wlr_scene_node_reparent(arg_node: [*c]struct_wlr_scene_node, arg_parent: [*c]struct_wlr_scene_tree) void {
    var node = arg_node;
    _ = &node;
    var parent = arg_parent;
    _ = &parent;
    node.*.parent = parent;
    stub_reparent_calls += 1;
}

pub export var stub_dim_rect: struct_wlr_scene_rect = @import("std").mem.zeroes(struct_wlr_scene_rect);

pub export var stub_rect_create_calls: c_int = 0;

pub export var stub_rect_w: i32 = 0;

pub export var stub_rect_h: i32 = 0;

pub export var stub_rect_color: [4]f32 = @import("std").mem.zeroes([4]f32);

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
    stub_rect_create_calls += 1;
    stub_rect_w = width;
    stub_rect_h = height;
    _ = memcpy(@ptrCast(@alignCast(@as([*c]f32, @ptrCast(@alignCast(&stub_rect_color))))), @ptrCast(@alignCast(color)), @sizeOf(@TypeOf(stub_rect_color)));
    return &stub_dim_rect;
}

pub export var stub_timer_add_calls: c_int = 0;

pub export fn wl_display_get_event_loop(arg_display: ?*struct_wl_display) ?*struct_wl_event_loop {
    var display = arg_display;
    _ = &display;
    _ = &display;
    return @ptrFromInt(@as(usize, @intCast(@as(c_int, 36864))));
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
    stub_timer_add_calls += 1;
    return @ptrFromInt(@as(usize, @intCast(@as(c_int, 40960))));
}

pub export fn monitor_skip_frame_timeout_callback(arg_data: ?*anyopaque) c_int {
    var data = arg_data;
    _ = &data;
    _ = &data;
    return 1;
}

pub export fn handle_output_frame(arg_listener: [*c]struct_wl_listener, arg_data: ?*anyopaque) void {
    var listener = arg_listener;
    _ = &listener;
    var data = arg_data;
    _ = &data;
    _ = &listener;
    _ = &data;
}

pub export fn handle_output_destroy(arg_listener: [*c]struct_wl_listener, arg_data: ?*anyopaque) void {
    var listener = arg_listener;
    _ = &listener;
    var data = arg_data;
    _ = &data;
    _ = &listener;
    _ = &data;
}

pub export fn handle_output_request_state(arg_listener: [*c]struct_wl_listener, arg_data: ?*anyopaque) void {
    var listener = arg_listener;
    _ = &listener;
    var data = arg_data;
    _ = &data;
    _ = &listener;
    _ = &data;
}

pub export var stub_group: struct_wlr_ext_workspace_group_handle_v1 = @import("std").mem.zeroes(struct_wlr_ext_workspace_group_handle_v1);

pub export var stub_group_create_calls: c_int = 0;

pub export var stub_group_caps: u32 = 0;

pub export var stub_group_enter_calls: c_int = 0;

pub export fn wlr_ext_workspace_group_handle_v1_create(arg_manager: [*c]struct_wlr_ext_workspace_manager_v1, arg_caps: u32) [*c]struct_wlr_ext_workspace_group_handle_v1 {
    var manager = arg_manager;
    _ = &manager;
    var caps = arg_caps;
    _ = &caps;
    _ = &manager;
    stub_group_create_calls += 1;
    stub_group_caps = caps;
    return &stub_group;
}

pub export fn wlr_ext_workspace_group_handle_v1_output_enter(arg_group: [*c]struct_wlr_ext_workspace_group_handle_v1, arg_output: [*c]struct_wlr_output) void {
    var group = arg_group;
    _ = &group;
    var output = arg_output;
    _ = &output;
    _ = &group;
    _ = &output;
    stub_group_enter_calls += 1;
}

pub export var stub_rule_match: bool = false;

pub export var stub_apply_result: bool = false;

pub export var stub_apply_hdr: bool = false;

pub export var stub_apply_icc: ?*struct_wlr_color_transform = null;

pub export fn monitor_matches_rule(arg_m: [*c]Monitor, arg_rule: [*c]const ConfigMonitorRule) bool {
    var m = arg_m;
    _ = &m;
    var rule = arg_rule;
    _ = &rule;
    _ = &m;
    _ = &rule;
    return stub_rule_match;
}

pub export fn apply_rule_to_state(arg_m: [*c]Monitor, arg_rule: [*c]const ConfigMonitorRule, arg_state: [*c]struct_wlr_output_state) bool {
    var m = arg_m;
    _ = &m;
    var rule = arg_rule;
    _ = &rule;
    var state = arg_state;
    _ = &state;
    _ = &rule;
    _ = &state;
    if (stub_apply_hdr) {
        m.*.hdr_enable = true;
    }
    if (stub_apply_icc != null) {
        m.*.icc_transform = stub_apply_icc;
    }
    return stub_apply_result;
}

pub export var stub_hdr_setup_calls: c_int = 0;

pub export var stub_hdr_enable_calls: c_int = 0;

pub export fn output_state_setup_hdr(arg_m: [*c]Monitor, arg_silent: bool, arg_state: [*c]struct_wlr_output_state) void {
    var m = arg_m;
    _ = &m;
    var silent = arg_silent;
    _ = &silent;
    var state = arg_state;
    _ = &state;
    _ = &m;
    _ = &silent;
    _ = &state;
    stub_hdr_setup_calls += 1;
}

pub export fn output_enable_hdr(arg_m: [*c]Monitor, arg_state: [*c]struct_wlr_output_state, arg_enabled: bool, arg_silent: bool) void {
    var m = arg_m;
    _ = &m;
    var state = arg_state;
    _ = &state;
    var enabled = arg_enabled;
    _ = &enabled;
    var silent = arg_silent;
    _ = &silent;
    _ = &m;
    _ = &state;
    _ = &enabled;
    _ = &silent;
    stub_hdr_enable_calls += 1;
}

pub export var stub_workspace_calls: c_int = 0;

pub export var stub_last_workspace_tag: i32 = 0;

pub export fn add_workspace_by_tag(arg_tag_1: i32, arg_m: [*c]Monitor) void {
    var tag_1 = arg_tag_1;
    _ = &tag_1;
    var m = arg_m;
    _ = &m;
    _ = &m;
    stub_workspace_calls += 1;
    stub_last_workspace_tag = tag_1;
}

pub export var stub_parse_tagrule_calls: c_int = 0;

pub export fn parse_tagrule(arg_m: [*c]Monitor) void {
    var m = arg_m;
    _ = &m;
    _ = &m;
    stub_parse_tagrule_calls += 1;
}

pub export var stub_layout_change_calls: c_int = 0;

pub export fn handle_output_layout_change(arg_listener: [*c]struct_wl_listener, arg_data: ?*anyopaque) void {
    var listener = arg_listener;
    _ = &listener;
    var data = arg_data;
    _ = &data;
    _ = &listener;
    _ = &data;
    stub_layout_change_calls += 1;
}

pub export var stub_bar_create_calls: c_int = 0;

pub export fn bar_monitor_create(arg_m: [*c]Monitor) void {
    var m = arg_m;
    _ = &m;
    _ = &m;
    stub_bar_create_calls += 1;
}

pub export var stub_dim_calls: c_int = 0;

pub export fn special_update_dim(arg_m: [*c]Monitor) void {
    var m = arg_m;
    _ = &m;
    _ = &m;
    stub_dim_calls += 1;
}

pub export var stub_printstatus_calls: c_int = 0;

pub export fn printstatus(arg_type: enum_ipc_watch_type) void {
    var @"type" = arg_type;
    _ = &@"type";
    _ = &@"type";
    stub_printstatus_calls += 1;
}

pub export fn regex_match(arg_pattern_mb: [*c]const u8, arg_str_mb: [*c]const u8) i32 {
    var pattern_mb = arg_pattern_mb;
    _ = &pattern_mb;
    var str_mb = arg_str_mb;
    _ = &str_mb;
    if (!(pattern_mb != null) or !(str_mb != null)) return 0;
    return if (strcmp(pattern_mb, str_mb) == @as(c_int, 0)) @as(c_int, 1) else @as(c_int, 0);
}
