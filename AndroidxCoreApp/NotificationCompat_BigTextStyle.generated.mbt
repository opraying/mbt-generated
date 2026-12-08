///|
/// Helper class for generating large-format notifications that include a lot of text.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.BigTextStyle>
/// java: androidx.core.app.NotificationCompat$BigTextStyle
pub struct NotificationCompat_BigTextStyle(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_BigTextStyle with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_BigTextStyle with fn from_jobject(
  obj,
) {
  NotificationCompat_BigTextStyle(obj)
}

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_BigTextStyle with fn static_class_name() {
  Some(b"androidx/core/app/NotificationCompat$BigTextStyle")
}

///|
pub impl Eq for NotificationCompat_BigTextStyle with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NotificationCompat_BigTextStyle with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NotificationCompat_BigTextStyle with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NotificationCompat_BigTextStyle with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NotificationCompat_BigTextStyle with Eq::{equal, not_equal}

///|
pub extend NotificationCompat_BigTextStyle with Hash::{hash_combine, hash}

///|
pub extend NotificationCompat_BigTextStyle with Show::{output, to_string}

///|
pub impl @debug.Debug for NotificationCompat_BigTextStyle with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NotificationCompat_BigTextStyle",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NotificationCompat_BigTextStyle with @debug.Debug::{to_repr}

///|
pub(open) trait IsNotificationCompat_BigTextStyle {
  fn as_notification_compat_big_text_style(Self) -> NotificationCompat_BigTextStyle
}

///|
pub impl IsNotificationCompat_BigTextStyle for NotificationCompat_BigTextStyle with fn as_notification_compat_big_text_style(
  self,
) {
  self
}

///|
pub extend NotificationCompat_BigTextStyle with IsNotificationCompat_BigTextStyle::{
  as_notification_compat_big_text_style,
}

///|
pub impl IsNotificationCompat_Style for NotificationCompat_BigTextStyle with fn as_notification_compat_style(
  self,
) {
  NotificationCompat_Style::from_jobject(self.0)
}

///|
pub extend NotificationCompat_BigTextStyle with IsNotificationCompat_Style::{
  as_notification_compat_style,
}

///|
pub impl @JavaLang.IsObject for NotificationCompat_BigTextStyle with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NotificationCompat_BigTextStyle with @JavaLang.IsObject::{as_object}

///|
let m_notification_compat_big_text_style__add_compat_extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$BigTextStyle", b"addCompatExtras", b"(Landroid/os/Bundle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.BigTextStyle#addCompatExtras(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] NotificationCompat_BigTextStyle::add_compat_extras(
  self : NotificationCompat_BigTextStyle,
  extras : T,
) -> Unit {
  m_notification_compat_big_text_style__add_compat_extras.invoke_void_obj(
    self.0,
    extras.as_bundle().as_jobject(),
  )
}

///|
let m_notification_compat_big_text_style__apply : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$BigTextStyle", b"apply", b"(Landroidx/core/app/NotificationBuilderWithBuilderAccessor;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.BigTextStyle#apply(androidx.core.app.NotificationBuilderWithBuilderAccessor)>
pub fn[T : IsNotificationBuilderWithBuilderAccessor] NotificationCompat_BigTextStyle::apply(
  self : NotificationCompat_BigTextStyle,
  builder : T,
) -> Unit {
  m_notification_compat_big_text_style__apply.invoke_void_obj(
    self.0,
    builder.as_notification_builder_with_builder_accessor().as_jobject(),
  )
}

///|
let m_notification_compat_big_text_style__big_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$BigTextStyle", b"bigText", b"(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$BigTextStyle;",
  false,
)

///|
/// Provide the longer text to be displayed in the big form of the template in place of the content text.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.BigTextStyle#bigText(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] NotificationCompat_BigTextStyle::big_text(
  self : NotificationCompat_BigTextStyle,
  cs : T,
) -> NotificationCompat_BigTextStyle {
  let value = m_notification_compat_big_text_style__big_text.invoke_obj_obj(
    self.0,
    cs.to_char_sequence(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_BigTextStyle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_BigTextStyle::from_jobject(obj)
  }
}

///|
let m_notification_compat_big_text_style__class_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$BigTextStyle", b"getClassName", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.BigTextStyle#getClassName()>
pub fn NotificationCompat_BigTextStyle::class_name(
  self : NotificationCompat_BigTextStyle,
) -> String {
  let value = m_notification_compat_big_text_style__class_name.invoke_string_0(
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
let m_notification_compat_big_text_style__clear_compat_extra_keys : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$BigTextStyle", b"clearCompatExtraKeys",
  b"(Landroid/os/Bundle;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.BigTextStyle#clearCompatExtraKeys(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] NotificationCompat_BigTextStyle::clear_compat_extra_keys(
  self : NotificationCompat_BigTextStyle,
  extras : T,
) -> Unit {
  m_notification_compat_big_text_style__clear_compat_extra_keys.invoke_void_obj(
    self.0,
    extras.as_bundle().as_jobject(),
  )
}

///|
let m_notification_compat_big_text_style__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$BigTextStyle", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.BigTextStyle#BigTextStyle()>
pub fn NotificationCompat_BigTextStyle::new() -> NotificationCompat_BigTextStyle {
  let made = m_notification_compat_big_text_style__new.invoke_new_0()
  match made {
    Some(obj) => NotificationCompat_BigTextStyle::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_BigTextStyle::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_notification_compat_big_text_style__new_builder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$BigTextStyle", b"<init>", b"(Landroidx/core/app/NotificationCompat$Builder;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.BigTextStyle#BigTextStyle(androidx.core.app.NotificationCompat.Builder)>
pub fn[T : IsNotificationCompat_Builder] NotificationCompat_BigTextStyle::new_builder(
  builder : T,
) -> NotificationCompat_BigTextStyle {
  let made = m_notification_compat_big_text_style__new_builder.invoke_new_obj(
    builder.as_notification_compat_builder().as_jobject(),
  )
  match made {
    Some(obj) => NotificationCompat_BigTextStyle::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_BigTextStyle::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_notification_compat_big_text_style__restore_from_compat_extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$BigTextStyle", b"restoreFromCompatExtras",
  b"(Landroid/os/Bundle;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.BigTextStyle#restoreFromCompatExtras(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] NotificationCompat_BigTextStyle::restore_from_compat_extras(
  self : NotificationCompat_BigTextStyle,
  extras : T,
) -> Unit {
  m_notification_compat_big_text_style__restore_from_compat_extras.invoke_void_obj(
    self.0,
    extras.as_bundle().as_jobject(),
  )
}

///|
let m_notification_compat_big_text_style__set_big_content_title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$BigTextStyle", b"setBigContentTitle", b"(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$BigTextStyle;",
  false,
)

///|
/// Overrides ContentTitle in the big form of the template.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.BigTextStyle#setBigContentTitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] NotificationCompat_BigTextStyle::set_big_content_title(
  self : NotificationCompat_BigTextStyle,
  title : T,
) -> NotificationCompat_BigTextStyle {
  let value = m_notification_compat_big_text_style__set_big_content_title.invoke_obj_obj(
    self.0,
    title.to_char_sequence(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_BigTextStyle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_BigTextStyle::from_jobject(obj)
  }
}

///|
let m_notification_compat_big_text_style__set_summary_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$BigTextStyle", b"setSummaryText", b"(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$BigTextStyle;",
  false,
)

///|
/// Set the first line of text after the detail section in the big form of the template.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.BigTextStyle#setSummaryText(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] NotificationCompat_BigTextStyle::set_summary_text(
  self : NotificationCompat_BigTextStyle,
  cs : T,
) -> NotificationCompat_BigTextStyle {
  let value = m_notification_compat_big_text_style__set_summary_text.invoke_obj_obj(
    self.0,
    cs.to_char_sequence(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_BigTextStyle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_BigTextStyle::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] NotificationCompat_BigTextStyle::cast(
  obj : T,
) -> NotificationCompat_BigTextStyle? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Link this rich notification style with a notification builder.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Style#setBuilder(androidx.core.app.NotificationCompat.Builder)>
pub fn[T : IsNotificationCompat_Builder] NotificationCompat_BigTextStyle::set_builder(
  self : NotificationCompat_BigTextStyle,
  builder : T,
) -> Unit {
  self.as_notification_compat_style().set_builder(builder)
}

///|
/// If this Style object has been set on a notification builder, this method will build that notification and return it.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Style#build()>
pub fn NotificationCompat_BigTextStyle::build(
  self : NotificationCompat_BigTextStyle,
) -> @AndroidApp.Notification? {
  self.as_notification_compat_style().build()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Style#displayCustomViewInline()>
pub fn NotificationCompat_BigTextStyle::display_custom_view_inline(
  self : NotificationCompat_BigTextStyle,
) -> Bool {
  self.as_notification_compat_style().display_custom_view_inline()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Style#makeContentView(androidx.core.app.NotificationBuilderWithBuilderAccessor)>
pub fn[T : IsNotificationBuilderWithBuilderAccessor] NotificationCompat_BigTextStyle::make_content_view(
  self : NotificationCompat_BigTextStyle,
  builder : T,
) -> @AndroidWidget.RemoteViews? {
  self.as_notification_compat_style().make_content_view(builder)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Style#makeBigContentView(androidx.core.app.NotificationBuilderWithBuilderAccessor)>
pub fn[T : IsNotificationBuilderWithBuilderAccessor] NotificationCompat_BigTextStyle::make_big_content_view(
  self : NotificationCompat_BigTextStyle,
  builder : T,
) -> @AndroidWidget.RemoteViews? {
  self.as_notification_compat_style().make_big_content_view(builder)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Style#makeHeadsUpContentView(androidx.core.app.NotificationBuilderWithBuilderAccessor)>
pub fn[T : IsNotificationBuilderWithBuilderAccessor] NotificationCompat_BigTextStyle::make_heads_up_content_view(
  self : NotificationCompat_BigTextStyle,
  builder : T,
) -> @AndroidWidget.RemoteViews? {
  self.as_notification_compat_style().make_heads_up_content_view(builder)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Style#applyStandardTemplate(boolean,%20int,%20boolean)>
pub fn NotificationCompat_BigTextStyle::apply_standard_template(
  self : NotificationCompat_BigTextStyle,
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
pub fn NotificationCompat_BigTextStyle::create_colored_bitmap(
  self : NotificationCompat_BigTextStyle,
  icon_id : Int32,
  color : Int32,
) -> @AndroidGraphics.Bitmap? {
  self.as_notification_compat_style().create_colored_bitmap(icon_id, color)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Style#buildIntoRemoteViews(android.widget.RemoteViews,%20android.widget.RemoteViews)>
pub fn[T0 : @AndroidWidget.IsRemoteViews, T1 : @AndroidWidget.IsRemoteViews] NotificationCompat_BigTextStyle::build_into_remote_views(
  self : NotificationCompat_BigTextStyle,
  outer_view : T0,
  inner_view : T1,
) -> Unit {
  self
  .as_notification_compat_style()
  .build_into_remote_views(outer_view, inner_view)
}
