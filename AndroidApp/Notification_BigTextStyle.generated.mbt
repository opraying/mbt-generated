///|
/// Helper class for generating large-format notifications that include a lot of text.
/// Docs: <https://developer.android.com/reference/android/app/Notification.BigTextStyle>
/// java: android.app.Notification$BigTextStyle
pub struct Notification_BigTextStyle(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Notification_BigTextStyle with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Notification_BigTextStyle with fn from_jobject(
  obj,
) {
  Notification_BigTextStyle(obj)
}

///|
pub impl @JniRuntime.JavaObject for Notification_BigTextStyle with fn static_class_name() {
  Some(b"android/app/Notification$BigTextStyle")
}

///|
pub impl Eq for Notification_BigTextStyle with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Notification_BigTextStyle with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Notification_BigTextStyle with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Notification_BigTextStyle with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Notification_BigTextStyle with Eq::{equal, not_equal}

///|
pub extend Notification_BigTextStyle with Hash::{hash_combine, hash}

///|
pub extend Notification_BigTextStyle with Show::{output, to_string}

///|
pub impl @debug.Debug for Notification_BigTextStyle with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Notification_BigTextStyle",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Notification_BigTextStyle with @debug.Debug::{to_repr}

///|
pub(open) trait IsNotification_BigTextStyle {
  fn as_notification_big_text_style(Self) -> Notification_BigTextStyle
}

///|
pub impl IsNotification_BigTextStyle for Notification_BigTextStyle with fn as_notification_big_text_style(
  self,
) {
  self
}

///|
pub extend Notification_BigTextStyle with IsNotification_BigTextStyle::{
  as_notification_big_text_style,
}

///|
pub impl IsNotification_Style for Notification_BigTextStyle with fn as_notification_style(
  self,
) {
  Notification_Style::from_jobject(self.0)
}

///|
pub extend Notification_BigTextStyle with IsNotification_Style::{
  as_notification_style,
}

///|
pub impl @JavaLang.IsObject for Notification_BigTextStyle with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Notification_BigTextStyle with @JavaLang.IsObject::{as_object}

///|
let m_notification_big_text_style__big_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$BigTextStyle", b"bigText", b"(Ljava/lang/CharSequence;)Landroid/app/Notification$BigTextStyle;",
  false,
)

///|
/// Provide the longer text to be displayed in the big form of the template in place of the content text.
/// Docs: <https://developer.android.com/reference/android/app/Notification.BigTextStyle#bigText(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] Notification_BigTextStyle::big_text(
  self : Notification_BigTextStyle,
  cs : T,
) -> Notification_BigTextStyle? {
  let value = m_notification_big_text_style__big_text.invoke_obj_obj(
    self.0,
    cs.to_char_sequence(),
  )
  match value {
    None => None
    Some(obj) => Some(Notification_BigTextStyle::from_jobject(obj))
  }
}

///|
let m_notification_big_text_style__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$BigTextStyle", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification.BigTextStyle#BigTextStyle()>
pub fn Notification_BigTextStyle::new() -> Notification_BigTextStyle {
  let made = m_notification_big_text_style__new.invoke_new_0()
  match made {
    Some(obj) => Notification_BigTextStyle::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Notification_BigTextStyle::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_notification_big_text_style__new_builder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$BigTextStyle", b"<init>", b"(Landroid/app/Notification$Builder;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification.BigTextStyle#BigTextStyle(android.app.Notification.Builder)>
pub fn[T : IsNotification_Builder] Notification_BigTextStyle::new_builder(
  builder : T,
) -> Notification_BigTextStyle {
  let made = m_notification_big_text_style__new_builder.invoke_new_obj(
    builder.as_notification_builder().as_jobject(),
  )
  match made {
    Some(obj) => Notification_BigTextStyle::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Notification_BigTextStyle::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_notification_big_text_style__set_big_content_title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$BigTextStyle", b"setBigContentTitle", b"(Ljava/lang/CharSequence;)Landroid/app/Notification$BigTextStyle;",
  false,
)

///|
/// Overrides ContentTitle in the big form of the template.
/// Docs: <https://developer.android.com/reference/android/app/Notification.BigTextStyle#setBigContentTitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] Notification_BigTextStyle::set_big_content_title(
  self : Notification_BigTextStyle,
  title : T,
) -> Notification_BigTextStyle? {
  let value = m_notification_big_text_style__set_big_content_title.invoke_obj_obj(
    self.0,
    title.to_char_sequence(),
  )
  match value {
    None => None
    Some(obj) => Some(Notification_BigTextStyle::from_jobject(obj))
  }
}

///|
let m_notification_big_text_style__set_summary_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$BigTextStyle", b"setSummaryText", b"(Ljava/lang/CharSequence;)Landroid/app/Notification$BigTextStyle;",
  false,
)

///|
/// Set the first line of text after the detail section in the big form of the template.
/// Docs: <https://developer.android.com/reference/android/app/Notification.BigTextStyle#setSummaryText(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] Notification_BigTextStyle::set_summary_text(
  self : Notification_BigTextStyle,
  cs : T,
) -> Notification_BigTextStyle? {
  let value = m_notification_big_text_style__set_summary_text.invoke_obj_obj(
    self.0,
    cs.to_char_sequence(),
  )
  match value {
    None => None
    Some(obj) => Some(Notification_BigTextStyle::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Notification_BigTextStyle::cast(
  obj : T,
) -> Notification_BigTextStyle? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Overrides ContentTitle in the big form of the template.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Style#internalSetBigContentTitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] Notification_BigTextStyle::internal_set_big_content_title(
  self : Notification_BigTextStyle,
  title : T,
) -> Unit {
  self.as_notification_style().internal_set_big_content_title(title)
}

///|
/// Set the first line of text after the detail section in the big form of the template.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Style#internalSetSummaryText(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] Notification_BigTextStyle::internal_set_summary_text(
  self : Notification_BigTextStyle,
  cs : T,
) -> Unit {
  self.as_notification_style().internal_set_summary_text(cs)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification.Style#setBuilder(android.app.Notification.Builder)>
pub fn[T : IsNotification_Builder] Notification_BigTextStyle::set_builder(
  self : Notification_BigTextStyle,
  builder : T,
) -> Unit {
  self.as_notification_style().set_builder(builder)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification.Style#checkBuilder()>
pub fn Notification_BigTextStyle::check_builder(
  self : Notification_BigTextStyle,
) -> Unit {
  self.as_notification_style().check_builder()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification.Style#getStandardView(int)>
pub fn Notification_BigTextStyle::get_standard_view(
  self : Notification_BigTextStyle,
  layout_id : Int32,
) -> @AndroidWidget.RemoteViews? {
  self.as_notification_style().get_standard_view(layout_id)
}

///|
/// Calls `android.app.Notification.Builder#build()` on the Builder this Style is attached to.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Style#build()>
pub fn Notification_BigTextStyle::build(
  self : Notification_BigTextStyle,
) -> Notification? {
  self.as_notification_style().build()
}
