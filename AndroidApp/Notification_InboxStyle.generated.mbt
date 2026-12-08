///|
/// Helper class for generating large-format notifications that include a list of (up to 5) strings.
/// Docs: <https://developer.android.com/reference/android/app/Notification.InboxStyle>
/// java: android.app.Notification$InboxStyle
pub struct Notification_InboxStyle(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Notification_InboxStyle with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Notification_InboxStyle with fn from_jobject(
  obj,
) {
  Notification_InboxStyle(obj)
}

///|
pub impl @JniRuntime.JavaObject for Notification_InboxStyle with fn static_class_name() {
  Some(b"android/app/Notification$InboxStyle")
}

///|
pub impl Eq for Notification_InboxStyle with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Notification_InboxStyle with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Notification_InboxStyle with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Notification_InboxStyle with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Notification_InboxStyle with Eq::{equal, not_equal}

///|
pub extend Notification_InboxStyle with Hash::{hash_combine, hash}

///|
pub extend Notification_InboxStyle with Show::{output, to_string}

///|
pub impl @debug.Debug for Notification_InboxStyle with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Notification_InboxStyle",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Notification_InboxStyle with @debug.Debug::{to_repr}

///|
pub(open) trait IsNotification_InboxStyle {
  fn as_notification_inbox_style(Self) -> Notification_InboxStyle
}

///|
pub impl IsNotification_InboxStyle for Notification_InboxStyle with fn as_notification_inbox_style(
  self,
) {
  self
}

///|
pub extend Notification_InboxStyle with IsNotification_InboxStyle::{
  as_notification_inbox_style,
}

///|
pub impl IsNotification_Style for Notification_InboxStyle with fn as_notification_style(
  self,
) {
  Notification_Style::from_jobject(self.0)
}

///|
pub extend Notification_InboxStyle with IsNotification_Style::{
  as_notification_style,
}

///|
pub impl @JavaLang.IsObject for Notification_InboxStyle with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Notification_InboxStyle with @JavaLang.IsObject::{as_object}

///|
let m_notification_inbox_style__add_line : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$InboxStyle", b"addLine", b"(Ljava/lang/CharSequence;)Landroid/app/Notification$InboxStyle;",
  false,
)

///|
/// Append a line to the digest section of the Inbox notification.
/// Docs: <https://developer.android.com/reference/android/app/Notification.InboxStyle#addLine(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] Notification_InboxStyle::add_line(
  self : Notification_InboxStyle,
  cs : T,
) -> Notification_InboxStyle? {
  let value = m_notification_inbox_style__add_line.invoke_obj_obj(
    self.0,
    cs.to_char_sequence(),
  )
  match value {
    None => None
    Some(obj) => Some(Notification_InboxStyle::from_jobject(obj))
  }
}

///|
let m_notification_inbox_style__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$InboxStyle", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification.InboxStyle#InboxStyle()>
pub fn Notification_InboxStyle::new() -> Notification_InboxStyle {
  let made = m_notification_inbox_style__new.invoke_new_0()
  match made {
    Some(obj) => Notification_InboxStyle::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Notification_InboxStyle::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_notification_inbox_style__new_builder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$InboxStyle", b"<init>", b"(Landroid/app/Notification$Builder;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification.InboxStyle#InboxStyle(android.app.Notification.Builder)>
pub fn[T : IsNotification_Builder] Notification_InboxStyle::new_builder(
  builder : T,
) -> Notification_InboxStyle {
  let made = m_notification_inbox_style__new_builder.invoke_new_obj(
    builder.as_notification_builder().as_jobject(),
  )
  match made {
    Some(obj) => Notification_InboxStyle::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Notification_InboxStyle::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_notification_inbox_style__set_big_content_title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$InboxStyle", b"setBigContentTitle", b"(Ljava/lang/CharSequence;)Landroid/app/Notification$InboxStyle;",
  false,
)

///|
/// Overrides ContentTitle in the big form of the template.
/// Docs: <https://developer.android.com/reference/android/app/Notification.InboxStyle#setBigContentTitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] Notification_InboxStyle::set_big_content_title(
  self : Notification_InboxStyle,
  title : T,
) -> Notification_InboxStyle? {
  let value = m_notification_inbox_style__set_big_content_title.invoke_obj_obj(
    self.0,
    title.to_char_sequence(),
  )
  match value {
    None => None
    Some(obj) => Some(Notification_InboxStyle::from_jobject(obj))
  }
}

///|
let m_notification_inbox_style__set_summary_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$InboxStyle", b"setSummaryText", b"(Ljava/lang/CharSequence;)Landroid/app/Notification$InboxStyle;",
  false,
)

///|
/// Set the first line of text after the detail section in the big form of the template.
/// Docs: <https://developer.android.com/reference/android/app/Notification.InboxStyle#setSummaryText(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] Notification_InboxStyle::set_summary_text(
  self : Notification_InboxStyle,
  cs : T,
) -> Notification_InboxStyle? {
  let value = m_notification_inbox_style__set_summary_text.invoke_obj_obj(
    self.0,
    cs.to_char_sequence(),
  )
  match value {
    None => None
    Some(obj) => Some(Notification_InboxStyle::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Notification_InboxStyle::cast(
  obj : T,
) -> Notification_InboxStyle? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Overrides ContentTitle in the big form of the template.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Style#internalSetBigContentTitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] Notification_InboxStyle::internal_set_big_content_title(
  self : Notification_InboxStyle,
  title : T,
) -> Unit {
  self.as_notification_style().internal_set_big_content_title(title)
}

///|
/// Set the first line of text after the detail section in the big form of the template.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Style#internalSetSummaryText(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] Notification_InboxStyle::internal_set_summary_text(
  self : Notification_InboxStyle,
  cs : T,
) -> Unit {
  self.as_notification_style().internal_set_summary_text(cs)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification.Style#setBuilder(android.app.Notification.Builder)>
pub fn[T : IsNotification_Builder] Notification_InboxStyle::set_builder(
  self : Notification_InboxStyle,
  builder : T,
) -> Unit {
  self.as_notification_style().set_builder(builder)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification.Style#checkBuilder()>
pub fn Notification_InboxStyle::check_builder(
  self : Notification_InboxStyle,
) -> Unit {
  self.as_notification_style().check_builder()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification.Style#getStandardView(int)>
pub fn Notification_InboxStyle::get_standard_view(
  self : Notification_InboxStyle,
  layout_id : Int32,
) -> @AndroidWidget.RemoteViews? {
  self.as_notification_style().get_standard_view(layout_id)
}

///|
/// Calls `android.app.Notification.Builder#build()` on the Builder this Style is attached to.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Style#build()>
pub fn Notification_InboxStyle::build(
  self : Notification_InboxStyle,
) -> Notification? {
  self.as_notification_style().build()
}
