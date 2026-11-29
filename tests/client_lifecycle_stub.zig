const std = @import("std");
const cc = @import("cc");
const ffi = @import("ffi");
const __helpers = std.zig.c_translation.helpers;
const __builtin = std.zig.c_translation.builtins;

const AcwmDimNode = cc.AcwmDimNode;
const AcwmJumpLabel = cc.AcwmJumpLabel;
const AcwmSceneNode = cc.AcwmSceneNode;
const Arg = cc.Arg;
const Client = cc.Client;
const Config = cc.Config;
const DecorateDrawData = cc.DecorateDrawData;
const KeyMode = cc.KeyMode;
const LayerSurface = cc.LayerSurface;
const Monitor = cc.Monitor;
const ResizeOpts = cc.ResizeOpts;
const ScrollerStackNode = cc.ScrollerStackNode;
const XDGShell = cc.XDGShell;
const calloc = cc.calloc;
const enum_ipc_watch_type = cc.enum_ipc_watch_type;
const memset = cc.memset;
const struct_AcwmServer = cc.struct_AcwmServer;
const struct_ScrollerStackNode = cc.struct_ScrollerStackNode;
const struct_TagScrollerState = cc.struct_TagScrollerState;
const struct_blur_data = cc.struct_blur_data;
const struct_fx_corner_radii = cc.struct_fx_corner_radii;
const struct_wayland_string = cc.struct_wayland_string;
const struct_wl_list = cc.struct_wl_list;
const struct_wl_listener = cc.struct_wl_listener;
const struct_wl_signal = cc.struct_wl_signal;
const struct_wlr_box = cc.struct_wlr_box;
const struct_wlr_ext_foreign_toplevel_handle_v1 = cc.struct_wlr_ext_foreign_toplevel_handle_v1;
const struct_wlr_ext_foreign_toplevel_handle_v1_state = cc.struct_wlr_ext_foreign_toplevel_handle_v1_state;
const struct_wlr_ext_foreign_toplevel_list_v1 = ffi.struct_wlr_ext_foreign_toplevel_list_v1;
const struct_wlr_foreign_toplevel_handle_v1 = cc.struct_wlr_foreign_toplevel_handle_v1;
const struct_wlr_input_device = cc.struct_wlr_input_device;
const struct_wlr_scene = cc.struct_wlr_scene;
const struct_wlr_scene_blur = cc.struct_wlr_scene_blur;
const struct_wlr_scene_buffer = cc.struct_wlr_scene_buffer;
const struct_wlr_scene_node = cc.struct_wlr_scene_node;
const struct_wlr_scene_rect = cc.struct_wlr_scene_rect;
const struct_wlr_scene_shadow = cc.struct_wlr_scene_shadow;
const struct_wlr_scene_surface = cc.struct_wlr_scene_surface;
const struct_wlr_scene_tree = cc.struct_wlr_scene_tree;
const struct_wlr_surface = cc.struct_wlr_surface;
const struct_wlr_xdg_surface = cc.struct_wlr_xdg_surface;
const struct_wlr_xdg_toplevel = cc.struct_wlr_xdg_toplevel;
const struct_xkb_rule_names = cc.struct_xkb_rule_names;
const wlr_scene_buffer_iterator_func_t = ffi.wlr_scene_buffer_iterator_func_t;

pub export fn ecalloc(arg_nmemb: usize, arg_size: usize) ?*anyopaque {
    var nmemb = arg_nmemb;
    _ = &nmemb;
    var size = arg_size;
    _ = &size;
    return calloc(nmemb, size);
}

pub export fn get_client_tag_idx(arg_c: [*c]const Client) u32 {
    var c = arg_c;
    _ = &c;
    _ = &c;
    return 0;
}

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

pub export var stub_list_insert_calls: c_int = 0;

pub export var stub_list_remove_calls: c_int = 0;

pub export fn wl_list_init(arg_list: [*c]struct_wl_list) void {
    var list = arg_list;
    _ = &list;
    list.*.next = list;
    list.*.prev = list;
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
    stub_list_insert_calls += 1;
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

pub export fn wl_list_empty(arg_list: [*c]const struct_wl_list) i32 {
    var list = arg_list;
    _ = &list;
    return @intFromBool(list.*.next == list);
}

pub export var stub_generate_id_calls: c_int = 0;

pub export fn generate_client_id() u32 {
    stub_generate_id_calls += 1;
    return 42;
}

pub export var stub_init_xwayland_calls: c_int = 0;

pub export fn client_init_xwayland(arg_c: [*c]Client) void {
    var c = arg_c;
    _ = &c;
    _ = &c;
    stub_init_xwayland_calls += 1;
}

pub export var stub_unmanaged: bool = false;

pub export fn client_init_unmanaged(arg_c: [*c]Client) bool {
    var c = arg_c;
    _ = &c;
    _ = &c;
    return stub_unmanaged;
}

pub export var stub_apply_xwayland_calls: c_int = 0;

pub export fn client_apply_xwayland(arg_c: [*c]Client) void {
    var c = arg_c;
    _ = &c;
    _ = &c;
    stub_apply_xwayland_calls += 1;
}

pub export var stub_init_props_calls: c_int = 0;

pub export fn init_client_properties(arg_c: [*c]Client) void {
    var c = arg_c;
    _ = &c;
    _ = &c;
    stub_init_props_calls += 1;
}

pub export var stub_apply_rules_calls: c_int = 0;

pub export fn client_apply_rules(arg_c: [*c]Client, arg_rule_mon: [*c][*c]Monitor, arg_rule_tags: [*c]u32) void {
    var c = arg_c;
    _ = &c;
    var rule_mon = arg_rule_mon;
    _ = &rule_mon;
    var rule_tags = arg_rule_tags;
    _ = &rule_tags;
    _ = &c;
    stub_apply_rules_calls += 1;
    if (rule_mon != null) {
        rule_mon.* = null;
    }
    if (rule_tags != null) {
        rule_tags.* = 0;
    }
}

pub export var stub_insert_tiling_calls: c_int = 0;

pub export fn client_insert_tiling_order(arg_c: [*c]Client) void {
    var c = arg_c;
    _ = &c;
    _ = &c;
    stub_insert_tiling_calls += 1;
}

pub export var stub_negotiate_calls: c_int = 0;

pub export fn client_negotiate_initial_size(arg_c: [*c]Client, arg_m: [*c]Monitor, arg_tags_1: u32) void {
    var c = arg_c;
    _ = &c;
    var m = arg_m;
    _ = &m;
    var tags_1 = arg_tags_1;
    _ = &tags_1;
    _ = &c;
    _ = &m;
    _ = &tags_1;
    stub_negotiate_calls += 1;
}

pub export var stub_set_monitor_calls: c_int = 0;

pub export fn client_set_monitor(arg_c: [*c]Client, arg_m: [*c]Monitor, arg_tags_1: u32, arg_focus: bool) void {
    var c = arg_c;
    _ = &c;
    var m = arg_m;
    _ = &m;
    var tags_1 = arg_tags_1;
    _ = &tags_1;
    var focus = arg_focus;
    _ = &focus;
    _ = &c;
    _ = &m;
    _ = &tags_1;
    _ = &focus;
    stub_set_monitor_calls += 1;
}

pub export var stub_scale_calls: c_int = 0;

pub export fn client_set_scale(arg_s: [*c]struct_wlr_surface, arg_scale: f32) void {
    var s = arg_s;
    _ = &s;
    var scale = arg_scale;
    _ = &scale;
    _ = &s;
    _ = &scale;
    stub_scale_calls += 1;
}

pub export var stub_set_tiled_calls: c_int = 0;

pub export var stub_tiled_edges: u32 = 0;

pub export fn client_set_tiled(arg_c: [*c]Client, arg_edges: u32) void {
    var c = arg_c;
    _ = &c;
    var edges = arg_edges;
    _ = &edges;
    _ = &c;
    stub_set_tiled_calls += 1;
    stub_tiled_edges = edges;
}

pub export var stub_border_color_calls: c_int = 0;

pub export fn client_update_border_color(arg_c: [*c]Client) void {
    var c = arg_c;
    _ = &c;
    _ = &c;
    stub_border_color_calls += 1;
}

pub export var stub_group_bar_add: c_int = 0;

pub export var stub_group_bar_remove: c_int = 0;

pub export var stub_tab_bar_add: c_int = 0;

pub export var stub_tab_bar_remove: c_int = 0;

pub export fn client_add_group_bar(arg_c: [*c]Client) void {
    var c = arg_c;
    _ = &c;
    _ = &c;
    stub_group_bar_add += 1;
}

pub export fn client_remove_group_bar(arg_c: [*c]Client) void {
    var c = arg_c;
    _ = &c;
    _ = &c;
    stub_group_bar_remove += 1;
}

pub export fn client_add_tab_bar(arg_c: [*c]Client) void {
    var c = arg_c;
    _ = &c;
    _ = &c;
    stub_tab_bar_add += 1;
}

pub export fn client_remove_tab_bar(arg_c: [*c]Client) void {
    var c = arg_c;
    _ = &c;
    _ = &c;
    stub_tab_bar_remove += 1;
}

pub export var stub_group_title_calls: c_int = 0;

pub export var stub_tab_title_calls: c_int = 0;

pub export fn client_update_group_bar_title(arg_c: [*c]Client) void {
    var c = arg_c;
    _ = &c;
    _ = &c;
    stub_group_title_calls += 1;
}

pub export fn client_update_tab_bar_title(arg_c: [*c]Client) void {
    var c = arg_c;
    _ = &c;
    _ = &c;
    stub_tab_title_calls += 1;
}

pub export var stub_jump_add: c_int = 0;

pub export var stub_jump_destroy: c_int = 0;

pub export var stub_dim_add: c_int = 0;

pub export var stub_dim_destroy: c_int = 0;

pub export fn client_add_jump_label_node(arg_c: [*c]Client) void {
    var c = arg_c;
    _ = &c;
    _ = &c;
    stub_jump_add += 1;
}

pub export fn client_add_dim_node(arg_c: [*c]Client) void {
    var c = arg_c;
    _ = &c;
    _ = &c;
    stub_dim_add += 1;
}

pub export fn acwm_jump_label_node_destroy(arg_n: [*c]AcwmJumpLabel) void {
    var n = arg_n;
    _ = &n;
    _ = &n;
    stub_jump_destroy += 1;
}

pub export fn acwm_dim_node_destroy(arg_n: [*c]AcwmDimNode) void {
    var n = arg_n;
    _ = &n;
    _ = &n;
    stub_dim_destroy += 1;
}

pub export var stub_parked: bool = false;

pub export fn client_is_parked(arg_c: [*c]Client) bool {
    var c = arg_c;
    _ = &c;
    _ = &c;
    return stub_parked;
}

pub export var stub_group_member: bool = false;

pub export fn client_is_group_member(arg_c: [*c]const Client) bool {
    var c = arg_c;
    _ = &c;
    _ = &c;
    return stub_group_member;
}

pub export var stub_group_detach_calls: c_int = 0;

pub export fn client_group_detach(arg_c: [*c]Client) void {
    var c = arg_c;
    _ = &c;
    _ = &c;
    stub_group_detach_calls += 1;
}

pub export var stub_replace_calls: c_int = 0;

pub export fn client_replace(arg_c: [*c]Client, arg_w: [*c]Client, arg_g: bool, arg_a: bool) void {
    var c = arg_c;
    _ = &c;
    var w = arg_w;
    _ = &w;
    var g = arg_g;
    _ = &g;
    var a = arg_a;
    _ = &a;
    _ = &c;
    _ = &w;
    _ = &g;
    _ = &a;
    stub_replace_calls += 1;
}

pub export var stub_maximize_screen_calls: c_int = 0;

pub export fn client_set_maximize_screen(arg_c: [*c]Client, arg_m: i32, arg_r: bool) void {
    var c = arg_c;
    _ = &c;
    var m = arg_m;
    _ = &m;
    var r = arg_r;
    _ = &r;
    _ = &c;
    _ = &m;
    _ = &r;
    stub_maximize_screen_calls += 1;
}

pub export var stub_fullscreen_calls: c_int = 0;

pub export var stub_fullscreen_value: i32 = -@as(c_int, 1);

pub export fn client_apply_fullscreen(arg_c: [*c]Client, arg_f: i32, arg_r: bool) void {
    var c = arg_c;
    _ = &c;
    var f = arg_f;
    _ = &f;
    var r = arg_r;
    _ = &r;
    _ = &c;
    _ = &r;
    stub_fullscreen_calls += 1;
    stub_fullscreen_value = f;
}

pub export var stub_minimize_client_calls: c_int = 0;

pub export var stub_unminimize_calls: c_int = 0;

pub export var stub_set_minimized_calls: c_int = 0;

pub export fn set_minimized(arg_c: [*c]Client) void {
    var c = arg_c;
    _ = &c;
    _ = &c;
    stub_minimize_client_calls += 1;
}

pub export fn unminimize(arg_c: [*c]Client) void {
    var c = arg_c;
    _ = &c;
    _ = &c;
    stub_unminimize_calls += 1;
}

pub export fn client_set_minimized(arg_c: [*c]Client, arg_m: bool) void {
    var c = arg_c;
    _ = &c;
    var m = arg_m;
    _ = &m;
    _ = &c;
    _ = &m;
    stub_set_minimized_calls += 1;
}

pub export var stub_resize_calls: c_int = 0;

pub export fn resize(arg_c: [*c]Client, arg_geo: struct_wlr_box, arg_opts: ResizeOpts) void {
    var c = arg_c;
    _ = &c;
    var geo = arg_geo;
    _ = &geo;
    var opts = arg_opts;
    _ = &opts;
    _ = &c;
    _ = &geo;
    _ = &opts;
    stub_resize_calls += 1;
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

pub export var stub_top_client: [*c]Client = null;

pub export fn client_focus_top(arg_m: [*c]Monitor) [*c]Client {
    var m = arg_m;
    _ = &m;
    _ = &m;
    return stub_top_client;
}

pub export var stub_view_calls: c_int = 0;

pub export fn client_view_on_monitor(arg_arg: [*c]const Arg, arg_a: bool, arg_m: [*c]Monitor, arg_r: bool) void {
    var arg = arg_arg;
    _ = &arg;
    var a = arg_a;
    _ = &a;
    var m = arg_m;
    _ = &m;
    var r = arg_r;
    _ = &r;
    _ = &arg;
    _ = &a;
    _ = &m;
    _ = &r;
    stub_view_calls += 1;
}

pub export var stub_surface: [*c]struct_wlr_surface = null;

pub export fn client_surface(arg_c: [*c]Client) [*c]struct_wlr_surface {
    var c = arg_c;
    _ = &c;
    _ = &c;
    return stub_surface;
}

pub export var stub_geom: struct_wlr_box = @import("std").mem.zeroes(struct_wlr_box);

pub export fn client_get_geometry(arg_c: [*c]Client, arg_g: [*c]struct_wlr_box) void {
    var c = arg_c;
    _ = &c;
    var g = arg_g;
    _ = &g;
    _ = &c;
    g.* = stub_geom;
}

pub export var stub_appid: [*c]const u8 = "app";

pub export var stub_title: [*c]const u8 = "title";

pub export fn client_get_appid(arg_c: [*c]Client) [*c]const u8 {
    var c = arg_c;
    _ = &c;
    _ = &c;
    return stub_appid;
}

pub export fn client_get_title(arg_c: [*c]Client) [*c]const u8 {
    var c = arg_c;
    _ = &c;
    _ = &c;
    return stub_title;
}

pub export var stub_x11: i32 = 0;

pub export fn client_is_x11(arg_c: [*c]Client) i32 {
    var c = arg_c;
    _ = &c;
    _ = &c;
    return stub_x11;
}

pub export var stub_unmanaged_flag: i32 = 0;

pub export fn client_is_unmanaged(arg_c: [*c]Client) i32 {
    var c = arg_c;
    _ = &c;
    _ = &c;
    return stub_unmanaged_flag;
}

pub export var stub_x11_popup: i32 = 0;

pub export fn client_is_x11_popup(arg_c: [*c]Client) i32 {
    var c = arg_c;
    _ = &c;
    _ = &c;
    return stub_x11_popup;
}

pub export var stub_should_global: i32 = 0;

pub export fn client_should_global(arg_c: [*c]Client) i32 {
    var c = arg_c;
    _ = &c;
    _ = &c;
    return stub_should_global;
}

pub export var stub_wants_fs: i32 = 0;

pub export fn client_wants_fullscreen(arg_c: [*c]Client) i32 {
    var c = arg_c;
    _ = &c;
    _ = &c;
    return stub_wants_fs;
}

pub export var stub_request_max: bool = false;

pub export fn client_request_maximize(arg_c: [*c]Client, arg_d: ?*anyopaque) bool {
    var c = arg_c;
    _ = &c;
    var d = arg_d;
    _ = &d;
    _ = &c;
    _ = &d;
    return stub_request_max;
}

pub export var stub_request_min: bool = false;

pub export fn client_request_minimize(arg_c: [*c]Client, arg_d: ?*anyopaque) bool {
    var c = arg_c;
    _ = &c;
    var d = arg_d;
    _ = &d;
    _ = &c;
    _ = &d;
    return stub_request_min;
}

pub export var stub_send_close_calls: c_int = 0;

pub export fn client_send_close(arg_c: [*c]Client) void {
    var c = arg_c;
    _ = &c;
    _ = &c;
    stub_send_close_calls += 1;
}

pub export var stub_toplevel_client: [*c]Client = null;

pub export fn toplevel_from_wlr_surface(arg_s: [*c]struct_wlr_surface, arg_pc: [*c][*c]Client, arg_pl: [*c]?*LayerSurface) i32 {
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
        pl.* = null;
    }
    return if (stub_toplevel_client != null) XDGShell else -@as(c_int, 1);
}

pub export var stub_tab_detach_calls: c_int = 0;

pub export fn tab_detach_client(arg_c: [*c]Client) void {
    var c = arg_c;
    _ = &c;
    _ = &c;
    stub_tab_detach_calls += 1;
}

pub export var stub_switcher_remove_calls: c_int = 0;

pub export fn switcher_remove_client(arg_c: [*c]Client) void {
    var c = arg_c;
    _ = &c;
    _ = &c;
    stub_switcher_remove_calls += 1;
}

pub export var stub_scroller_node: [*c]struct_ScrollerStackNode = null;

pub export fn find_scroller_node(arg_st: [*c]struct_TagScrollerState, arg_c: [*c]Client) [*c]ScrollerStackNode {
    var st = arg_st;
    _ = &st;
    var c = arg_c;
    _ = &c;
    _ = &st;
    _ = &c;
    return stub_scroller_node;
}

pub export var stub_scroller_remove_calls: c_int = 0;

pub export fn scroller_remove_client(arg_c: [*c]Client) void {
    var c = arg_c;
    _ = &c;
    _ = &c;
    stub_scroller_remove_calls += 1;
}

pub export var stub_dwindle_remove_calls: c_int = 0;

pub export fn dwindle_remove_client(arg_c: [*c]Client) void {
    var c = arg_c;
    _ = &c;
    _ = &c;
    stub_dwindle_remove_calls += 1;
}

pub export var stub_drop_area_calls: c_int = 0;

pub export fn client_set_drop_area(arg_c: [*c]Client) void {
    var c = arg_c;
    _ = &c;
    _ = &c;
    stub_drop_area_calls += 1;
}

pub export var stub_pointer_destroyed_calls: c_int = 0;

pub export fn pointer_client_destroyed(arg_c: [*c]Client) void {
    var c = arg_c;
    _ = &c;
    _ = &c;
    stub_pointer_destroyed_calls += 1;
}

pub export var stub_pointer_motion_calls: c_int = 0;

pub export fn pointer_process_motion(arg_t: u32, arg_d: [*c]struct_wlr_input_device, arg_a: f64, arg_b: f64, arg_c: f64, arg_e: f64) void {
    var t = arg_t;
    _ = &t;
    var d = arg_d;
    _ = &d;
    var a = arg_a;
    _ = &a;
    var b = arg_b;
    _ = &b;
    var c = arg_c;
    _ = &c;
    var e = arg_e;
    _ = &e;
    _ = &t;
    _ = &d;
    _ = &a;
    _ = &b;
    _ = &c;
    _ = &e;
    stub_pointer_motion_calls += 1;
}

pub export var stub_toggle_overview_calls: c_int = 0;

pub export fn toggle_overview(arg_arg: [*c]const Arg) i32 {
    var arg = arg_arg;
    _ = &arg;
    _ = &arg;
    stub_toggle_overview_calls += 1;
    return 0;
}

pub export var stub_fadeout_calls: c_int = 0;

pub export fn init_fadeout_client(arg_c: [*c]Client) void {
    var c = arg_c;
    _ = &c;
    _ = &c;
    stub_fadeout_calls += 1;
}

pub export var stub_backup_surface_calls: c_int = 0;

pub export fn overview_backup_surface(arg_c: [*c]Client) void {
    var c = arg_c;
    _ = &c;
    _ = &c;
    stub_backup_surface_calls += 1;
}

pub export var stub_iter_buffers_calls: c_int = 0;

pub export fn iter_xdg_scene_buffers(arg_b: [*c]struct_wlr_scene_buffer, arg_sx: i32, arg_sy: i32, arg_d: ?*anyopaque) void {
    var b = arg_b;
    _ = &b;
    var sx = arg_sx;
    _ = &sx;
    var sy = arg_sy;
    _ = &sy;
    var d = arg_d;
    _ = &d;
    _ = &b;
    _ = &sx;
    _ = &sy;
    _ = &d;
    stub_iter_buffers_calls += 1;
}

pub export fn wayland_string_set(arg_dst: [*c]struct_wayland_string, arg_src: [*c]const u8) [*c]const u8 {
    var dst = arg_dst;
    _ = &dst;
    var src = arg_src;
    _ = &src;
    _ = &dst;
    return if (src != null) src else @as([*c]const u8, @ptrCast(@alignCast(@constCast(""))));
}

pub export var stub_deco_request_calls: c_int = 0;

pub export fn handle_xdg_decoration_mode_request(arg_l: [*c]struct_wl_listener, arg_d: ?*anyopaque) void {
    var l = arg_l;
    _ = &l;
    var d = arg_d;
    _ = &d;
    _ = &l;
    _ = &d;
    stub_deco_request_calls += 1;
}

pub export var stub_xwayland_scale_calls: c_int = 0;

pub export fn xwayland_apply_scale(arg_c: [*c]Client) void {
    var c = arg_c;
    _ = &c;
    _ = &c;
    stub_xwayland_scale_calls += 1;
}

pub export var stub_printstatus_calls: c_int = 0;

pub export fn printstatus(arg_t: enum_ipc_watch_type) void {
    var t = arg_t;
    _ = &t;
    _ = &t;
    stub_printstatus_calls += 1;
}

pub export var stub_trees: [16]struct_wlr_scene_tree = @import("std").mem.zeroes([16]struct_wlr_scene_tree);

pub export var stub_tree_next: c_int = 0;

pub export fn wlr_scene_tree_create(arg_p: [*c]struct_wlr_scene_tree) [*c]struct_wlr_scene_tree {
    var p = arg_p;
    _ = &p;
    _ = &p;
    var t: [*c]struct_wlr_scene_tree = &stub_trees[
        @bitCast(@as(isize, @intCast(blk: {
            const ref = &stub_tree_next;
            const tmp = ref.*;
            ref.* += 1;
            break :blk tmp;
        })))
    ];
    _ = &t;
    _ = memset(@ptrCast(@alignCast(t)), 0, @sizeOf(@TypeOf(t.*)));
    return t;
}

pub export fn wlr_scene_xdg_surface_create(arg_p: [*c]struct_wlr_scene_tree, arg_x: [*c]struct_wlr_xdg_surface) [*c]struct_wlr_scene_tree {
    var p = arg_p;
    _ = &p;
    var x = arg_x;
    _ = &x;
    _ = &p;
    _ = &x;
    return wlr_scene_tree_create(null);
}

pub export fn wlr_scene_subsurface_tree_create(arg_p: [*c]struct_wlr_scene_tree, arg_s: [*c]struct_wlr_surface) [*c]struct_wlr_scene_tree {
    var p = arg_p;
    _ = &p;
    var s = arg_s;
    _ = &s;
    _ = &p;
    _ = &s;
    return wlr_scene_tree_create(null);
}

pub export var stub_scene: struct_wlr_scene = @import("std").mem.zeroes(struct_wlr_scene);

pub export fn wlr_scene_create() [*c]struct_wlr_scene {
    return &stub_scene;
}

pub export var stub_rects: [12]struct_wlr_scene_rect = @import("std").mem.zeroes([12]struct_wlr_scene_rect);

pub export var stub_rect_next: c_int = 0;

pub export var stub_rect_calls: c_int = 0;

pub export fn wlr_scene_rect_create(arg_p: [*c]struct_wlr_scene_tree, arg_w: c_int, arg_h: c_int, arg_color: [*c]const f32) [*c]struct_wlr_scene_rect {
    var p = arg_p;
    _ = &p;
    var w = arg_w;
    _ = &w;
    var h = arg_h;
    _ = &h;
    var color = arg_color;
    _ = &color;
    _ = &p;
    _ = &w;
    _ = &h;
    _ = &color;
    stub_rect_calls += 1;
    return &stub_rects[
        @bitCast(@as(isize, @intCast(blk: {
            const ref = &stub_rect_next;
            const tmp = ref.*;
            ref.* += 1;
            break :blk tmp;
        })))
    ];
}

pub export var stub_shadow: struct_wlr_scene_shadow = @import("std").mem.zeroes(struct_wlr_scene_shadow);

pub export var stub_shadow_calls: c_int = 0;

pub export fn wlr_scene_shadow_create(arg_p: [*c]struct_wlr_scene_tree, arg_w: c_int, arg_h: c_int, arg_cr: c_int, arg_bs: f32, arg_color: [*c]const f32) [*c]struct_wlr_scene_shadow {
    var p = arg_p;
    _ = &p;
    var w = arg_w;
    _ = &w;
    var h = arg_h;
    _ = &h;
    var cr = arg_cr;
    _ = &cr;
    var bs = arg_bs;
    _ = &bs;
    var color = arg_color;
    _ = &color;
    _ = &p;
    _ = &w;
    _ = &h;
    _ = &cr;
    _ = &bs;
    _ = &color;
    stub_shadow_calls += 1;
    return &stub_shadow;
}

pub export var stub_blur: struct_wlr_scene_blur = @import("std").mem.zeroes(struct_wlr_scene_blur);

pub export fn wlr_scene_blur_create(arg_p: [*c]struct_wlr_scene_tree, arg_w: c_int, arg_h: c_int) [*c]struct_wlr_scene_blur {
    var p = arg_p;
    _ = &p;
    var w = arg_w;
    _ = &w;
    var h = arg_h;
    _ = &h;
    _ = &p;
    _ = &w;
    _ = &h;
    return &stub_blur;
}

pub export var stub_scene_surface: struct_wlr_scene_surface = @import("std").mem.zeroes(struct_wlr_scene_surface);

pub export fn wlr_scene_surface_create(arg_p: [*c]struct_wlr_scene_tree, arg_s: [*c]struct_wlr_surface) [*c]struct_wlr_scene_surface {
    var p = arg_p;
    _ = &p;
    var s = arg_s;
    _ = &s;
    _ = &p;
    _ = &s;
    return &stub_scene_surface;
}

pub export var stub_node_enable_calls: c_int = 0;

pub export var stub_node_pos_calls: c_int = 0;

pub export var stub_node_destroy_calls: c_int = 0;

pub export fn wlr_scene_node_set_enabled(arg_n: [*c]struct_wlr_scene_node, arg_e: bool) void {
    var n = arg_n;
    _ = &n;
    var e = arg_e;
    _ = &e;
    _ = &n;
    _ = &e;
    stub_node_enable_calls += 1;
}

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
    stub_node_pos_calls += 1;
}

pub export fn wlr_scene_node_lower_to_bottom(arg_n: [*c]struct_wlr_scene_node) void {
    var n = arg_n;
    _ = &n;
    _ = &n;
}

pub export fn wlr_scene_node_destroy(arg_n: [*c]struct_wlr_scene_node) void {
    var n = arg_n;
    _ = &n;
    _ = &n;
    stub_node_destroy_calls += 1;
}

pub export fn wlr_scene_rect_set_corner_radii(arg_r: [*c]struct_wlr_scene_rect, arg_c: struct_fx_corner_radii) void {
    var r = arg_r;
    _ = &r;
    var c = arg_c;
    _ = &c;
    _ = &r;
    _ = &c;
}

pub export var stub_for_each_calls: c_int = 0;

pub export fn wlr_scene_node_for_each_buffer(arg_n: [*c]struct_wlr_scene_node, arg_f: wlr_scene_buffer_iterator_func_t, arg_d: ?*anyopaque) void {
    var n = arg_n;
    _ = &n;
    var f = arg_f;
    _ = &f;
    var d = arg_d;
    _ = &d;
    _ = &n;
    _ = &f;
    _ = &d;
    stub_for_each_calls += 1;
}

pub export fn acwm_scene_node_set(arg_n: [*c]struct_wlr_scene_node, arg_t: u32, arg_o: ?*anyopaque) [*c]AcwmSceneNode {
    var n = arg_n;
    _ = &n;
    var t = arg_t;
    _ = &t;
    var o = arg_o;
    _ = &o;
    _ = &n;
    _ = &t;
    _ = &o;
    return null;
}

pub export var stub_ext_handle: struct_wlr_ext_foreign_toplevel_handle_v1 = @import("std").mem.zeroes(struct_wlr_ext_foreign_toplevel_handle_v1);

pub export fn wlr_ext_foreign_toplevel_handle_v1_create(arg_l: [*c]struct_wlr_ext_foreign_toplevel_list_v1, arg_s: [*c]const struct_wlr_ext_foreign_toplevel_handle_v1_state) [*c]struct_wlr_ext_foreign_toplevel_handle_v1 {
    var l = arg_l;
    _ = &l;
    var s = arg_s;
    _ = &s;
    _ = &l;
    _ = &s;
    return &stub_ext_handle;
}

pub export fn wlr_ext_foreign_toplevel_handle_v1_destroy(arg_h: [*c]struct_wlr_ext_foreign_toplevel_handle_v1) void {
    var h = arg_h;
    _ = &h;
    _ = &h;
}

pub export fn wlr_ext_foreign_toplevel_handle_v1_update_state(arg_h: [*c]struct_wlr_ext_foreign_toplevel_handle_v1, arg_s: [*c]const struct_wlr_ext_foreign_toplevel_handle_v1_state) void {
    var h = arg_h;
    _ = &h;
    var s = arg_s;
    _ = &s;
    _ = &h;
    _ = &s;
}

pub export var stub_ft_set_title_calls: c_int = 0;

pub export fn wlr_foreign_toplevel_handle_v1_set_title(arg_h: [*c]struct_wlr_foreign_toplevel_handle_v1, arg_t: [*c]const u8) void {
    var h = arg_h;
    _ = &h;
    var t = arg_t;
    _ = &t;
    _ = &h;
    _ = &t;
    stub_ft_set_title_calls += 1;
}

pub export fn wlr_foreign_toplevel_handle_v1_destroy(arg_h: [*c]struct_wlr_foreign_toplevel_handle_v1) void {
    var h = arg_h;
    _ = &h;
    _ = &h;
}

pub export var stub_schedule_serial: u32 = 5;

pub export fn wlr_xdg_surface_schedule_configure(arg_x: [*c]struct_wlr_xdg_surface) u32 {
    var x = arg_x;
    _ = &x;
    _ = &x;
    return stub_schedule_serial;
}

pub export var stub_wm_caps_calls: c_int = 0;

pub export var stub_wm_caps: u32 = 0;

pub export fn wlr_xdg_toplevel_set_wm_capabilities(arg_t: [*c]struct_wlr_xdg_toplevel, arg_c: u32) u32 {
    var t = arg_t;
    _ = &t;
    var c = arg_c;
    _ = &c;
    _ = &t;
    stub_wm_caps_calls += 1;
    stub_wm_caps = c;
    return 0;
}

pub export var stub_bounds_calls: c_int = 0;

pub export fn wlr_xdg_toplevel_set_bounds(arg_t: [*c]struct_wlr_xdg_toplevel, arg_w: i32, arg_h: i32) u32 {
    var t = arg_t;
    _ = &t;
    var w = arg_w;
    _ = &w;
    var h = arg_h;
    _ = &h;
    _ = &t;
    _ = &w;
    _ = &h;
    stub_bounds_calls += 1;
    return 0;
}
