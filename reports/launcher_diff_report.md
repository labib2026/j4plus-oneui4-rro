# One UI 2 → One UI 4 Launcher Resource Diff Report

- **Base (One UI 2):** `com.sec.android.app.launcher` 11.0.20.50 (`minSdk 28`, `targetSdk 28`)
- **Donor (One UI 4):** `com.sec.android.app.launcher` 13.0.07.1 (`minSdk 28`, `targetSdk 31`)
- **Target OS:** Android 10 (API 29), Galaxy J4+ (SDM425, 60 Hz)

## Summary

- `values/dimens.xml`: base=1023, donor=1812, donor-only skipped=995, changed common=111, **included=68**
- `values/colors.xml`: base=477, donor=731, donor-only skipped=342, changed common=118, **included=101**
- `anim/*.xml`: base=62, donor=135, donor-only skipped=101, changed common=12, **included=6**
- `interpolator/*.xml`: base=29, donor=32, donor-only skipped=5, changed common=1, **included=2** (1 changed + 1 unchanged `sine_in_out_33` bundled for self-contained compilation)
- **API 31 / Monet color qualifiers skipped (`color-v31/`, `color-night-v31/`):** 19 files (all empty `<selector/>` stubs except `overview_scrim*.xml` = `#30000000`). Note: `values/colors.xml` contained **0** `system_accent*` / `system_neutral*` / `material_dynamic*` references.

## Detailed Diff Table

| resource_name | oneui2_value | oneui4_value | included_in_rro |
| --- | --- | --- | --- |
| `dimen/add_item_activity_body_text_margin_bottom` | 8.0dp | 26.0dp | no (paired with One UI 4 add-item sheet layout) |
| `dimen/add_item_activity_body_text_size` | 16.0sp | 14.0sp | no (typography size change; outside radius/spacing scope) |
| `dimen/add_item_activity_button_bottom_margin` | 16.0dp | 24.0dp | no (paired with One UI 4 add-item sheet layout) |
| `dimen/add_item_activity_button_text_size` | 16.0sp | 18.0sp | no (typography size change; outside radius/spacing scope) |
| `dimen/add_item_activity_title_text_size` | 20.0sp | 16.0sp | no (typography size change; outside radius/spacing scope) |
| `dimen/add_item_widget_cell_app_icon_size` | 46.0dp | 74.0dp | no (large layout jump (46->74dp) without One UI 4 widget cell layout) |
| `dimen/add_item_widget_cell_text_bottom_margin` | 11.0dp | 8.0dp | no (paired with One UI 4 redesigned widget cell layout) |
| `dimen/add_item_widget_cell_text_gap_margin` | 29.0dp | 10.0dp | no (paired with One UI 4 redesigned widget cell layout) |
| `dimen/add_item_widget_cell_text_size` | 13.0sp | 14.0sp | no (typography size change; outside radius/spacing scope) |
| `dimen/add_item_widget_cell_widget_height_size` | 66.0dp | 202.0dp | no (large layout jump (66->202dp) without One UI 4 widget cell layout) |
| `dimen/add_item_widget_cell_widget_width_size` | 125.0dp | 299.0dp | no (large layout jump (125->299dp) without One UI 4 widget cell layout) |
| `dimen/all_apps_divider_height` | 1.0dp | 2.0dp | yes (One UI 4 radius/elevation/padding/spacing) |
| `dimen/all_apps_header_tab_height` | 50.0dp | 48.0dp | yes (One UI 4 radius/elevation/padding/spacing) |
| `dimen/apps_picker_button_text_size` | 18.0sp | 18.0dp | no (unit mismatch sp->dp risks scaling/layout bug on One UI 2) |
| `dimen/apps_picker_searchview_text_size` | 15.0dp | 17.0sp | no (unit mismatch dp->sp risks scaling/layout bug on One UI 2) |
| `dimen/apps_search_edit_text_size` | 17.0sp | 16.0sp | no (typography size change; outside radius/spacing scope) |
| `dimen/apps_search_padding_horizontal` | 18.0dp | 10.0dp | yes (One UI 4 radius/elevation/padding/spacing) |
| `dimen/basic_edit_app_bar_height` | 56.0dp | 48.0dp | yes (One UI 4 radius/elevation/padding/spacing) |
| `dimen/bg_popup_item_width` | 220.0dp | 216.0dp | yes (One UI 4 radius/elevation/padding/spacing) |
| `dimen/cleanup_text_size` | 18.0sp | 18.0dp | no (unit mismatch sp->dp risks scaling/layout bug on One UI 2) |
| `dimen/clear_all_button_inner_stroke_land` | 1.5dp | 1.0dp | yes (One UI 4 radius/elevation/padding/spacing) |
| `dimen/clear_all_button_radius` | 18.0dp | 17.0dp | yes (One UI 4 radius/elevation/padding/spacing) |
| `dimen/deep_shortcut_drawable_padding` | 8.0dp | 12.0dp | yes (One UI 4 radius/elevation/padding/spacing) |
| `dimen/deep_shortcut_icon_size` | 36.0dp | 32.0dp | yes (One UI 4 radius/elevation/padding/spacing) |
| `dimen/deep_shortcuts_elevation` | 9.0dp | 2.0dp | yes (One UI 4 radius/elevation/padding/spacing) |
| `dimen/deep_shortcuts_text_padding_start` | 8.0dp | 52.0dp | no (large jump (8->52dp) risks clipping One UI 2 shortcut rows) |
| `dimen/design_fab_elevation` | 6.0dp | 12.0dp | yes (One UI 4 radius/elevation/padding/spacing) |
| `dimen/design_snackbar_padding_vertical_2lines` | 24.0dp | 16.0dp | yes (One UI 4 radius/elevation/padding/spacing) |
| `dimen/design_snackbar_text_size` | 14.0sp | 16.0sp | no (typography size change; outside radius/spacing scope) |
| `dimen/drop_target_text_size` | 14.0sp | 16.0sp | no (typography size change; outside radius/spacing scope) |
| `dimen/dynamic_grid_drop_target_size` | 48.0dp | 52.0dp | yes (One UI 4 radius/elevation/padding/spacing) |
| `dimen/dynamic_grid_icon_drawable_padding` | 8.0dp | 7.0dp | yes (One UI 4 radius/elevation/padding/spacing) |
| `dimen/fastscroll_thumb_height` | 52.0dp | 82.0dp | yes (One UI 4 radius/elevation/padding/spacing) |
| `dimen/fastscroll_thumb_padding` | 1.0dp | 0.0dp | yes (One UI 4 radius/elevation/padding/spacing) |
| `dimen/fastscroll_track_max_width` | 8.0dp | 4.0dp | yes (One UI 4 radius/elevation/padding/spacing) |
| `dimen/fastscroll_track_min_width` | 6.0dp | 4.0dp | yes (One UI 4 radius/elevation/padding/spacing) |
| `dimen/fastscroll_width` | 58.0dp | 24.0dp | yes (One UI 4 radius/elevation/padding/spacing) |
| `dimen/folder_icon_border_width` | 0.5dp | 1.0dp | yes (One UI 4 radius/elevation/padding/spacing) |
| `dimen/folder_title_suggestion_content_margin_start` | 3.0dp | 2.0dp | yes (One UI 4 radius/elevation/padding/spacing) |
| `dimen/folder_title_suggestion_content_margin_top` | 3.0dp | 2.0dp | yes (One UI 4 radius/elevation/padding/spacing) |
| `dimen/folder_title_suggestion_content_padding_start` | 6.0dp | 3.0dp | yes (One UI 4 radius/elevation/padding/spacing) |
| `dimen/home_mode_setting_preview_top_padding_tablet` | 76.0dp | 23.0dp | no (tablet-only dimension) |
| `dimen/motion_pause_detector_speed_fast` | 0.5dp | 1.3999939dp | no (gesture speed threshold, not radius/spacing) |
| `dimen/mtrl_fab_elevation` | 6.0dp | 12.0dp | yes (One UI 4 radius/elevation/padding/spacing) |
| `dimen/noti_badge_number_round_rect_radius` | 9.0dp | 8.5dp | yes (One UI 4 radius/elevation/padding/spacing) |
| `dimen/noti_badge_number_text_size` | 12.0dp | 11.0dp | no (typography size change; outside radius/spacing scope) |
| `dimen/notification_footer_height` | 26.0dp | 32.0dp | yes (One UI 4 radius/elevation/padding/spacing) |
| `dimen/notification_header_text_size` | 13.0sp | 14.0sp | no (typography size change; outside radius/spacing scope) |
| `dimen/notification_icon_size` | 24.0dp | 32.0dp | yes (One UI 4 radius/elevation/padding/spacing) |
| `dimen/notification_main_title_size` | 13.0dp | 14.0sp | no (unit mismatch dp->sp risks scaling/layout bug on One UI 2) |
| `dimen/notification_padding_start` | 12.0dp | 18.0dp | yes (One UI 4 radius/elevation/padding/spacing) |
| `dimen/pannel_button_text_size` | 12.0dp | 11.0dp | no (typography size change; outside radius/spacing scope) |
| `dimen/popup_arrow_corner_radius` | 12.0dp | 2.0dp | yes (One UI 4 radius/elevation/padding/spacing) |
| `dimen/popup_arrow_vertical_offset` | -2.0dp | -1.0dp | yes (One UI 4 radius/elevation/padding/spacing) |
| `dimen/popup_arrow_width` | 20.0dp | 12.0dp | yes (One UI 4 radius/elevation/padding/spacing) |
| `dimen/popup_padding_start` | 13.0dp | 10.0dp | yes (One UI 4 radius/elevation/padding/spacing) |
| `dimen/popup_vertical_padding` | 10.0dp | 4.0dp | yes (One UI 4 radius/elevation/padding/spacing) |
| `dimen/quick_option_gutter_height` | 4.0dp | 1.0dp | yes (One UI 4 radius/elevation/padding/spacing) |
| `dimen/recents_menu_item_text_size` | 14.0sp | 17.0sp | no (typography size change; outside radius/spacing scope) |
| `dimen/recents_page_spacing` | 25.0dp | 16.0dp | yes (One UI 4 radius/elevation/padding/spacing) |
| `dimen/sesl_action_bar_content_inset_with_nav` | 56.0px | 56.0dp | no (unit mismatch px->dp risks scaling/layout bug on One UI 2) |
| `dimen/sesl_action_bar_default_height` | 56.0dp | 64.0dp | yes (One UI 4 radius/elevation/padding/spacing) |
| `dimen/sesl_action_button_padding_horizontal` | 12.0dp | 10.0dp | yes (One UI 4 radius/elevation/padding/spacing) |
| `dimen/sesl_color_picker_color_swatch_view_cursor_stroke_size` | 3.0dp | 0.5dp | yes (One UI 4 radius/elevation/padding/spacing) |
| `dimen/sesl_color_picker_seekbar_height` | 30.0dp | 20.0dp | yes (One UI 4 radius/elevation/padding/spacing) |
| `dimen/sesl_date_picker_calendar_header_month_text_size` | 17.0sp | 16.0sp | no (typography size change; outside radius/spacing scope) |
| `dimen/sesl_date_picker_calendar_view_margin` | 16.0dp | 15.0dp | yes (One UI 4 radius/elevation/padding/spacing) |
| `dimen/sesl_description_text_size` | 16.0sp | 14.0sp | no (typography size change; outside radius/spacing scope) |
| `dimen/sesl_dialog_background_inset_horizontal` | 0.0dp | 10.0dp | yes (One UI 4 radius/elevation/padding/spacing) |
| `dimen/sesl_dialog_body_text_padding_bottom` | 24.0dp | 26.0dp | yes (One UI 4 radius/elevation/padding/spacing) |
| `dimen/sesl_dialog_body_text_size` | 15.0sp | 14.0sp | no (typography size change; outside radius/spacing scope) |
| `dimen/sesl_dialog_button_bar_padding_bottom` | 20.0dp | 24.0dp | yes (One UI 4 radius/elevation/padding/spacing) |
| `dimen/sesl_dialog_button_text_size` | 16.0sp | 18.0sp | no (typography size change; outside radius/spacing scope) |
| `dimen/sesl_dialog_title_padding_bottom` | 18.0dp | 4.0dp | no (paired with shrunken One UI 4 title size (23->16sp)) |
| `dimen/sesl_dialog_title_text_size` | 23.0sp | 16.0sp | no (typography size change; outside radius/spacing scope) |
| `dimen/sesl_edit_text_size` | 16.0sp | 17.0sp | no (typography size change; outside radius/spacing scope) |
| `dimen/sesl_fast_scroller_additional_bottom_padding` | 18.0dp | 14.0dp | yes (One UI 4 radius/elevation/padding/spacing) |
| `dimen/sesl_hover_popup_elevation` | 2.0dp | 8.0dp | yes (One UI 4 radius/elevation/padding/spacing) |
| `dimen/sesl_indexbar_width` | 22.0dp | 15.0dp | yes (One UI 4 radius/elevation/padding/spacing) |
| `dimen/sesl_list_divider_inset` | 20.0dp | 10.0dp | yes (One UI 4 radius/elevation/padding/spacing) |
| `dimen/sesl_list_item_padding_horizontal` | 24.0dp | 12.0dp | yes (One UI 4 radius/elevation/padding/spacing) |
| `dimen/sesl_list_preferred_item_height_small` | 50.0dp | 56.0dp | yes (One UI 4 radius/elevation/padding/spacing) |
| `dimen/sesl_list_primary_text_size` | 18.0sp | 17.0sp | no (typography size change; outside radius/spacing scope) |
| `dimen/sesl_list_subheader_min_height` | 16.0dp | 20.0dp | yes (One UI 4 radius/elevation/padding/spacing) |
| `dimen/sesl_list_subheader_padding_top` | 11.75dp | 13.0dp | yes (One UI 4 radius/elevation/padding/spacing) |
| `dimen/sesl_list_subheader_text_size` | 14.0sp | 13.0sp | no (typography size change; outside radius/spacing scope) |
| `dimen/sesl_menu_popup_corner_radius` | 24.0dp | 26.0dp | yes (One UI 4 radius/elevation/padding/spacing) |
| `dimen/sesl_menu_popup_elevation` | 3.0dp | 8.0dp | yes (One UI 4 radius/elevation/padding/spacing) |
| `dimen/sesl_menu_popup_offset_horizontal` | 0.0dp | 10.0dp | yes (One UI 4 radius/elevation/padding/spacing) |
| `dimen/sesl_menu_popup_stroke_width` | 1.0px | 2.0px | yes (One UI 4 radius/elevation/padding/spacing) |
| `dimen/sesl_popup_menu_item_text_size` | 17.0sp | 16.0sp | no (typography size change; outside radius/spacing scope) |
| `dimen/sesl_preference_item_icon_size` | 40.0dp | 36.0dp | yes (One UI 4 radius/elevation/padding/spacing) |
| `dimen/sesl_progress_bar_height` | 3.0dp | 4.0dp | yes (One UI 4 radius/elevation/padding/spacing) |
| `dimen/sesl_progress_bar_min_height` | 16.0dp | 21.0dp | yes (One UI 4 radius/elevation/padding/spacing) |
| `dimen/sesl_search_view_preferred_height` | 48.0dp | 64.0dp | yes (One UI 4 radius/elevation/padding/spacing) |
| `dimen/sesl_search_view_search_text_size` | 17.0sp | 21.0sp | no (typography size change; outside radius/spacing scope) |
| `dimen/sesl_seekbar_track_height` | 3.0dp | 4.0dp | yes (One UI 4 radius/elevation/padding/spacing) |
| `dimen/sesl_select_dialog_list_item_text_size` | 18.0sp | 17.0sp | no (typography size change; outside radius/spacing scope) |
| `dimen/sesl_select_dialog_padding_bottom` | 24.0dp | 26.0dp | yes (One UI 4 radius/elevation/padding/spacing) |
| `dimen/sesl_select_dialog_padding_end` | 20.0dp | 24.0dp | yes (One UI 4 radius/elevation/padding/spacing) |
| `dimen/sesl_spinning_date_picker_date_spinner_text_size` | 22.0dp | 21.0dp | no (typography size change; outside radius/spacing scope) |
| `dimen/sesl_switchbar_margin_end` | 24.0dp | 12.0dp | yes (One UI 4 radius/elevation/padding/spacing) |
| `dimen/sesl_switchbar_margin_start` | 24.0dp | 12.0dp | yes (One UI 4 radius/elevation/padding/spacing) |
| `dimen/sesl_tablayout_subtab_indicator_radius` | 18.0dp | 23.0dp | yes (One UI 4 radius/elevation/padding/spacing) |
| `dimen/sesl_time_picker_spinner_am_pm_text_size` | 24.0dp | 22.0dp | no (typography size change; outside radius/spacing scope) |
| `dimen/sesl_time_picker_spinner_text_size` | 32.0dp | 28.0dp | no (typography size change; outside radius/spacing scope) |
| `dimen/spring_loaded_panel_border` | 1.0dp | 2.0dp | yes (One UI 4 radius/elevation/padding/spacing) |
| `dimen/system_shortcut_header_height` | 40.0dp | 56.0dp | yes (One UI 4 radius/elevation/padding/spacing) |
| `dimen/task_card_menu_option_vertical_padding` | 8.0dp | 16.0dp | yes (One UI 4 radius/elevation/padding/spacing) |
| `dimen/widget_item_title_textSize` | 14.0dp | 13.0dp | no (typography size change; outside radius/spacing scope) |
| `dimen/widget_uninstall_bar_back_button_margin_start` | 20.0dp | 0.0dp | no (One UI 4 uninstall bar layout change (20->0dp)) |
| `color/apps_picker_hidden_app_icon_text_color` | #444444 | #ff252525 | yes (API-29-safe One UI 4 color) |
| `color/apps_picker_search_bar_background_color` | #2bfafafa | #fafafa | no (opaque #fafafa with no values-night override in One UI 2 (breaks dark mode)) |
| `color/apps_picker_sub_header_text_color` | #858585 | #8c8c8c | yes (API-29-safe One UI 4 color) |
| `color/apps_search_bar_background_color` | #2bfafafa | #33fcfcfc | yes (API-29-safe One UI 4 color) |
| `color/apps_search_bar_button_ripple_color` | #33ffffff | #1a000000 | yes (API-29-safe One UI 4 color) |
| `color/apps_search_more_button_color` | #ffbfbfbf | #e6fafafa | yes (API-29-safe One UI 4 color) |
| `color/apps_search_titlebar_color` | #a9a9a9 | #99fafafa | yes (API-29-safe One UI 4 color) |
| `color/button_ripple_bg_color` | #20000000 | #1a000000 | yes (API-29-safe One UI 4 color) |
| `color/clear_all_button_bg` | #19ffffff | #33fcfcfc | yes (API-29-safe One UI 4 color) |
| `color/clear_all_button_bg_land` | #66000000 | #663f3f3f | yes (API-29-safe One UI 4 color) |
| `color/clear_all_button_bg_stroke_land` | #66e1e1e1 | #80e1e1e1 | yes (API-29-safe One UI 4 color) |
| `color/clear_all_button_text` | #fffafafa | #e6fafafa | yes (API-29-safe One UI 4 color) |
| `color/delete_target_hover_tint` | #4dff0000 | #66ff2250 | yes (API-29-safe One UI 4 color) |
| `color/design_dark_default_color_background` | #141414 | #121212 | no (unused Material template default palette) |
| `color/design_dark_default_color_error` | #c26c7a | #cf6679 | no (unused Material template default palette) |
| `color/design_dark_default_color_primary` | #bb86fc | #ba86fc | no (unused Material template default palette) |
| `color/design_dark_default_color_primary_dark` | #8858c8 | #000000 | no (unused Material template default palette) |
| `color/design_dark_default_color_primary_variant` | #4b01d0 | #3700b3 | no (unused Material template default palette) |
| `color/design_dark_default_color_secondary_variant` | #018786 | #03dac6 | no (unused Material template default palette) |
| `color/design_dark_default_color_surface` | #282828 | #121212 | no (unused Material template default palette) |
| `color/folder_default_color` | #ccd8d8d8 | #cce9e9e9 | yes (API-29-safe One UI 4 color) |
| `color/folder_icon_border_color` | #64ffffff | #1a000000 | yes (API-29-safe One UI 4 color) |
| `color/home_setting_card_text_button_color` | #fcfcfc | @color/about_page_retry_update_btn_text_color (`#fafafa`) | yes (resolved @color/about_page_retry_update_btn_text_color -> #fafafa for self-contained RRO) |
| `color/home_settings_primary_dark_color` | #0074d4 | #0072de | yes (API-29-safe One UI 4 color) |
| `color/home_settings_white_theme_default_bg_color` | #fff2f2f2 | @color/about_page_bg_color (`#fff6f6f6`) | yes (resolved @color/about_page_bg_color -> #fff6f6f6 for self-contained RRO) |
| `color/notification_action_color_filter` | @color/secondary_text_default_material_light | @color/androidx_core_secondary_text_default_material_light | no (resolved hex identical: #8a000000) |
| `color/open_source_licenses_background_color` | #ffffff | @color/sesl_round_and_bgcolor_light (`#f6f6f6`) | yes (resolved @color/sesl_round_and_bgcolor_light -> #f6f6f6 for self-contained RRO) |
| `color/open_source_licenses_text_color` | #000000 | @color/sesl_primary_text_color_light (`#010101`) | yes (resolved @color/sesl_primary_text_color_light -> #010101 for self-contained RRO) |
| `color/page_edit_remove_page_divider_color` | #ff979797 | #66fafafa | yes (API-29-safe One UI 4 color) |
| `color/sesl_action_bar_background_color_dark` | #080808 | #010101 | yes (API-29-safe One UI 4 color) |
| `color/sesl_action_bar_background_color_light` | #f2f2f2 | #f6f6f6 | yes (API-29-safe One UI 4 color) |
| `color/sesl_action_bar_text_color_menu_light` | @color/sesl_black | #010101 | yes (API-29-safe One UI 4 color) |
| `color/sesl_action_bar_text_color_subtitle_dark` | #9c9c9c | #a9a9a9 | yes (API-29-safe One UI 4 color) |
| `color/sesl_action_bar_text_color_title_light` | #252525 | #010101 | yes (API-29-safe One UI 4 color) |
| `color/sesl_background_color_dark` | @color/sesl_black | #171717 | yes (API-29-safe One UI 4 color) |
| `color/sesl_badge_background_color` | #f56a0d | #ef5e16 | yes (API-29-safe One UI 4 color) |
| `color/sesl_bottom_navigation_background_dark` | #080808 | #010101 | yes (API-29-safe One UI 4 color) |
| `color/sesl_bottom_navigation_background_light` | #fff2f2f2 | #fff6f6f6 | yes (API-29-safe One UI 4 color) |
| `color/sesl_bottom_navigation_ripple_light` | #08000000 | #1a000000 | yes (API-29-safe One UI 4 color) |
| `color/sesl_bottom_navigation_text_dark` | #ff9c9c9c | #ffa9a9a9 | yes (API-29-safe One UI 4 color) |
| `color/sesl_bottom_navigation_text_disable_dark` | #663e91ff | #66fafafa | yes (API-29-safe One UI 4 color) |
| `color/sesl_bottom_navigation_text_disable_light` | #660072de | #66010101 | yes (API-29-safe One UI 4 color) |
| `color/sesl_bottom_navigation_text_text_dark` | #ff3e91ff | #fffafafa | yes (API-29-safe One UI 4 color) |
| `color/sesl_bottom_navigation_text_text_light` | #ff0072de | #ff010101 | yes (API-29-safe One UI 4 color) |
| `color/sesl_btn_background_color_dark` | #2bfafafa | #4dffffff | yes (API-29-safe One UI 4 color) |
| `color/sesl_btn_background_color_light` | #0f000000 | #14000000 | yes (API-29-safe One UI 4 color) |
| `color/sesl_btn_default_text_color_light` | @color/sesl_black | #010101 | yes (API-29-safe One UI 4 color) |
| `color/sesl_context_menu_title_text_color_dark` | #fafafa | @color/sesl_white | no (resolved hex identical: #fafafa) |
| `color/sesl_control_normal_color_light` | #cc8f8f8f | #cc8c8c8c | yes (API-29-safe One UI 4 color) |
| `color/sesl_date_picker_normal_day_number_text_color_light` | #454545 | #4d4d4d | no (internal date/color picker token; outside launcher tint scope) |
| `color/sesl_date_picker_normal_text_color_light` | #a6a6a6 | #909090 | no (internal date/color picker token; outside launcher tint scope) |
| `color/sesl_date_picker_sunday_number_text_color_light` | #c95151 | #db332a | no (internal date/color picker token; outside launcher tint scope) |
| `color/sesl_date_picker_sunday_text_color_dark` | #993d3d | #f76f68 | no (internal date/color picker token; outside launcher tint scope) |
| `color/sesl_date_picker_sunday_text_color_light` | #d77e7e | #db332a | no (internal date/color picker token; outside launcher tint scope) |
| `color/sesl_description_text_color_dark` | #e0e0e0 | #e5e5e5 | yes (API-29-safe One UI 4 color) |
| `color/sesl_description_text_color_light` | #505050 | #252525 | yes (API-29-safe One UI 4 color) |
| `color/sesl_dialog_body_text_color_light` | #505050 | #252525 | yes (API-29-safe One UI 4 color) |
| `color/sesl_dialog_button_text_color_dark` | #008cff | #fafafa | yes (API-29-safe One UI 4 color) |
| `color/sesl_dialog_button_text_color_light` | #0074d4 | #010101 | yes (API-29-safe One UI 4 color) |
| `color/sesl_dialog_divider_color_material_light` | #ffe6e6e6 | #e6e6e6 | yes (API-29-safe One UI 4 color) |
| `color/sesl_dialog_title_text_color_light` | #ff252525 | #ff010101 | yes (API-29-safe One UI 4 color) |
| `color/sesl_edit_text_color_light` | @color/sesl_black | #010101 | yes (API-29-safe One UI 4 color) |
| `color/sesl_error_color` | #f4511e | #db332a | yes (API-29-safe One UI 4 color) |
| `color/sesl_extended_appbar_subtitle_dark` | #9c9c9c | #a9a9a9 | yes (API-29-safe One UI 4 color) |
| `color/sesl_index_bar_background_tint_color_dark` | #cc3a3a3a | #993a3a3a | yes (API-29-safe One UI 4 color) |
| `color/sesl_index_bar_background_tint_color_light` | #e6e6e6 | #80e6e6e6 | yes (API-29-safe One UI 4 color) |
| `color/sesl_list_divider_color_dark` | #26d4d4d4 | #26ffffff | yes (API-29-safe One UI 4 color) |
| `color/sesl_list_divider_color_light` | #e6e6e6 | #14000000 | yes (API-29-safe One UI 4 color) |
| `color/sesl_list_go_to_top_arrow_bottom_light` | #797979 | #404040 | yes (API-29-safe One UI 4 color) |
| `color/sesl_list_go_to_top_arrow_top_light` | #a9a9a9 | #888888 | yes (API-29-safe One UI 4 color) |
| `color/sesl_list_go_to_top_inner_round_dark` | #343434 | #3d3d3d | yes (API-29-safe One UI 4 color) |
| `color/sesl_list_go_to_top_inner_round_light` | #f2f2f2 | #fcfcfc | yes (API-29-safe One UI 4 color) |
| `color/sesl_list_subheader_text_color` | #909090 | #8c8c8c | yes (API-29-safe One UI 4 color) |
| `color/sesl_loading_progress_color1` | #ff06b485 | #ff00d694 | yes (API-29-safe One UI 4 color) |
| `color/sesl_menu_badge_background_color` | #f56a0d | #ef5e16 | yes (API-29-safe One UI 4 color) |
| `color/sesl_menu_popup_background_color_dark` | #3d3d3d | #3a3a3a | yes (API-29-safe One UI 4 color) |
| `color/sesl_menu_popup_background_stroke_color` | #cccccc | #fcfcfc | yes (API-29-safe One UI 4 color) |
| `color/sesl_menu_popup_background_stroke_color_dark` | #525252 | #3a3a3a | yes (API-29-safe One UI 4 color) |
| `color/sesl_popup_menu_item_text_color_normal` | #000000 | #010101 | yes (API-29-safe One UI 4 color) |
| `color/sesl_primary_text_color_light` | @color/sesl_black | #010101 | yes (API-29-safe One UI 4 color) |
| `color/sesl_progress_control_color_normal_dark` | #4d0381fe | #66cacaca | yes (API-29-safe One UI 4 color) |
| `color/sesl_progress_control_color_normal_light` | #4d0381fe | #66cacaca | yes (API-29-safe One UI 4 color) |
| `color/sesl_ripple_color_dark` | #33ffffff | #26ffffff | yes (API-29-safe One UI 4 color) |
| `color/sesl_ripple_color_light` | #1a000000 | #0d000000 | yes (API-29-safe One UI 4 color) |
| `color/sesl_round_and_bgcolor_dark` | #080808 | #010101 | yes (API-29-safe One UI 4 color) |
| `color/sesl_round_and_bgcolor_light` | #f2f2f2 | #f6f6f6 | yes (API-29-safe One UI 4 color) |
| `color/sesl_search_view_hint_text_color` | #7a7a7a | #636363 | yes (API-29-safe One UI 4 color) |
| `color/sesl_search_view_hint_text_color_dark` | #999999 | #a9a9a9 | yes (API-29-safe One UI 4 color) |
| `color/sesl_search_view_icon_color` | #404040 | #010101 | yes (API-29-safe One UI 4 color) |
| `color/sesl_search_view_icon_color_dark` | #bfbfbf | #fafafa | yes (API-29-safe One UI 4 color) |
| `color/sesl_secondary_text_color_light` | #909090 | #8c8c8c | yes (API-29-safe One UI 4 color) |
| `color/sesl_switch_divider_color_dark` | #26d4d4d4 | #26ffffff | yes (API-29-safe One UI 4 color) |
| `color/sesl_switch_divider_color_light` | #c4c4c4 | #14000000 | yes (API-29-safe One UI 4 color) |
| `color/sesl_switch_thumb_off_disabled_color_dark` | #828282 | #858585 | yes (API-29-safe One UI 4 color) |
| `color/sesl_switch_thumb_off_disabled_stroke_color` | #cbcbcb | #668c8c8c | yes (API-29-safe One UI 4 color) |
| `color/sesl_switch_thumb_off_disabled_stroke_color_dark` | #3b3b3b | #668f8f8f | yes (API-29-safe One UI 4 color) |
| `color/sesl_switch_thumb_off_stroke_color` | #a1a1a1 | #8c8c8c | yes (API-29-safe One UI 4 color) |
| `color/sesl_switch_track_off_color` | #00ffffff | #999999 | no (alpha-0->opaque gray risks doubling One UI 2 switch track drawable) |
| `color/sesl_switch_track_off_disabled_color` | #00ffffff | #66999999 | no (alpha-0->gray risks doubling One UI 2 switch track drawable) |
| `color/sesl_switchbar_off_background_color_dark` | #2bfafafa | #171717 | yes (API-29-safe One UI 4 color) |
| `color/sesl_switchbar_off_background_color_light` | #fafafa | #fcfcfc | yes (API-29-safe One UI 4 color) |
| `color/sesl_tablayout_subtab_background_stroke_color_dark` | #99ffffff | #ffffff | yes (API-29-safe One UI 4 color) |
| `color/sesl_tablayout_subtab_background_stroke_color_light` | #717171 | #000000 | yes (API-29-safe One UI 4 color) |
| `color/sesl_tablayout_subtab_text_color_default` | #858585 | #8c8c8c | yes (API-29-safe One UI 4 color) |
| `color/sesl_tablayout_subtab_text_color_disabled` | #66858585 | #668c8c8c | yes (API-29-safe One UI 4 color) |
| `color/sesl_tablayout_subtab_text_color_disabled_dark` | #33a8a9a9 | #33999999 | yes (API-29-safe One UI 4 color) |
| `color/sesl_tablayout_subtab_text_color_selected_dark` | #ffffff | #e5e5e5 | yes (API-29-safe One UI 4 color) |
| `color/sesl_tablayout_text_color_default` | #858585 | #8c8c8c | yes (API-29-safe One UI 4 color) |
| `color/sesl_tablayout_text_color_default_dark` | #a8a9a9 | #999999 | yes (API-29-safe One UI 4 color) |
| `color/sesl_tablayout_text_color_disabled` | #66858585 | #668c8c8c | yes (API-29-safe One UI 4 color) |
| `color/sesl_tablayout_text_color_disabled_dark` | #66a8a9a9 | #66999999 | yes (API-29-safe One UI 4 color) |
| `color/sesl_tooltip_background_dark` | @color/sesl_black | #3a3a3a | yes (API-29-safe One UI 4 color) |
| `color/sesl_tooltip_background_light` | #f7f7f7 | #fcfcfc | yes (API-29-safe One UI 4 color) |
| `color/text_shadow_color` | #80000000 | #cc000000 | yes (API-29-safe One UI 4 color) |
| `color/widget_text_highlight_color` | #2abcf2 | #0072de | yes (API-29-safe One UI 4 color) |
| `color/workspace_tab_select_text_color` | #fffafafa | #fafafa | yes (API-29-safe One UI 4 color) |
| `color/workspace_tab_selected_line_color` | #fffafafa | #fafafa | yes (API-29-safe One UI 4 color) |
| `color/workspace_tab_unselect_text_color` | #ffa8a9a9 | #e6fafafa | yes (API-29-safe One UI 4 color) |
| `interpolator/sesl_elastic_50_menu_popup` | polyline pathData (overshoot y<=1.116) | cubicBezier(controlX1=0.22, controlY1=0.25, controlX2=0.0, controlY2=1.0) | yes (controlX1=0.22, controlX2=0.0 strictly in [0,1]) |
| `interpolator/sine_in_out_33` | controlX1=0.33, controlY1=0.0, controlX2=0.67, controlY2=1.0 | (identical) | yes (unchanged One UI 2 curve bundled so popup anims resolve self-contained) |
| `anim/global_settings_in` | dur=[300]ms | dur=[300]ms | no (refs donor-only @interpolator/setting_interpolator) |
| `anim/homeonly_sfinder_enter_swipe_down` | dur=[300, 300]ms | dur=[500]ms | no (refs donor-only @interpolator/sine_in_60) |
| `anim/homeonly_sfinder_enter_swipe_up` | dur=[300, 300]ms | dur=[500]ms | no (refs donor-only @interpolator/sine_in_60) |
| `anim/homeonly_sfinder_exit_swipe_down` | dur=[300, 300]ms | dur=[300, 500, 500]ms | no (duration jumped 300->500ms; sluggish for 60 Hz SDM425) |
| `anim/homeonly_sfinder_exit_swipe_up` | dur=[300, 300]ms | dur=[300, 500, 500]ms | no (refs donor-only @interpolator/sine_in_60) |
| `anim/sesl_list_popup_enter` | dur=[300, 200]ms | dur=[350, 200]ms | yes (API-29-safe, smooth on 60 Hz; inlined pivotX=100.0%) |
| `anim/sesl_list_popup_exit` | dur=[250, 250]ms | dur=[250, 250]ms | yes (API-29-safe, smooth on 60 Hz) |
| `anim/sesl_menu_popup_enter` | dur=[300, 200]ms | dur=[350, 200]ms | yes (API-29-safe, smooth on 60 Hz; inlined pivotX=100.0%) |
| `anim/sesl_menu_popup_exit` | dur=[200, 200]ms | dur=[200, 200]ms | yes (API-29-safe, smooth on 60 Hz; inlined pivotX=100.0%) |
| `anim/sesl_seekbar_thumb_pressed_to_unpressed_thumb_anim` | dur=[133, 133]ms | dur=[133, 133]ms | yes (API-29-safe, smooth on 60 Hz) |
| `anim/sesl_seekbar_thumb_unpressed_to_pressed_thumb_anim` | dur=[533, 533]ms | dur=[533, 533]ms | yes (API-29-safe, smooth on 60 Hz; dur unchanged from One UI 2, paired with valueFrom 1.176) |
| `anim/settings_activity_out` | dur=[300, 1]ms | dur=[300, 1]ms | no (refs donor-only @interpolator/setting_interpolator) |

## Skipped Donor API-31 Qualifiers

- `res/color-v31/all_apps_tab_background_selected.xml` — skipped (API 31+ / Material You qualifier not supported on Android 10 API 29)
- `res/color-v31/all_apps_tab_text.xml` — skipped (API 31+ / Material You qualifier not supported on Android 10 API 29)
- `res/color-v31/all_apps_tabs_background.xml` — skipped (API 31+ / Material You qualifier not supported on Android 10 API 29)
- `res/color-v31/folder_background_light.xml` — skipped (API 31+ / Material You qualifier not supported on Android 10 API 29)
- `res/color-v31/overview_scrim.xml` — skipped (API 31+ / Material You qualifier not supported on Android 10 API 29)
- `res/color-v31/overview_scrim_dark.xml` — skipped (API 31+ / Material You qualifier not supported on Android 10 API 29)
- `res/color-v31/popup_shade_first.xml` — skipped (API 31+ / Material You qualifier not supported on Android 10 API 29)
- `res/color-v31/popup_shade_second.xml` — skipped (API 31+ / Material You qualifier not supported on Android 10 API 29)
- `res/color-v31/popup_shade_third.xml` — skipped (API 31+ / Material You qualifier not supported on Android 10 API 29)
- `res/color-v31/surface.xml` — skipped (API 31+ / Material You qualifier not supported on Android 10 API 29)
- `res/color-v31/widgets_picker_scrim.xml` — skipped (API 31+ / Material You qualifier not supported on Android 10 API 29)
- `res/color-night-v31/all_apps_tab_background_selected.xml` — skipped (API 31+ / Material You qualifier not supported on Android 10 API 29)
- `res/color-night-v31/all_apps_tab_text.xml` — skipped (API 31+ / Material You qualifier not supported on Android 10 API 29)
- `res/color-night-v31/folder_background_dark.xml` — skipped (API 31+ / Material You qualifier not supported on Android 10 API 29)
- `res/color-night-v31/popup_shade_first.xml` — skipped (API 31+ / Material You qualifier not supported on Android 10 API 29)
- `res/color-night-v31/popup_shade_second.xml` — skipped (API 31+ / Material You qualifier not supported on Android 10 API 29)
- `res/color-night-v31/popup_shade_third.xml` — skipped (API 31+ / Material You qualifier not supported on Android 10 API 29)
- `res/color-night-v31/surface.xml` — skipped (API 31+ / Material You qualifier not supported on Android 10 API 29)
- `res/color-night-v31/widgets_picker_scrim.xml` — skipped (API 31+ / Material You qualifier not supported on Android 10 API 29)
