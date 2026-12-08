///|
/// Notification style for media custom views that are decorated by the system
/// Docs: <https://developer.android.com/reference/android/app/Notification.DecoratedMediaCustomViewStyle>
/// java: android.app.Notification$DecoratedMediaCustomViewStyle
pub struct Notification_DecoratedMediaCustomViewStyle(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Notification_DecoratedMediaCustomViewStyle with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Notification_DecoratedMediaCustomViewStyle with fn from_jobject(
  obj,
) {
  Notification_DecoratedMediaCustomViewStyle(obj)
}

///|
pub impl @JniRuntime.JavaObject for Notification_DecoratedMediaCustomViewStyle with fn static_class_name() {
  Some(b"android/app/Notification$DecoratedMediaCustomViewStyle")
}

///|
pub impl Eq for Notification_DecoratedMediaCustomViewStyle with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for Notification_DecoratedMediaCustomViewStyle with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Notification_DecoratedMediaCustomViewStyle with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Notification_DecoratedMediaCustomViewStyle with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Notification_DecoratedMediaCustomViewStyle with Eq::{
  equal,
  not_equal,
}

///|
pub extend Notification_DecoratedMediaCustomViewStyle with Hash::{
  hash_combine,
  hash,
}

///|
pub extend Notification_DecoratedMediaCustomViewStyle with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for Notification_DecoratedMediaCustomViewStyle with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "Notification_DecoratedMediaCustomViewStyle",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Notification_DecoratedMediaCustomViewStyle with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsNotification_DecoratedMediaCustomViewStyle {
  fn as_notification_decorated_media_custom_view_style(Self) -> Notification_DecoratedMediaCustomViewStyle
}

///|
pub impl IsNotification_DecoratedMediaCustomViewStyle for Notification_DecoratedMediaCustomViewStyle with fn as_notification_decorated_media_custom_view_style(
  self,
) {
  self
}

///|
pub extend Notification_DecoratedMediaCustomViewStyle with IsNotification_DecoratedMediaCustomViewStyle::{
  as_notification_decorated_media_custom_view_style,
}

///|
pub impl IsNotification_MediaStyle for Notification_DecoratedMediaCustomViewStyle with fn as_notification_media_style(
  self,
) {
  Notification_MediaStyle::from_jobject(self.0)
}

///|
pub extend Notification_DecoratedMediaCustomViewStyle with IsNotification_MediaStyle::{
  as_notification_media_style,
}

///|
pub impl IsNotification_Style for Notification_DecoratedMediaCustomViewStyle with fn as_notification_style(
  self,
) {
  Notification_Style::from_jobject(self.0)
}

///|
pub extend Notification_DecoratedMediaCustomViewStyle with IsNotification_Style::{
  as_notification_style,
}

///|
pub impl @JavaLang.IsObject for Notification_DecoratedMediaCustomViewStyle with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Notification_DecoratedMediaCustomViewStyle with @JavaLang.IsObject::{
  as_object,
}

///|
let m_notification_decorated_media_custom_view_style__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$DecoratedMediaCustomViewStyle", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification.DecoratedMediaCustomViewStyle#DecoratedMediaCustomViewStyle()>
pub fn Notification_DecoratedMediaCustomViewStyle::new() -> Notification_DecoratedMediaCustomViewStyle {
  let made = m_notification_decorated_media_custom_view_style__new.invoke_new_0()
  match made {
    Some(obj) => Notification_DecoratedMediaCustomViewStyle::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Notification_DecoratedMediaCustomViewStyle::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Notification_DecoratedMediaCustomViewStyle::cast(
  obj : T,
) -> Notification_DecoratedMediaCustomViewStyle? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Request up to 3 actions (by index in the order of addition) to be shown in the compact notification view.
/// Docs: <https://developer.android.com/reference/android/app/Notification.MediaStyle#setShowActionsInCompactView(int[])>
pub fn Notification_DecoratedMediaCustomViewStyle::set_show_actions_in_compact_view(
  self : Notification_DecoratedMediaCustomViewStyle,
  actions : @JniRuntime.JIntArray,
) -> Notification_MediaStyle? {
  self.as_notification_media_style().set_show_actions_in_compact_view(actions)
}

///|
/// Attach a `android.media.session.MediaSession.Token` to this Notification to provide additional playback information and control to the SystemUI.
/// Docs: <https://developer.android.com/reference/android/app/Notification.MediaStyle#setMediaSession(android.media.session.MediaSession.Token)>
pub fn[T : @AndroidMediaSession.IsMediaSession_Token] Notification_DecoratedMediaCustomViewStyle::set_media_session(
  self : Notification_DecoratedMediaCustomViewStyle,
  token : T,
) -> Notification_MediaStyle? {
  self.as_notification_media_style().set_media_session(token)
}

///|
/// For media notifications associated with playback on a remote device, provide device information that will replace the default values for the output switcher chip on the media control,
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Notification.MediaStyle#setRemotePlaybackInfo(java.lang.CharSequence,%20int,%20android.app.PendingIntent)>
pub fn[T0 : @JavaLang.ToCharSequence, T2 : IsPendingIntent] Notification_DecoratedMediaCustomViewStyle::set_remote_playback_info(
  self : Notification_DecoratedMediaCustomViewStyle,
  device_name : T0,
  icon_resource : Int32,
  chip_intent : T2?,
) -> Notification_MediaStyle raise @JniRuntime.JniError {
  self
  .as_notification_media_style()
  .set_remote_playback_info(device_name, icon_resource, chip_intent)
}

///|
/// Overrides ContentTitle in the big form of the template.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Style#internalSetBigContentTitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] Notification_DecoratedMediaCustomViewStyle::internal_set_big_content_title(
  self : Notification_DecoratedMediaCustomViewStyle,
  title : T,
) -> Unit {
  self.as_notification_style().internal_set_big_content_title(title)
}

///|
/// Set the first line of text after the detail section in the big form of the template.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Style#internalSetSummaryText(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] Notification_DecoratedMediaCustomViewStyle::internal_set_summary_text(
  self : Notification_DecoratedMediaCustomViewStyle,
  cs : T,
) -> Unit {
  self.as_notification_style().internal_set_summary_text(cs)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification.Style#setBuilder(android.app.Notification.Builder)>
pub fn[T : IsNotification_Builder] Notification_DecoratedMediaCustomViewStyle::set_builder(
  self : Notification_DecoratedMediaCustomViewStyle,
  builder : T,
) -> Unit {
  self.as_notification_style().set_builder(builder)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification.Style#checkBuilder()>
pub fn Notification_DecoratedMediaCustomViewStyle::check_builder(
  self : Notification_DecoratedMediaCustomViewStyle,
) -> Unit {
  self.as_notification_style().check_builder()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification.Style#getStandardView(int)>
pub fn Notification_DecoratedMediaCustomViewStyle::get_standard_view(
  self : Notification_DecoratedMediaCustomViewStyle,
  layout_id : Int32,
) -> @AndroidWidget.RemoteViews? {
  self.as_notification_style().get_standard_view(layout_id)
}

///|
/// Calls `android.app.Notification.Builder#build()` on the Builder this Style is attached to.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Style#build()>
pub fn Notification_DecoratedMediaCustomViewStyle::build(
  self : Notification_DecoratedMediaCustomViewStyle,
) -> Notification? {
  self.as_notification_style().build()
}
