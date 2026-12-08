///|
/// Notification style for custom views that are decorated by the system.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.DecoratedCustomViewStyle>
/// java: androidx.core.app.NotificationCompat$DecoratedCustomViewStyle
pub struct NotificationCompat_DecoratedCustomViewStyle(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_DecoratedCustomViewStyle with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_DecoratedCustomViewStyle with fn from_jobject(
  obj,
) {
  NotificationCompat_DecoratedCustomViewStyle(obj)
}

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_DecoratedCustomViewStyle with fn static_class_name() {
  Some(b"androidx/core/app/NotificationCompat$DecoratedCustomViewStyle")
}

///|
pub impl Eq for NotificationCompat_DecoratedCustomViewStyle with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for NotificationCompat_DecoratedCustomViewStyle with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NotificationCompat_DecoratedCustomViewStyle with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NotificationCompat_DecoratedCustomViewStyle with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NotificationCompat_DecoratedCustomViewStyle with Eq::{
  equal,
  not_equal,
}

///|
pub extend NotificationCompat_DecoratedCustomViewStyle with Hash::{
  hash_combine,
  hash,
}

///|
pub extend NotificationCompat_DecoratedCustomViewStyle with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for NotificationCompat_DecoratedCustomViewStyle with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "NotificationCompat_DecoratedCustomViewStyle",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NotificationCompat_DecoratedCustomViewStyle with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsNotificationCompat_DecoratedCustomViewStyle {
  fn as_notification_compat_decorated_custom_view_style(Self) -> NotificationCompat_DecoratedCustomViewStyle
}

///|
pub impl IsNotificationCompat_DecoratedCustomViewStyle for NotificationCompat_DecoratedCustomViewStyle with fn as_notification_compat_decorated_custom_view_style(
  self,
) {
  self
}

///|
pub extend NotificationCompat_DecoratedCustomViewStyle with IsNotificationCompat_DecoratedCustomViewStyle::{
  as_notification_compat_decorated_custom_view_style,
}

///|
pub impl IsNotificationCompat_Style for NotificationCompat_DecoratedCustomViewStyle with fn as_notification_compat_style(
  self,
) {
  NotificationCompat_Style::from_jobject(self.0)
}

///|
pub extend NotificationCompat_DecoratedCustomViewStyle with IsNotificationCompat_Style::{
  as_notification_compat_style,
}

///|
pub impl @JavaLang.IsObject for NotificationCompat_DecoratedCustomViewStyle with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NotificationCompat_DecoratedCustomViewStyle with @JavaLang.IsObject::{
  as_object,
}

///|
let m_notification_compat_decorated_custom_view_style__apply : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$DecoratedCustomViewStyle", b"apply", b"(Landroidx/core/app/NotificationBuilderWithBuilderAccessor;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.DecoratedCustomViewStyle#apply(androidx.core.app.NotificationBuilderWithBuilderAccessor)>
pub fn[T : IsNotificationBuilderWithBuilderAccessor] NotificationCompat_DecoratedCustomViewStyle::apply(
  self : NotificationCompat_DecoratedCustomViewStyle,
  builder : T,
) -> Unit {
  m_notification_compat_decorated_custom_view_style__apply.invoke_void_obj(
    self.0,
    builder.as_notification_builder_with_builder_accessor().as_jobject(),
  )
}

///|
let m_notification_compat_decorated_custom_view_style__class_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$DecoratedCustomViewStyle", b"getClassName",
  b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.DecoratedCustomViewStyle#getClassName()>
pub fn NotificationCompat_DecoratedCustomViewStyle::class_name(
  self : NotificationCompat_DecoratedCustomViewStyle,
) -> String {
  let value = m_notification_compat_decorated_custom_view_style__class_name.invoke_string_0(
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
let m_notification_compat_decorated_custom_view_style__display_custom_view_inline : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$DecoratedCustomViewStyle", b"displayCustomViewInline",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.DecoratedCustomViewStyle#displayCustomViewInline()>
pub fn NotificationCompat_DecoratedCustomViewStyle::display_custom_view_inline(
  self : NotificationCompat_DecoratedCustomViewStyle,
) -> Bool {
  let value = m_notification_compat_decorated_custom_view_style__display_custom_view_inline.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_notification_compat_decorated_custom_view_style__get_texts_from_content_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$DecoratedCustomViewStyle", b"getTextsFromContentView",
  b"(Landroid/content/Context;Landroid/app/Notification;)Ljava/util/List;", true,
)

///|
/// A helper method to get texts from a `Notification`'s custom content view made by either `Builder#setCustomBigContentView(RemoteViews)`, `Builder#setCustomContentView(RemoteViews)` or `Builder#setCustomHeadsUpContentView(`.
/// signature: (Landroid/content/Context;Landroid/app/Notification;)Ljava/util/List<Ljava/lang/CharSequence;>;
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.DecoratedCustomViewStyle#getTextsFromContentView(android.content.Context,%20android.app.Notification)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidApp.IsNotification] NotificationCompat_DecoratedCustomViewStyle::get_texts_from_content_view(
  context : T0,
  notification : T1,
) -> @JavaUtil.List[@JavaLang.CharSequence] {
  let args = m_notification_compat_decorated_custom_view_style__get_texts_from_content_view.borrow_args(
    2,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = notification.as_notification().as_jobject()
  args.set_obj(1, held1)
  let value = m_notification_compat_decorated_custom_view_style__get_texts_from_content_view.invoke_static_obj(
    args,
  )
  m_notification_compat_decorated_custom_view_style__get_texts_from_content_view.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_notification_compat_decorated_custom_view_style__make_big_content_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$DecoratedCustomViewStyle", b"makeBigContentView",
  b"(Landroidx/core/app/NotificationBuilderWithBuilderAccessor;)Landroid/widget/RemoteViews;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.DecoratedCustomViewStyle#makeBigContentView(androidx.core.app.NotificationBuilderWithBuilderAccessor)>
pub fn[T : IsNotificationBuilderWithBuilderAccessor] NotificationCompat_DecoratedCustomViewStyle::make_big_content_view(
  self : NotificationCompat_DecoratedCustomViewStyle,
  builder : T,
) -> @AndroidWidget.RemoteViews? {
  let value = m_notification_compat_decorated_custom_view_style__make_big_content_view.invoke_obj_obj(
    self.0,
    builder.as_notification_builder_with_builder_accessor().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidWidget.RemoteViews::from_jobject(obj))
  }
}

///|
let m_notification_compat_decorated_custom_view_style__make_content_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$DecoratedCustomViewStyle", b"makeContentView",
  b"(Landroidx/core/app/NotificationBuilderWithBuilderAccessor;)Landroid/widget/RemoteViews;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.DecoratedCustomViewStyle#makeContentView(androidx.core.app.NotificationBuilderWithBuilderAccessor)>
pub fn[T : IsNotificationBuilderWithBuilderAccessor] NotificationCompat_DecoratedCustomViewStyle::make_content_view(
  self : NotificationCompat_DecoratedCustomViewStyle,
  builder : T,
) -> @AndroidWidget.RemoteViews? {
  let value = m_notification_compat_decorated_custom_view_style__make_content_view.invoke_obj_obj(
    self.0,
    builder.as_notification_builder_with_builder_accessor().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidWidget.RemoteViews::from_jobject(obj))
  }
}

///|
let m_notification_compat_decorated_custom_view_style__make_heads_up_content_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$DecoratedCustomViewStyle", b"makeHeadsUpContentView",
  b"(Landroidx/core/app/NotificationBuilderWithBuilderAccessor;)Landroid/widget/RemoteViews;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.DecoratedCustomViewStyle#makeHeadsUpContentView(androidx.core.app.NotificationBuilderWithBuilderAccessor)>
pub fn[T : IsNotificationBuilderWithBuilderAccessor] NotificationCompat_DecoratedCustomViewStyle::make_heads_up_content_view(
  self : NotificationCompat_DecoratedCustomViewStyle,
  builder : T,
) -> @AndroidWidget.RemoteViews? {
  let value = m_notification_compat_decorated_custom_view_style__make_heads_up_content_view.invoke_obj_obj(
    self.0,
    builder.as_notification_builder_with_builder_accessor().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidWidget.RemoteViews::from_jobject(obj))
  }
}

///|
let m_notification_compat_decorated_custom_view_style__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$DecoratedCustomViewStyle", b"<init>", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.DecoratedCustomViewStyle#DecoratedCustomViewStyle()>
pub fn NotificationCompat_DecoratedCustomViewStyle::new() -> NotificationCompat_DecoratedCustomViewStyle {
  let made = m_notification_compat_decorated_custom_view_style__new.invoke_new_0()
  match made {
    Some(obj) => NotificationCompat_DecoratedCustomViewStyle::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_DecoratedCustomViewStyle::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] NotificationCompat_DecoratedCustomViewStyle::cast(
  obj : T,
) -> NotificationCompat_DecoratedCustomViewStyle? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Link this rich notification style with a notification builder.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Style#setBuilder(androidx.core.app.NotificationCompat.Builder)>
pub fn[T : IsNotificationCompat_Builder] NotificationCompat_DecoratedCustomViewStyle::set_builder(
  self : NotificationCompat_DecoratedCustomViewStyle,
  builder : T,
) -> Unit {
  self.as_notification_compat_style().set_builder(builder)
}

///|
/// If this Style object has been set on a notification builder, this method will build that notification and return it.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Style#build()>
pub fn NotificationCompat_DecoratedCustomViewStyle::build(
  self : NotificationCompat_DecoratedCustomViewStyle,
) -> @AndroidApp.Notification? {
  self.as_notification_compat_style().build()
}

///|
/// This is called with the extras of the framework `Notification` during the `Builder#build()` process, after apply() has been called.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Style#addCompatExtras(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] NotificationCompat_DecoratedCustomViewStyle::add_compat_extras(
  self : NotificationCompat_DecoratedCustomViewStyle,
  extras : T,
) -> Unit {
  self.as_notification_compat_style().add_compat_extras(extras)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Style#restoreFromCompatExtras(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] NotificationCompat_DecoratedCustomViewStyle::restore_from_compat_extras(
  self : NotificationCompat_DecoratedCustomViewStyle,
  extras : T,
) -> Unit {
  self.as_notification_compat_style().restore_from_compat_extras(extras)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Style#clearCompatExtraKeys(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] NotificationCompat_DecoratedCustomViewStyle::clear_compat_extra_keys(
  self : NotificationCompat_DecoratedCustomViewStyle,
  extras : T,
) -> Unit {
  self.as_notification_compat_style().clear_compat_extra_keys(extras)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Style#applyStandardTemplate(boolean,%20int,%20boolean)>
pub fn NotificationCompat_DecoratedCustomViewStyle::apply_standard_template(
  self : NotificationCompat_DecoratedCustomViewStyle,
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
pub fn NotificationCompat_DecoratedCustomViewStyle::create_colored_bitmap(
  self : NotificationCompat_DecoratedCustomViewStyle,
  icon_id : Int32,
  color : Int32,
) -> @AndroidGraphics.Bitmap? {
  self.as_notification_compat_style().create_colored_bitmap(icon_id, color)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Style#buildIntoRemoteViews(android.widget.RemoteViews,%20android.widget.RemoteViews)>
pub fn[T0 : @AndroidWidget.IsRemoteViews, T1 : @AndroidWidget.IsRemoteViews] NotificationCompat_DecoratedCustomViewStyle::build_into_remote_views(
  self : NotificationCompat_DecoratedCustomViewStyle,
  outer_view : T0,
  inner_view : T1,
) -> Unit {
  self
  .as_notification_compat_style()
  .build_into_remote_views(outer_view, inner_view)
}
