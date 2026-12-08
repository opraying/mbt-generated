///|
/// An object that can apply a rich notification style to a `Notification.Builder` object.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Style>
/// java: android.app.Notification$Style
pub struct Notification_Style(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Notification_Style with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Notification_Style with fn from_jobject(obj) {
  Notification_Style(obj)
}

///|
pub impl @JniRuntime.JavaObject for Notification_Style with fn static_class_name() {
  Some(b"android/app/Notification$Style")
}

///|
pub impl Eq for Notification_Style with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Notification_Style with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Notification_Style with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Notification_Style with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Notification_Style with Eq::{equal, not_equal}

///|
pub extend Notification_Style with Hash::{hash_combine, hash}

///|
pub extend Notification_Style with Show::{output, to_string}

///|
pub impl @debug.Debug for Notification_Style with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Notification_Style",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Notification_Style with @debug.Debug::{to_repr}

///|
pub(open) trait IsNotification_Style {
  fn as_notification_style(Self) -> Notification_Style
}

///|
pub impl IsNotification_Style for Notification_Style with fn as_notification_style(
  self,
) {
  self
}

///|
pub extend Notification_Style with IsNotification_Style::{as_notification_style}

///|
pub impl @JavaLang.IsObject for Notification_Style with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Notification_Style with @JavaLang.IsObject::{as_object}

///|
let f_notification_style__m_builder : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/Notification$Style", b"mBuilder", b"Landroid/app/Notification$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification.Style#mBuilder>
pub fn Notification_Style::get_m_builder(
  self : Notification_Style,
) -> Notification_Builder? {
  match f_notification_style__m_builder.get_obj(self.0) {
    None => None
    Some(obj) => Some(Notification_Builder::from_jobject(obj))
  }
}

///|
pub fn Notification_Style::set_m_builder(
  self : Notification_Style,
  value : Notification_Builder,
) -> Unit {
  f_notification_style__m_builder.set_obj(self.0, Some(value.as_jobject()))
}

///|
let m_notification_style__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Style", b"build", b"()Landroid/app/Notification;", false,
)

///|
/// Calls `android.app.Notification.Builder#build()` on the Builder this Style is attached to.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Style#build()>
pub fn Notification_Style::build(self : Notification_Style) -> Notification? {
  let value = m_notification_style__build.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Notification::from_jobject(obj))
  }
}

///|
let m_notification_style__check_builder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Style", b"checkBuilder", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification.Style#checkBuilder()>
pub fn Notification_Style::check_builder(self : Notification_Style) -> Unit {
  m_notification_style__check_builder.invoke_void_0(self.0)
}

///|
let m_notification_style__get_standard_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Style", b"getStandardView", b"(I)Landroid/widget/RemoteViews;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification.Style#getStandardView(int)>
pub fn Notification_Style::get_standard_view(
  self : Notification_Style,
  layout_id : Int32,
) -> @AndroidWidget.RemoteViews? {
  let value = m_notification_style__get_standard_view.invoke_obj_i32(
    self.0,
    layout_id,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidWidget.RemoteViews::from_jobject(obj))
  }
}

///|
let m_notification_style__internal_set_big_content_title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Style", b"internalSetBigContentTitle", b"(Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Overrides ContentTitle in the big form of the template.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Style#internalSetBigContentTitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] Notification_Style::internal_set_big_content_title(
  self : Notification_Style,
  title : T,
) -> Unit {
  m_notification_style__internal_set_big_content_title.invoke_void_obj(
    self.0,
    title.to_char_sequence(),
  )
}

///|
let m_notification_style__internal_set_summary_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Style", b"internalSetSummaryText", b"(Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Set the first line of text after the detail section in the big form of the template.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Style#internalSetSummaryText(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] Notification_Style::internal_set_summary_text(
  self : Notification_Style,
  cs : T,
) -> Unit {
  m_notification_style__internal_set_summary_text.invoke_void_obj(
    self.0,
    cs.to_char_sequence(),
  )
}

///|
let m_notification_style__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Style", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification.Style#Style()>
pub fn Notification_Style::new() -> Notification_Style {
  let made = m_notification_style__new.invoke_new_0()
  match made {
    Some(obj) => Notification_Style::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Notification_Style::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_notification_style__set_builder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Style", b"setBuilder", b"(Landroid/app/Notification$Builder;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification.Style#setBuilder(android.app.Notification.Builder)>
pub fn[T : IsNotification_Builder] Notification_Style::set_builder(
  self : Notification_Style,
  builder : T,
) -> Unit {
  m_notification_style__set_builder.invoke_void_obj(
    self.0,
    builder.as_notification_builder().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] Notification_Style::cast(
  obj : T,
) -> Notification_Style? {
  @JniRuntime.cast(obj.as_jobject())
}
