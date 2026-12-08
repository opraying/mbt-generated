///|
/// Helper class for generating large-format notifications that include a large image attachment.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.BigPictureStyle>
/// java: androidx.core.app.NotificationCompat$BigPictureStyle
pub struct NotificationCompat_BigPictureStyle(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_BigPictureStyle with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_BigPictureStyle with fn from_jobject(
  obj,
) {
  NotificationCompat_BigPictureStyle(obj)
}

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_BigPictureStyle with fn static_class_name() {
  Some(b"androidx/core/app/NotificationCompat$BigPictureStyle")
}

///|
pub impl Eq for NotificationCompat_BigPictureStyle with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NotificationCompat_BigPictureStyle with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NotificationCompat_BigPictureStyle with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NotificationCompat_BigPictureStyle with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NotificationCompat_BigPictureStyle with Eq::{equal, not_equal}

///|
pub extend NotificationCompat_BigPictureStyle with Hash::{hash_combine, hash}

///|
pub extend NotificationCompat_BigPictureStyle with Show::{output, to_string}

///|
pub impl @debug.Debug for NotificationCompat_BigPictureStyle with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "NotificationCompat_BigPictureStyle",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NotificationCompat_BigPictureStyle with @debug.Debug::{to_repr}

///|
pub(open) trait IsNotificationCompat_BigPictureStyle {
  fn as_notification_compat_big_picture_style(Self) -> NotificationCompat_BigPictureStyle
}

///|
pub impl IsNotificationCompat_BigPictureStyle for NotificationCompat_BigPictureStyle with fn as_notification_compat_big_picture_style(
  self,
) {
  self
}

///|
pub extend NotificationCompat_BigPictureStyle with IsNotificationCompat_BigPictureStyle::{
  as_notification_compat_big_picture_style,
}

///|
pub impl IsNotificationCompat_Style for NotificationCompat_BigPictureStyle with fn as_notification_compat_style(
  self,
) {
  NotificationCompat_Style::from_jobject(self.0)
}

///|
pub extend NotificationCompat_BigPictureStyle with IsNotificationCompat_Style::{
  as_notification_compat_style,
}

///|
pub impl @JavaLang.IsObject for NotificationCompat_BigPictureStyle with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NotificationCompat_BigPictureStyle with @JavaLang.IsObject::{
  as_object,
}

///|
let m_notification_compat_big_picture_style__apply : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$BigPictureStyle", b"apply", b"(Landroidx/core/app/NotificationBuilderWithBuilderAccessor;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.BigPictureStyle#apply(androidx.core.app.NotificationBuilderWithBuilderAccessor)>
pub fn[T : IsNotificationBuilderWithBuilderAccessor] NotificationCompat_BigPictureStyle::apply(
  self : NotificationCompat_BigPictureStyle,
  builder : T,
) -> Unit {
  m_notification_compat_big_picture_style__apply.invoke_void_obj(
    self.0,
    builder.as_notification_builder_with_builder_accessor().as_jobject(),
  )
}

///|
let m_notification_compat_big_picture_style__big_large_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$BigPictureStyle", b"bigLargeIcon", b"(Landroid/graphics/Bitmap;)Landroidx/core/app/NotificationCompat$BigPictureStyle;",
  false,
)

///|
/// Override the large icon when the big notification is shown.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.BigPictureStyle#bigLargeIcon(android.graphics.Bitmap)>
pub fn[T : @AndroidGraphics.IsBitmap] NotificationCompat_BigPictureStyle::big_large_icon(
  self : NotificationCompat_BigPictureStyle,
  b : T?,
) -> NotificationCompat_BigPictureStyle {
  let held0 = match b {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bitmap().as_jobject()
  }
  let value = m_notification_compat_big_picture_style__big_large_icon.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_BigPictureStyle::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => NotificationCompat_BigPictureStyle::from_jobject(obj)
  }
}

///|
let m_notification_compat_big_picture_style__big_large_icon_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$BigPictureStyle", b"bigLargeIcon", b"(Landroid/graphics/drawable/Icon;)Landroidx/core/app/NotificationCompat$BigPictureStyle;",
  false,
)

///|
/// Override the large icon when the big notification is shown.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.BigPictureStyle#bigLargeIcon(android.graphics.drawable.Icon)>
pub fn[T : @AndroidGraphicsDrawable.IsIcon] NotificationCompat_BigPictureStyle::big_large_icon_icon(
  self : NotificationCompat_BigPictureStyle,
  i : T?,
) -> NotificationCompat_BigPictureStyle {
  let held0 = match i {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_icon().as_jobject()
  }
  let value = m_notification_compat_big_picture_style__big_large_icon_icon.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_BigPictureStyle::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => NotificationCompat_BigPictureStyle::from_jobject(obj)
  }
}

///|
let m_notification_compat_big_picture_style__big_picture : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$BigPictureStyle", b"bigPicture", b"(Landroid/graphics/Bitmap;)Landroidx/core/app/NotificationCompat$BigPictureStyle;",
  false,
)

///|
/// Provide the bitmap to be used as the payload for the BigPicture notification.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.BigPictureStyle#bigPicture(android.graphics.Bitmap)>
pub fn[T : @AndroidGraphics.IsBitmap] NotificationCompat_BigPictureStyle::big_picture(
  self : NotificationCompat_BigPictureStyle,
  b : T?,
) -> NotificationCompat_BigPictureStyle {
  let held0 = match b {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bitmap().as_jobject()
  }
  let value = m_notification_compat_big_picture_style__big_picture.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_BigPictureStyle::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => NotificationCompat_BigPictureStyle::from_jobject(obj)
  }
}

///|
let m_notification_compat_big_picture_style__big_picture_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$BigPictureStyle", b"bigPicture", b"(Landroid/graphics/drawable/Icon;)Landroidx/core/app/NotificationCompat$BigPictureStyle;",
  false,
)

///|
/// Provide an icon to be used as the payload for the BigPicture notification.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.BigPictureStyle#bigPicture(android.graphics.drawable.Icon)>
pub fn[T : @AndroidGraphicsDrawable.IsIcon] NotificationCompat_BigPictureStyle::big_picture_icon(
  self : NotificationCompat_BigPictureStyle,
  i : T?,
) -> NotificationCompat_BigPictureStyle {
  let held0 = match i {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_icon().as_jobject()
  }
  let value = m_notification_compat_big_picture_style__big_picture_icon.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_BigPictureStyle::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => NotificationCompat_BigPictureStyle::from_jobject(obj)
  }
}

///|
let m_notification_compat_big_picture_style__class_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$BigPictureStyle", b"getClassName", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.BigPictureStyle#getClassName()>
pub fn NotificationCompat_BigPictureStyle::class_name(
  self : NotificationCompat_BigPictureStyle,
) -> String {
  let value = m_notification_compat_big_picture_style__class_name.invoke_string_0(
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
let m_notification_compat_big_picture_style__clear_compat_extra_keys : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$BigPictureStyle", b"clearCompatExtraKeys",
  b"(Landroid/os/Bundle;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.BigPictureStyle#clearCompatExtraKeys(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] NotificationCompat_BigPictureStyle::clear_compat_extra_keys(
  self : NotificationCompat_BigPictureStyle,
  extras : T,
) -> Unit {
  m_notification_compat_big_picture_style__clear_compat_extra_keys.invoke_void_obj(
    self.0,
    extras.as_bundle().as_jobject(),
  )
}

///|
let m_notification_compat_big_picture_style__get_picture_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$BigPictureStyle", b"getPictureIcon", b"(Landroid/os/Bundle;)Landroidx/core/graphics/drawable/IconCompat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.BigPictureStyle#getPictureIcon(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] NotificationCompat_BigPictureStyle::get_picture_icon(
  extras : T?,
) -> @AndroidxCoreGraphicsDrawable.IconCompat? {
  let held0 = match extras {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  let value = m_notification_compat_big_picture_style__get_picture_icon.invoke_static_obj_obj(
    held0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxCoreGraphicsDrawable.IconCompat::from_jobject(obj))
  }
}

///|
let m_notification_compat_big_picture_style__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$BigPictureStyle", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.BigPictureStyle#BigPictureStyle()>
pub fn NotificationCompat_BigPictureStyle::new() -> NotificationCompat_BigPictureStyle {
  let made = m_notification_compat_big_picture_style__new.invoke_new_0()
  match made {
    Some(obj) => NotificationCompat_BigPictureStyle::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_BigPictureStyle::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_notification_compat_big_picture_style__new_builder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$BigPictureStyle", b"<init>", b"(Landroidx/core/app/NotificationCompat$Builder;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.BigPictureStyle#BigPictureStyle(androidx.core.app.NotificationCompat.Builder)>
pub fn[T : IsNotificationCompat_Builder] NotificationCompat_BigPictureStyle::new_builder(
  builder : T,
) -> NotificationCompat_BigPictureStyle {
  let made = m_notification_compat_big_picture_style__new_builder.invoke_new_obj(
    builder.as_notification_compat_builder().as_jobject(),
  )
  match made {
    Some(obj) => NotificationCompat_BigPictureStyle::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_BigPictureStyle::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_notification_compat_big_picture_style__restore_from_compat_extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$BigPictureStyle", b"restoreFromCompatExtras",
  b"(Landroid/os/Bundle;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.BigPictureStyle#restoreFromCompatExtras(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] NotificationCompat_BigPictureStyle::restore_from_compat_extras(
  self : NotificationCompat_BigPictureStyle,
  extras : T,
) -> Unit {
  m_notification_compat_big_picture_style__restore_from_compat_extras.invoke_void_obj(
    self.0,
    extras.as_bundle().as_jobject(),
  )
}

///|
let m_notification_compat_big_picture_style__set_big_content_title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$BigPictureStyle", b"setBigContentTitle",
  b"(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$BigPictureStyle;",
  false,
)

///|
/// Overrides ContentTitle in the big form of the template.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.BigPictureStyle#setBigContentTitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] NotificationCompat_BigPictureStyle::set_big_content_title(
  self : NotificationCompat_BigPictureStyle,
  title : T,
) -> NotificationCompat_BigPictureStyle {
  let value = m_notification_compat_big_picture_style__set_big_content_title.invoke_obj_obj(
    self.0,
    title.to_char_sequence(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_BigPictureStyle::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => NotificationCompat_BigPictureStyle::from_jobject(obj)
  }
}

///|
let m_notification_compat_big_picture_style__set_content_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$BigPictureStyle", b"setContentDescription",
  b"(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$BigPictureStyle;",
  false,
)

///|
/// Set the content description of the big picture.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.BigPictureStyle#setContentDescription(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] NotificationCompat_BigPictureStyle::set_content_description(
  self : NotificationCompat_BigPictureStyle,
  content_description : T,
) -> NotificationCompat_BigPictureStyle {
  let value = m_notification_compat_big_picture_style__set_content_description.invoke_obj_obj(
    self.0,
    content_description.to_char_sequence(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_BigPictureStyle::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => NotificationCompat_BigPictureStyle::from_jobject(obj)
  }
}

///|
let m_notification_compat_big_picture_style__set_summary_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$BigPictureStyle", b"setSummaryText", b"(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$BigPictureStyle;",
  false,
)

///|
/// Set the first line of text after the detail section in the big form of the template.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.BigPictureStyle#setSummaryText(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] NotificationCompat_BigPictureStyle::set_summary_text(
  self : NotificationCompat_BigPictureStyle,
  cs : T,
) -> NotificationCompat_BigPictureStyle {
  let value = m_notification_compat_big_picture_style__set_summary_text.invoke_obj_obj(
    self.0,
    cs.to_char_sequence(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_BigPictureStyle::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => NotificationCompat_BigPictureStyle::from_jobject(obj)
  }
}

///|
let m_notification_compat_big_picture_style__show_big_picture_when_collapsed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$BigPictureStyle", b"showBigPictureWhenCollapsed",
  b"(Z)Landroidx/core/app/NotificationCompat$BigPictureStyle;", false,
)

///|
/// When set, the `#bigPicture(Bitmap) big picture` of this style will be promoted and shown in place of the `Builder#setLargeIcon(Bitmap) large icon` in the collapsed state of this notification.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.BigPictureStyle#showBigPictureWhenCollapsed(boolean)>
pub fn NotificationCompat_BigPictureStyle::show_big_picture_when_collapsed(
  self : NotificationCompat_BigPictureStyle,
  show : Bool,
) -> NotificationCompat_BigPictureStyle {
  let args = m_notification_compat_big_picture_style__show_big_picture_when_collapsed.borrow_args(
    1,
  )
  args.set_bool(0, show)
  let value = m_notification_compat_big_picture_style__show_big_picture_when_collapsed.invoke_obj(
    self.0,
    args,
  )
  m_notification_compat_big_picture_style__show_big_picture_when_collapsed.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_BigPictureStyle::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => NotificationCompat_BigPictureStyle::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] NotificationCompat_BigPictureStyle::cast(
  obj : T,
) -> NotificationCompat_BigPictureStyle? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Link this rich notification style with a notification builder.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Style#setBuilder(androidx.core.app.NotificationCompat.Builder)>
pub fn[T : IsNotificationCompat_Builder] NotificationCompat_BigPictureStyle::set_builder(
  self : NotificationCompat_BigPictureStyle,
  builder : T,
) -> Unit {
  self.as_notification_compat_style().set_builder(builder)
}

///|
/// If this Style object has been set on a notification builder, this method will build that notification and return it.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Style#build()>
pub fn NotificationCompat_BigPictureStyle::build(
  self : NotificationCompat_BigPictureStyle,
) -> @AndroidApp.Notification? {
  self.as_notification_compat_style().build()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Style#displayCustomViewInline()>
pub fn NotificationCompat_BigPictureStyle::display_custom_view_inline(
  self : NotificationCompat_BigPictureStyle,
) -> Bool {
  self.as_notification_compat_style().display_custom_view_inline()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Style#makeContentView(androidx.core.app.NotificationBuilderWithBuilderAccessor)>
pub fn[T : IsNotificationBuilderWithBuilderAccessor] NotificationCompat_BigPictureStyle::make_content_view(
  self : NotificationCompat_BigPictureStyle,
  builder : T,
) -> @AndroidWidget.RemoteViews? {
  self.as_notification_compat_style().make_content_view(builder)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Style#makeBigContentView(androidx.core.app.NotificationBuilderWithBuilderAccessor)>
pub fn[T : IsNotificationBuilderWithBuilderAccessor] NotificationCompat_BigPictureStyle::make_big_content_view(
  self : NotificationCompat_BigPictureStyle,
  builder : T,
) -> @AndroidWidget.RemoteViews? {
  self.as_notification_compat_style().make_big_content_view(builder)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Style#makeHeadsUpContentView(androidx.core.app.NotificationBuilderWithBuilderAccessor)>
pub fn[T : IsNotificationBuilderWithBuilderAccessor] NotificationCompat_BigPictureStyle::make_heads_up_content_view(
  self : NotificationCompat_BigPictureStyle,
  builder : T,
) -> @AndroidWidget.RemoteViews? {
  self.as_notification_compat_style().make_heads_up_content_view(builder)
}

///|
/// This is called with the extras of the framework `Notification` during the `Builder#build()` process, after apply() has been called.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Style#addCompatExtras(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] NotificationCompat_BigPictureStyle::add_compat_extras(
  self : NotificationCompat_BigPictureStyle,
  extras : T,
) -> Unit {
  self.as_notification_compat_style().add_compat_extras(extras)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Style#applyStandardTemplate(boolean,%20int,%20boolean)>
pub fn NotificationCompat_BigPictureStyle::apply_standard_template(
  self : NotificationCompat_BigPictureStyle,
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
pub fn NotificationCompat_BigPictureStyle::create_colored_bitmap(
  self : NotificationCompat_BigPictureStyle,
  icon_id : Int32,
  color : Int32,
) -> @AndroidGraphics.Bitmap? {
  self.as_notification_compat_style().create_colored_bitmap(icon_id, color)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Style#buildIntoRemoteViews(android.widget.RemoteViews,%20android.widget.RemoteViews)>
pub fn[T0 : @AndroidWidget.IsRemoteViews, T1 : @AndroidWidget.IsRemoteViews] NotificationCompat_BigPictureStyle::build_into_remote_views(
  self : NotificationCompat_BigPictureStyle,
  outer_view : T0,
  inner_view : T1,
) -> Unit {
  self
  .as_notification_compat_style()
  .build_into_remote_views(outer_view, inner_view)
}
