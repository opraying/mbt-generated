/// Docs: <https://developer.android.com/reference/android/R.drawable>
/// java: android.R$drawable
pub struct R_drawable(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for R_drawable with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for R_drawable with from_jobject(obj) {
  R_drawable(obj)
}

pub impl @JniRuntime.JavaObject for R_drawable with static_class_name() {
  Some(b"android/R$drawable")
}

pub impl Eq for R_drawable with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for R_drawable with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for R_drawable with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend R_drawable with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend R_drawable with Eq::{equal, not_equal}

pub extend R_drawable with Hash::{hash_combine, hash}

pub extend R_drawable with Show::{output, to_string}

pub impl @debug.Debug for R_drawable with to_repr(self) {
  @debug.Repr::opaque_("R_drawable", @debug.Repr::literal(self.0.to_string()))
}

pub extend R_drawable with @debug.Debug::{to_repr}

pub(open) trait IsR_drawable {
  as_r_drawable(Self) -> R_drawable
}

pub impl IsR_drawable for R_drawable with as_r_drawable(self) {
  self
}

pub extend R_drawable with IsR_drawable::{as_r_drawable}

pub impl @JavaLang.IsObject for R_drawable with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend R_drawable with @JavaLang.IsObject::{as_object}

/// Docs: <https://developer.android.com/reference/android/R.drawable#alert_dark_frame>
pub const R_drawable_alert_dark_frame : Int = 17301504

/// Docs: <https://developer.android.com/reference/android/R.drawable#alert_light_frame>
pub const R_drawable_alert_light_frame : Int = 17301505

/// Docs: <https://developer.android.com/reference/android/R.drawable#arrow_down_float>
pub const R_drawable_arrow_down_float : Int = 17301506

/// Docs: <https://developer.android.com/reference/android/R.drawable#arrow_up_float>
pub const R_drawable_arrow_up_float : Int = 17301507

/// Docs: <https://developer.android.com/reference/android/R.drawable#bottom_bar>
pub const R_drawable_bottom_bar : Int = 17301658

/// Docs: <https://developer.android.com/reference/android/R.drawable#btn_default>
pub const R_drawable_btn_default : Int = 17301508

/// Docs: <https://developer.android.com/reference/android/R.drawable#btn_default_small>
pub const R_drawable_btn_default_small : Int = 17301509

/// Docs: <https://developer.android.com/reference/android/R.drawable#btn_dialog>
pub const R_drawable_btn_dialog : Int = 17301527

/// Docs: <https://developer.android.com/reference/android/R.drawable#btn_dropdown>
pub const R_drawable_btn_dropdown : Int = 17301510

/// Docs: <https://developer.android.com/reference/android/R.drawable#btn_minus>
pub const R_drawable_btn_minus : Int = 17301511

/// Docs: <https://developer.android.com/reference/android/R.drawable#btn_plus>
pub const R_drawable_btn_plus : Int = 17301512

/// Docs: <https://developer.android.com/reference/android/R.drawable#btn_radio>
pub const R_drawable_btn_radio : Int = 17301513

/// Docs: <https://developer.android.com/reference/android/R.drawable#btn_star>
pub const R_drawable_btn_star : Int = 17301514

/// Docs: <https://developer.android.com/reference/android/R.drawable#btn_star_big_off>
pub const R_drawable_btn_star_big_off : Int = 17301515

/// Docs: <https://developer.android.com/reference/android/R.drawable#btn_star_big_on>
pub const R_drawable_btn_star_big_on : Int = 17301516

/// Docs: <https://developer.android.com/reference/android/R.drawable#button_onoff_indicator_off>
pub const R_drawable_button_onoff_indicator_off : Int = 17301518

/// Docs: <https://developer.android.com/reference/android/R.drawable#button_onoff_indicator_on>
pub const R_drawable_button_onoff_indicator_on : Int = 17301517

/// Docs: <https://developer.android.com/reference/android/R.drawable#checkbox_off_background>
pub const R_drawable_checkbox_off_background : Int = 17301519

/// Docs: <https://developer.android.com/reference/android/R.drawable#checkbox_on_background>
pub const R_drawable_checkbox_on_background : Int = 17301520

/// Docs: <https://developer.android.com/reference/android/R.drawable#dark_header>
pub const R_drawable_dark_header : Int = 17301669

/// Docs: <https://developer.android.com/reference/android/R.drawable#dialog_frame>
pub const R_drawable_dialog_frame : Int = 17301521

/// Docs: <https://developer.android.com/reference/android/R.drawable#dialog_holo_dark_frame>
pub const R_drawable_dialog_holo_dark_frame : Int = 17301682

/// Docs: <https://developer.android.com/reference/android/R.drawable#dialog_holo_light_frame>
pub const R_drawable_dialog_holo_light_frame : Int = 17301683

/// Docs: <https://developer.android.com/reference/android/R.drawable#divider_horizontal_bright>
pub const R_drawable_divider_horizontal_bright : Int = 17301522

/// Docs: <https://developer.android.com/reference/android/R.drawable#divider_horizontal_dark>
pub const R_drawable_divider_horizontal_dark : Int = 17301524

/// Docs: <https://developer.android.com/reference/android/R.drawable#divider_horizontal_dim_dark>
pub const R_drawable_divider_horizontal_dim_dark : Int = 17301525

/// Docs: <https://developer.android.com/reference/android/R.drawable#divider_horizontal_textfield>
pub const R_drawable_divider_horizontal_textfield : Int = 17301523

/// Docs: <https://developer.android.com/reference/android/R.drawable#edit_text>
pub const R_drawable_edit_text : Int = 17301526

/// Docs: <https://developer.android.com/reference/android/R.drawable#editbox_background>
pub const R_drawable_editbox_background : Int = 17301528

/// Docs: <https://developer.android.com/reference/android/R.drawable#editbox_background_normal>
pub const R_drawable_editbox_background_normal : Int = 17301529

/// Docs: <https://developer.android.com/reference/android/R.drawable#editbox_dropdown_dark_frame>
pub const R_drawable_editbox_dropdown_dark_frame : Int = 17301530

/// Docs: <https://developer.android.com/reference/android/R.drawable#editbox_dropdown_light_frame>
pub const R_drawable_editbox_dropdown_light_frame : Int = 17301531

/// Docs: <https://developer.android.com/reference/android/R.drawable#gallery_thumb>
pub const R_drawable_gallery_thumb : Int = 17301532

/// Docs: <https://developer.android.com/reference/android/R.drawable#ic_btn_speak_now>
pub const R_drawable_ic_btn_speak_now : Int = 17301668

/// Docs: <https://developer.android.com/reference/android/R.drawable#ic_delete>
pub const R_drawable_ic_delete : Int = 17301533

/// Docs: <https://developer.android.com/reference/android/R.drawable#ic_dialog_alert>
pub const R_drawable_ic_dialog_alert : Int = 17301543

/// Docs: <https://developer.android.com/reference/android/R.drawable#ic_dialog_dialer>
pub const R_drawable_ic_dialog_dialer : Int = 17301544

/// Docs: <https://developer.android.com/reference/android/R.drawable#ic_dialog_email>
pub const R_drawable_ic_dialog_email : Int = 17301545

/// Docs: <https://developer.android.com/reference/android/R.drawable#ic_dialog_info>
pub const R_drawable_ic_dialog_info : Int = 17301659

/// Docs: <https://developer.android.com/reference/android/R.drawable#ic_dialog_map>
pub const R_drawable_ic_dialog_map : Int = 17301546

/// Docs: <https://developer.android.com/reference/android/R.drawable#ic_input_add>
pub const R_drawable_ic_input_add : Int = 17301547

/// Docs: <https://developer.android.com/reference/android/R.drawable#ic_input_delete>
pub const R_drawable_ic_input_delete : Int = 17301548

/// Docs: <https://developer.android.com/reference/android/R.drawable#ic_input_get>
pub const R_drawable_ic_input_get : Int = 17301549

/// Docs: <https://developer.android.com/reference/android/R.drawable#ic_lock_idle_alarm>
pub const R_drawable_ic_lock_idle_alarm : Int = 17301550

/// Docs: <https://developer.android.com/reference/android/R.drawable#ic_lock_idle_charging>
pub const R_drawable_ic_lock_idle_charging : Int = 17301534

/// Docs: <https://developer.android.com/reference/android/R.drawable#ic_lock_idle_lock>
pub const R_drawable_ic_lock_idle_lock : Int = 17301535

/// Docs: <https://developer.android.com/reference/android/R.drawable#ic_lock_idle_low_battery>
pub const R_drawable_ic_lock_idle_low_battery : Int = 17301536

/// Docs: <https://developer.android.com/reference/android/R.drawable#ic_lock_lock>
pub const R_drawable_ic_lock_lock : Int = 17301551

/// Docs: <https://developer.android.com/reference/android/R.drawable#ic_lock_power_off>
pub const R_drawable_ic_lock_power_off : Int = 17301552

/// Docs: <https://developer.android.com/reference/android/R.drawable#ic_lock_silent_mode>
pub const R_drawable_ic_lock_silent_mode : Int = 17301553

/// Docs: <https://developer.android.com/reference/android/R.drawable#ic_lock_silent_mode_off>
pub const R_drawable_ic_lock_silent_mode_off : Int = 17301554

/// Docs: <https://developer.android.com/reference/android/R.drawable#ic_media_ff>
pub const R_drawable_ic_media_ff : Int = 17301537

/// Docs: <https://developer.android.com/reference/android/R.drawable#ic_media_next>
pub const R_drawable_ic_media_next : Int = 17301538

/// Docs: <https://developer.android.com/reference/android/R.drawable#ic_media_pause>
pub const R_drawable_ic_media_pause : Int = 17301539

/// Docs: <https://developer.android.com/reference/android/R.drawable#ic_media_play>
pub const R_drawable_ic_media_play : Int = 17301540

/// Docs: <https://developer.android.com/reference/android/R.drawable#ic_media_previous>
pub const R_drawable_ic_media_previous : Int = 17301541

/// Docs: <https://developer.android.com/reference/android/R.drawable#ic_media_rew>
pub const R_drawable_ic_media_rew : Int = 17301542

/// Docs: <https://developer.android.com/reference/android/R.drawable#ic_menu_add>
pub const R_drawable_ic_menu_add : Int = 17301555

/// Docs: <https://developer.android.com/reference/android/R.drawable#ic_menu_agenda>
pub const R_drawable_ic_menu_agenda : Int = 17301556

/// Docs: <https://developer.android.com/reference/android/R.drawable#ic_menu_always_landscape_portrait>
pub const R_drawable_ic_menu_always_landscape_portrait : Int = 17301557

/// Docs: <https://developer.android.com/reference/android/R.drawable#ic_menu_call>
pub const R_drawable_ic_menu_call : Int = 17301558

/// Docs: <https://developer.android.com/reference/android/R.drawable#ic_menu_camera>
pub const R_drawable_ic_menu_camera : Int = 17301559

/// Docs: <https://developer.android.com/reference/android/R.drawable#ic_menu_close_clear_cancel>
pub const R_drawable_ic_menu_close_clear_cancel : Int = 17301560

/// Docs: <https://developer.android.com/reference/android/R.drawable#ic_menu_compass>
pub const R_drawable_ic_menu_compass : Int = 17301561

/// Docs: <https://developer.android.com/reference/android/R.drawable#ic_menu_crop>
pub const R_drawable_ic_menu_crop : Int = 17301562

/// Docs: <https://developer.android.com/reference/android/R.drawable#ic_menu_day>
pub const R_drawable_ic_menu_day : Int = 17301563

/// Docs: <https://developer.android.com/reference/android/R.drawable#ic_menu_delete>
pub const R_drawable_ic_menu_delete : Int = 17301564

/// Docs: <https://developer.android.com/reference/android/R.drawable#ic_menu_directions>
pub const R_drawable_ic_menu_directions : Int = 17301565

/// Docs: <https://developer.android.com/reference/android/R.drawable#ic_menu_edit>
pub const R_drawable_ic_menu_edit : Int = 17301566

/// Docs: <https://developer.android.com/reference/android/R.drawable#ic_menu_gallery>
pub const R_drawable_ic_menu_gallery : Int = 17301567

/// Docs: <https://developer.android.com/reference/android/R.drawable#ic_menu_help>
pub const R_drawable_ic_menu_help : Int = 17301568

/// Docs: <https://developer.android.com/reference/android/R.drawable#ic_menu_info_details>
pub const R_drawable_ic_menu_info_details : Int = 17301569

/// Docs: <https://developer.android.com/reference/android/R.drawable#ic_menu_manage>
pub const R_drawable_ic_menu_manage : Int = 17301570

/// Docs: <https://developer.android.com/reference/android/R.drawable#ic_menu_mapmode>
pub const R_drawable_ic_menu_mapmode : Int = 17301571

/// Docs: <https://developer.android.com/reference/android/R.drawable#ic_menu_month>
pub const R_drawable_ic_menu_month : Int = 17301572

/// Docs: <https://developer.android.com/reference/android/R.drawable#ic_menu_more>
pub const R_drawable_ic_menu_more : Int = 17301573

/// Docs: <https://developer.android.com/reference/android/R.drawable#ic_menu_my_calendar>
pub const R_drawable_ic_menu_my_calendar : Int = 17301574

/// Docs: <https://developer.android.com/reference/android/R.drawable#ic_menu_mylocation>
pub const R_drawable_ic_menu_mylocation : Int = 17301575

/// Docs: <https://developer.android.com/reference/android/R.drawable#ic_menu_myplaces>
pub const R_drawable_ic_menu_myplaces : Int = 17301576

/// Docs: <https://developer.android.com/reference/android/R.drawable#ic_menu_preferences>
pub const R_drawable_ic_menu_preferences : Int = 17301577

/// Docs: <https://developer.android.com/reference/android/R.drawable#ic_menu_recent_history>
pub const R_drawable_ic_menu_recent_history : Int = 17301578

/// Docs: <https://developer.android.com/reference/android/R.drawable#ic_menu_report_image>
pub const R_drawable_ic_menu_report_image : Int = 17301579

/// Docs: <https://developer.android.com/reference/android/R.drawable#ic_menu_revert>
pub const R_drawable_ic_menu_revert : Int = 17301580

/// Docs: <https://developer.android.com/reference/android/R.drawable#ic_menu_rotate>
pub const R_drawable_ic_menu_rotate : Int = 17301581

/// Docs: <https://developer.android.com/reference/android/R.drawable#ic_menu_save>
pub const R_drawable_ic_menu_save : Int = 17301582

/// Docs: <https://developer.android.com/reference/android/R.drawable#ic_menu_search>
pub const R_drawable_ic_menu_search : Int = 17301583

/// Docs: <https://developer.android.com/reference/android/R.drawable#ic_menu_send>
pub const R_drawable_ic_menu_send : Int = 17301584

/// Docs: <https://developer.android.com/reference/android/R.drawable#ic_menu_set_as>
pub const R_drawable_ic_menu_set_as : Int = 17301585

/// Docs: <https://developer.android.com/reference/android/R.drawable#ic_menu_share>
pub const R_drawable_ic_menu_share : Int = 17301586

/// Docs: <https://developer.android.com/reference/android/R.drawable#ic_menu_slideshow>
pub const R_drawable_ic_menu_slideshow : Int = 17301587

/// Docs: <https://developer.android.com/reference/android/R.drawable#ic_menu_sort_alphabetically>
pub const R_drawable_ic_menu_sort_alphabetically : Int = 17301660

/// Docs: <https://developer.android.com/reference/android/R.drawable#ic_menu_sort_by_size>
pub const R_drawable_ic_menu_sort_by_size : Int = 17301661

/// Docs: <https://developer.android.com/reference/android/R.drawable#ic_menu_today>
pub const R_drawable_ic_menu_today : Int = 17301588

/// Docs: <https://developer.android.com/reference/android/R.drawable#ic_menu_upload>
pub const R_drawable_ic_menu_upload : Int = 17301589

/// Docs: <https://developer.android.com/reference/android/R.drawable#ic_menu_upload_you_tube>
pub const R_drawable_ic_menu_upload_you_tube : Int = 17301590

/// Docs: <https://developer.android.com/reference/android/R.drawable#ic_menu_view>
pub const R_drawable_ic_menu_view : Int = 17301591

/// Docs: <https://developer.android.com/reference/android/R.drawable#ic_menu_week>
pub const R_drawable_ic_menu_week : Int = 17301592

/// Docs: <https://developer.android.com/reference/android/R.drawable#ic_menu_zoom>
pub const R_drawable_ic_menu_zoom : Int = 17301593

/// Docs: <https://developer.android.com/reference/android/R.drawable#ic_notification_clear_all>
pub const R_drawable_ic_notification_clear_all : Int = 17301594

/// Docs: <https://developer.android.com/reference/android/R.drawable#ic_notification_overlay>
pub const R_drawable_ic_notification_overlay : Int = 17301595

/// Docs: <https://developer.android.com/reference/android/R.drawable#ic_partial_secure>
pub const R_drawable_ic_partial_secure : Int = 17301596

/// Docs: <https://developer.android.com/reference/android/R.drawable#ic_popup_disk_full>
pub const R_drawable_ic_popup_disk_full : Int = 17301597

/// Docs: <https://developer.android.com/reference/android/R.drawable#ic_popup_reminder>
pub const R_drawable_ic_popup_reminder : Int = 17301598

/// Docs: <https://developer.android.com/reference/android/R.drawable#ic_popup_sync>
pub const R_drawable_ic_popup_sync : Int = 17301599

/// Docs: <https://developer.android.com/reference/android/R.drawable#ic_search_category_default>
pub const R_drawable_ic_search_category_default : Int = 17301600

/// Docs: <https://developer.android.com/reference/android/R.drawable#ic_secure>
pub const R_drawable_ic_secure : Int = 17301601

/// Docs: <https://developer.android.com/reference/android/R.drawable#list_selector_background>
pub const R_drawable_list_selector_background : Int = 17301602

/// Docs: <https://developer.android.com/reference/android/R.drawable#menu_frame>
pub const R_drawable_menu_frame : Int = 17301603

/// Docs: <https://developer.android.com/reference/android/R.drawable#menu_full_frame>
pub const R_drawable_menu_full_frame : Int = 17301604

/// Docs: <https://developer.android.com/reference/android/R.drawable#menuitem_background>
pub const R_drawable_menuitem_background : Int = 17301605

/// Docs: <https://developer.android.com/reference/android/R.drawable#picture_frame>
pub const R_drawable_picture_frame : Int = 17301606

/// Docs: <https://developer.android.com/reference/android/R.drawable#presence_audio_away>
pub const R_drawable_presence_audio_away : Int = 17301679

/// Docs: <https://developer.android.com/reference/android/R.drawable#presence_audio_busy>
pub const R_drawable_presence_audio_busy : Int = 17301680

/// Docs: <https://developer.android.com/reference/android/R.drawable#presence_audio_online>
pub const R_drawable_presence_audio_online : Int = 17301681

/// Docs: <https://developer.android.com/reference/android/R.drawable#presence_away>
pub const R_drawable_presence_away : Int = 17301607

/// Docs: <https://developer.android.com/reference/android/R.drawable#presence_busy>
pub const R_drawable_presence_busy : Int = 17301608

/// Docs: <https://developer.android.com/reference/android/R.drawable#presence_invisible>
pub const R_drawable_presence_invisible : Int = 17301609

/// Docs: <https://developer.android.com/reference/android/R.drawable#presence_offline>
pub const R_drawable_presence_offline : Int = 17301610

/// Docs: <https://developer.android.com/reference/android/R.drawable#presence_online>
pub const R_drawable_presence_online : Int = 17301611

/// Docs: <https://developer.android.com/reference/android/R.drawable#presence_video_away>
pub const R_drawable_presence_video_away : Int = 17301676

/// Docs: <https://developer.android.com/reference/android/R.drawable#presence_video_busy>
pub const R_drawable_presence_video_busy : Int = 17301677

/// Docs: <https://developer.android.com/reference/android/R.drawable#presence_video_online>
pub const R_drawable_presence_video_online : Int = 17301678

/// Docs: <https://developer.android.com/reference/android/R.drawable#progress_horizontal>
pub const R_drawable_progress_horizontal : Int = 17301612

/// Docs: <https://developer.android.com/reference/android/R.drawable#progress_indeterminate_horizontal>
pub const R_drawable_progress_indeterminate_horizontal : Int = 17301613

/// Docs: <https://developer.android.com/reference/android/R.drawable#radiobutton_off_background>
pub const R_drawable_radiobutton_off_background : Int = 17301614

/// Docs: <https://developer.android.com/reference/android/R.drawable#radiobutton_on_background>
pub const R_drawable_radiobutton_on_background : Int = 17301615

/// Docs: <https://developer.android.com/reference/android/R.drawable#screen_background_dark>
pub const R_drawable_screen_background_dark : Int = 17301656

/// Docs: <https://developer.android.com/reference/android/R.drawable#screen_background_dark_transparent>
pub const R_drawable_screen_background_dark_transparent : Int = 17301673

/// Docs: <https://developer.android.com/reference/android/R.drawable#screen_background_light>
pub const R_drawable_screen_background_light : Int = 17301657

/// Docs: <https://developer.android.com/reference/android/R.drawable#screen_background_light_transparent>
pub const R_drawable_screen_background_light_transparent : Int = 17301674

/// Docs: <https://developer.android.com/reference/android/R.drawable#spinner_background>
pub const R_drawable_spinner_background : Int = 17301616

/// Docs: <https://developer.android.com/reference/android/R.drawable#spinner_dropdown_background>
pub const R_drawable_spinner_dropdown_background : Int = 17301617

/// Docs: <https://developer.android.com/reference/android/R.drawable#star_big_off>
pub const R_drawable_star_big_off : Int = 17301619

/// Docs: <https://developer.android.com/reference/android/R.drawable#star_big_on>
pub const R_drawable_star_big_on : Int = 17301618

/// Docs: <https://developer.android.com/reference/android/R.drawable#star_off>
pub const R_drawable_star_off : Int = 17301621

/// Docs: <https://developer.android.com/reference/android/R.drawable#star_on>
pub const R_drawable_star_on : Int = 17301620

/// Docs: <https://developer.android.com/reference/android/R.drawable#stat_notify_call_mute>
pub const R_drawable_stat_notify_call_mute : Int = 17301622

/// Docs: <https://developer.android.com/reference/android/R.drawable#stat_notify_chat>
pub const R_drawable_stat_notify_chat : Int = 17301623

/// Docs: <https://developer.android.com/reference/android/R.drawable#stat_notify_error>
pub const R_drawable_stat_notify_error : Int = 17301624

/// Docs: <https://developer.android.com/reference/android/R.drawable#stat_notify_missed_call>
pub const R_drawable_stat_notify_missed_call : Int = 17301631

/// Docs: <https://developer.android.com/reference/android/R.drawable#stat_notify_more>
pub const R_drawable_stat_notify_more : Int = 17301625

/// Docs: <https://developer.android.com/reference/android/R.drawable#stat_notify_sdcard>
pub const R_drawable_stat_notify_sdcard : Int = 17301626

/// Docs: <https://developer.android.com/reference/android/R.drawable#stat_notify_sdcard_prepare>
pub const R_drawable_stat_notify_sdcard_prepare : Int = 17301675

/// Docs: <https://developer.android.com/reference/android/R.drawable#stat_notify_sdcard_usb>
pub const R_drawable_stat_notify_sdcard_usb : Int = 17301627

/// Docs: <https://developer.android.com/reference/android/R.drawable#stat_notify_sync>
pub const R_drawable_stat_notify_sync : Int = 17301628

/// Docs: <https://developer.android.com/reference/android/R.drawable#stat_notify_sync_noanim>
pub const R_drawable_stat_notify_sync_noanim : Int = 17301629

/// Docs: <https://developer.android.com/reference/android/R.drawable#stat_notify_voicemail>
pub const R_drawable_stat_notify_voicemail : Int = 17301630

/// Docs: <https://developer.android.com/reference/android/R.drawable#stat_sys_data_bluetooth>
pub const R_drawable_stat_sys_data_bluetooth : Int = 17301632

/// Docs: <https://developer.android.com/reference/android/R.drawable#stat_sys_download>
pub const R_drawable_stat_sys_download : Int = 17301633

/// Docs: <https://developer.android.com/reference/android/R.drawable#stat_sys_download_done>
pub const R_drawable_stat_sys_download_done : Int = 17301634

/// Docs: <https://developer.android.com/reference/android/R.drawable#stat_sys_headset>
pub const R_drawable_stat_sys_headset : Int = 17301635

/// Docs: <https://developer.android.com/reference/android/R.drawable#stat_sys_phone_call>
pub const R_drawable_stat_sys_phone_call : Int = 17301636

/// Docs: <https://developer.android.com/reference/android/R.drawable#stat_sys_phone_call_forward>
pub const R_drawable_stat_sys_phone_call_forward : Int = 17301637

/// Docs: <https://developer.android.com/reference/android/R.drawable#stat_sys_phone_call_on_hold>
pub const R_drawable_stat_sys_phone_call_on_hold : Int = 17301638

/// Docs: <https://developer.android.com/reference/android/R.drawable#stat_sys_speakerphone>
pub const R_drawable_stat_sys_speakerphone : Int = 17301639

/// Docs: <https://developer.android.com/reference/android/R.drawable#stat_sys_upload>
pub const R_drawable_stat_sys_upload : Int = 17301640

/// Docs: <https://developer.android.com/reference/android/R.drawable#stat_sys_upload_done>
pub const R_drawable_stat_sys_upload_done : Int = 17301641

/// Docs: <https://developer.android.com/reference/android/R.drawable#stat_sys_vp_phone_call>
pub const R_drawable_stat_sys_vp_phone_call : Int = 17301671

/// Docs: <https://developer.android.com/reference/android/R.drawable#stat_sys_vp_phone_call_on_hold>
pub const R_drawable_stat_sys_vp_phone_call_on_hold : Int = 17301672

/// Docs: <https://developer.android.com/reference/android/R.drawable#stat_sys_warning>
pub const R_drawable_stat_sys_warning : Int = 17301642

/// Docs: <https://developer.android.com/reference/android/R.drawable#status_bar_item_app_background>
pub const R_drawable_status_bar_item_app_background : Int = 17301643

/// Docs: <https://developer.android.com/reference/android/R.drawable#status_bar_item_background>
pub const R_drawable_status_bar_item_background : Int = 17301644

/// Docs: <https://developer.android.com/reference/android/R.drawable#sym_action_call>
pub const R_drawable_sym_action_call : Int = 17301645

/// Docs: <https://developer.android.com/reference/android/R.drawable#sym_action_chat>
pub const R_drawable_sym_action_chat : Int = 17301646

/// Docs: <https://developer.android.com/reference/android/R.drawable#sym_action_email>
pub const R_drawable_sym_action_email : Int = 17301647

/// Docs: <https://developer.android.com/reference/android/R.drawable#sym_call_incoming>
pub const R_drawable_sym_call_incoming : Int = 17301648

/// Docs: <https://developer.android.com/reference/android/R.drawable#sym_call_missed>
pub const R_drawable_sym_call_missed : Int = 17301649

/// Docs: <https://developer.android.com/reference/android/R.drawable#sym_call_outgoing>
pub const R_drawable_sym_call_outgoing : Int = 17301650

/// Docs: <https://developer.android.com/reference/android/R.drawable#sym_contact_card>
pub const R_drawable_sym_contact_card : Int = 17301652

/// Docs: <https://developer.android.com/reference/android/R.drawable#sym_def_app_icon>
pub const R_drawable_sym_def_app_icon : Int = 17301651

/// Docs: <https://developer.android.com/reference/android/R.drawable#title_bar>
pub const R_drawable_title_bar : Int = 17301653

/// Docs: <https://developer.android.com/reference/android/R.drawable#title_bar_tall>
pub const R_drawable_title_bar_tall : Int = 17301670

/// Docs: <https://developer.android.com/reference/android/R.drawable#toast_frame>
pub const R_drawable_toast_frame : Int = 17301654

/// Docs: <https://developer.android.com/reference/android/R.drawable#zoom_plate>
pub const R_drawable_zoom_plate : Int = 17301655

let m_r_drawable__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/R$drawable", b"<init>", b"()V", false)
/// Docs: <https://developer.android.com/reference/android/R.drawable#drawable()>
pub fn R_drawable::new() -> R_drawable {
  let made = m_r_drawable__new.invoke_new_0()
  match made {
    Some(obj) => R_drawable::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      R_drawable::from_jobject(@JniRuntime.null_object())
    }
  }
}

pub fn[T : @JniRuntime.JavaObject] R_drawable::cast(obj : T) -> R_drawable? {
  @JniRuntime.cast(obj.as_jobject())
}

