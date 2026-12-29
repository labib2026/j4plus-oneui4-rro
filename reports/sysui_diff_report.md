# One UI 2 → One UI 4 SystemUI Resource Diff Report

- **Base (One UI 2):** `com.android.systemui` (`versionName=10`, `minSdk 29`, `targetSdk 29`, J4+ `j4primelte`)
- **Donor (One UI 4):** `com.android.systemui` (`versionName=12`, `minSdk 31`, `targetSdk 31`, Samsung Platform Key)
- **Target OS:** Android 10 (API 29), Galaxy J4+ (SDM425, `sw360dp`, 60 Hz)

## Summary

- `values/dimens.xml`: base=2532, donor=3589, common=1524, donor-only skipped=2065, changed=252, **included=62**
- `values/colors.xml`: base=854, donor=1283, common=583, donor-only skipped=700, changed=145, **included=88**
- `anim/*.xml`: base=131, donor=644, common=41, donor-only skipped=603, changed=6, **included=6**
- `interpolator/*.xml`: base=67, donor=73, common=59, donor-only skipped=14, changed=1, **included=2** (1 changed + 1 unchanged `sine_in_out_33` bundled for self-contained linking)
- **`sec_brightness_*` note:** 0 matching `sec_brightness_*` keys changed in `values/dimens.xml` or `values/colors.xml` (renamed/moved in One UI 4).
- **`color-v31/` & `color-night-v31/`:** none present in donor APK; however 2 `values/colors.xml` entries referencing API-31 Monet/system colors (`biometric_dialog_accent` → `@android:color/system_accent1_600`, `notification_divider_color` → `@android:color/system_on_secondary_container_dark`) were caught and skipped.

## Detailed Diff Table

| resource_name | oneui2_value | oneui4_value | included_in_rro |
| --- | --- | --- | --- |
| `dimen/app_picker_list_icon_frame_icon_size` | 40.0dp | 36.0dp | no (outside QS/notification/volume/SESL focus scope) |
| `dimen/bottom_bar_button_height` | 32.0dp | 34.0dp | no (outside QS/notification/volume/SESL focus scope) |
| `dimen/bottom_bar_button_text_size` | 13.0dp | 12.0dp | no (typography size; outside target scope) |
| `dimen/bottom_bar_first_button_right_margin` | 26.0dp | 8.0dp | no (outside QS/notification/volume/SESL focus scope) |
| `dimen/bottom_bar_second_button_right_margin` | 24.0dp | 16.0dp | no (outside QS/notification/volume/SESL focus scope) |
| `dimen/bubble_dismiss_encircle_size` | 56.0dp | 52.0dp | no (outside QS/notification/volume/SESL focus scope) |
| `dimen/bubble_expanded_view_padding` | 4.0dp | 10.0dp | no (outside QS/notification/volume/SESL focus scope) |
| `dimen/bubble_flyout_padding_x` | 16.0dp | 8.0dp | no (outside QS/notification/volume/SESL focus scope) |
| `dimen/bubble_flyout_padding_y` | 8.0dp | 4.0dp | no (outside QS/notification/volume/SESL focus scope) |
| `dimen/bubble_pointer_height` | 4.0dp | 3.0dp | no (outside QS/notification/volume/SESL focus scope) |
| `dimen/bubble_pointer_margin` | 8.0dp | 6.0dp | no (outside QS/notification/volume/SESL focus scope) |
| `dimen/bubble_pointer_width` | 6.0dp | 20.0dp | no (outside QS/notification/volume/SESL focus scope) |
| `dimen/bubble_stack_offscreen` | 5.0dp | 8.0dp | no (outside QS/notification/volume/SESL focus scope) |
| `dimen/bubble_stack_offset` | 5.0dp | 8.0dp | no (outside QS/notification/volume/SESL focus scope) |
| `dimen/bubble_stack_starting_offset_y` | 100.0dp | 120.0dp | no (outside QS/notification/volume/SESL focus scope) |
| `dimen/charger_anim_battery_text_size` | 28.0dp | 40.0dp | no (typography size; outside target scope) |
| `dimen/docked_divider_handle_height` | 2.25dp | 3.5dp | no (outside QS/notification/volume/SESL focus scope) |
| `dimen/docked_divider_handle_width` | 16.0dp | 23.5dp | no (outside QS/notification/volume/SESL focus scope) |
| `dimen/facewidget_bottom_margin_ratio` | @dimen/servicebox_bottom_margin_ratio_port | 0.323 | no (unit mismatch @dimen/servicebox_bottom_margin_ratio_port->) |
| `dimen/floating_rotation_button_diameter` | 48.0dp | 40.0dp | no (outside QS/notification/volume/SESL focus scope) |
| `dimen/group_overflow_number_padding` | @android:dimen/input_method_nav_content_padding | @android:dimen/kg_pin_key_height | no (framework @android: ref misresolved/API-specific) |
| `dimen/group_overflow_number_size` | @android:dimen/leanback_setup_alpha_activity_in_bkg_start | @android:dimen/lock_pattern_fade_away_gradient_width | no (framework @android: ref misresolved/API-specific) |
| `dimen/heads_up_status_bar_padding` | 4.0dp | 8.0dp | yes (API-29-safe One UI 4 QS/notification/volume/SESL dimen) |
| `dimen/indicator_garden_scale_signal_cluster_battery_end_margin` | 6.0dp | 3.0dp | no (outside QS/notification/volume/SESL focus scope) |
| `dimen/keyguard_emergency_button_inner_padding` | 16.0dp | 20.0dp | no (outside QS/notification/volume/SESL focus scope) |
| `dimen/keyguard_hint_text` | 15.0dp | 14.0dp | no (outside QS/notification/volume/SESL focus scope) |
| `dimen/keyguard_hint_text_tablet` | 15.0dp | @dimen/kg_message_area_font_size | no (unit mismatch dp->@dimen/kg_message_area_font_size) |
| `dimen/keyguard_indication_bottom_padding` | 12.0sp | 16.0sp | no (outside QS/notification/volume/SESL focus scope) |
| `dimen/keyguard_indication_margin_bottom_floating_shortcut` | 130.0dp | 140.0dp | no (outside QS/notification/volume/SESL focus scope) |
| `dimen/keyguard_indication_text_default_size` | 16.0sp | 14.0sp | no (outside QS/notification/volume/SESL focus scope) |
| `dimen/keyguard_security_view_lateral_margin` | 36.0dp | 20.0dp | no (outside QS/notification/volume/SESL focus scope) |
| `dimen/keyguard_usim_text_margin_bottom` | 10.0dp | 24.0dp | no (outside QS/notification/volume/SESL focus scope) |
| `dimen/kg_emergency_button_radius` | 18.0dp | 26.0dp | no (outside QS/notification/volume/SESL focus scope) |
| `dimen/kg_emergency_button_stroke` | 1.0dp | 0.0dp | no (outside QS/notification/volume/SESL focus scope) |
| `dimen/kg_fmm_call_button_margin_bottom` | 16.5dp | 7.0dp | no (outside QS/notification/volume/SESL focus scope) |
| `dimen/kg_knox_guard_company_name_margin_bottom` | 12.0dp | 10.0dp | no (outside QS/notification/volume/SESL focus scope) |
| `dimen/kg_knox_guard_company_name_text_size` | 22.0dp | 20.0dp | no (typography size; outside target scope) |
| `dimen/kg_knox_guard_contact_container_corner_radius` | 12.0dp | 26.0dp | no (outside QS/notification/volume/SESL focus scope) |
| `dimen/kg_knox_guard_contact_heading_text_size` | 13.0dp | 18.0dp | no (typography size; outside target scope) |
| `dimen/kg_knox_guard_contact_image_height` | 24.0dp | 40.0dp | no (outside QS/notification/volume/SESL focus scope) |
| `dimen/kg_knox_guard_contact_image_width` | 24.0dp | 40.0dp | no (outside QS/notification/volume/SESL focus scope) |
| `dimen/kg_knox_guard_container_margin_top` | 10.0dp | 16.0dp | no (outside QS/notification/volume/SESL focus scope) |
| `dimen/kg_knox_guard_eca_container_margin_bottom` | 24.0dp | 0.0dp | no (outside QS/notification/volume/SESL focus scope) |
| `dimen/kg_knox_guard_eca_container_margin_top` | 24.0dp | 16.0dp | no (outside QS/notification/volume/SESL focus scope) |
| `dimen/kg_knox_guard_input_box_corner_radius` | 8.0dp | 16.0dp | no (outside QS/notification/volume/SESL focus scope) |
| `dimen/kg_knox_guard_lock_message_text_size` | 15.0dp | 16.0dp | no (typography size; outside target scope) |
| `dimen/kg_knox_guard_pin_message_margin_top` | 10.0dp | 4.0dp | no (outside QS/notification/volume/SESL focus scope) |
| `dimen/kg_knox_guard_pin_message_text_size` | 12.0dp | 13.0dp | no (typography size; outside target scope) |
| `dimen/kg_knox_guard_pin_view_margin_bottom` | 4.0dp | 6.0dp | no (outside QS/notification/volume/SESL focus scope) |
| `dimen/kg_knox_guard_pin_view_margin_top` | 24.0dp | 16.0dp | no (outside QS/notification/volume/SESL focus scope) |
| `dimen/kg_knox_guard_pin_view_padding` | 7.0dp | 12.0dp | no (outside QS/notification/volume/SESL focus scope) |
| `dimen/kg_knox_guard_view_margin_end` | 32.0dp | 10.0dp | no (outside QS/notification/volume/SESL focus scope) |
| `dimen/kg_knox_guard_view_margin_start` | 32.0dp | 10.0dp | no (outside QS/notification/volume/SESL focus scope) |
| `dimen/kg_message_area_font_size_tablet` | 17.0dp | 18.0dp | no (tablet-only token) |
| `dimen/kg_message_area_width_tablet` | 400.0dp | 420.0dp | no (tablet-only token) |
| `dimen/kg_password_eca_margin_bottom` | 23.5dp | 24.0dp | no (outside QS/notification/volume/SESL focus scope) |
| `dimen/kg_password_eca_margin_bottom_tablet` | 25.0dp | 32.0dp | no (tablet-only token) |
| `dimen/kg_password_message_area_margin_bottom` | 18.0dp | 16.0dp | no (outside QS/notification/volume/SESL focus scope) |
| `dimen/kg_pattern_eca_margin_bottom` | 23.5dp | 24.0dp | no (outside QS/notification/volume/SESL focus scope) |
| `dimen/kg_pattern_eca_margin_bottom_tablet` | 25.0dp | 32.0dp | no (tablet-only token) |
| `dimen/kg_pattern_lock_pattern_view_height_tablet` | 293.0dp | 255.0dp | no (tablet-only token) |
| `dimen/kg_pattern_lock_pattern_view_margin_bottom` | 2.5dp | 16.0dp | no (outside QS/notification/volume/SESL focus scope) |
| `dimen/kg_pattern_lock_pattern_view_margin_bottom_tablet` | 15.0dp | 24.0dp | no (tablet-only token) |
| `dimen/kg_pattern_lock_pattern_view_width_tablet` | 293.0dp | 255.0dp | no (tablet-only token) |
| `dimen/kg_pattern_message_area_margin_bottom` | 18.0dp | 16.0dp | no (outside QS/notification/volume/SESL focus scope) |
| `dimen/kg_pin_container_margin_bottom` | 16.5dp | 32.0dp | no (outside QS/notification/volume/SESL focus scope) |
| `dimen/kg_pin_container_margin_bottom_tablet` | 15.0dp | 32.0dp | no (tablet-only token) |
| `dimen/kg_pin_eca_margin_bottom` | 23.5dp | 24.0dp | no (outside QS/notification/volume/SESL focus scope) |
| `dimen/kg_pin_eca_margin_bottom_tablet` | 25.0dp | 32.0dp | no (tablet-only token) |
| `dimen/kg_pin_klondike_font_size` | 11.0dp | 9.0dp | no (typography size; outside target scope) |
| `dimen/kg_pin_klondike_font_size_tablet` | 11.0dp | 9.0dp | no (tablet-only token) |
| `dimen/kg_pin_message_area_margin_bottom` | 18.0dp | 10.0dp | no (outside QS/notification/volume/SESL focus scope) |
| `dimen/kg_pin_message_area_margin_bottom_tablet` | 21.0dp | 10.0dp | no (tablet-only token) |
| `dimen/kg_pin_num_pad_font_size` | 30.0dp | 26.0dp | no (typography size; outside target scope) |
| `dimen/kg_pin_num_pad_font_size_tablet` | 31.0dp | 26.0dp | no (tablet-only token) |
| `dimen/kg_pin_ok_button_font_size` | 24.0dp | 20.0dp | no (typography size; outside target scope) |
| `dimen/kg_pin_ok_button_font_size_tablet` | 24.0dp | 20.0dp | no (tablet-only token) |
| `dimen/kg_pin_sim_icon_margin_bottom` | 8.0dp | 10.0dp | no (outside QS/notification/volume/SESL focus scope) |
| `dimen/kg_pin_sim_icon_margin_bottom_tablet` | 4.0dp | 10.0dp | no (tablet-only token) |
| `dimen/kg_preview_ratio` | 0.615 | 0.72 | no (outside QS/notification/volume/SESL focus scope) |
| `dimen/kg_security_ime_button_side_margin` | 11.0dp | 12.0dp | no (outside QS/notification/volume/SESL focus scope) |
| `dimen/kg_security_ime_button_side_margin_tablet` | 5.0dp | 12.0dp | no (tablet-only token) |
| `dimen/kg_security_ime_button_width` | 26.0dp | 32.0dp | no (outside QS/notification/volume/SESL focus scope) |
| `dimen/kg_security_ime_button_width_tablet` | 28.0dp | 32.0dp | no (tablet-only token) |
| `dimen/kg_security_input_box_margin_bottom` | 18.0dp | 14.0dp | no (outside QS/notification/volume/SESL focus scope) |
| `dimen/kg_security_input_box_margin_top` | 30.0dp | 16.0dp | no (outside QS/notification/volume/SESL focus scope) |
| `dimen/kg_security_input_box_margin_top_tablet` | 21.0dp | 22.0dp | no (tablet-only token) |
| `dimen/kg_security_input_box_padding_left` | 20.0dp | 24.0dp | no (outside QS/notification/volume/SESL focus scope) |
| `dimen/kg_security_input_box_padding_left_tablet` | 20.0dp | 24.0dp | no (tablet-only token) |
| `dimen/kg_security_input_box_padding_right` | 48.0dp | 86.0dp | no (outside QS/notification/volume/SESL focus scope) |
| `dimen/kg_security_input_box_padding_right_tablet` | 54.0dp | 86.0dp | no (tablet-only token) |
| `dimen/kg_security_input_box_side_margin` | 38.0dp | 24.0dp | no (outside QS/notification/volume/SESL focus scope) |
| `dimen/kg_security_password_input_box_margin_bottom_tablet` | 32.0dp | 22.0dp | no (tablet-only token) |
| `dimen/kg_security_pin_input_box_margin_bottom_tablet` | 29.0dp | 20.0dp | no (tablet-only token) |
| `dimen/kg_security_show_password_side_margin` | 9.5dp | 12.0dp | no (outside QS/notification/volume/SESL focus scope) |
| `dimen/kg_security_show_password_side_margin_tablet` | 14.0dp | 12.0dp | no (tablet-only token) |
| `dimen/kg_set_as_wallpaper_button_view_margin_bottom` | 11.0dp | 54.0dp | no (outside QS/notification/volume/SESL focus scope) |
| `dimen/kg_title_text_view_height` | 69.0dp | 51.0dp | no (outside QS/notification/volume/SESL focus scope) |
| `dimen/kg_wallpaper_description_text_size` | 18.0dp | 15.0dp | no (typography size; outside target scope) |
| `dimen/ksh_app_item_padding_end` | 26.0dp | 24.0dp | no (outside QS/notification/volume/SESL focus scope) |
| `dimen/ksh_app_item_padding_start` | 20.0dp | 24.0dp | no (outside QS/notification/volume/SESL focus scope) |
| `dimen/ksh_item_margin_start` | 8.0dp | 4.0dp | no (outside QS/notification/volume/SESL focus scope) |
| `dimen/ksh_item_padding` | 5.0dp | 4.0dp | no (outside QS/notification/volume/SESL focus scope) |
| `dimen/list_app_icon_size` | 40.0dp | 36.0dp | no (outside QS/notification/volume/SESL focus scope) |
| `dimen/logout_button_corner_radius` | 2.0dp | 4.0dp | no (outside QS/notification/volume/SESL focus scope) |
| `dimen/max_avatar_size` | 48.0dp | 44.0dp | no (outside QS/notification/volume/SESL focus scope) |
| `dimen/navigation_bar_frame_height` | @android:dimen/indeterminate_progress_alpha_40 | @android:dimen/indeterminate_progress_alpha_59 | no (framework @android: ref misresolved/API-specific) |
| `dimen/navigation_bar_height` | @android:dimen/indeterminate_progress_alpha_44 | @android:dimen/input_method_nav_content_padding | no (framework @android: ref misresolved/API-specific) |
| `dimen/navigation_bar_height_car_mode` | @android:dimen/indeterminate_progress_alpha_45 | @android:dimen/input_method_nav_key_button_ripple_max_width | no (framework @android: ref misresolved/API-specific) |
| `dimen/navigation_bar_size` | @android:dimen/indeterminate_progress_alpha_44 | @android:dimen/input_method_nav_content_padding | no (framework @android: ref misresolved/API-specific) |
| `dimen/normal_mode_bottom_bar_height` | 32.0dp | 30.0dp | no (outside QS/notification/volume/SESL focus scope) |
| `dimen/notification_children_container_divider_height` | @dimen/notification_divider_height | 0.5dp | no (unit mismatch @dimen/notification_divider_height->dp) |
| `dimen/notification_children_container_margin_top` | @android:dimen/input_method_navigation_bar_height | @android:dimen/kg_runway_lights_top_margin | no (framework @android: ref misresolved/API-specific) |
| `dimen/notification_count_background_rectangle_radius` | 8.0dp | 24.0dp | yes (API-29-safe One UI 4 QS/notification/volume/SESL dimen) |
| `dimen/notification_divider_alpha` | 0.5 | 1.0 | yes (API-29-safe One UI 4 QS/notification/volume/SESL dimen) |
| `dimen/notification_header_height` | 53.0dp | @android:dimen/leanback_button_padding_horizontal | no (framework @android: ref misresolved/API-specific) |
| `dimen/notification_icon_view_width` | 19.0dp | 18.0dp | yes (API-29-safe One UI 4 QS/notification/volume/SESL dimen) |
| `dimen/notification_max_heads_up_height` | 162.0dp | 136.0dp | yes (API-29-safe One UI 4 QS/notification/volume/SESL dimen) |
| `dimen/notification_max_height` | 294.0dp | 358.0dp | no (large jump (294->358dp)) |
| `dimen/notification_menu_icon_padding` | 10.0dp | 20.0dp | no (large jump (10->20dp)) |
| `dimen/notification_menu_icon_size` | 44.0dp | 64.0dp | no (large jump (44->64dp)) |
| `dimen/notification_min_height` | 96.0dp | @android:dimen/leanback_setup_translation_forward_in_content_start_v4 | no (framework @android: ref misresolved/API-specific) |
| `dimen/notification_min_interaction_height` | 40.0dp | 5.0dp | no (huge shrink (40->5dp) hurts touch target) |
| `dimen/notification_panel_background_radius` | 26.0dp | 20.0dp | yes (API-29-safe One UI 4 QS/notification/volume/SESL dimen) |
| `dimen/notification_panel_carrier_label_text_size` | 13.0dp | 11.0dp | no (typography size; outside target scope) |
| `dimen/notification_section_divider_height` | @dimen/notification_side_paddings | 10.0dp | no (unit mismatch @dimen/notification_side_paddings->dp) |
| `dimen/notification_section_header_height` | 30.0dp | 34.0dp | yes (API-29-safe One UI 4 QS/notification/volume/SESL dimen) |
| `dimen/notification_section_header_padding_left` | 24.0dp | 16.0dp | yes (API-29-safe One UI 4 QS/notification/volume/SESL dimen) |
| `dimen/notification_shelf_height` | 32.0dp | 48.0dp | no (large jump (32->48dp)) |
| `dimen/notification_side_paddings` | 0.0dp | 10.0dp | yes (API-29-safe One UI 4 QS/notification/volume/SESL dimen) |
| `dimen/nssl_layout_bottom_margin` | 38.0dp | 50.0dp | no (outside QS/notification/volume/SESL focus scope) |
| `dimen/ongoing_appops_chip_bg_corner_radius` | 16.0dp | 28.0dp | yes (API-29-safe One UI 4 QS/notification/volume/SESL dimen) |
| `dimen/ongoing_appops_chip_height` | 32.0dp | 24.0dp | no (outside QS/notification/volume/SESL focus scope) |
| `dimen/ongoing_appops_chip_icon_size` | @dimen/status_bar_icon_drawing_size | 16.0dp | no (unit mismatch @dimen/status_bar_icon_drawing_size->dp) |
| `dimen/ongoing_appops_dialog_icon_size` | 24.0dp | 20.0dp | no (outside QS/notification/volume/SESL focus scope) |
| `dimen/pip_action_padding` | 12.0dp | 16.0dp | no (outside QS/notification/volume/SESL focus scope) |
| `dimen/pip_action_size` | 48.0dp | 40.0dp | no (outside QS/notification/volume/SESL focus scope) |
| `dimen/pip_expand_right_margin` | 36.0dp | 48.0dp | no (outside QS/notification/volume/SESL focus scope) |
| `dimen/qs_customize_header_min_height` | 46.0dp | 68.0dp | no (large jump (46->68dp)) |
| `dimen/qs_date_clock_view_height_ratio` | 0.272 | 0.223 | no (One UI 4 header ratio change) |
| `dimen/qs_detail_header_height` | 64.0dp | 56.0dp | yes (API-29-safe One UI 4 QS/notification/volume/SESL dimen) |
| `dimen/qs_detail_item_icon_marginEnd` | 10.0dp | 20.0dp | yes (API-29-safe One UI 4 QS/notification/volume/SESL dimen) |
| `dimen/qs_detail_item_icon_size` | 40.0dp | 36.0dp | yes (API-29-safe One UI 4 QS/notification/volume/SESL dimen) |
| `dimen/qs_detail_item_icon_width` | 40.0dp | 36.0dp | yes (API-29-safe One UI 4 QS/notification/volume/SESL dimen) |
| `dimen/qs_detail_item_primary_text_size` | 16.0sp | 18.0sp | no (typography size; outside target scope) |
| `dimen/qs_detail_item_secondary_text_size` | 14.0sp | 13.0sp | no (typography size; outside target scope) |
| `dimen/qs_edit_panel_active_parent_padding` | @dimen/qs_tile_margin_top | 17.0dp | no (paired with One UI 4 QS edit layout) |
| `dimen/qs_edit_panel_indicator_layout_height` | @dimen/sec_qs_page_indicator_container_height | @dimen/sec_qs_panel_page_indicator_container_height | no (refs donor-only dimen sec_qs_panel_page_indicator_container_height) |
| `dimen/qs_edit_summary_text` | 15.0dp | 14.0dp | no (outside QS/notification/volume/SESL focus scope) |
| `dimen/qs_footer_action_button_size` | @dimen/qs_footer_height | 48.0dp | no (paired with redesigned One UI 4 footer) |
| `dimen/qs_footer_height` | 50.0dp | 20.0dp | no (huge shrink (50->20dp) breaks One UI 2 footer layout) |
| `dimen/qs_footer_icon_size` | 16.0dp | 20.0dp | yes (API-29-safe One UI 4 QS/notification/volume/SESL dimen) |
| `dimen/qs_handler_height` | 18.0dp | 10.0dp | yes (API-29-safe One UI 4 QS/notification/volume/SESL dimen) |
| `dimen/qs_handler_image_width` | 15.0dp | 24.0dp | yes (API-29-safe One UI 4 QS/notification/volume/SESL dimen) |
| `dimen/qs_header_side_padding` | 24.0dp | 1.0dp | no (massive jump (24->1dp) breaks One UI 2 header) |
| `dimen/qs_multisim_popup_menu_bg_horizontal_padding` | 24.0dp | 23.0dp | yes (API-29-safe One UI 4 QS/notification/volume/SESL dimen) |
| `dimen/qs_multisim_popup_menu_item_image_width` | 13.0dp | 10.0dp | yes (API-29-safe One UI 4 QS/notification/volume/SESL dimen) |
| `dimen/qs_multisim_popup_menu_item_text_padding_start` | 12.0dp | 9.0dp | yes (API-29-safe One UI 4 QS/notification/volume/SESL dimen) |
| `dimen/qs_multisim_popup_menu_item_text_size` | 16.0dp | 17.0dp | no (typography size; outside target scope) |
| `dimen/qs_multisim_preffered_slot_image_width` | 9.5dp | 11.799988dp | yes (API-29-safe One UI 4 QS/notification/volume/SESL dimen) |
| `dimen/qs_multisim_preffered_slot_text_line1_text_size` | 14.0dp | 12.0dp | no (typography size; outside target scope) |
| `dimen/qs_notification_padding` | @dimen/notification_side_paddings | 0.0dp | no (unit mismatch @dimen/notification_side_paddings->dp) |
| `dimen/qs_page_indicator_width` | 8.0dp | 16.0dp | yes (API-29-safe One UI 4 QS/notification/volume/SESL dimen) |
| `dimen/qs_panel_padding_top` | @dimen/qs_header_date_status_icon_layout_height | 48.0dp | no (hardcoded 48dp breaks dynamic One UI 2 header height) |
| `dimen/qs_quick_tile_size` | 42.0dp | 60.0dp | no (large jump (42->60dp) risks clipping 6-col QQS on 360dp J4+) |
| `dimen/qs_second_tile_anim_y_diff` | 50.0dp | 100.0dp | no (animation distance doubled (50->100dp)) |
| `dimen/qs_tile_anim_y_diff` | 25.0dp | 50.0dp | no (animation distance doubled (25->50dp)) |
| `dimen/qs_tile_background_size` | 42.0dp | 56.0dp | no (large jump (42->56dp) risks crowding tile label on 360dp J4+) |
| `dimen/qs_tile_height` | 106.0dp | 84.0dp | no (paired with redesigned One UI 4 tile layout (106->84dp)) |
| `dimen/qs_tile_layout_margin_side` | 6.0dp | 18.0dp | no (large jump (6->18dp) paired with One UI 4 grid) |
| `dimen/qs_tile_margin_horizontal` | 18.0dp | 8.0dp | no (inverted margin swap (18->8dp) paired with One UI 4 grid) |
| `dimen/qs_tile_margin_top_bottom` | 12.0dp | 4.0dp | no (paired with One UI 4 tile height change) |
| `dimen/qs_tile_margin_top_bottom_negative` | -12.0dp | -4.0dp | no (paired with One UI 4 tile height change) |
| `dimen/qs_tile_margin_vertical` | 24.0dp | @dimen/qs_tile_margin_horizontal | no (self-ref to skipped qs_tile_margin_horizontal) |
| `dimen/qs_tile_text_size` | 13.0dp | 14.0sp | no (unit mismatch dp->sp) |
| `dimen/qspanel_media_quickcontrol_height` | 32.0dp | 40.0dp | yes (API-29-safe One UI 4 QS/notification/volume/SESL dimen) |
| `dimen/qspanel_media_quickcontrol_icon_size` | 24.0dp | 17.899994dp | yes (API-29-safe One UI 4 QS/notification/volume/SESL dimen) |
| `dimen/qspanel_media_quickcontrol_side_padding_left` | 30.0dp | 20.0dp | yes (API-29-safe One UI 4 QS/notification/volume/SESL dimen) |
| `dimen/qspanel_media_quickcontrol_side_padding_right` | 24.0dp | 20.0dp | yes (API-29-safe One UI 4 QS/notification/volume/SESL dimen) |
| `dimen/sec_notification_shelf_height` | 49.0dp | 34.0dp | yes (API-29-safe One UI 4 QS/notification/volume/SESL dimen) |
| `dimen/sec_qs_detail_button_text_size` | 16.0sp | 18.0sp | no (typography size; outside target scope) |
| `dimen/sec_qs_detail_content_bottom_margin` | 20.0dp | 0.0dp | no (20->0dp risks touching navigation bar) |
| `dimen/sec_qs_detail_header_container_text_size` | 40.0sp | 34.0sp | no (typography size; outside target scope) |
| `dimen/sec_qs_page_indicator_container_width` | 17.0dp | 9.0dp | yes (API-29-safe One UI 4 QS/notification/volume/SESL dimen) |
| `dimen/sec_qs_panel_clock_size` | 38.5dp | 46.0dp | no (typography/header layout change (38.5->46dp)) |
| `dimen/sec_qs_panel_date_size` | 21.5dp | 19.0dp | no (typography change (21.5->19dp)) |
| `dimen/sec_qs_tile_height` | 94.0dp | 90.0dp | yes (API-29-safe One UI 4 QS/notification/volume/SESL dimen) |
| `dimen/sesl_action_bar_content_inset_with_nav` | 56.0px | 56.0dp | no (unit mismatch (px->dp)) |
| `dimen/sesl_action_bar_default_height` | 56.0dp | 64.0dp | yes (API-29-safe One UI 4 QS/notification/volume/SESL dimen) |
| `dimen/sesl_action_button_padding_horizontal` | 12.0dp | 10.0dp | yes (API-29-safe One UI 4 QS/notification/volume/SESL dimen) |
| `dimen/sesl_description_text_size` | 16.0sp | 14.0sp | no (typography size; outside target scope) |
| `dimen/sesl_dialog_background_inset_horizontal` | 0.0dp | 10.0dp | yes (API-29-safe One UI 4 QS/notification/volume/SESL dimen) |
| `dimen/sesl_dialog_body_text_padding_bottom` | 24.0dp | 26.0dp | yes (API-29-safe One UI 4 QS/notification/volume/SESL dimen) |
| `dimen/sesl_dialog_body_text_size` | 15.0sp | 14.0sp | no (typography size; outside target scope) |
| `dimen/sesl_dialog_button_bar_padding_bottom` | 20.0dp | 24.0dp | yes (API-29-safe One UI 4 QS/notification/volume/SESL dimen) |
| `dimen/sesl_dialog_button_text_size` | 16.0sp | 18.0sp | no (typography size; outside target scope) |
| `dimen/sesl_dialog_title_padding_bottom` | 18.0dp | 4.0dp | no (paired with shrunken One UI 4 dialog title (23->16sp)) |
| `dimen/sesl_dialog_title_text_size` | 23.0sp | 16.0sp | no (typography size; outside target scope) |
| `dimen/sesl_edit_text_size` | 16.0sp | 17.0sp | no (typography size; outside target scope) |
| `dimen/sesl_fast_scroller_additional_bottom_padding` | 18.0dp | 14.0dp | yes (API-29-safe One UI 4 QS/notification/volume/SESL dimen) |
| `dimen/sesl_hover_popup_elevation` | 2.0dp | 8.0dp | yes (API-29-safe One UI 4 QS/notification/volume/SESL dimen) |
| `dimen/sesl_list_divider_inset` | 20.0dp | 10.0dp | yes (API-29-safe One UI 4 QS/notification/volume/SESL dimen) |
| `dimen/sesl_list_item_padding_horizontal` | 24.0dp | 12.0dp | yes (API-29-safe One UI 4 QS/notification/volume/SESL dimen) |
| `dimen/sesl_list_preferred_item_height_small` | 50.0dp | 56.0dp | yes (API-29-safe One UI 4 QS/notification/volume/SESL dimen) |
| `dimen/sesl_list_primary_text_size` | 18.0sp | 17.0sp | no (typography size; outside target scope) |
| `dimen/sesl_list_subheader_min_height` | 16.0dp | 20.0dp | yes (API-29-safe One UI 4 QS/notification/volume/SESL dimen) |
| `dimen/sesl_list_subheader_padding_top` | 11.75dp | 13.0dp | yes (API-29-safe One UI 4 QS/notification/volume/SESL dimen) |
| `dimen/sesl_list_subheader_text_size` | 14.0sp | 13.0sp | no (typography size; outside target scope) |
| `dimen/sesl_menu_popup_corner_radius` | 24.0dp | 26.0dp | yes (API-29-safe One UI 4 QS/notification/volume/SESL dimen) |
| `dimen/sesl_menu_popup_elevation` | 3.0dp | 8.0dp | yes (API-29-safe One UI 4 QS/notification/volume/SESL dimen) |
| `dimen/sesl_menu_popup_offset_horizontal` | 0.0dp | 10.0dp | yes (API-29-safe One UI 4 QS/notification/volume/SESL dimen) |
| `dimen/sesl_menu_popup_stroke_width` | 1.0px | 2.0px | yes (API-29-safe One UI 4 QS/notification/volume/SESL dimen) |
| `dimen/sesl_popup_menu_item_text_size` | 17.0sp | 16.0sp | no (typography size; outside target scope) |
| `dimen/sesl_progress_bar_height` | 3.0dp | 4.0dp | yes (API-29-safe One UI 4 QS/notification/volume/SESL dimen) |
| `dimen/sesl_progress_bar_min_height` | 16.0dp | 21.0dp | yes (API-29-safe One UI 4 QS/notification/volume/SESL dimen) |
| `dimen/sesl_search_view_preferred_height` | 48.0dp | 64.0dp | yes (API-29-safe One UI 4 QS/notification/volume/SESL dimen) |
| `dimen/sesl_search_view_search_text_size` | 17.0sp | 21.0sp | no (typography size; outside target scope) |
| `dimen/sesl_seekbar_track_height` | 3.0dp | 4.0dp | yes (API-29-safe One UI 4 QS/notification/volume/SESL dimen) |
| `dimen/sesl_select_dialog_list_item_text_size` | 18.0sp | 17.0sp | no (typography size; outside target scope) |
| `dimen/sesl_select_dialog_padding_bottom` | 24.0dp | 26.0dp | yes (API-29-safe One UI 4 QS/notification/volume/SESL dimen) |
| `dimen/sesl_select_dialog_padding_end` | 20.0dp | 24.0dp | yes (API-29-safe One UI 4 QS/notification/volume/SESL dimen) |
| `dimen/sesl_switchbar_margin_end` | 24.0dp | 12.0dp | yes (API-29-safe One UI 4 QS/notification/volume/SESL dimen) |
| `dimen/sesl_switchbar_margin_start` | 24.0dp | 12.0dp | yes (API-29-safe One UI 4 QS/notification/volume/SESL dimen) |
| `dimen/sesl_tab_text_size` | 14.0sp | 15.0sp | no (typography size; outside target scope) |
| `dimen/shortcut_icon_vertical_margin_land` | 13.0dp | 19.0dp | no (outside QS/notification/volume/SESL focus scope) |
| `dimen/shortcut_icon_vertical_margin_port` | 13.0dp | 19.0dp | no (outside QS/notification/volume/SESL focus scope) |
| `dimen/shortcut_servicebox_margin_gap` | 6.0dp | 0.0dp | no (outside QS/notification/volume/SESL focus scope) |
| `dimen/signal_cluster_battery_padding` | 4.0dp | 3.0dp | no (outside QS/notification/volume/SESL focus scope) |
| `dimen/sim_card_tray_water_protection_dialog_body_image_height` | 126.0dp | 130.0dp | no (outside QS/notification/volume/SESL focus scope) |
| `dimen/smart_action_button_icon_padding` | 8.0dp | 6.0dp | no (outside QS/notification/volume/SESL focus scope) |
| `dimen/smart_reply_button_corner_radius` | 24.0dp | 18.0dp | yes (API-29-safe One UI 4 QS/notification/volume/SESL dimen) |
| `dimen/smart_reply_button_font_size` | 14.0sp | 12.0sp | no (typography size; outside target scope) |
| `dimen/smart_reply_button_line_spacing_extra` | 6.0sp | 2.0sp | yes (API-29-safe One UI 4 QS/notification/volume/SESL dimen) |
| `dimen/smart_reply_button_padding_vertical` | 14.0dp | 10.0dp | yes (API-29-safe One UI 4 QS/notification/volume/SESL dimen) |
| `dimen/smart_reply_button_spacing` | 8.0dp | 6.0dp | yes (API-29-safe One UI 4 QS/notification/volume/SESL dimen) |
| `dimen/status_bar_battery_dark_mode_alpha` | 0.6 | 0.7 | no (outside QS/notification/volume/SESL focus scope) |
| `dimen/status_bar_battery_light_mode_alpha` | 0.74 | 0.93 | no (outside QS/notification/volume/SESL focus scope) |
| `dimen/status_bar_icon_drawing_size_dark` | @android:dimen/keyguard_lockscreen_status_line_font_size | @android:dimen/leanback_button_radius | no (framework @android: ref misresolved/API-specific) |
| `dimen/status_bar_left_clock_end_padding` | 4.0dp | 3.0dp | no (outside QS/notification/volume/SESL focus scope) |
| `dimen/user_icon_view_height` | 56.0dp | 24.0dp | no (outside QS/notification/volume/SESL focus scope) |
| `dimen/volume_dialog_caption_size` | 64.0dp | 56.0dp | yes (API-29-safe One UI 4 QS/notification/volume/SESL dimen) |
| `dimen/volume_dialog_panel_width` | 64.0dp | 56.0dp | yes (API-29-safe One UI 4 QS/notification/volume/SESL dimen) |
| `dimen/volume_dialog_ringer_size` | 64.0dp | 42.0dp | yes (API-29-safe One UI 4 QS/notification/volume/SESL dimen) |
| `dimen/volume_dialog_stream_padding` | 8.0dp | 12.0dp | yes (API-29-safe One UI 4 QS/notification/volume/SESL dimen) |
| `dimen/volume_dialog_tap_target_size` | 48.0dp | 42.0dp | yes (API-29-safe One UI 4 QS/notification/volume/SESL dimen) |
| `dimen/volume_row_slider_height` | 48.0dp | 192.0dp | no (massive jump (48->192dp) for One UI 4 vertical slider; breaks One UI 2 panel) |
| `dimen/widget_icon_size` | 20.0dp | 18.0dp | no (outside QS/notification/volume/SESL focus scope) |
| `dimen/widget_label_font_size` | 18.0dp | 16.0dp | no (typography size; outside target scope) |
| `dimen/widget_title_font_size` | 24.0dp | 20.0dp | no (typography size; outside target scope) |
| `dimen/widget_vertical_padding` | 24.0dp | 5.0dp | no (outside QS/notification/volume/SESL focus scope) |
| `dimen/widget_vertical_padding_with_header` | 32.0dp | 25.0dp | no (outside QS/notification/volume/SESL focus scope) |
| `dimen/wireless_charging_anim_battery_level_text_size_end` | 24.0 | 48.0 | no (outside QS/notification/volume/SESL focus scope) |
| `color/biometric_dialog_accent` | #ff008577 | @android:color/system_accent1_600 | no (Android 12 Monet/system_accent ref unsupported on API 29) |
| `color/bottom_bar_button_text_color` | #cd252525 | #ff505050 | no (dark-mode hazard: donor has values-night=#ffe5e5e5, base has none) |
| `color/dark_mode_icon_color_single_tone` | #99000000 | #b3000000 | yes (API-29-safe One UI 4 tint/surface) |
| `color/default_remote_input_background` | @android:color/car_switch | @android:color/dim_foreground_light_disabled | no (framework @android:/?android: ref unsupported/misresolved) |
| `color/docked_divider_background` | #ff4a4a4a | #ff000000 | no (dark-mode hazard: donor has values-night=#ff444444, base has none) |
| `color/docked_divider_handle` | #66ffffff | #ffffff | no (outside QS/notification/brightness/SESL tint scope) |
| `color/keyguard_password_btn_ripple_color` | #33fafafa | #33ffffff | no (outside QS/notification/brightness/SESL tint scope) |
| `color/keyguard_password_btn_ripple_color_whitebg` | #28444444 | #1a000000 | no (outside QS/notification/brightness/SESL tint scope) |
| `color/keyguard_pattern_dot_color` | #d9fafafa | #fffafafa | no (outside QS/notification/brightness/SESL tint scope) |
| `color/keyguard_security_input_white_solid_color` | #2b444444 | #2b252525 | no (outside QS/notification/brightness/SESL tint scope) |
| `color/kg_knox_pin_hint_text_color` | #80ffffff | #7a7a7a | no (dark-mode hazard: donor has values-night=#999999, base has none) |
| `color/kg_knox_pin_message_text_color` | #dd2c00 | #ff6666 | no (outside QS/notification/brightness/SESL tint scope) |
| `color/kg_knox_pin_text_color` | #ffffff | #252525 | no (dark-mode hazard: donor has values-night=#fafafa, base has none) |
| `color/kg_knox_sub_text_text_color` | #ffffff | #99252525 | no (dark-mode hazard: donor has values-night=#99fafafa, base has none) |
| `color/ksh_application_group_color` | #858585 | #fff44336 | no (keyboard shortcuts dialog; out of scope) |
| `color/ksh_key_item_background` | #737373 | @color/material_grey_100 | no (keyboard shortcuts dialog; out of scope) |
| `color/ksh_key_item_color` | #fafafa | @color/material_grey_600 | no (keyboard shortcuts dialog; out of scope) |
| `color/ksh_title_text_color` | #252525 | @color/sesl_primary_text_color_light | no (keyboard shortcuts dialog; out of scope) |
| `color/light_mode_icon_color_single_tone` | #bdffffff | #edffffff | yes (API-29-safe One UI 4 tint/surface) |
| `color/light_navbar_background_opaque` | #fff2f2f2 | #fff6f6f6 | yes (API-29-safe One UI 4 tint/surface) |
| `color/light_navbar_default_opaque_color` | #fff2f2f2 | #fff6f6f6 | yes (API-29-safe One UI 4 tint/surface) |
| `color/notification_action_color_filter` | @color/secondary_text_default_material_light | @color/androidx_core_secondary_text_default_material_light | no (resolved hex identical: #8a000000) |
| `color/notification_divider_color` | #ff616161 | @android:color/system_on_secondary_container_dark | no (Android 12 Monet/system_accent ref unsupported on API 29) |
| `color/notification_guts_button_divider_color` | #33252525 | #ffe6e6e6 | yes (API-29-safe One UI 4 tint/surface) |
| `color/notification_guts_sub_text_color` | #cc252525 | @color/GM2_grey_700 (`#5f6368`) | yes (resolved @color/GM2_grey_700 -> #5f6368 for self-contained RRO) |
| `color/notification_material_background_color` | #fcfcfc | #e5fcfcfc | yes (API-29-safe One UI 4 tint/surface) |
| `color/notification_material_background_dimmed_color` | #73fcfcfc | #fafafa | yes (API-29-safe One UI 4 tint/surface) |
| `color/notification_primary_text_color` | @android:color/car_teal_400 | @android:color/facelock_spotlight_mask | no (framework @android:/?android: ref unsupported/misresolved) |
| `color/origin_keyguard_sub_message_area_text_color` | #ffb0b0b0 | #fffafafa | no (outside QS/notification/brightness/SESL tint scope) |
| `color/origin_pin_klondike_text_color` | #8cfafafa | #fffafafa | no (outside QS/notification/brightness/SESL tint scope) |
| `color/origin_ripple_effect_transparent_button_solid_color` | #1afafafa | #33ffffff | no (outside QS/notification/brightness/SESL tint scope) |
| `color/qs_detail_action_button` | #0074d4 | #010101 | no (dark-mode hazard: donor has values-night=#fafafa, base has none) |
| `color/qs_detail_background` | #fafafa | #e6fcfcfc | yes (API-29-safe One UI 4 tint/surface) |
| `color/qs_detail_button` | @android:color/customColorShadeDisabled | @android:color/legacy_button_pressed | no (framework @android:/?android: ref unsupported/misresolved) |
| `color/qs_detail_buttons_divider` | #e6e6e6 | #1a000000 | no (dark-mode hazard: donor has values-night=#1affffff, base has none) |
| `color/qs_detail_description_text_color` | #979797 | #505050 | yes (API-29-safe One UI 4 tint/surface) |
| `color/qs_detail_header_background_off` | #fafafa | #ccfafafa | no (low-alpha tint differs from One UI 2 solid header surface; kept conservative) |
| `color/qs_detail_header_background_on` | #e64297ff | #0d000000 | no (paired with skipped qs_detail_header_on_text_color (would yield white text on pale gray)) |
| `color/qs_detail_header_on_text_color` | #fafafa | #2d66ff | no (dark-mode hazard: donor has values-night=#3e91ff, base has none) |
| `color/qs_detail_item_active_color` | #0074d4 | #0072de | yes (API-29-safe One UI 4 tint/surface) |
| `color/qs_detail_primary_text_color` | #252525 | #010101 | yes (API-29-safe One UI 4 tint/surface) |
| `color/qs_detail_secondary_text_color` | #979797 | #909090 | yes (API-29-safe One UI 4 tint/surface) |
| `color/qs_edit_panel_background_color` | #fafafa | #ccffffff | yes (API-29-safe One UI 4 tint/surface) |
| `color/qs_edit_panel_summary_color` | @color/qs_edit_panel_tile_label_color | #585858 | no (dark-mode hazard: donor has values-night=@color/qs_edit_panel_tile_label_color, base has none) |
| `color/qs_edit_panel_tile_label_color` | #252525 | #383838 | no (dark-mode hazard: donor has values-night=#bdfafafa, base has none) |
| `color/qs_handler_color` | #66505050 | #4d505050 | yes (API-29-safe One UI 4 tint/surface) |
| `color/qs_interval_seekbar_activated` | #56c0e5 | @color/qs_detail_flashlight_thumb_normal_color (`#0381fe`) | yes (resolved @color/qs_detail_flashlight_thumb_normal_color -> #0381fe for self-contained RRO) |
| `color/qs_interval_seekbar_normal` | #e3e0e0 | #e5e5e5 | no (dark-mode hazard: donor has values-night=#545454, base has none) |
| `color/qs_multisim_preffered_slot_background` | #fffafafa | #ccfcfcfc | yes (API-29-safe One UI 4 tint/surface) |
| `color/qs_multisim_preffered_slot_popup_text_color_select` | #0074d4 | #0072de | yes (API-29-safe One UI 4 tint/surface) |
| `color/qs_multisim_preffered_slot_text_color` | @color/qs_tile_text | @color/qs_tile_label (`#ff383838`) | yes (resolved @color/qs_tile_label -> #ff383838 for self-contained RRO) |
| `color/qs_page_indicator` | #66252525 | #b3333333 | yes (API-29-safe One UI 4 tint/surface) |
| `color/qs_page_indicator_tint_color` | #ff252525 | #333333 | yes (API-29-safe One UI 4 tint/surface) |
| `color/qs_status_bar_clock_color` | #99000000 | #000000 | no (alpha-99->opaque black too harsh on One UI 2 light shade) |
| `color/qs_tile_icon_off_tint_color` | #66252525 | #e6ffffff | yes (API-29-safe One UI 4 tint/surface) |
| `color/qs_tile_icon_on_dim_tint_color` | #ffffff | #fafafa | yes (API-29-safe One UI 4 tint/surface) |
| `color/qs_tile_label` | @color/qs_tile_text | #ff383838 | no (dark-mode hazard: donor has values-night=#bdfafafa, base has none) |
| `color/qs_tile_round_background_dim` | #800381fe | #802d66ff | yes (API-29-safe One UI 4 tint/surface) |
| `color/qs_tile_round_background_off` | #e5e5e5 | #33000000 | yes (API-29-safe One UI 4 tint/surface) |
| `color/qs_tile_round_background_on` | #0381fe | #2d66ff | yes (API-29-safe One UI 4 tint/surface) |
| `color/qs_user_detail_icon_muted` | #ffffffff | #4d000000 | no (dark-mode hazard: donor has values-night=#4dffffff, base has none) |
| `color/quick_settings_sound_mode_detail_selected_color` | #0074d4 | @color/qs_detail_item_active_color (`#0072de`) | yes (resolved @color/qs_detail_item_active_color -> #0072de for self-contained RRO) |
| `color/quick_settings_sound_mode_detail_unselected_color` | #858585 | @color/qs_detail_secondary_text_color (`#909090`) | yes (resolved @color/qs_detail_secondary_text_color -> #909090 for self-contained RRO) |
| `color/remote_input_accent` | #eeeeee | ?android:colorAccent | no (framework @android:/?android: ref unsupported/misresolved) |
| `color/scrim_bouncer_color` | #0e0e0e | #000000 | yes (API-29-safe One UI 4 tint/surface) |
| `color/scrim_bouncer_color_whitebg` | #989898 | #fafafa | yes (API-29-safe One UI 4 tint/surface) |
| `color/sec_widget_list_item_config_normal_color` | #909090 | #9c9c9c | yes (API-29-safe One UI 4 tint/surface) |
| `color/sec_wifi_icon_blue_color` | #4297ff | #53a4ff | yes (API-29-safe One UI 4 tint/surface) |
| `color/sesl_action_bar_background_color_dark` | #080808 | #010101 | yes (API-29-safe One UI 4 tint/surface) |
| `color/sesl_action_bar_background_color_light` | #f2f2f2 | #f6f6f6 | yes (API-29-safe One UI 4 tint/surface) |
| `color/sesl_action_bar_text_color_menu_light` | @color/sesl_black | #010101 | yes (API-29-safe One UI 4 tint/surface) |
| `color/sesl_action_bar_text_color_subtitle_dark` | #9c9c9c | #a9a9a9 | yes (API-29-safe One UI 4 tint/surface) |
| `color/sesl_action_bar_text_color_title_light` | #252525 | #010101 | yes (API-29-safe One UI 4 tint/surface) |
| `color/sesl_background_color_dark` | @color/sesl_black | #171717 | yes (API-29-safe One UI 4 tint/surface) |
| `color/sesl_btn_background_color_dark` | #2bfafafa | #4dffffff | yes (API-29-safe One UI 4 tint/surface) |
| `color/sesl_btn_background_color_light` | #0f000000 | #14000000 | yes (API-29-safe One UI 4 tint/surface) |
| `color/sesl_btn_default_text_color_light` | @color/sesl_black | #010101 | yes (API-29-safe One UI 4 tint/surface) |
| `color/sesl_context_menu_title_text_color_dark` | #fafafa | @color/sesl_white | no (resolved hex identical: #fafafa) |
| `color/sesl_control_normal_color_light` | #cc8f8f8f | #cc8c8c8c | yes (API-29-safe One UI 4 tint/surface) |
| `color/sesl_description_text_color_dark` | #e0e0e0 | #e5e5e5 | yes (API-29-safe One UI 4 tint/surface) |
| `color/sesl_description_text_color_light` | #505050 | #252525 | yes (API-29-safe One UI 4 tint/surface) |
| `color/sesl_dialog_body_text_color_light` | #505050 | #252525 | yes (API-29-safe One UI 4 tint/surface) |
| `color/sesl_dialog_button_text_color_dark` | #008cff | #fafafa | yes (API-29-safe One UI 4 tint/surface) |
| `color/sesl_dialog_button_text_color_light` | #0074d4 | #010101 | yes (API-29-safe One UI 4 tint/surface) |
| `color/sesl_dialog_divider_color_material_light` | #ffe6e6e6 | #e6e6e6 | yes (API-29-safe One UI 4 tint/surface) |
| `color/sesl_dialog_title_text_color_light` | #ff252525 | #ff010101 | yes (API-29-safe One UI 4 tint/surface) |
| `color/sesl_edit_text_color_light` | @color/sesl_black | #010101 | yes (API-29-safe One UI 4 tint/surface) |
| `color/sesl_error_color` | #f4511e | #db332a | yes (API-29-safe One UI 4 tint/surface) |
| `color/sesl_extended_appbar_subtitle_dark` | #9c9c9c | #a9a9a9 | yes (API-29-safe One UI 4 tint/surface) |
| `color/sesl_list_divider_color_dark` | #26d4d4d4 | #26ffffff | yes (API-29-safe One UI 4 tint/surface) |
| `color/sesl_list_divider_color_light` | #e6e6e6 | #14000000 | yes (API-29-safe One UI 4 tint/surface) |
| `color/sesl_list_go_to_top_arrow_bottom_light` | #797979 | #404040 | yes (API-29-safe One UI 4 tint/surface) |
| `color/sesl_list_go_to_top_arrow_top_light` | #a9a9a9 | #888888 | yes (API-29-safe One UI 4 tint/surface) |
| `color/sesl_list_go_to_top_inner_round_dark` | #343434 | #3d3d3d | yes (API-29-safe One UI 4 tint/surface) |
| `color/sesl_list_go_to_top_inner_round_light` | #f2f2f2 | #fcfcfc | yes (API-29-safe One UI 4 tint/surface) |
| `color/sesl_list_subheader_text_color` | #858585 | #8c8c8c | yes (API-29-safe One UI 4 tint/surface) |
| `color/sesl_loading_progress_color1` | #ff06b485 | #ff00d694 | yes (API-29-safe One UI 4 tint/surface) |
| `color/sesl_menu_badge_background_color` | #f56a0d | #ef5e16 | yes (API-29-safe One UI 4 tint/surface) |
| `color/sesl_menu_popup_background_color_dark` | #3d3d3d | #3a3a3a | yes (API-29-safe One UI 4 tint/surface) |
| `color/sesl_menu_popup_background_stroke_color` | #cccccc | #fcfcfc | yes (API-29-safe One UI 4 tint/surface) |
| `color/sesl_menu_popup_background_stroke_color_dark` | #525252 | #3a3a3a | yes (API-29-safe One UI 4 tint/surface) |
| `color/sesl_popup_menu_item_text_color_normal` | #000000 | #010101 | yes (API-29-safe One UI 4 tint/surface) |
| `color/sesl_primary_text_color_light` | @color/sesl_black | #010101 | yes (API-29-safe One UI 4 tint/surface) |
| `color/sesl_progress_control_color_normal_dark` | #4d0381fe | #66cacaca | yes (API-29-safe One UI 4 tint/surface) |
| `color/sesl_progress_control_color_normal_light` | #4d0381fe | #66cacaca | yes (API-29-safe One UI 4 tint/surface) |
| `color/sesl_ripple_color_dark` | #33ffffff | #26fafafa | yes (API-29-safe One UI 4 tint/surface) |
| `color/sesl_ripple_color_light` | #1a000000 | #0d000000 | yes (API-29-safe One UI 4 tint/surface) |
| `color/sesl_round_and_bgcolor_dark` | #080808 | #010101 | yes (API-29-safe One UI 4 tint/surface) |
| `color/sesl_round_and_bgcolor_light` | @android:color/dim_foreground_inverse_disabled_holo_dark | #f6f6f6 | yes (API-29-safe One UI 4 tint/surface) |
| `color/sesl_search_view_hint_text_color` | #7a7a7a | #636363 | yes (API-29-safe One UI 4 tint/surface) |
| `color/sesl_search_view_hint_text_color_dark` | #999999 | #a9a9a9 | yes (API-29-safe One UI 4 tint/surface) |
| `color/sesl_search_view_icon_color` | #404040 | #010101 | yes (API-29-safe One UI 4 tint/surface) |
| `color/sesl_search_view_icon_color_dark` | #bfbfbf | #fafafa | yes (API-29-safe One UI 4 tint/surface) |
| `color/sesl_secondary_text_color_light` | #909090 | #8c8c8c | yes (API-29-safe One UI 4 tint/surface) |
| `color/sesl_switch_divider_color_dark` | #26d4d4d4 | #26ffffff | yes (API-29-safe One UI 4 tint/surface) |
| `color/sesl_switch_divider_color_light` | #c4c4c4 | #14000000 | yes (API-29-safe One UI 4 tint/surface) |
| `color/sesl_switch_thumb_off_disabled_color_dark` | #828282 | #858585 | yes (API-29-safe One UI 4 tint/surface) |
| `color/sesl_switch_thumb_off_disabled_stroke_color` | #cbcbcb | #668c8c8c | yes (API-29-safe One UI 4 tint/surface) |
| `color/sesl_switch_thumb_off_disabled_stroke_color_dark` | #3b3b3b | #668f8f8f | yes (API-29-safe One UI 4 tint/surface) |
| `color/sesl_switch_thumb_off_stroke_color` | #a1a1a1 | #8c8c8c | yes (API-29-safe One UI 4 tint/surface) |
| `color/sesl_switch_track_off_color` | #00ffffff | #999999 | no (alpha-0->opaque gray risks doubling One UI 2 switch track drawable) |
| `color/sesl_switch_track_off_disabled_color` | #00ffffff | #66999999 | no (alpha-0->gray risks doubling One UI 2 switch track drawable) |
| `color/sesl_switchbar_off_background_color_dark` | #2bfafafa | #171717 | yes (API-29-safe One UI 4 tint/surface) |
| `color/sesl_switchbar_off_background_color_light` | #fafafa | #fcfcfc | yes (API-29-safe One UI 4 tint/surface) |
| `color/sesl_tooltip_background_dark` | @color/sesl_black | #3a3a3a | yes (API-29-safe One UI 4 tint/surface) |
| `color/sesl_tooltip_background_light` | #f7f7f7 | #fcfcfc | yes (API-29-safe One UI 4 tint/surface) |
| `color/smart_reply_button_background` | #ffffffff | #0a252525 | no (dark-mode hazard: donor has values-night=#14fafafa, base has none) |
| `color/smart_reply_button_stroke` | #ffdadce0 | #0a252525 | no (dark-mode hazard: donor has values-night=#14fafafa, base has none) |
| `color/smart_reply_button_text` | @color/GM2_grey_700 | #252525 | no (outside QS/notification/brightness/SESL tint scope) |
| `color/smart_reply_button_text_dark_bg` | @android:color/car_teal_300 | @android:color/error_color_material_light | no (framework @android:/?android: ref unsupported/misresolved) |
| `color/status_bar_battery_level_background_dark_color` | #56000000 | #59000000 | no (outside QS/notification/brightness/SESL tint scope) |
| `color/status_bar_battery_level_background_light_color` | #56ffffff | #59ffffff | no (outside QS/notification/brightness/SESL tint scope) |
| `color/theme_keyguard_message_area_text_color_black` | #66000000 | #ff444444 | no (outside QS/notification/brightness/SESL tint scope) |
| `color/theme_pin_klondike_text_color` | #e5fafafa | #b3fafafa | no (outside QS/notification/brightness/SESL tint scope) |
| `color/theme_pin_klondike_text_color_black` | #e5444444 | #b3444444 | no (outside QS/notification/brightness/SESL tint scope) |
| `color/theme_ripple_effect_transparent_button_solid_black_color` | #0d444444 | #33444444 | no (outside QS/notification/brightness/SESL tint scope) |
| `color/tw_check_box_tint` | #252525 | #5e5e5e | no (dark-mode hazard: donor has values-night=#ccffffff, base has none) |
| `color/tw_progress_color_control_activated` | #0381fe | #fdfdfd | no (dark-mode hazard: donor has values-night=#969696, base has none) |
| `color/tw_progress_color_control_activated_thumb` | #0381fe | #2d66ff | no (outside QS/notification/brightness/SESL tint scope) |
| `color/tw_progress_color_control_normal` | #4d0381fe | #80979797 | no (dark-mode hazard: donor has values-night=#cc5f5f5f, base has none) |
| `color/usage_graph_dots` | @android:color/primary_text_leanback_formwizard_dark |  | no (outside QS/notification/brightness/SESL tint scope) |
| `color/volume_panel_status_message_color` | #979797 | #99252525 | yes (API-29-safe One UI 4 tint/surface) |
| `color/whitebg_keyguard_indication_area_text_color` | #ff444444 | #ff252525 | no (outside QS/notification/brightness/SESL tint scope) |
| `color/whitebg_keyguard_text_color` | #ff444444 | #ff252525 | no (outside QS/notification/brightness/SESL tint scope) |
| `color/whitebg_ripple_drawable_color` | #29444444 | #26252525 | no (outside QS/notification/brightness/SESL tint scope) |
| `interpolator/sesl_elastic_50_menu_popup` | polyline pathData (overshoot y<=1.116) | cubicBezier(controlX1=0.22, controlY1=0.25, controlX2=0.0, controlY2=1.0) | yes (controlX1=0.22, controlX2=0.0 strictly in [0,1]) |
| `interpolator/sine_in_out_33` | controlX1=0.33, controlY1=0.0, controlX2=0.67, controlY2=1.0 | (identical) | yes (unchanged One UI 2 curve bundled so popup anims resolve self-contained) |
| `anim/sesl_list_popup_enter` | dur=[300, 200]ms | dur=[350, 200]ms | yes (API-29-safe, smooth on 60 Hz; inlined pivotX=100.0%) |
| `anim/sesl_list_popup_exit` | dur=[250, 250]ms | dur=[250, 250]ms | yes (API-29-safe, smooth on 60 Hz) |
| `anim/sesl_menu_popup_enter` | dur=[300, 200]ms | dur=[350, 200]ms | yes (API-29-safe, smooth on 60 Hz; inlined pivotX=100.0%) |
| `anim/sesl_menu_popup_exit` | dur=[200, 200]ms | dur=[200, 200]ms | yes (API-29-safe, smooth on 60 Hz; inlined pivotX=100.0%) |
| `anim/sesl_seekbar_thumb_pressed_to_unpressed_thumb_anim` | dur=[133, 133]ms | dur=[133, 133]ms | yes (API-29-safe, smooth on 60 Hz) |
| `anim/sesl_seekbar_thumb_unpressed_to_pressed_thumb_anim` | dur=[533, 533]ms | dur=[533, 533]ms | yes (API-29-safe, smooth on 60 Hz; dur unchanged from One UI 2, paired with valueFrom 1.176) |
