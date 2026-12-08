///|
/// Helper class for generating large-format notifications that include a list of (up to 5) strings.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.InboxStyle>
/// java: androidx.core.app.NotificationCompat$InboxStyle
pub struct NotificationCompat_InboxStyle(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_InboxStyle with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_InboxStyle with fn from_jobject(
  obj,
) {
  NotificationCompat_InboxStyle(obj)
}

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_InboxStyle with fn static_class_name() {
  Some(b"androidx/core/app/NotificationCompat$InboxStyle")
}

///|
pub impl Eq for NotificationCompat_InboxStyle with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NotificationCompat_InboxStyle with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NotificationCompat_InboxStyle with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NotificationCompat_InboxStyle with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NotificationCompat_InboxStyle with Eq::{equal, not_equal}

///|
pub extend NotificationCompat_InboxStyle with Hash::{hash_combine, hash}

///|
pub extend NotificationCompat_InboxStyle with Show::{output, to_string}

///|
pub impl @debug.Debug for NotificationCompat_InboxStyle with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NotificationCompat_InboxStyle",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NotificationCompat_InboxStyle with @debug.Debug::{to_repr}

///|
pub(open) trait IsNotificationCompat_InboxStyle {
  fn as_notification_compat_inbox_style(Self) -> NotificationCompat_InboxStyle
}

///|
pub impl IsNotificationCompat_InboxStyle for NotificationCompat_InboxStyle with fn as_notification_compat_inbox_style(
  self,
) {
  self
}

///|
pub extend NotificationCompat_InboxStyle with IsNotificationCompat_InboxStyle::{
  as_notification_compat_inbox_style,
}

///|
pub impl IsNotificationCompat_Style for NotificationCompat_InboxStyle with fn as_notification_compat_style(
  self,
) {
  NotificationCompat_Style::from_jobject(self.0)
}

///|
pub extend NotificationCompat_InboxStyle with IsNotificationCompat_Style::{
  as_notification_compat_style,
}

///|
pub impl @JavaLang.IsObject for NotificationCompat_InboxStyle with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NotificationCompat_InboxStyle with @JavaLang.IsObject::{as_object}

///|
let m_notification_compat_inbox_style__add_line : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$InboxStyle", b"addLine", b"(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$InboxStyle;",
  false,
)

///|
/// Append a line to the digest section of the Inbox notification.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.InboxStyle#addLine(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] NotificationCompat_InboxStyle::add_line(
  self : NotificationCompat_InboxStyle,
  cs : T,
) -> NotificationCompat_InboxStyle {
  let value = m_notification_compat_inbox_style__add_line.invoke_obj_obj(
    self.0,
    cs.to_char_sequence(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_InboxStyle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_InboxStyle::from_jobject(obj)
  }
}

///|
let m_notification_compat_inbox_style__apply : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$InboxStyle", b"apply", b"(Landroidx/core/app/NotificationBuilderWithBuilderAccessor;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.InboxStyle#apply(androidx.core.app.NotificationBuilderWithBuilderAccessor)>
pub fn[T : IsNotificationBuilderWithBuilderAccessor] NotificationCompat_InboxStyle::apply(
  self : NotificationCompat_InboxStyle,
  builder : T,
) -> Unit {
  m_notification_compat_inbox_style__apply.invoke_void_obj(
    self.0,
    builder.as_notification_builder_with_builder_accessor().as_jobject(),
  )
}

///|
let m_notification_compat_inbox_style__class_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$InboxStyle", b"getClassName", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.InboxStyle#getClassName()>
pub fn NotificationCompat_InboxStyle::class_name(
  self : NotificationCompat_InboxStyle,
) -> String {
  let value = m_notification_compat_inbox_style__class_name.invoke_string_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_notification_compat_inbox_style__clear_compat_extra_keys : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$InboxStyle", b"clearCompatExtraKeys", b"(Landroid/os/Bundle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.InboxStyle#clearCompatExtraKeys(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] NotificationCompat_InboxStyle::clear_compat_extra_keys(
  self : NotificationCompat_InboxStyle,
  extras : T,
) -> Unit {
  m_notification_compat_inbox_style__clear_compat_extra_keys.invoke_void_obj(
    self.0,
    extras.as_bundle().as_jobject(),
  )
}

///|
let m_notification_compat_inbox_style__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$InboxStyle", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.InboxStyle#InboxStyle()>
pub fn NotificationCompat_InboxStyle::new() -> NotificationCompat_InboxStyle {
  let made = m_notification_compat_inbox_style__new.invoke_new_0()
  match made {
    Some(obj) => NotificationCompat_InboxStyle::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_InboxStyle::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_notification_compat_inbox_style__new_builder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$InboxStyle", b"<init>", b"(Landroidx/core/app/NotificationCompat$Builder;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.InboxStyle#InboxStyle(androidx.core.app.NotificationCompat.Builder)>
pub fn[T : IsNotificationCompat_Builder] NotificationCompat_InboxStyle::new_builder(
  builder : T,
) -> NotificationCompat_InboxStyle {
  let made = m_notification_compat_inbox_style__new_builder.invoke_new_obj(
    builder.as_notification_compat_builder().as_jobject(),
  )
  match made {
    Some(obj) => NotificationCompat_InboxStyle::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_InboxStyle::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_notification_compat_inbox_style__restore_from_compat_extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$InboxStyle", b"restoreFromCompatExtras",
  b"(Landroid/os/Bundle;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.InboxStyle#restoreFromCompatExtras(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] NotificationCompat_InboxStyle::restore_from_compat_extras(
  self : NotificationCompat_InboxStyle,
  extras : T,
) -> Unit {
  m_notification_compat_inbox_style__restore_from_compat_extras.invoke_void_obj(
    self.0,
    extras.as_bundle().as_jobject(),
  )
}

///|
let m_notification_compat_inbox_style__set_big_content_title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$InboxStyle", b"setBigContentTitle", b"(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$InboxStyle;",
  false,
)

///|
/// Overrides ContentTitle in the big form of the template.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.InboxStyle#setBigContentTitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] NotificationCompat_InboxStyle::set_big_content_title(
  self : NotificationCompat_InboxStyle,
  title : T,
) -> NotificationCompat_InboxStyle {
  let value = m_notification_compat_inbox_style__set_big_content_title.invoke_obj_obj(
    self.0,
    title.to_char_sequence(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_InboxStyle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_InboxStyle::from_jobject(obj)
  }
}

///|
let m_notification_compat_inbox_style__set_summary_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$InboxStyle", b"setSummaryText", b"(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$InboxStyle;",
  false,
)

///|
/// Set the first line of text after the detail section in the big form of the template.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.InboxStyle#setSummaryText(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] NotificationCompat_InboxStyle::set_summary_text(
  self : NotificationCompat_InboxStyle,
  cs : T,
) -> NotificationCompat_InboxStyle {
  let value = m_notification_compat_inbox_style__set_summary_text.invoke_obj_obj(
    self.0,
    cs.to_char_sequence(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_InboxStyle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_InboxStyle::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] NotificationCompat_InboxStyle::cast(
  obj : T,
) -> NotificationCompat_InboxStyle? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Link this rich notification style with a notification builder.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Style#setBuilder(androidx.core.app.NotificationCompat.Builder)>
pub fn[T : IsNotificationCompat_Builder] NotificationCompat_InboxStyle::set_builder(
  self : NotificationCompat_InboxStyle,
  builder : T,
) -> Unit {
  self.as_notification_compat_style().set_builder(builder)
}

///|
/// If this Style object has been set on a notification builder, this method will build that notification and return it.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Style#build()>
pub fn NotificationCompat_InboxStyle::build(
  self : NotificationCompat_InboxStyle,
) -> @AndroidApp.Notification? {
  self.as_notification_compat_style().build()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Style#displayCustomViewInline()>
pub fn NotificationCompat_InboxStyle::display_custom_view_inline(
  self : NotificationCompat_InboxStyle,
) -> Bool {
  self.as_notification_compat_style().display_custom_view_inline()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Style#makeContentView(androidx.core.app.NotificationBuilderWithBuilderAccessor)>
pub fn[T : IsNotificationBuilderWithBuilderAccessor] NotificationCompat_InboxStyle::make_content_view(
  self : NotificationCompat_InboxStyle,
  builder : T,
) -> @AndroidWidget.RemoteViews? {
  self.as_notification_compat_style().make_content_view(builder)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Style#makeBigContentView(androidx.core.app.NotificationBuilderWithBuilderAccessor)>
pub fn[T : IsNotificationBuilderWithBuilderAccessor] NotificationCompat_InboxStyle::make_big_content_view(
  self : NotificationCompat_InboxStyle,
  builder : T,
) -> @AndroidWidget.RemoteViews? {
  self.as_notification_compat_style().make_big_content_view(builder)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Style#makeHeadsUpContentView(androidx.core.app.NotificationBuilderWithBuilderAccessor)>
pub fn[T : IsNotificationBuilderWithBuilderAccessor] NotificationCompat_InboxStyle::make_heads_up_content_view(
  self : NotificationCompat_InboxStyle,
  builder : T,
) -> @AndroidWidget.RemoteViews? {
  self.as_notification_compat_style().make_heads_up_content_view(builder)
}

///|
/// This is called with the extras of the framework `Notification` during the `Builder#build()` process, after apply() has been called.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Style#addCompatExtras(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] NotificationCompat_InboxStyle::add_compat_extras(
  self : NotificationCompat_InboxStyle,
  extras : T,
) -> Unit {
  self.as_notification_compat_style().add_compat_extras(extras)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Style#applyStandardTemplate(boolean,%20int,%20boolean)>
pub fn NotificationCompat_InboxStyle::apply_standard_template(
  self : NotificationCompat_InboxStyle,
  show_small_icon : Bool,
  res_id : Int32,
  fit_in1u : Bool,
) -> @AndroidWidget.RemoteViews {
  self
  .as_notification_compat_style()
  .apply_standard_template(show_small_icon, res_id, fit_in1u)
}

///|
/// Create a bitmap using the given icon together with a color filter created from the given color.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Style#createColoredBitmap(int,%20int)>
pub fn NotificationCompat_InboxStyle::create_colored_bitmap(
  self : NotificationCompat_InboxStyle,
  icon_id : Int32,
  color : Int32,
) -> @AndroidGraphics.Bitmap? {
  self.as_notification_compat_style().create_colored_bitmap(icon_id, color)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Style#buildIntoRemoteViews(android.widget.RemoteViews,%20android.widget.RemoteViews)>
pub fn[T0 : @AndroidWidget.IsRemoteViews, T1 : @AndroidWidget.IsRemoteViews] NotificationCompat_InboxStyle::build_into_remote_views(
  self : NotificationCompat_InboxStyle,
  outer_view : T0,
  inner_view : T1,
) -> Unit {
  self
  .as_notification_compat_style()
  .build_into_remote_views(outer_view, inner_view)
}
