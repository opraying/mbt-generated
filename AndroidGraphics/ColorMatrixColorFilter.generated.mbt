///|
/// A color filter that transforms colors through a 4x5 color matrix.
/// Docs: <https://developer.android.com/reference/android/graphics/ColorMatrixColorFilter>
/// java: android.graphics.ColorMatrixColorFilter
pub struct ColorMatrixColorFilter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ColorMatrixColorFilter with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ColorMatrixColorFilter with fn from_jobject(
  obj,
) {
  ColorMatrixColorFilter(obj)
}

///|
pub impl @JniRuntime.JavaObject for ColorMatrixColorFilter with fn static_class_name() {
  Some(b"android/graphics/ColorMatrixColorFilter")
}

///|
pub impl Eq for ColorMatrixColorFilter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ColorMatrixColorFilter with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ColorMatrixColorFilter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ColorMatrixColorFilter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ColorMatrixColorFilter with Eq::{equal, not_equal}

///|
pub extend ColorMatrixColorFilter with Hash::{hash_combine, hash}

///|
pub extend ColorMatrixColorFilter with Show::{output, to_string}

///|
pub impl @debug.Debug for ColorMatrixColorFilter with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ColorMatrixColorFilter",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ColorMatrixColorFilter with @debug.Debug::{to_repr}

///|
pub(open) trait IsColorMatrixColorFilter {
  fn as_color_matrix_color_filter(Self) -> ColorMatrixColorFilter
}

///|
pub impl IsColorMatrixColorFilter for ColorMatrixColorFilter with fn as_color_matrix_color_filter(
  self,
) {
  self
}

///|
pub extend ColorMatrixColorFilter with IsColorMatrixColorFilter::{
  as_color_matrix_color_filter,
}

///|
pub impl IsColorFilter for ColorMatrixColorFilter with fn as_color_filter(self) {
  ColorFilter::from_jobject(self.0)
}

///|
pub extend ColorMatrixColorFilter with IsColorFilter::{as_color_filter}

///|
pub impl @JavaLang.IsObject for ColorMatrixColorFilter with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ColorMatrixColorFilter with @JavaLang.IsObject::{as_object}

///|
let m_color_matrix_color_filter__get_color_matrix : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ColorMatrixColorFilter", b"getColorMatrix", b"(Landroid/graphics/ColorMatrix;)V",
  false,
)

///|
/// Copies the ColorMatrix from the filter into the passed ColorMatrix.
/// Docs: <https://developer.android.com/reference/android/graphics/ColorMatrixColorFilter#getColorMatrix(android.graphics.ColorMatrix)>
pub fn[T : IsColorMatrix] ColorMatrixColorFilter::get_color_matrix(
  self : ColorMatrixColorFilter,
  color_matrix : T,
) -> Unit {
  m_color_matrix_color_filter__get_color_matrix.invoke_void_obj(
    self.0,
    color_matrix.as_color_matrix().as_jobject(),
  )
}

///|
let m_color_matrix_color_filter__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ColorMatrixColorFilter", b"<init>", b"(Landroid/graphics/ColorMatrix;)V",
  false,
)

///|
/// Create a color filter that transforms colors through a 4x5 color matrix.
/// Docs: <https://developer.android.com/reference/android/graphics/ColorMatrixColorFilter#ColorMatrixColorFilter(android.graphics.ColorMatrix)>
pub fn[T : IsColorMatrix] ColorMatrixColorFilter::new(
  matrix : T,
) -> ColorMatrixColorFilter {
  let made = m_color_matrix_color_filter__new.invoke_new_obj(
    matrix.as_color_matrix().as_jobject(),
  )
  match made {
    Some(obj) => ColorMatrixColorFilter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ColorMatrixColorFilter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_color_matrix_color_filter__new_array_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ColorMatrixColorFilter", b"<init>", b"([F)V", false,
)

///|
/// Create a color filter that transforms colors through a 4x5 color matrix.
/// Docs: <https://developer.android.com/reference/android/graphics/ColorMatrixColorFilter#ColorMatrixColorFilter(float[])>
pub fn ColorMatrixColorFilter::new_array_float(
  array : @JniRuntime.JFloatArray,
) -> ColorMatrixColorFilter {
  let made = m_color_matrix_color_filter__new_array_float.invoke_new_obj(
    array.as_jobject(),
  )
  match made {
    Some(obj) => ColorMatrixColorFilter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ColorMatrixColorFilter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ColorMatrixColorFilter::cast(
  obj : T,
) -> ColorMatrixColorFilter? {
  @JniRuntime.cast(obj.as_jobject())
}
