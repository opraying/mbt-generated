///|
/// Helper class for generating large-format notifications that include a large image attachment.
/// Docs: <https://developer.android.com/reference/android/app/Notification.BigPictureStyle>
/// java: android.app.Notification$BigPictureStyle
pub struct Notification_BigPictureStyle(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Notification_BigPictureStyle with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Notification_BigPictureStyle with fn from_jobject(
  obj,
) {
  Notification_BigPictureStyle(obj)
}

///|
pub impl @JniRuntime.JavaObject for Notification_BigPictureStyle with fn static_class_name() {
  Some(b"android/app/Notification$BigPictureStyle")
}

///|
pub impl Eq for Notification_BigPictureStyle with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Notification_BigPictureStyle with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Notification_BigPictureStyle with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Notification_BigPictureStyle with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Notification_BigPictureStyle with Eq::{equal, not_equal}

///|
pub extend Notification_BigPictureStyle with Hash::{hash_combine, hash}

///|
pub extend Notification_BigPictureStyle with Show::{output, to_string}

///|
pub impl @debug.Debug for Notification_BigPictureStyle with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Notification_BigPictureStyle",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Notification_BigPictureStyle with @debug.Debug::{to_repr}

///|
pub(open) trait IsNotification_BigPictureStyle {
  fn as_notification_big_picture_style(Self) -> Notification_BigPictureStyle
}

///|
pub impl IsNotification_BigPictureStyle for Notification_BigPictureStyle with fn as_notification_big_picture_style(
  self,
) {
  self
}

///|
pub extend Notification_BigPictureStyle with IsNotification_BigPictureStyle::{
  as_notification_big_picture_style,
}

///|
pub impl IsNotification_Style for Notification_BigPictureStyle with fn as_notification_style(
  self,
) {
  Notification_Style::from_jobject(self.0)
}

///|
pub extend Notification_BigPictureStyle with IsNotification_Style::{
  as_notification_style,
}

///|
pub impl @JavaLang.IsObject for Notification_BigPictureStyle with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Notification_BigPictureStyle with @JavaLang.IsObject::{as_object}

///|
let m_notification_big_picture_style__big_large_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$BigPictureStyle", b"bigLargeIcon", b"(Landroid/graphics/Bitmap;)Landroid/app/Notification$BigPictureStyle;",
  false,
)

///|
/// Override the large icon when the big notification is shown.
/// Docs: <https://developer.android.com/reference/android/app/Notification.BigPictureStyle#bigLargeIcon(android.graphics.Bitmap)>
pub fn[T : @AndroidGraphics.IsBitmap] Notification_BigPictureStyle::big_large_icon(
  self : Notification_BigPictureStyle,
  b : T?,
) -> Notification_BigPictureStyle {
  let held0 = match b {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bitmap().as_jobject()
  }
  let value = m_notification_big_picture_style__big_large_icon.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_BigPictureStyle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_BigPictureStyle::from_jobject(obj)
  }
}

///|
let m_notification_big_picture_style__big_large_icon_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$BigPictureStyle", b"bigLargeIcon", b"(Landroid/graphics/drawable/Icon;)Landroid/app/Notification$BigPictureStyle;",
  false,
)

///|
/// Override the large icon when the big notification is shown.
/// Docs: <https://developer.android.com/reference/android/app/Notification.BigPictureStyle#bigLargeIcon(android.graphics.drawable.Icon)>
pub fn[T : @AndroidGraphicsDrawable.IsIcon] Notification_BigPictureStyle::big_large_icon_icon(
  self : Notification_BigPictureStyle,
  icon : T?,
) -> Notification_BigPictureStyle {
  let held0 = match icon {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_icon().as_jobject()
  }
  let value = m_notification_big_picture_style__big_large_icon_icon.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_BigPictureStyle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_BigPictureStyle::from_jobject(obj)
  }
}

///|
let m_notification_big_picture_style__big_picture : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$BigPictureStyle", b"bigPicture", b"(Landroid/graphics/Bitmap;)Landroid/app/Notification$BigPictureStyle;",
  false,
)

///|
/// Provide the bitmap to be used as the payload for the BigPicture notification.
/// Docs: <https://developer.android.com/reference/android/app/Notification.BigPictureStyle#bigPicture(android.graphics.Bitmap)>
pub fn[T : @AndroidGraphics.IsBitmap] Notification_BigPictureStyle::big_picture(
  self : Notification_BigPictureStyle,
  b : T?,
) -> Notification_BigPictureStyle {
  let held0 = match b {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bitmap().as_jobject()
  }
  let value = m_notification_big_picture_style__big_picture.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_BigPictureStyle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_BigPictureStyle::from_jobject(obj)
  }
}

///|
let m_notification_big_picture_style__big_picture_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$BigPictureStyle", b"bigPicture", b"(Landroid/graphics/drawable/Icon;)Landroid/app/Notification$BigPictureStyle;",
  false,
)

///|
/// Provide the content Uri to be used as the payload for the BigPicture notification.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Notification.BigPictureStyle#bigPicture(android.graphics.drawable.Icon)>
pub fn[T : @AndroidGraphicsDrawable.IsIcon] Notification_BigPictureStyle::big_picture_icon(
  self : Notification_BigPictureStyle,
  icon : T?,
) -> Notification_BigPictureStyle raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let held0 = match icon {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_icon().as_jobject()
  }
  let value = m_notification_big_picture_style__big_picture_icon.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_BigPictureStyle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_BigPictureStyle::from_jobject(obj)
  }
}

///|
pub fn Notification_BigPictureStyle::big_picture_icon_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_notification_big_picture_style__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$BigPictureStyle", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification.BigPictureStyle#BigPictureStyle()>
pub fn Notification_BigPictureStyle::new() -> Notification_BigPictureStyle {
  let made = m_notification_big_picture_style__new.invoke_new_0()
  match made {
    Some(obj) => Notification_BigPictureStyle::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Notification_BigPictureStyle::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_notification_big_picture_style__new_builder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$BigPictureStyle", b"<init>", b"(Landroid/app/Notification$Builder;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification.BigPictureStyle#BigPictureStyle(android.app.Notification.Builder)>
pub fn[T : IsNotification_Builder] Notification_BigPictureStyle::new_builder(
  builder : T,
) -> Notification_BigPictureStyle {
  let made = m_notification_big_picture_style__new_builder.invoke_new_obj(
    builder.as_notification_builder().as_jobject(),
  )
  match made {
    Some(obj) => Notification_BigPictureStyle::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Notification_BigPictureStyle::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_notification_big_picture_style__set_big_content_title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$BigPictureStyle", b"setBigContentTitle", b"(Ljava/lang/CharSequence;)Landroid/app/Notification$BigPictureStyle;",
  false,
)

///|
/// Overrides ContentTitle in the big form of the template.
/// Docs: <https://developer.android.com/reference/android/app/Notification.BigPictureStyle#setBigContentTitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] Notification_BigPictureStyle::set_big_content_title(
  self : Notification_BigPictureStyle,
  title : T,
) -> Notification_BigPictureStyle {
  let value = m_notification_big_picture_style__set_big_content_title.invoke_obj_obj(
    self.0,
    title.to_char_sequence(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_BigPictureStyle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_BigPictureStyle::from_jobject(obj)
  }
}

///|
let m_notification_big_picture_style__set_content_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$BigPictureStyle", b"setContentDescription", b"(Ljava/lang/CharSequence;)Landroid/app/Notification$BigPictureStyle;",
  false,
)

///|
/// Set the content description of the big picture.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Notification.BigPictureStyle#setContentDescription(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] Notification_BigPictureStyle::set_content_description(
  self : Notification_BigPictureStyle,
  content_description : T,
) -> Notification_BigPictureStyle raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_notification_big_picture_style__set_content_description.invoke_obj_obj(
    self.0,
    content_description.to_char_sequence(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_BigPictureStyle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_BigPictureStyle::from_jobject(obj)
  }
}

///|
pub fn Notification_BigPictureStyle::set_content_description_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_notification_big_picture_style__set_summary_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$BigPictureStyle", b"setSummaryText", b"(Ljava/lang/CharSequence;)Landroid/app/Notification$BigPictureStyle;",
  false,
)

///|
/// Set the first line of text after the detail section in the big form of the template.
/// Docs: <https://developer.android.com/reference/android/app/Notification.BigPictureStyle#setSummaryText(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] Notification_BigPictureStyle::set_summary_text(
  self : Notification_BigPictureStyle,
  cs : T,
) -> Notification_BigPictureStyle {
  let value = m_notification_big_picture_style__set_summary_text.invoke_obj_obj(
    self.0,
    cs.to_char_sequence(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_BigPictureStyle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_BigPictureStyle::from_jobject(obj)
  }
}

///|
let m_notification_big_picture_style__show_big_picture_when_collapsed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$BigPictureStyle", b"showBigPictureWhenCollapsed", b"(Z)Landroid/app/Notification$BigPictureStyle;",
  false,
)

///|
/// When set, the `#bigPicture(Bitmap) big picture` of this style will be promoted and shown in place of the `Builder#setLargeIcon(Icon) large icon` in the collapsed state of this notification.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Notification.BigPictureStyle#showBigPictureWhenCollapsed(boolean)>
pub fn Notification_BigPictureStyle::show_big_picture_when_collapsed(
  self : Notification_BigPictureStyle,
  show : Bool,
) -> Notification_BigPictureStyle raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_notification_big_picture_style__show_big_picture_when_collapsed.borrow_args(
    1,
  )
  args.set_bool(0, show)
  let value = m_notification_big_picture_style__show_big_picture_when_collapsed.invoke_obj(
    self.0,
    args,
  )
  m_notification_big_picture_style__show_big_picture_when_collapsed.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_BigPictureStyle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_BigPictureStyle::from_jobject(obj)
  }
}

///|
pub fn Notification_BigPictureStyle::show_big_picture_when_collapsed_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
pub fn[T : @JniRuntime.JavaObject] Notification_BigPictureStyle::cast(
  obj : T,
) -> Notification_BigPictureStyle? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Overrides ContentTitle in the big form of the template.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Style#internalSetBigContentTitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] Notification_BigPictureStyle::internal_set_big_content_title(
  self : Notification_BigPictureStyle,
  title : T,
) -> Unit {
  self.as_notification_style().internal_set_big_content_title(title)
}

///|
/// Set the first line of text after the detail section in the big form of the template.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Style#internalSetSummaryText(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] Notification_BigPictureStyle::internal_set_summary_text(
  self : Notification_BigPictureStyle,
  cs : T,
) -> Unit {
  self.as_notification_style().internal_set_summary_text(cs)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification.Style#setBuilder(android.app.Notification.Builder)>
pub fn[T : IsNotification_Builder] Notification_BigPictureStyle::set_builder(
  self : Notification_BigPictureStyle,
  builder : T,
) -> Unit {
  self.as_notification_style().set_builder(builder)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification.Style#checkBuilder()>
pub fn Notification_BigPictureStyle::check_builder(
  self : Notification_BigPictureStyle,
) -> Unit {
  self.as_notification_style().check_builder()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification.Style#getStandardView(int)>
pub fn Notification_BigPictureStyle::get_standard_view(
  self : Notification_BigPictureStyle,
  layout_id : Int32,
) -> @AndroidWidget.RemoteViews? {
  self.as_notification_style().get_standard_view(layout_id)
}

///|
/// Calls `android.app.Notification.Builder#build()` on the Builder this Style is attached to.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Style#build()>
pub fn Notification_BigPictureStyle::build(
  self : Notification_BigPictureStyle,
) -> Notification? {
  self.as_notification_style().build()
}
