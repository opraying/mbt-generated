///|
/// Notification style for custom views that are decorated by the system
/// Docs: <https://developer.android.com/reference/android/app/Notification.DecoratedCustomViewStyle>
/// java: android.app.Notification$DecoratedCustomViewStyle
pub struct Notification_DecoratedCustomViewStyle(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Notification_DecoratedCustomViewStyle with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Notification_DecoratedCustomViewStyle with fn from_jobject(
  obj,
) {
  Notification_DecoratedCustomViewStyle(obj)
}

///|
pub impl @JniRuntime.JavaObject for Notification_DecoratedCustomViewStyle with fn static_class_name() {
  Some(b"android/app/Notification$DecoratedCustomViewStyle")
}

///|
pub impl Eq for Notification_DecoratedCustomViewStyle with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Notification_DecoratedCustomViewStyle with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Notification_DecoratedCustomViewStyle with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Notification_DecoratedCustomViewStyle with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Notification_DecoratedCustomViewStyle with Eq::{equal, not_equal}

///|
pub extend Notification_DecoratedCustomViewStyle with Hash::{hash_combine, hash}

///|
pub extend Notification_DecoratedCustomViewStyle with Show::{output, to_string}

///|
pub impl @debug.Debug for Notification_DecoratedCustomViewStyle with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "Notification_DecoratedCustomViewStyle",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Notification_DecoratedCustomViewStyle with @debug.Debug::{to_repr}

///|
pub(open) trait IsNotification_DecoratedCustomViewStyle {
  fn as_notification_decorated_custom_view_style(Self) -> Notification_DecoratedCustomViewStyle
}

///|
pub impl IsNotification_DecoratedCustomViewStyle for Notification_DecoratedCustomViewStyle with fn as_notification_decorated_custom_view_style(
  self,
) {
  self
}

///|
pub extend Notification_DecoratedCustomViewStyle with IsNotification_DecoratedCustomViewStyle::{
  as_notification_decorated_custom_view_style,
}

///|
pub impl IsNotification_Style for Notification_DecoratedCustomViewStyle with fn as_notification_style(
  self,
) {
  Notification_Style::from_jobject(self.0)
}

///|
pub extend Notification_DecoratedCustomViewStyle with IsNotification_Style::{
  as_notification_style,
}

///|
pub impl @JavaLang.IsObject for Notification_DecoratedCustomViewStyle with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Notification_DecoratedCustomViewStyle with @JavaLang.IsObject::{
  as_object,
}

///|
let m_notification_decorated_custom_view_style__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$DecoratedCustomViewStyle", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification.DecoratedCustomViewStyle#DecoratedCustomViewStyle()>
pub fn Notification_DecoratedCustomViewStyle::new() -> Notification_DecoratedCustomViewStyle {
  let made = m_notification_decorated_custom_view_style__new.invoke_new_0()
  match made {
    Some(obj) => Notification_DecoratedCustomViewStyle::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Notification_DecoratedCustomViewStyle::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Notification_DecoratedCustomViewStyle::cast(
  obj : T,
) -> Notification_DecoratedCustomViewStyle? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Overrides ContentTitle in the big form of the template.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Style#internalSetBigContentTitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] Notification_DecoratedCustomViewStyle::internal_set_big_content_title(
  self : Notification_DecoratedCustomViewStyle,
  title : T,
) -> Unit {
  self.as_notification_style().internal_set_big_content_title(title)
}

///|
/// Set the first line of text after the detail section in the big form of the template.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Style#internalSetSummaryText(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] Notification_DecoratedCustomViewStyle::internal_set_summary_text(
  self : Notification_DecoratedCustomViewStyle,
  cs : T,
) -> Unit {
  self.as_notification_style().internal_set_summary_text(cs)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification.Style#setBuilder(android.app.Notification.Builder)>
pub fn[T : IsNotification_Builder] Notification_DecoratedCustomViewStyle::set_builder(
  self : Notification_DecoratedCustomViewStyle,
  builder : T,
) -> Unit {
  self.as_notification_style().set_builder(builder)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification.Style#checkBuilder()>
pub fn Notification_DecoratedCustomViewStyle::check_builder(
  self : Notification_DecoratedCustomViewStyle,
) -> Unit {
  self.as_notification_style().check_builder()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification.Style#getStandardView(int)>
pub fn Notification_DecoratedCustomViewStyle::get_standard_view(
  self : Notification_DecoratedCustomViewStyle,
  layout_id : Int32,
) -> @AndroidWidget.RemoteViews? {
  self.as_notification_style().get_standard_view(layout_id)
}

///|
/// Calls `android.app.Notification.Builder#build()` on the Builder this Style is attached to.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Style#build()>
pub fn Notification_DecoratedCustomViewStyle::build(
  self : Notification_DecoratedCustomViewStyle,
) -> Notification? {
  self.as_notification_style().build()
}
