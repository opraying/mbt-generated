///|
/// Notification style for media playback notifications.
/// Docs: <https://developer.android.com/reference/android/app/Notification.MediaStyle>
/// java: android.app.Notification$MediaStyle
pub struct Notification_MediaStyle(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Notification_MediaStyle with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Notification_MediaStyle with fn from_jobject(
  obj,
) {
  Notification_MediaStyle(obj)
}

///|
pub impl @JniRuntime.JavaObject for Notification_MediaStyle with fn static_class_name() {
  Some(b"android/app/Notification$MediaStyle")
}

///|
pub impl Eq for Notification_MediaStyle with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Notification_MediaStyle with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Notification_MediaStyle with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Notification_MediaStyle with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Notification_MediaStyle with Eq::{equal, not_equal}

///|
pub extend Notification_MediaStyle with Hash::{hash_combine, hash}

///|
pub extend Notification_MediaStyle with Show::{output, to_string}

///|
pub impl @debug.Debug for Notification_MediaStyle with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Notification_MediaStyle",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Notification_MediaStyle with @debug.Debug::{to_repr}

///|
pub(open) trait IsNotification_MediaStyle {
  fn as_notification_media_style(Self) -> Notification_MediaStyle
}

///|
pub impl IsNotification_MediaStyle for Notification_MediaStyle with fn as_notification_media_style(
  self,
) {
  self
}

///|
pub extend Notification_MediaStyle with IsNotification_MediaStyle::{
  as_notification_media_style,
}

///|
pub impl IsNotification_Style for Notification_MediaStyle with fn as_notification_style(
  self,
) {
  Notification_Style::from_jobject(self.0)
}

///|
pub extend Notification_MediaStyle with IsNotification_Style::{
  as_notification_style,
}

///|
pub impl @JavaLang.IsObject for Notification_MediaStyle with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Notification_MediaStyle with @JavaLang.IsObject::{as_object}

///|
let m_notification_media_style__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$MediaStyle", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification.MediaStyle#MediaStyle()>
pub fn Notification_MediaStyle::new() -> Notification_MediaStyle {
  let made = m_notification_media_style__new.invoke_new_0()
  match made {
    Some(obj) => Notification_MediaStyle::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Notification_MediaStyle::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_notification_media_style__new_builder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$MediaStyle", b"<init>", b"(Landroid/app/Notification$Builder;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification.MediaStyle#MediaStyle(android.app.Notification.Builder)>
pub fn[T : IsNotification_Builder] Notification_MediaStyle::new_builder(
  builder : T,
) -> Notification_MediaStyle {
  let made = m_notification_media_style__new_builder.invoke_new_obj(
    builder.as_notification_builder().as_jobject(),
  )
  match made {
    Some(obj) => Notification_MediaStyle::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Notification_MediaStyle::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_notification_media_style__set_media_session : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$MediaStyle", b"setMediaSession", b"(Landroid/media/session/MediaSession$Token;)Landroid/app/Notification$MediaStyle;",
  false,
)

///|
/// Attach a `android.media.session.MediaSession.Token` to this Notification to provide additional playback information and control to the SystemUI.
/// Docs: <https://developer.android.com/reference/android/app/Notification.MediaStyle#setMediaSession(android.media.session.MediaSession.Token)>
pub fn[T : @AndroidMediaSession.IsMediaSession_Token] Notification_MediaStyle::set_media_session(
  self : Notification_MediaStyle,
  token : T,
) -> Notification_MediaStyle? {
  let value = m_notification_media_style__set_media_session.invoke_obj_obj(
    self.0,
    token.as_media_session_token().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Notification_MediaStyle::from_jobject(obj))
  }
}

///|
let m_notification_media_style__set_remote_playback_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$MediaStyle", b"setRemotePlaybackInfo", b"(Ljava/lang/CharSequence;ILandroid/app/PendingIntent;)Landroid/app/Notification$MediaStyle;",
  false,
)

///|
/// For media notifications associated with playback on a remote device, provide device information that will replace the default values for the output switcher chip on the media control,
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Notification.MediaStyle#setRemotePlaybackInfo(java.lang.CharSequence,%20int,%20android.app.PendingIntent)>
pub fn[T0 : @JavaLang.ToCharSequence, T2 : IsPendingIntent] Notification_MediaStyle::set_remote_playback_info(
  self : Notification_MediaStyle,
  device_name : T0,
  icon_resource : Int32,
  chip_intent : T2?,
) -> Notification_MediaStyle raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_notification_media_style__set_remote_playback_info.borrow_args(3)
  let held0 = device_name.to_char_sequence()
  args.set_obj(0, held0)
  args.set_i32(1, icon_resource)
  let held2 = match chip_intent {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_pending_intent().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_notification_media_style__set_remote_playback_info.invoke_obj(
    self.0,
    args,
  )
  m_notification_media_style__set_remote_playback_info.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_MediaStyle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_MediaStyle::from_jobject(obj)
  }
}

///|
pub fn Notification_MediaStyle::set_remote_playback_info_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_notification_media_style__set_show_actions_in_compact_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$MediaStyle", b"setShowActionsInCompactView", b"([I)Landroid/app/Notification$MediaStyle;",
  false,
)

///|
/// Request up to 3 actions (by index in the order of addition) to be shown in the compact notification view.
/// Docs: <https://developer.android.com/reference/android/app/Notification.MediaStyle#setShowActionsInCompactView(int[])>
pub fn Notification_MediaStyle::set_show_actions_in_compact_view(
  self : Notification_MediaStyle,
  actions : @JniRuntime.JIntArray,
) -> Notification_MediaStyle? {
  let value = m_notification_media_style__set_show_actions_in_compact_view.invoke_obj_obj(
    self.0,
    actions.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Notification_MediaStyle::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Notification_MediaStyle::cast(
  obj : T,
) -> Notification_MediaStyle? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Overrides ContentTitle in the big form of the template.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Style#internalSetBigContentTitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] Notification_MediaStyle::internal_set_big_content_title(
  self : Notification_MediaStyle,
  title : T,
) -> Unit {
  self.as_notification_style().internal_set_big_content_title(title)
}

///|
/// Set the first line of text after the detail section in the big form of the template.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Style#internalSetSummaryText(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] Notification_MediaStyle::internal_set_summary_text(
  self : Notification_MediaStyle,
  cs : T,
) -> Unit {
  self.as_notification_style().internal_set_summary_text(cs)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification.Style#setBuilder(android.app.Notification.Builder)>
pub fn[T : IsNotification_Builder] Notification_MediaStyle::set_builder(
  self : Notification_MediaStyle,
  builder : T,
) -> Unit {
  self.as_notification_style().set_builder(builder)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification.Style#checkBuilder()>
pub fn Notification_MediaStyle::check_builder(
  self : Notification_MediaStyle,
) -> Unit {
  self.as_notification_style().check_builder()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification.Style#getStandardView(int)>
pub fn Notification_MediaStyle::get_standard_view(
  self : Notification_MediaStyle,
  layout_id : Int32,
) -> @AndroidWidget.RemoteViews? {
  self.as_notification_style().get_standard_view(layout_id)
}

///|
/// Calls `android.app.Notification.Builder#build()` on the Builder this Style is attached to.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Style#build()>
pub fn Notification_MediaStyle::build(
  self : Notification_MediaStyle,
) -> Notification? {
  self.as_notification_style().build()
}
