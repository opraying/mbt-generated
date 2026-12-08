///|
/// Helper for accessing features in `ImageView`.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/ImageViewCompat>
/// java: androidx.core.widget.ImageViewCompat
pub struct ImageViewCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ImageViewCompat with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ImageViewCompat with fn from_jobject(obj) {
  ImageViewCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for ImageViewCompat with fn static_class_name() {
  Some(b"androidx/core/widget/ImageViewCompat")
}

///|
pub impl Eq for ImageViewCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ImageViewCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ImageViewCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ImageViewCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ImageViewCompat with Eq::{equal, not_equal}

///|
pub extend ImageViewCompat with Hash::{hash_combine, hash}

///|
pub extend ImageViewCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for ImageViewCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ImageViewCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ImageViewCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsImageViewCompat {
  fn as_image_view_compat(Self) -> ImageViewCompat
}

///|
pub impl IsImageViewCompat for ImageViewCompat with fn as_image_view_compat(
  self,
) {
  self
}

///|
pub extend ImageViewCompat with IsImageViewCompat::{as_image_view_compat}

///|
pub impl @JavaLang.IsObject for ImageViewCompat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ImageViewCompat with @JavaLang.IsObject::{as_object}

///|
let m_image_view_compat__get_image_tint_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/ImageViewCompat", b"getImageTintList", b"(Landroid/widget/ImageView;)Landroid/content/res/ColorStateList;",
  true,
)

///|
/// Return the tint applied to the image drawable, if specified.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/ImageViewCompat#getImageTintList(android.widget.ImageView)>
pub fn[T : @AndroidWidget.IsImageView] ImageViewCompat::get_image_tint_list(
  view : T,
) -> @AndroidContentRes.ColorStateList? {
  let value = m_image_view_compat__get_image_tint_list.invoke_static_obj_obj(
    view.as_image_view().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidContentRes.ColorStateList::from_jobject(obj))
  }
}

///|
let m_image_view_compat__get_image_tint_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/ImageViewCompat", b"getImageTintMode", b"(Landroid/widget/ImageView;)Landroid/graphics/PorterDuff$Mode;",
  true,
)

///|
/// Return the blending mode used to apply the tint to the image drawable, if specified.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/ImageViewCompat#getImageTintMode(android.widget.ImageView)>
pub fn[T : @AndroidWidget.IsImageView] ImageViewCompat::get_image_tint_mode(
  view : T,
) -> @AndroidGraphics.PorterDuff_Mode? {
  let value = m_image_view_compat__get_image_tint_mode.invoke_static_obj_obj(
    view.as_image_view().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.PorterDuff_Mode::from_jobject(obj))
  }
}

///|
let m_image_view_compat__set_image_tint_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/ImageViewCompat", b"setImageTintList", b"(Landroid/widget/ImageView;Landroid/content/res/ColorStateList;)V",
  true,
)

///|
/// Applies a tint to the image drawable.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/ImageViewCompat#setImageTintList(android.widget.ImageView,%20android.content.res.ColorStateList)>
pub fn[
  T0 : @AndroidWidget.IsImageView,
  T1 : @AndroidContentRes.IsColorStateList,
] ImageViewCompat::set_image_tint_list(
  view : T0,
  tint_list : T1?,
) -> Unit {
  let args = m_image_view_compat__set_image_tint_list.borrow_args(2)
  let held0 = view.as_image_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = match tint_list {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_color_state_list().as_jobject()
  }
  args.set_obj(1, held1)
  m_image_view_compat__set_image_tint_list.invoke_static_void(args)
  m_image_view_compat__set_image_tint_list.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_image_view_compat__set_image_tint_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/ImageViewCompat", b"setImageTintMode", b"(Landroid/widget/ImageView;Landroid/graphics/PorterDuff$Mode;)V",
  true,
)

///|
/// Specifies the blending mode used to apply the tint specified by `#setImageTintList(ImageView, ColorStateList)` to the image drawable.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/ImageViewCompat#setImageTintMode(android.widget.ImageView,%20android.graphics.PorterDuff.Mode)>
pub fn[T0 : @AndroidWidget.IsImageView, T1 : @AndroidGraphics.IsPorterDuff_Mode] ImageViewCompat::set_image_tint_mode(
  view : T0,
  mode : T1?,
) -> Unit {
  let args = m_image_view_compat__set_image_tint_mode.borrow_args(2)
  let held0 = view.as_image_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = match mode {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_porter_duff_mode().as_jobject()
  }
  args.set_obj(1, held1)
  m_image_view_compat__set_image_tint_mode.invoke_static_void(args)
  m_image_view_compat__set_image_tint_mode.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
pub fn[T : @JniRuntime.JavaObject] ImageViewCompat::cast(
  obj : T,
) -> ImageViewCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
