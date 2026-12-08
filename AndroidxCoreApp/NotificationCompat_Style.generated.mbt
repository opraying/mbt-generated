///|
/// An object that can apply a rich notification style to a `Notification.Builder` object.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Style>
/// java: androidx.core.app.NotificationCompat$Style
pub struct NotificationCompat_Style(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_Style with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_Style with fn from_jobject(
  obj,
) {
  NotificationCompat_Style(obj)
}

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_Style with fn static_class_name() {
  Some(b"androidx/core/app/NotificationCompat$Style")
}

///|
pub impl Eq for NotificationCompat_Style with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NotificationCompat_Style with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NotificationCompat_Style with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NotificationCompat_Style with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NotificationCompat_Style with Eq::{equal, not_equal}

///|
pub extend NotificationCompat_Style with Hash::{hash_combine, hash}

///|
pub extend NotificationCompat_Style with Show::{output, to_string}

///|
pub impl @debug.Debug for NotificationCompat_Style with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NotificationCompat_Style",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NotificationCompat_Style with @debug.Debug::{to_repr}

///|
pub(open) trait IsNotificationCompat_Style {
  fn as_notification_compat_style(Self) -> NotificationCompat_Style
}

///|
pub impl IsNotificationCompat_Style for NotificationCompat_Style with fn as_notification_compat_style(
  self,
) {
  self
}

///|
pub extend NotificationCompat_Style with IsNotificationCompat_Style::{
  as_notification_compat_style,
}

///|
pub impl @JavaLang.IsObject for NotificationCompat_Style with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NotificationCompat_Style with @JavaLang.IsObject::{as_object}

///|
let f_notification_compat_style__m_builder : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/core/app/NotificationCompat$Style", b"mBuilder", b"Landroidx/core/app/NotificationCompat$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Style#mBuilder>
pub fn NotificationCompat_Style::get_m_builder(
  self : NotificationCompat_Style,
) -> NotificationCompat_Builder? {
  match f_notification_compat_style__m_builder.get_obj(self.0) {
    None => None
    Some(obj) => Some(NotificationCompat_Builder::from_jobject(obj))
  }
}

///|
pub fn NotificationCompat_Style::set_m_builder(
  self : NotificationCompat_Style,
  value : NotificationCompat_Builder,
) -> Unit {
  f_notification_compat_style__m_builder.set_obj(
    self.0,
    Some(value.as_jobject()),
  )
}

///|
let m_notification_compat_style__add_compat_extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Style", b"addCompatExtras", b"(Landroid/os/Bundle;)V",
  false,
)

///|
/// This is called with the extras of the framework `Notification` during the `Builder#build()` process, after apply() has been called.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Style#addCompatExtras(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] NotificationCompat_Style::add_compat_extras(
  self : NotificationCompat_Style,
  extras : T,
) -> Unit {
  m_notification_compat_style__add_compat_extras.invoke_void_obj(
    self.0,
    extras.as_bundle().as_jobject(),
  )
}

///|
let m_notification_compat_style__apply : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Style", b"apply", b"(Landroidx/core/app/NotificationBuilderWithBuilderAccessor;)V",
  false,
)

///|
/// Applies the compat style data to the framework `Notification` in a backwards compatible way.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Style#apply(androidx.core.app.NotificationBuilderWithBuilderAccessor)>
pub fn[T : IsNotificationBuilderWithBuilderAccessor] NotificationCompat_Style::apply(
  self : NotificationCompat_Style,
  builder : T,
) -> Unit {
  m_notification_compat_style__apply.invoke_void_obj(
    self.0,
    builder.as_notification_builder_with_builder_accessor().as_jobject(),
  )
}

///|
let m_notification_compat_style__apply_standard_template : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Style", b"applyStandardTemplate", b"(ZIZ)Landroid/widget/RemoteViews;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Style#applyStandardTemplate(boolean,%20int,%20boolean)>
pub fn NotificationCompat_Style::apply_standard_template(
  self : NotificationCompat_Style,
  show_small_icon : Bool,
  res_id : Int32,
  fit_in1u : Bool,
) -> @AndroidWidget.RemoteViews {
  let args = m_notification_compat_style__apply_standard_template.borrow_args(3)
  args.set_bool(0, show_small_icon)
  args.set_i32(1, res_id)
  args.set_bool(2, fit_in1u)
  let value = m_notification_compat_style__apply_standard_template.invoke_obj(
    self.0,
    args,
  )
  m_notification_compat_style__apply_standard_template.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidWidget.RemoteViews::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidWidget.RemoteViews::from_jobject(obj)
  }
}

///|
let m_notification_compat_style__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Style", b"build", b"()Landroid/app/Notification;",
  false,
)

///|
/// If this Style object has been set on a notification builder, this method will build that notification and return it.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Style#build()>
pub fn NotificationCompat_Style::build(
  self : NotificationCompat_Style,
) -> @AndroidApp.Notification? {
  let value = m_notification_compat_style__build.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidApp.Notification::from_jobject(obj))
  }
}

///|
let m_notification_compat_style__build_into_remote_views : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Style", b"buildIntoRemoteViews", b"(Landroid/widget/RemoteViews;Landroid/widget/RemoteViews;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Style#buildIntoRemoteViews(android.widget.RemoteViews,%20android.widget.RemoteViews)>
pub fn[T0 : @AndroidWidget.IsRemoteViews, T1 : @AndroidWidget.IsRemoteViews] NotificationCompat_Style::build_into_remote_views(
  self : NotificationCompat_Style,
  outer_view : T0,
  inner_view : T1,
) -> Unit {
  m_notification_compat_style__build_into_remote_views.invoke_void_obj_obj(
    self.0,
    outer_view.as_remote_views().as_jobject(),
    inner_view.as_remote_views().as_jobject(),
  )
}

///|
let m_notification_compat_style__class_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Style", b"getClassName", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Style#getClassName()>
pub fn NotificationCompat_Style::class_name(
  self : NotificationCompat_Style,
) -> String? {
  let value = m_notification_compat_style__class_name.invoke_string_0(self.0)
  value
}

///|
let m_notification_compat_style__clear_compat_extra_keys : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Style", b"clearCompatExtraKeys", b"(Landroid/os/Bundle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Style#clearCompatExtraKeys(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] NotificationCompat_Style::clear_compat_extra_keys(
  self : NotificationCompat_Style,
  extras : T,
) -> Unit {
  m_notification_compat_style__clear_compat_extra_keys.invoke_void_obj(
    self.0,
    extras.as_bundle().as_jobject(),
  )
}

///|
let m_notification_compat_style__create_colored_bitmap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Style", b"createColoredBitmap", b"(II)Landroid/graphics/Bitmap;",
  false,
)

///|
/// Create a bitmap using the given icon together with a color filter created from the given color.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Style#createColoredBitmap(int,%20int)>
pub fn NotificationCompat_Style::create_colored_bitmap(
  self : NotificationCompat_Style,
  icon_id : Int32,
  color : Int32,
) -> @AndroidGraphics.Bitmap? {
  let value = m_notification_compat_style__create_colored_bitmap.invoke_obj_i32_i32(
    self.0,
    icon_id,
    color,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Bitmap::from_jobject(obj))
  }
}

///|
let m_notification_compat_style__display_custom_view_inline : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Style", b"displayCustomViewInline", b"()Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Style#displayCustomViewInline()>
pub fn NotificationCompat_Style::display_custom_view_inline(
  self : NotificationCompat_Style,
) -> Bool {
  let value = m_notification_compat_style__display_custom_view_inline.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_notification_compat_style__extract_style_from_notification : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Style", b"extractStyleFromNotification",
  b"(Landroid/app/Notification;)Landroidx/core/app/NotificationCompat$Style;", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Style#extractStyleFromNotification(android.app.Notification)>
pub fn[T : @AndroidApp.IsNotification] NotificationCompat_Style::extract_style_from_notification(
  notification : T,
) -> NotificationCompat_Style? {
  let value = m_notification_compat_style__extract_style_from_notification.invoke_static_obj_obj(
    notification.as_notification().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(NotificationCompat_Style::from_jobject(obj))
  }
}

///|
let m_notification_compat_style__make_big_content_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Style", b"makeBigContentView", b"(Landroidx/core/app/NotificationBuilderWithBuilderAccessor;)Landroid/widget/RemoteViews;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Style#makeBigContentView(androidx.core.app.NotificationBuilderWithBuilderAccessor)>
pub fn[T : IsNotificationBuilderWithBuilderAccessor] NotificationCompat_Style::make_big_content_view(
  self : NotificationCompat_Style,
  builder : T,
) -> @AndroidWidget.RemoteViews? {
  let value = m_notification_compat_style__make_big_content_view.invoke_obj_obj(
    self.0,
    builder.as_notification_builder_with_builder_accessor().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidWidget.RemoteViews::from_jobject(obj))
  }
}

///|
let m_notification_compat_style__make_content_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Style", b"makeContentView", b"(Landroidx/core/app/NotificationBuilderWithBuilderAccessor;)Landroid/widget/RemoteViews;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Style#makeContentView(androidx.core.app.NotificationBuilderWithBuilderAccessor)>
pub fn[T : IsNotificationBuilderWithBuilderAccessor] NotificationCompat_Style::make_content_view(
  self : NotificationCompat_Style,
  builder : T,
) -> @AndroidWidget.RemoteViews? {
  let value = m_notification_compat_style__make_content_view.invoke_obj_obj(
    self.0,
    builder.as_notification_builder_with_builder_accessor().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidWidget.RemoteViews::from_jobject(obj))
  }
}

///|
let m_notification_compat_style__make_heads_up_content_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Style", b"makeHeadsUpContentView", b"(Landroidx/core/app/NotificationBuilderWithBuilderAccessor;)Landroid/widget/RemoteViews;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Style#makeHeadsUpContentView(androidx.core.app.NotificationBuilderWithBuilderAccessor)>
pub fn[T : IsNotificationBuilderWithBuilderAccessor] NotificationCompat_Style::make_heads_up_content_view(
  self : NotificationCompat_Style,
  builder : T,
) -> @AndroidWidget.RemoteViews? {
  let value = m_notification_compat_style__make_heads_up_content_view.invoke_obj_obj(
    self.0,
    builder.as_notification_builder_with_builder_accessor().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidWidget.RemoteViews::from_jobject(obj))
  }
}

///|
let m_notification_compat_style__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Style", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Style#Style()>
pub fn NotificationCompat_Style::new() -> NotificationCompat_Style {
  let made = m_notification_compat_style__new.invoke_new_0()
  match made {
    Some(obj) => NotificationCompat_Style::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Style::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_notification_compat_style__restore_from_compat_extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Style", b"restoreFromCompatExtras", b"(Landroid/os/Bundle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Style#restoreFromCompatExtras(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] NotificationCompat_Style::restore_from_compat_extras(
  self : NotificationCompat_Style,
  extras : T,
) -> Unit {
  m_notification_compat_style__restore_from_compat_extras.invoke_void_obj(
    self.0,
    extras.as_bundle().as_jobject(),
  )
}

///|
let m_notification_compat_style__set_builder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Style", b"setBuilder", b"(Landroidx/core/app/NotificationCompat$Builder;)V",
  false,
)

///|
/// Link this rich notification style with a notification builder.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Style#setBuilder(androidx.core.app.NotificationCompat.Builder)>
pub fn[T : IsNotificationCompat_Builder] NotificationCompat_Style::set_builder(
  self : NotificationCompat_Style,
  builder : T,
) -> Unit {
  m_notification_compat_style__set_builder.invoke_void_obj(
    self.0,
    builder.as_notification_compat_builder().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] NotificationCompat_Style::cast(
  obj : T,
) -> NotificationCompat_Style? {
  @JniRuntime.cast(obj.as_jobject())
}
