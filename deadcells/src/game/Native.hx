// This file has been completely decompiled.
extern class Native {
    @:hlNative("steam", "activate_overlay_store")
    public static function n34661_activate_overlay_store(arg0: Int, arg1: Int): Void;
    @:hlNative("openal", "al_auxiliary_effect_slotf")
    public static function n31338_al_auxiliary_effect_slotf(arg0: Int, arg1: Int, arg2: Single): Void;
    @:hlNative("openal", "al_auxiliary_effect_sloti")
    public static function n31334_al_auxiliary_effect_sloti(arg0: Int, arg1: Int, arg2: Int): Void;
    @:hlNative("openal", "al_buffer_data")
    public static function n31302_al_buffer_data(arg0: Int, arg1: Int, arg2: hl.Bytes, arg3: Int, arg4: Int): Void;
    @:hlNative("openal", "al_delete_auxiliary_effect_slots")
    public static function n31335_al_delete_auxiliary_effect_slots(arg0: Int, arg1: hl.Bytes): Void;
    @:hlNative("openal", "al_delete_buffers")
    public static function n31301_al_delete_buffers(arg0: Int, arg1: hl.Bytes): Void;
    @:hlNative("openal", "al_delete_effects")
    public static function n31336_al_delete_effects(arg0: Int, arg1: hl.Bytes): Void;
    @:hlNative("openal", "al_delete_filters")
    public static function n31329_al_delete_filters(arg0: Int, arg1: hl.Bytes): Void;
    @:hlNative("openal", "al_effectf")
    public static function n31337_al_effectf(arg0: Int, arg1: Int, arg2: Single): Void;
    @:hlNative("openal", "al_effecti")
    public static function n31332_al_effecti(arg0: Int, arg1: Int, arg2: Int): Void;
    @:hlNative("openal", "al_filterf")
    public static function n31330_al_filterf(arg0: Int, arg1: Int, arg2: Single): Void;
    @:hlNative("openal", "al_filteri")
    public static function n31328_al_filteri(arg0: Int, arg1: Int, arg2: Int): Void;
    @:hlNative("openal", "al_gen_auxiliary_effect_slots")
    public static function n31333_al_gen_auxiliary_effect_slots(arg0: Int, arg1: hl.Bytes): Void;
    @:hlNative("openal", "al_gen_buffers")
    public static function n31300_al_gen_buffers(arg0: Int, arg1: hl.Bytes): Void;
    @:hlNative("openal", "al_gen_effects")
    public static function n31331_al_gen_effects(arg0: Int, arg1: hl.Bytes): Void;
    @:hlNative("openal", "al_gen_filters")
    public static function n31327_al_gen_filters(arg0: Int, arg1: hl.Bytes): Void;
    @:hlNative("openal", "al_gen_sources")
    public static function n31295_al_gen_sources(arg0: Int, arg1: hl.Bytes): Void;
    @:hlNative("openal", "al_get_bufferi")
    public static function n31306_al_get_bufferi(arg0: Int, arg1: Int): Int;
    @:hlNative("openal", "al_get_error")
    public static function n31285_al_get_error(): Int;
    @:hlNative("openal", "al_get_sourcei")
    public static function n31303_al_get_sourcei(arg0: Int, arg1: Int): Int;
    @:hlNative("openal", "al_listener3f")
    public static function n31293_al_listener3f(arg0: Int, arg1: Single, arg2: Single, arg3: Single): Void;
    @:hlNative("openal", "al_listenerf")
    public static function n31292_al_listenerf(arg0: Int, arg1: Single): Void;
    @:hlNative("openal", "al_listenerfv")
    public static function n31294_al_listenerfv(arg0: Int, arg1: hl.Bytes): Void;
    @:hlNative("openal", "al_load_extensions")
    public static function n31290_al_load_extensions(): Void;
    @:hlNative("openal", "al_source3f")
    public static function n31340_al_source3f(arg0: Int, arg1: Int, arg2: Single, arg3: Single, arg4: Single): Void;
    @:hlNative("openal", "al_source3i")
    public static function n31339_al_source3i(arg0: Int, arg1: Int, arg2: Int, arg3: Int, arg4: Int): Void;
    @:hlNative("openal", "al_source_play")
    public static function n31297_al_source_play(arg0: Int): Void;
    @:hlNative("openal", "al_source_queue_buffers")
    public static function n31304_al_source_queue_buffers(arg0: Int, arg1: Int, arg2: hl.Bytes): Void;
    @:hlNative("openal", "al_source_stop")
    public static function n31298_al_source_stop(arg0: Int): Void;
    @:hlNative("openal", "al_source_unqueue_buffers")
    public static function n31305_al_source_unqueue_buffers(arg0: Int, arg1: Int, arg2: hl.Bytes): Void;
    @:hlNative("openal", "al_sourcef")
    public static function n31299_al_sourcef(arg0: Int, arg1: Int, arg2: Single): Void;
    @:hlNative("openal", "al_sourcei")
    public static function n31296_al_sourcei(arg0: Int, arg1: Int, arg2: Int): Void;
    @:hlNative("openal", "alc_create_context")
    public static function n31287_alc_create_context(arg0: hl.Abstract<"alc_device">, arg1: hl.Bytes): hl.Abstract<"alc_context">;
    @:hlNative("openal", "alc_get_integerv")
    public static function n31291_alc_get_integerv(arg0: hl.Abstract<"alc_device">, arg1: Int, arg2: Int, arg3: hl.Bytes): Void;
    @:hlNative("openal", "alc_load_extensions")
    public static function n31289_alc_load_extensions(arg0: hl.Abstract<"alc_device">): Void;
    @:hlNative("openal", "alc_make_context_current")
    public static function n31288_alc_make_context_current(arg0: hl.Abstract<"alc_context">): Bool;
    @:hlNative("openal", "alc_open_device")
    public static function n31286_alc_open_device(arg0: hl.Bytes): hl.Abstract<"alc_device">;
    @:hlNative("sdl", "cursor_create")
    public static function n31154_cursor_create(arg0: hl.Abstract<"sdl_surface">, arg1: Int, arg2: Int): hl.Abstract<"sdl_cursor">;
    @:hlNative("sdl", "cursor_create_system")
    public static function n31155_cursor_create_system(arg0: Int): hl.Abstract<"sdl_cursor">;
    @:hlNative("sdl", "detect_keyboard_layout")
    public static function n34521_detect_keyboard_layout(): hl.Bytes;
    @:hlNative("sdl", "detect_win32")
    public static function n34518_detect_win32(): Bool;
    @:hlNative("steam", "download_item")
    public static function n34675_download_item(arg0: hl.Bytes, arg1: Bool): Bool;
    @:hlNative("steam", "download_scores")
    public static function n34645_download_scores(arg0: hl.Bytes, arg1: Int, arg2: Int): Bool;
    @:hlNative("sdl", "event_loop")
    public static function n34519_event_loop(arg0: Dynamic): Bool;
    @:hlNative("steam", "file_delete")
    public static function n34654_file_delete(arg0: hl.Bytes): Bool;
    @:hlNative("steam", "file_exists")
    public static function n34648_file_exists(arg0: hl.Bytes): Bool;
    @:hlNative("steam", "file_read")
    public static function n34650_file_read(arg0: hl.Bytes, arg1: hl.Ref<Int>): hl.Bytes;
    @:hlNative("steam", "file_write")
    public static function n34652_file_write(arg0: hl.Bytes, arg1: hl.Bytes, arg2: Int): Bool;
    @:hlNative("steam", "find_leaderboard")
    public static function n34643_find_leaderboard(arg0: hl.Bytes): Bool;
    @:hlNative("sdl", "free_surface")
    public static function n31159_free_surface(arg0: hl.Abstract<"sdl_surface">): Void;
    @:hlNative("std", "ftos")
    public static function n19131_ftos(arg0: Float, arg1: hl.Ref<Int>): hl.Bytes;
    @:hlNative("sdl", "gctrl_close")
    public static function n34509_gctrl_close(arg0: hl.Abstract<"sdl_gamecontroller">): Void;
    @:hlNative("sdl", "gctrl_count")
    public static function n31146_gctrl_count(): Int;
    @:hlNative("sdl", "gctrl_get_axis")
    public static function n31148_gctrl_get_axis(arg0: hl.Abstract<"sdl_gamecontroller">, arg1: Int): Int;
    @:hlNative("sdl", "gctrl_get_button")
    public static function n31149_gctrl_get_button(arg0: hl.Abstract<"sdl_gamecontroller">, arg1: Int): Bool;
    @:hlNative("sdl", "gctrl_get_id")
    public static function n31147_gctrl_get_id(arg0: hl.Abstract<"sdl_gamecontroller">): Int;
    @:hlNative("sdl", "gctrl_get_name")
    public static function n31150_gctrl_get_name(arg0: hl.Abstract<"sdl_gamecontroller">): hl.Bytes;
    @:hlNative("sdl", "gctrl_open")
    public static function n34508_gctrl_open(arg0: Int): hl.Abstract<"sdl_gamecontroller">;
    @:hlNative("steam", "get_achievement")
    public static function n34632_get_achievement(arg0: hl.Bytes): Bool;
    @:hlNative("steam", "get_auth_ticket")
    public static function n34641_get_auth_ticket(arg0: hl.Ref<Int>, arg1: hl.Ref<Int>): hl.Bytes;
    @:hlNative("steam", "get_current_game_language")
    public static function n34633_get_current_game_language(): hl.Bytes;
    @:hlNative("sdl", "get_devices")
    public static function n34520_get_devices(): hl.NativeArray<Dynamic>;
    @:hlNative("steam", "get_entered_gamepad_text_input")
    public static function n34660_get_entered_gamepad_text_input(): hl.Bytes;
    @:hlNative("steam", "get_item_install_info")
    public static function n34676_get_item_install_info(arg0: hl.Bytes): Dynamic;
    @:hlNative("steam", "get_item_state")
    public static function n34674_get_item_state(arg0: hl.Bytes): Int;
    @:hlNative("steam", "get_steam_id")
    public static function n34635_get_steam_id(): hl.Bytes;
    @:hlNative("steam", "get_subscribed_items")
    public static function n34673_get_subscribed_items(): hl.NativeArray<Dynamic>;
    @:hlNative("steam", "get_user_name")
    public static function n34666_get_user_name(arg0: hl.Bytes): hl.Bytes;
    @:hlNative("sdl", "gl_active_texture")
    public static function n30646_gl_active_texture(arg0: Int): Void;
    @:hlNative("sdl", "gl_attach_shader")
    public static function n30635_gl_attach_shader(arg0: Null<Int>, arg1: Null<Int>): Void;
    @:hlNative("sdl", "gl_bind_buffer")
    public static function n30679_gl_bind_buffer(arg0: Int, arg1: Null<Int>): Void;
    @:hlNative("sdl", "gl_bind_buffer_base")
    public static function n30650_gl_bind_buffer_base(arg0: Int, arg1: Int, arg2: Null<Int>): Void;
    @:hlNative("sdl", "gl_bind_frag_data_location")
    public static function n30634_gl_bind_frag_data_location(arg0: Null<Int>, arg1: Int, arg2: String): Void;
    @:hlNative("sdl", "gl_bind_framebuffer")
    public static function n30691_gl_bind_framebuffer(arg0: Int, arg1: Null<Int>): Void;
    @:hlNative("sdl", "gl_bind_renderbuffer")
    public static function n30675_gl_bind_renderbuffer(arg0: Int, arg1: Null<Int>): Void;
    @:hlNative("sdl", "gl_bind_texture")
    public static function n30648_gl_bind_texture(arg0: Int, arg1: Null<Int>): Void;
    @:hlNative("sdl", "gl_bind_vertex_array")
    public static function n30606_gl_bind_vertex_array(arg0: Null<Int>): Void;
    @:hlNative("sdl", "gl_blend_equation")
    public static function n30657_gl_blend_equation(arg0: Int): Void;
    @:hlNative("sdl", "gl_blend_equation_separate")
    public static function n30658_gl_blend_equation_separate(arg0: Int, arg1: Int): Void;
    @:hlNative("sdl", "gl_blend_func")
    public static function n30655_gl_blend_func(arg0: Int, arg1: Int): Void;
    @:hlNative("sdl", "gl_blend_func_separate")
    public static function n30656_gl_blend_func_separate(arg0: Int, arg1: Int, arg2: Int, arg3: Int): Void;
    @:hlNative("sdl", "gl_buffer_data_size")
    public static function n30680_gl_buffer_data_size(arg0: Int, arg1: Int, arg2: Int): Void;
    @:hlNative("sdl", "gl_buffer_sub_data")
    public static function n30683_gl_buffer_sub_data(arg0: Int, arg1: Int, arg2: hl.Bytes, arg3: Int, arg4: Int): Void;
    @:hlNative("sdl", "gl_clear")
    public static function n30667_gl_clear(arg0: Int): Void;
    @:hlNative("sdl", "gl_clear_color")
    public static function n30664_gl_clear_color(arg0: Float, arg1: Float, arg2: Float, arg3: Float): Void;
    @:hlNative("sdl", "gl_clear_depth")
    public static function n30665_gl_clear_depth(arg0: Float): Void;
    @:hlNative("sdl", "gl_clear_stencil")
    public static function n30666_gl_clear_stencil(arg0: Int): Void;
    @:hlNative("sdl", "gl_color_mask")
    public static function n30651_gl_color_mask(arg0: Bool, arg1: Bool, arg2: Bool, arg3: Bool): Void;
    @:hlNative("sdl", "gl_compile_shader")
    public static function n30627_gl_compile_shader(arg0: Null<Int>): Void;
    @:hlNative("sdl", "gl_create_buffer")
    public static function n30678_gl_create_buffer(): Null<Int>;
    @:hlNative("sdl", "gl_create_framebuffer")
    public static function n30603_gl_create_framebuffer(): Null<Int>;
    @:hlNative("sdl", "gl_create_program")
    public static function n30633_gl_create_program(): Null<Int>;
    @:hlNative("sdl", "gl_create_renderbuffer")
    public static function n30674_gl_create_renderbuffer(): Null<Int>;
    @:hlNative("sdl", "gl_create_shader")
    public static function n30625_gl_create_shader(arg0: Int): Null<Int>;
    @:hlNative("sdl", "gl_create_texture")
    public static function n30670_gl_create_texture(): Null<Int>;
    @:hlNative("sdl", "gl_create_vertex_array")
    public static function n30605_gl_create_vertex_array(): Null<Int>;
    @:hlNative("sdl", "gl_cull_face")
    public static function n30654_gl_cull_face(arg0: Int): Void;
    @:hlNative("sdl", "gl_delete_buffer")
    public static function n30681_gl_delete_buffer(arg0: Null<Int>): Void;
    @:hlNative("sdl", "gl_delete_renderbuffer")
    public static function n30677_gl_delete_renderbuffer(arg0: Null<Int>): Void;
    @:hlNative("sdl", "gl_delete_shader")
    public static function n30639_gl_delete_shader(arg0: Null<Int>): Void;
    @:hlNative("sdl", "gl_delete_texture")
    public static function n30673_gl_delete_texture(arg0: Null<Int>): Void;
    @:hlNative("sdl", "gl_depth_func")
    public static function n30660_gl_depth_func(arg0: Int): Void;
    @:hlNative("sdl", "gl_depth_mask")
    public static function n30659_gl_depth_mask(arg0: Bool): Void;
    @:hlNative("sdl", "gl_disable")
    public static function n30652_gl_disable(arg0: Int): Void;
    @:hlNative("sdl", "gl_disable_vertex_attrib_array")
    public static function n30642_gl_disable_vertex_attrib_array(arg0: Int): Void;
    @:hlNative("sdl", "gl_draw_buffers")
    public static function n30689_gl_draw_buffers(arg0: Int, arg1: hl.Bytes): Void;
    @:hlNative("sdl", "gl_draw_elements")
    public static function n30686_gl_draw_elements(arg0: Int, arg1: Int, arg2: Int, arg3: Int): Void;
    @:hlNative("sdl", "gl_enable")
    public static function n30607_gl_enable(arg0: Int): Void;
    @:hlNative("sdl", "gl_enable_vertex_attrib_array")
    public static function n30641_gl_enable_vertex_attrib_array(arg0: Int): Void;
    @:hlNative("sdl", "gl_finish")
    public static function n30609_gl_finish(): Void;
    @:hlNative("sdl", "gl_framebuffer_renderbuffer")
    public static function n30693_gl_framebuffer_renderbuffer(arg0: Int, arg1: Int, arg2: Int, arg3: Null<Int>): Void;
    @:hlNative("sdl", "gl_framebuffer_texture2d")
    public static function n30690_gl_framebuffer_texture2d(arg0: Int, arg1: Int, arg2: Int, arg3: Null<Int>, arg4: Int): Void;
    @:hlNative("sdl", "gl_framebuffer_texture_layer")
    public static function n30692_gl_framebuffer_texture_layer(arg0: Int, arg1: Int, arg2: Null<Int>, arg3: Int, arg4: Int): Void;
    @:hlNative("sdl", "gl_generate_mipmap")
    public static function n30682_gl_generate_mipmap(arg0: Int): Void;
    @:hlNative("sdl", "gl_get_attrib_location")
    public static function n30640_gl_get_attrib_location(arg0: Null<Int>, arg1: String): Int;
    @:hlNative("sdl", "gl_get_config_parameter")
    public static function n30604_gl_get_config_parameter(arg0: Int): Int;
    @:hlNative("sdl", "gl_get_error")
    public static function n30669_gl_get_error(): Int;
    @:hlNative("sdl", "gl_get_program_info_bytes")
    public static function n34506_gl_get_program_info_bytes(arg0: Null<Int>): hl.Bytes;
    @:hlNative("sdl", "gl_get_program_parameter")
    public static function n30637_gl_get_program_parameter(arg0: Null<Int>, arg1: Int): Dynamic;
    @:hlNative("sdl", "gl_get_shader_info_bytes")
    public static function n34507_gl_get_shader_info_bytes(arg0: Null<Int>): hl.Bytes;
    @:hlNative("sdl", "gl_get_shader_parameter")
    public static function n30629_gl_get_shader_parameter(arg0: Null<Int>, arg1: Int): Dynamic;
    @:hlNative("sdl", "gl_get_string")
    public static function n34505_gl_get_string(arg0: Int): hl.Bytes;
    @:hlNative("sdl", "gl_get_uniform_block_index")
    public static function n30631_gl_get_uniform_block_index(arg0: Null<Int>, arg1: String): Int;
    @:hlNative("sdl", "gl_get_uniform_location")
    public static function n30630_gl_get_uniform_location(arg0: Null<Int>, arg1: String): Null<Int>;
    @:hlNative("sdl", "gl_init")
    public static function n34504_gl_init(): Bool;
    @:hlNative("sdl", "gl_is_context_lost")
    public static function n30687_gl_is_context_lost(): Bool;
    @:hlNative("sdl", "gl_link_program")
    public static function n30636_gl_link_program(arg0: Null<Int>): Void;
    @:hlNative("sdl", "gl_pixel_storei")
    public static function n30608_gl_pixel_storei(arg0: Int, arg1: Int): Void;
    @:hlNative("sdl", "gl_polygon_mode")
    public static function n30653_gl_polygon_mode(arg0: Int, arg1: Int): Void;
    @:hlNative("sdl", "gl_read_pixels")
    public static function n30695_gl_read_pixels(arg0: Int, arg1: Int, arg2: Int, arg3: Int, arg4: Int, arg5: Int, arg6: hl.Bytes): Void;
    @:hlNative("sdl", "gl_renderbuffer_storage")
    public static function n30676_gl_renderbuffer_storage(arg0: Int, arg1: Int, arg2: Int, arg3: Int): Void;
    @:hlNative("sdl", "gl_scissor")
    public static function n30688_gl_scissor(arg0: Int, arg1: Int, arg2: Int, arg3: Int): Void;
    @:hlNative("sdl", "gl_shader_source")
    public static function n30626_gl_shader_source(arg0: Null<Int>, arg1: String): Void;
    @:hlNative("sdl", "gl_stencil_func_separate")
    public static function n30662_gl_stencil_func_separate(arg0: Int, arg1: Int, arg2: Int, arg3: Int): Void;
    @:hlNative("sdl", "gl_stencil_mask_separate")
    public static function n30663_gl_stencil_mask_separate(arg0: Int, arg1: Int): Void;
    @:hlNative("sdl", "gl_stencil_op_separate")
    public static function n30661_gl_stencil_op_separate(arg0: Int, arg1: Int, arg2: Int, arg3: Int): Void;
    @:hlNative("sdl", "gl_tex_image2d")
    public static function n30671_gl_tex_image2d(arg0: Int, arg1: Int, arg2: Int, arg3: Int, arg4: Int, arg5: Int, arg6: Int, arg7: Int, arg8: hl.Bytes): Void;
    @:hlNative("sdl", "gl_tex_image3d")
    public static function n30672_gl_tex_image3d(arg0: Int, arg1: Int, arg2: Int, arg3: Int, arg4: Int, arg5: Int, arg6: Int, arg7: Int, arg8: Int, arg9: hl.Bytes): Void;
    @:hlNative("sdl", "gl_tex_parameteri")
    public static function n30649_gl_tex_parameteri(arg0: Int, arg1: Int, arg2: Int): Void;
    @:hlNative("sdl", "gl_uniform1i")
    public static function n30647_gl_uniform1i(arg0: Null<Int>, arg1: Int): Void;
    @:hlNative("sdl", "gl_uniform4fv")
    public static function n30643_gl_uniform4fv(arg0: Null<Int>, arg1: hl.Bytes, arg2: Int, arg3: Int): Void;
    @:hlNative("sdl", "gl_uniform_block_binding")
    public static function n30632_gl_uniform_block_binding(arg0: Null<Int>, arg1: Int, arg2: Int): Void;
    @:hlNative("sdl", "gl_use_program")
    public static function n30610_gl_use_program(arg0: Null<Int>): Void;
    @:hlNative("sdl", "gl_vertex_attrib_divisor")
    public static function n30685_gl_vertex_attrib_divisor(arg0: Int, arg1: Int): Void;
    @:hlNative("sdl", "gl_vertex_attrib_pointer")
    public static function n30684_gl_vertex_attrib_pointer(arg0: Int, arg1: Int, arg2: Int, arg3: Bool, arg4: Int, arg5: Int): Void;
    @:hlNative("sdl", "gl_viewport")
    public static function n30668_gl_viewport(arg0: Int, arg1: Int, arg2: Int, arg3: Int): Void;
    @:hlNative("sdl", "haptic_close")
    public static function n34511_haptic_close(arg0: hl.Abstract<"sdl_haptic">): Void;
    @:hlNative("sdl", "haptic_open")
    public static function n34510_haptic_open(arg0: hl.Abstract<"sdl_gamecontroller">): hl.Abstract<"sdl_haptic">;
    @:hlNative("sdl", "haptic_rumble_init")
    public static function n34512_haptic_rumble_init(arg0: hl.Abstract<"sdl_haptic">): Int;
    @:hlNative("sdl", "haptic_rumble_play")
    public static function n34513_haptic_rumble_play(arg0: hl.Abstract<"sdl_haptic">, arg1: Float, arg2: Int): Int;
    @:hlNative("steam", "init")
    public static function n34627_init(arg0: ((Int, Bool, hl.Bytes) -> Void), arg1: ((Int, Dynamic) -> Void)): Bool;
    @:hlNative("steam", "init_controllers")
    public static function n34659_init_controllers(): Bool;
    @:hlNative("sdl", "init_once")
    public static function n34517_init_once(): Bool;
    @:hlNative("steam", "is_cloud_enabled_for_account")
    public static function n34656_is_cloud_enabled_for_account(): Bool;
    @:hlNative("steam", "is_cloud_enabled_for_app")
    public static function n34655_is_cloud_enabled_for_app(): Bool;
    @:hlNative("steam", "is_dlc_installed")
    public static function n34637_is_dlc_installed(arg0: Int): Bool;
    @:hlNative("steam", "is_overlay_enabled")
    public static function n34636_is_overlay_enabled(): Bool;
    @:hlNative("steam", "is_user_logged_in")
    public static function n34634_is_user_logged_in(): Bool;
    @:hlNative("std", "itos")
    public static function n6267_itos(arg0: Int, arg1: hl.Ref<Int>): hl.Bytes;
    @:hlNative("fmt", "ogg_info")
    public static function n31283_ogg_info(arg0: hl.Abstract<"fmt_ogg">, arg1: hl.Ref<Int>, arg2: hl.Ref<Int>, arg3: hl.Ref<Int>, arg4: hl.Ref<Int>): Void;
    @:hlNative("fmt", "ogg_open")
    public static function n31281_ogg_open(arg0: hl.Bytes, arg1: Int): hl.Abstract<"fmt_ogg">;
    @:hlNative("fmt", "ogg_read")
    public static function n31284_ogg_read(arg0: hl.Abstract<"fmt_ogg">, arg1: hl.Bytes, arg2: Int, arg3: Int): Int;
    @:hlNative("fmt", "ogg_seek")
    public static function n31282_ogg_seek(arg0: hl.Abstract<"fmt_ogg">, arg1: Int): Bool;
    @:hlNative("steam", "open_overlay")
    public static function n34638_open_overlay(arg0: hl.Bytes): Bool;
    @:hlNative("steam", "request_global_stats")
    public static function n34629_request_global_stats(): Bool;
    @:hlNative("steam", "request_stats")
    public static function n34628_request_stats(): Bool;
    @:hlNative("uv", "resolve")
    public static function n33574_resolve(arg0: hl.uv.Loop, arg1: hl.Bytes, arg2: Int, arg3: ((Int, Int, hl.Bytes) -> Void)): Bool;
    @:hlNative("steam", "run_callbacks")
    public static function n34630_run_callbacks(): Void;
    @:hlNative("steam", "set_achievement")
    public static function n34640_set_achievement(arg0: hl.Bytes): Bool;
    @:hlNative("steam", "set_cloud_enabled_for_app")
    public static function n34658_set_cloud_enabled_for_app(arg0: Bool): Void;
    @:hlNative("sdl", "set_cursor")
    public static function n31157_set_cursor(arg0: hl.Abstract<"sdl_cursor">): Void;
    @:hlNative("sdl", "set_relative_mouse_mode")
    public static function n34076_set_relative_mouse_mode(arg0: Bool): Int;
    @:hlNative("sdl", "set_vsync")
    public static function n34529_set_vsync(arg0: Bool): Void;
    @:hlNative("sdl", "show_cursor")
    public static function n31158_show_cursor(arg0: Bool): Void;
    @:hlNative("steam", "shutdown")
    public static function n34639_shutdown(): Void;
    @:hlNative("steam", "store_stats")
    public static function n34631_store_stats(): Bool;
    @:hlNative("steam", "subscribe_item")
    public static function n34677_subscribe_item(arg0: hl.Bytes, arg1: ((hl.Bytes, Bool) -> Void)): hl.Abstract<"steam_call_result">;
    @:hlNative("sdl", "surface_from")
    public static function n31161_surface_from(arg0: hl.Bytes, arg1: Int, arg2: Int, arg3: Int, arg4: Int, arg5: Int, arg6: Int, arg7: Int, arg8: Int): hl.Abstract<"sdl_surface">;
    @:hlNative("std", "sys_locale")
    public static function n31168_sys_locale(): hl.Bytes;
    @:hlNative("steam", "ugc_item_add_key_value_tag")
    public static function n34694_ugc_item_add_key_value_tag(arg0: hl.Bytes, arg1: hl.Bytes, arg2: hl.Bytes): Bool;
    @:hlNative("steam", "ugc_item_create")
    public static function n34670_ugc_item_create(arg0: Int, arg1: ((Dynamic, Bool) -> Void)): hl.Abstract<"steam_call_result">;
    @:hlNative("steam", "ugc_item_remove_key_value_tags")
    public static function n34695_ugc_item_remove_key_value_tags(arg0: hl.Bytes, arg1: hl.Bytes): Bool;
    @:hlNative("steam", "ugc_item_set_content")
    public static function n34697_ugc_item_set_content(arg0: hl.Bytes, arg1: hl.Bytes): Bool;
    @:hlNative("steam", "ugc_item_set_metadata")
    public static function n34692_ugc_item_set_metadata(arg0: hl.Bytes, arg1: hl.Bytes): Bool;
    @:hlNative("steam", "ugc_item_set_preview_image")
    public static function n34698_ugc_item_set_preview_image(arg0: hl.Bytes, arg1: hl.Bytes): Bool;
    @:hlNative("steam", "ugc_item_set_tags")
    public static function n34693_ugc_item_set_tags(arg0: hl.Bytes, arg1: hl.NativeArray<Dynamic>): Bool;
    @:hlNative("steam", "ugc_item_set_title")
    public static function n34691_ugc_item_set_title(arg0: hl.Bytes, arg1: hl.Bytes): Bool;
    @:hlNative("steam", "ugc_item_set_visibility")
    public static function n34696_ugc_item_set_visibility(arg0: hl.Bytes, arg1: Int): Bool;
    @:hlNative("steam", "ugc_item_start_update")
    public static function n34689_ugc_item_start_update(arg0: Int, arg1: hl.Bytes): hl.Bytes;
    @:hlNative("steam", "ugc_item_submit_update")
    public static function n34690_ugc_item_submit_update(arg0: hl.Bytes, arg1: hl.Bytes, arg2: ((Bool, Bool) -> Void)): hl.Abstract<"steam_call_result">;
    @:hlNative("steam", "ugc_query_create_details_request")
    public static function n34701_ugc_query_create_details_request(arg0: hl.NativeArray<Dynamic>): hl.Bytes;
    @:hlNative("steam", "ugc_query_create_user_request")
    public static function n34700_ugc_query_create_user_request(arg0: Int, arg1: Int, arg2: Int, arg3: Int, arg4: Int, arg5: Int, arg6: Int): hl.Bytes;
    @:hlNative("steam", "ugc_query_get_children")
    public static function n34707_ugc_query_get_children(arg0: hl.Bytes, arg1: Int, arg2: Int): hl.NativeArray<Dynamic>;
    @:hlNative("steam", "ugc_query_get_key_value_tags")
    public static function n34706_ugc_query_get_key_value_tags(arg0: hl.Bytes, arg1: Int, arg2: Int): hl.NativeArray<Dynamic>;
    @:hlNative("steam", "ugc_query_get_metadata")
    public static function n34708_ugc_query_get_metadata(arg0: hl.Bytes, arg1: Int): hl.Bytes;
    @:hlNative("steam", "ugc_query_get_result")
    public static function n34709_ugc_query_get_result(arg0: hl.Bytes, arg1: Int): Dynamic;
    @:hlNative("steam", "ugc_query_release_request")
    public static function n34705_ugc_query_release_request(arg0: hl.Bytes): Bool;
    @:hlNative("steam", "ugc_query_send_request")
    public static function n34704_ugc_query_send_request(arg0: hl.Bytes, arg1: ((Dynamic, Bool) -> Void)): hl.Abstract<"steam_call_result">;
    @:hlNative("steam", "ugc_query_set_return_children")
    public static function n34702_ugc_query_set_return_children(arg0: hl.Bytes, arg1: Bool): Bool;
    @:hlNative("steam", "ugc_query_set_return_key_value_tags")
    public static function n34703_ugc_query_set_return_key_value_tags(arg0: hl.Bytes, arg1: Bool): Bool;
    @:hlNative("steam", "upload_score")
    public static function n34644_upload_score(arg0: hl.Bytes, arg1: Int, arg2: Int): Bool;
    @:hlNative("sdl", "win_create_ex")
    public static function n34522_win_create_ex(arg0: Int, arg1: Int, arg2: Int, arg3: Int, arg4: Int): hl.Abstract<"sdl_window">;
    @:hlNative("sdl", "win_destroy")
    public static function n34528_win_destroy(arg0: hl.Abstract<"sdl_window">, arg1: hl.Abstract<"sdl_gl">): Void;
    @:hlNative("sdl", "win_get_glcontext")
    public static function n34524_win_get_glcontext(arg0: hl.Abstract<"sdl_window">): hl.Abstract<"sdl_gl">;
    @:hlNative("sdl", "win_get_size")
    public static function n34527_win_get_size(arg0: hl.Abstract<"sdl_window">, arg1: hl.Ref<Int>, arg2: hl.Ref<Int>): Void;
    @:hlNative("sdl", "win_set_fullscreen")
    public static function n34526_win_set_fullscreen(arg0: hl.Abstract<"sdl_window">, arg1: Int): Bool;
    @:hlNative("sdl", "win_set_title")
    public static function n34523_win_set_title(arg0: hl.Abstract<"sdl_window">, arg1: hl.Bytes): Void;
    @:hlNative("sdl", "win_swap_window")
    public static function n34525_win_swap_window(arg0: hl.Abstract<"sdl_window">): Void;
}
