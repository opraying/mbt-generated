///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/DrawableUtils>
/// java: androidx.appcompat.widget.DrawableUtils
pub struct DrawableUtils(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DrawableUtils with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DrawableUtils with fn from_jobject(obj) {
  DrawableUtils(obj)
}

///|
pub impl @JniRuntime.JavaObject for DrawableUtils with fn static_class_name() {
  Some(b"androidx/appcompat/widget/DrawableUtils")
}

///|
pub impl Eq for DrawableUtils with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DrawableUtils with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DrawableUtils with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DrawableUtils with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DrawableUtils with Eq::{equal, not_equal}

///|
pub extend DrawableUtils with Hash::{hash_combine, hash}

///|
pub extend DrawableUtils with Show::{output, to_string}

///|
pub impl @debug.Debug for DrawableUtils with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DrawableUtils",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DrawableUtils with @debug.Debug::{to_repr}

///|
pub(open) trait IsDrawableUtils {
  fn as_drawable_utils(Self) -> DrawableUtils
}

///|
pub impl IsDrawableUtils for DrawableUtils with fn as_drawable_utils(self) {
  self
}

///|
pub extend DrawableUtils with IsDrawableUtils::{as_drawable_utils}

///|
pub impl @JavaLang.IsObject for DrawableUtils with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DrawableUtils with @JavaLang.IsObject::{as_object}

///|
let f_drawable_utils__insets_none : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/appcompat/widget/DrawableUtils", b"INSETS_NONE", b"Landroid/graphics/Rect;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/DrawableUtils#INSETS_NONE>
pub fn DrawableUtils::get_insets_none() -> @AndroidGraphics.Rect? {
  match f_drawable_utils__insets_none.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidGraphics.Rect::from_jobject(obj))
  }
}

///|
let m_drawable_utils__can_safely_mutate_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/DrawableUtils", b"canSafelyMutateDrawable", b"(Landroid/graphics/drawable/Drawable;)Z",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/DrawableUtils#canSafelyMutateDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] DrawableUtils::can_safely_mutate_drawable(
  drawable : T,
) -> Bool {
  let value = m_drawable_utils__can_safely_mutate_drawable.invoke_static_bool_obj(
    drawable.as_drawable().as_jobject(),
  )
  value
}

///|
let m_drawable_utils__get_optical_bounds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/DrawableUtils", b"getOpticalBounds", b"(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Rect;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/DrawableUtils#getOpticalBounds(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] DrawableUtils::get_optical_bounds(
  drawable : T,
) -> @AndroidGraphics.Rect? {
  let value = m_drawable_utils__get_optical_bounds.invoke_static_obj_obj(
    drawable.as_drawable().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Rect::from_jobject(obj))
  }
}

///|
let m_drawable_utils__parse_tint_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/DrawableUtils", b"parseTintMode", b"(ILandroid/graphics/PorterDuff$Mode;)Landroid/graphics/PorterDuff$Mode;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/DrawableUtils#parseTintMode(int,%20android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] DrawableUtils::parse_tint_mode(
  value : Int32,
  default_mode : T,
) -> @AndroidGraphics.PorterDuff_Mode? {
  let args = m_drawable_utils__parse_tint_mode.borrow_args(2)
  args.set_i32(0, value)
  let held1 = default_mode.as_porter_duff_mode().as_jobject()
  args.set_obj(1, held1)
  let value = m_drawable_utils__parse_tint_mode.invoke_static_obj(args)
  m_drawable_utils__parse_tint_mode.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.PorterDuff_Mode::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DrawableUtils::cast(
  obj : T,
) -> DrawableUtils? {
  @JniRuntime.cast(obj.as_jobject())
}
