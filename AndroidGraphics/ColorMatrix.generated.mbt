///|
/// 4x5 matrix for transforming the color and alpha components of a Bitmap.
/// Docs: <https://developer.android.com/reference/android/graphics/ColorMatrix>
/// java: android.graphics.ColorMatrix
pub struct ColorMatrix(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ColorMatrix with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ColorMatrix with fn from_jobject(obj) {
  ColorMatrix(obj)
}

///|
pub impl @JniRuntime.JavaObject for ColorMatrix with fn static_class_name() {
  Some(b"android/graphics/ColorMatrix")
}

///|
pub impl Eq for ColorMatrix with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ColorMatrix with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ColorMatrix with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ColorMatrix with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ColorMatrix with Eq::{equal, not_equal}

///|
pub extend ColorMatrix with Hash::{hash_combine, hash}

///|
pub extend ColorMatrix with Show::{output, to_string}

///|
pub impl @debug.Debug for ColorMatrix with fn to_repr(self) {
  @debug.Repr::opaque_("ColorMatrix", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend ColorMatrix with @debug.Debug::{to_repr}

///|
pub(open) trait IsColorMatrix {
  fn as_color_matrix(Self) -> ColorMatrix
}

///|
pub impl IsColorMatrix for ColorMatrix with fn as_color_matrix(self) {
  self
}

///|
pub extend ColorMatrix with IsColorMatrix::{as_color_matrix}

///|
pub impl @JavaLang.IsObject for ColorMatrix with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ColorMatrix with @JavaLang.IsObject::{as_object}

///|
let m_color_matrix__array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ColorMatrix", b"getArray", b"()[F", false,
)

///|
/// Return the array of floats representing this colormatrix.
/// Docs: <https://developer.android.com/reference/android/graphics/ColorMatrix#getArray()>
pub fn ColorMatrix::array(self : ColorMatrix) -> @JniRuntime.JFloatArray? {
  let value = m_color_matrix__array.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JFloatArray::from_jobject(obj))
  }
}

///|
let m_color_matrix__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ColorMatrix", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/ColorMatrix#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] ColorMatrix::equals(
  self : ColorMatrix,
  obj : T,
) -> Bool {
  let value = m_color_matrix__equals.invoke_bool_obj(
    self.0,
    obj.as_object().as_jobject(),
  )
  value
}

///|
let m_color_matrix__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ColorMatrix", b"<init>", b"()V", false,
)

///|
/// Create a new colormatrix initialized to identity (as if reset() had been called).
/// Docs: <https://developer.android.com/reference/android/graphics/ColorMatrix#ColorMatrix()>
pub fn ColorMatrix::new() -> ColorMatrix {
  let made = m_color_matrix__new.invoke_new_0()
  match made {
    Some(obj) => ColorMatrix::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ColorMatrix::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_color_matrix__new_array_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ColorMatrix", b"<init>", b"([F)V", false,
)

///|
/// Create a new colormatrix initialized with the specified array of values.
/// Docs: <https://developer.android.com/reference/android/graphics/ColorMatrix#ColorMatrix(float[])>
pub fn ColorMatrix::new_array_float(
  src : @JniRuntime.JFloatArray,
) -> ColorMatrix {
  let made = m_color_matrix__new_array_float.invoke_new_obj(src.as_jobject())
  match made {
    Some(obj) => ColorMatrix::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ColorMatrix::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_color_matrix__new_color_matrix : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ColorMatrix", b"<init>", b"(Landroid/graphics/ColorMatrix;)V",
  false,
)

///|
/// Create a new colormatrix initialized with the specified colormatrix.
/// Docs: <https://developer.android.com/reference/android/graphics/ColorMatrix#ColorMatrix(android.graphics.ColorMatrix)>
pub fn[T : IsColorMatrix] ColorMatrix::new_color_matrix(src : T) -> ColorMatrix {
  let made = m_color_matrix__new_color_matrix.invoke_new_obj(
    src.as_color_matrix().as_jobject(),
  )
  match made {
    Some(obj) => ColorMatrix::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ColorMatrix::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_color_matrix__post_concat : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ColorMatrix", b"postConcat", b"(Landroid/graphics/ColorMatrix;)V",
  false,
)

///|
/// Concat this colormatrix with the specified postmatrix.
/// Docs: <https://developer.android.com/reference/android/graphics/ColorMatrix#postConcat(android.graphics.ColorMatrix)>
pub fn[T : IsColorMatrix] ColorMatrix::post_concat(
  self : ColorMatrix,
  postmatrix : T,
) -> Unit {
  m_color_matrix__post_concat.invoke_void_obj(
    self.0,
    postmatrix.as_color_matrix().as_jobject(),
  )
}

///|
let m_color_matrix__pre_concat : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ColorMatrix", b"preConcat", b"(Landroid/graphics/ColorMatrix;)V",
  false,
)

///|
/// Concat this colormatrix with the specified prematrix.
/// Docs: <https://developer.android.com/reference/android/graphics/ColorMatrix#preConcat(android.graphics.ColorMatrix)>
pub fn[T : IsColorMatrix] ColorMatrix::pre_concat(
  self : ColorMatrix,
  prematrix : T,
) -> Unit {
  m_color_matrix__pre_concat.invoke_void_obj(
    self.0,
    prematrix.as_color_matrix().as_jobject(),
  )
}

///|
let m_color_matrix__reset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ColorMatrix", b"reset", b"()V", false,
)

///|
/// Set this colormatrix to identity: [ 1 0 0 0 0 - red vector 0 1 0 0 0 - green vector 0 0 1 0 0 - blue vector 0 0 0 1 0 ] - alpha vector
/// Docs: <https://developer.android.com/reference/android/graphics/ColorMatrix#reset()>
pub fn ColorMatrix::reset(self : ColorMatrix) -> Unit {
  m_color_matrix__reset.invoke_void_0(self.0)
}

///|
let m_color_matrix__set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ColorMatrix", b"set", b"(Landroid/graphics/ColorMatrix;)V",
  false,
)

///|
/// Assign the src colormatrix into this matrix, copying all of its values.
/// Docs: <https://developer.android.com/reference/android/graphics/ColorMatrix#set(android.graphics.ColorMatrix)>
pub fn[T : IsColorMatrix] ColorMatrix::set(self : ColorMatrix, src : T) -> Unit {
  m_color_matrix__set.invoke_void_obj(
    self.0,
    src.as_color_matrix().as_jobject(),
  )
}

///|
let m_color_matrix__set_array_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ColorMatrix", b"set", b"([F)V", false,
)

///|
/// Assign the array of floats into this matrix, copying all of its values.
/// Docs: <https://developer.android.com/reference/android/graphics/ColorMatrix#set(float[])>
pub fn ColorMatrix::set_array_float(
  self : ColorMatrix,
  src : @JniRuntime.JFloatArray,
) -> Unit {
  m_color_matrix__set_array_float.invoke_void_obj(self.0, src.as_jobject())
}

///|
let m_color_matrix__set_concat : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ColorMatrix", b"setConcat", b"(Landroid/graphics/ColorMatrix;Landroid/graphics/ColorMatrix;)V",
  false,
)

///|
/// Set this colormatrix to the concatenation of the two specified colormatrices, such that the resulting colormatrix has the same effect as applying matB and then applying matA.
/// Docs: <https://developer.android.com/reference/android/graphics/ColorMatrix#setConcat(android.graphics.ColorMatrix,%20android.graphics.ColorMatrix)>
pub fn[T0 : IsColorMatrix, T1 : IsColorMatrix] ColorMatrix::set_concat(
  self : ColorMatrix,
  mat_a : T0,
  mat_b : T1,
) -> Unit {
  m_color_matrix__set_concat.invoke_void_obj_obj(
    self.0,
    mat_a.as_color_matrix().as_jobject(),
    mat_b.as_color_matrix().as_jobject(),
  )
}

///|
let m_color_matrix__set_rgb2yuv : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ColorMatrix", b"setRGB2YUV", b"()V", false,
)

///|
/// Set the matrix to convert RGB to YUV
/// Docs: <https://developer.android.com/reference/android/graphics/ColorMatrix#setRGB2YUV()>
pub fn ColorMatrix::set_rgb2yuv(self : ColorMatrix) -> Unit {
  m_color_matrix__set_rgb2yuv.invoke_void_0(self.0)
}

///|
let m_color_matrix__set_rotate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ColorMatrix", b"setRotate", b"(IF)V", false,
)

///|
/// Set the rotation on a color axis by the specified values.
/// Docs: <https://developer.android.com/reference/android/graphics/ColorMatrix#setRotate(int,%20float)>
pub fn ColorMatrix::set_rotate(
  self : ColorMatrix,
  axis : Int32,
  degrees : Float,
) -> Unit {
  m_color_matrix__set_rotate.invoke_void_i32_f32(self.0, axis, degrees)
}

///|
let m_color_matrix__set_saturation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ColorMatrix", b"setSaturation", b"(F)V", false,
)

///|
/// Set the matrix to affect the saturation of colors.
/// Docs: <https://developer.android.com/reference/android/graphics/ColorMatrix#setSaturation(float)>
pub fn ColorMatrix::set_saturation(self : ColorMatrix, sat : Float) -> Unit {
  m_color_matrix__set_saturation.invoke_void_f32(self.0, sat)
}

///|
let m_color_matrix__set_scale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ColorMatrix", b"setScale", b"(FFFF)V", false,
)

///|
/// Set this colormatrix to scale by the specified values.
/// Docs: <https://developer.android.com/reference/android/graphics/ColorMatrix#setScale(float,%20float,%20float,%20float)>
pub fn ColorMatrix::set_scale(
  self : ColorMatrix,
  r_scale : Float,
  g_scale : Float,
  b_scale : Float,
  a_scale : Float,
) -> Unit {
  m_color_matrix__set_scale.invoke_void_f32_f32_f32_f32(
    self.0,
    r_scale,
    g_scale,
    b_scale,
    a_scale,
  )
}

///|
let m_color_matrix__set_yuv2rgb : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ColorMatrix", b"setYUV2RGB", b"()V", false,
)

///|
/// Set the matrix to convert from YUV to RGB
/// Docs: <https://developer.android.com/reference/android/graphics/ColorMatrix#setYUV2RGB()>
pub fn ColorMatrix::set_yuv2rgb(self : ColorMatrix) -> Unit {
  m_color_matrix__set_yuv2rgb.invoke_void_0(self.0)
}

///|
pub fn[T : @JniRuntime.JavaObject] ColorMatrix::cast(obj : T) -> ColorMatrix? {
  @JniRuntime.cast(obj.as_jobject())
}
