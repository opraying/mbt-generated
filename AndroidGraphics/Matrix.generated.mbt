///|
/// The Matrix class holds a 3x3 matrix for transforming coordinates.
/// Docs: <https://developer.android.com/reference/android/graphics/Matrix>
/// java: android.graphics.Matrix
pub struct Matrix(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Matrix with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Matrix with fn from_jobject(obj) {
  Matrix(obj)
}

///|
pub impl @JniRuntime.JavaObject for Matrix with fn static_class_name() {
  Some(b"android/graphics/Matrix")
}

///|
pub impl Eq for Matrix with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Matrix with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Matrix with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Matrix with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Matrix with Eq::{equal, not_equal}

///|
pub extend Matrix with Hash::{hash_combine, hash}

///|
pub extend Matrix with Show::{output, to_string}

///|
pub impl @debug.Debug for Matrix with fn to_repr(self) {
  @debug.Repr::opaque_("Matrix", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Matrix with @debug.Debug::{to_repr}

///|
pub(open) trait IsMatrix {
  fn as_matrix(Self) -> Matrix
}

///|
pub impl IsMatrix for Matrix with fn as_matrix(self) {
  self
}

///|
pub extend Matrix with IsMatrix::{as_matrix}

///|
pub impl @JavaLang.IsObject for Matrix with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Matrix with @JavaLang.IsObject::{as_object}

///|
let f_matrix__identity_matrix : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/Matrix", b"IDENTITY_MATRIX", b"Landroid/graphics/Matrix;", true,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Matrix#IDENTITY_MATRIX>
pub fn Matrix::get_identity_matrix() -> Matrix raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  match f_matrix__identity_matrix.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Matrix::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Matrix::from_jobject(obj)
  }
}

///|
pub fn Matrix::identity_matrix_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Matrix#MPERSP_0>
pub const Matrix_MPERSP_0 : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Matrix#MPERSP_1>
pub const Matrix_MPERSP_1 : Int32 = 7

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Matrix#MPERSP_2>
pub const Matrix_MPERSP_2 : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Matrix#MSCALE_X>
pub const Matrix_MSCALE_X : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Matrix#MSCALE_Y>
pub const Matrix_MSCALE_Y : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Matrix#MSKEW_X>
pub const Matrix_MSKEW_X : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Matrix#MSKEW_Y>
pub const Matrix_MSKEW_Y : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Matrix#MTRANS_X>
pub const Matrix_MTRANS_X : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Matrix#MTRANS_Y>
pub const Matrix_MTRANS_Y : Int32 = 5

///|
let m_matrix__dump : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Matrix", b"dump", b"(Ljava/io/PrintWriter;)V", false,
)

///|
/// Dumps a human-readable shortened string of the matrix into the given stream
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Matrix#dump(java.io.PrintWriter)>
pub fn[T : @JavaIo.IsPrintWriter] Matrix::dump(
  self : Matrix,
  pw : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_matrix__dump.invoke_void_obj(self.0, pw.as_print_writer().as_jobject())
}

///|
pub fn Matrix::dump_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_matrix__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Matrix", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Returns true iff obj is a Matrix and its values equal our values.
/// Docs: <https://developer.android.com/reference/android/graphics/Matrix#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Matrix::equals(self : Matrix, obj : T) -> Bool {
  let value = m_matrix__equals.invoke_bool_obj(
    self.0,
    obj.as_object().as_jobject(),
  )
  value
}

///|
let m_matrix__get_values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Matrix", b"getValues", b"([F)V", false,
)

///|
/// Copy 9 values from the matrix into the array.
/// Docs: <https://developer.android.com/reference/android/graphics/Matrix#getValues(float[])>
pub fn Matrix::get_values(
  self : Matrix,
  values : @JniRuntime.JFloatArray,
) -> Unit {
  m_matrix__get_values.invoke_void_obj(self.0, values.as_jobject())
}

///|
let m_matrix__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Matrix", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Matrix#hashCode()>
pub fn Matrix::hash_code(self : Matrix) -> Int32 {
  let value = m_matrix__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_matrix__invert : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Matrix", b"invert", b"(Landroid/graphics/Matrix;)Z", false,
)

///|
/// If this matrix can be inverted, return true and if inverse is not null, set inverse to be the inverse of this matrix.
/// Docs: <https://developer.android.com/reference/android/graphics/Matrix#invert(android.graphics.Matrix)>
pub fn[T : IsMatrix] Matrix::invert(self : Matrix, inverse : T) -> Bool {
  let value = m_matrix__invert.invoke_bool_obj(
    self.0,
    inverse.as_matrix().as_jobject(),
  )
  value
}

///|
let m_matrix__is_affine : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Matrix", b"isAffine", b"()Z", false,
)

///|
/// Gets whether this matrix is affine.
/// Docs: <https://developer.android.com/reference/android/graphics/Matrix#isAffine()>
pub fn Matrix::is_affine(self : Matrix) -> Bool {
  let value = m_matrix__is_affine.invoke_bool_0(self.0)
  value
}

///|
let m_matrix__is_identity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Matrix", b"isIdentity", b"()Z", false,
)

///|
/// Returns true if the matrix is identity.
/// Docs: <https://developer.android.com/reference/android/graphics/Matrix#isIdentity()>
pub fn Matrix::is_identity(self : Matrix) -> Bool {
  let value = m_matrix__is_identity.invoke_bool_0(self.0)
  value
}

///|
let m_matrix__map_points : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Matrix", b"mapPoints", b"([F)V", false,
)

///|
/// Apply this matrix to the array of 2D points, and write the transformed points back into the array
/// Docs: <https://developer.android.com/reference/android/graphics/Matrix#mapPoints(float[])>
pub fn Matrix::map_points(self : Matrix, pts : @JniRuntime.JFloatArray) -> Unit {
  m_matrix__map_points.invoke_void_obj(self.0, pts.as_jobject())
}

///|
let m_matrix__map_points_array_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Matrix", b"mapPoints", b"([F[F)V", false,
)

///|
/// Apply this matrix to the array of 2D points specified by src, and write the transformed points into the array of points specified by dst.
/// Docs: <https://developer.android.com/reference/android/graphics/Matrix#mapPoints(float[],%20float[])>
pub fn Matrix::map_points_array_float(
  self : Matrix,
  dst : @JniRuntime.JFloatArray,
  src : @JniRuntime.JFloatArray,
) -> Unit {
  m_matrix__map_points_array_float.invoke_void_obj_obj(
    self.0,
    dst.as_jobject(),
    src.as_jobject(),
  )
}

///|
let m_matrix__map_points_int_array_float_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Matrix", b"mapPoints", b"([FI[FII)V", false,
)

///|
/// Apply this matrix to the array of 2D points specified by src, and write the transformed points into the array of points specified by dst.
/// Docs: <https://developer.android.com/reference/android/graphics/Matrix#mapPoints(float[],%20int,%20float[],%20int,%20int)>
pub fn Matrix::map_points_int_array_float_int_int(
  self : Matrix,
  dst : @JniRuntime.JFloatArray,
  dst_index : Int32,
  src : @JniRuntime.JFloatArray,
  src_index : Int32,
  point_count : Int32,
) -> Unit {
  let args = m_matrix__map_points_int_array_float_int_int.borrow_args(5)
  let held0 = dst.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, dst_index)
  let held2 = src.as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, src_index)
  args.set_i32(4, point_count)
  m_matrix__map_points_int_array_float_int_int.invoke_void(self.0, args)
  m_matrix__map_points_int_array_float_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
}

///|
let m_matrix__map_radius : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Matrix", b"mapRadius", b"(F)F", false,
)

///|
/// Return the mean radius of a circle after it has been mapped by this matrix.
/// Docs: <https://developer.android.com/reference/android/graphics/Matrix#mapRadius(float)>
pub fn Matrix::map_radius(self : Matrix, radius : Float) -> Float {
  let args = m_matrix__map_radius.borrow_args(1)
  args.set_f32(0, radius)
  let value = m_matrix__map_radius.invoke_f32(self.0, args)
  m_matrix__map_radius.release_args()
  value
}

///|
let m_matrix__map_rect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Matrix", b"mapRect", b"(Landroid/graphics/RectF;)Z", false,
)

///|
/// Apply this matrix to the rectangle, and write the transformed rectangle back into it.
/// Docs: <https://developer.android.com/reference/android/graphics/Matrix#mapRect(android.graphics.RectF)>
pub fn[T : IsRectF] Matrix::map_rect(self : Matrix, rect : T) -> Bool {
  let value = m_matrix__map_rect.invoke_bool_obj(
    self.0,
    rect.as_rect_f().as_jobject(),
  )
  value
}

///|
let m_matrix__map_rect_rect_f : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Matrix", b"mapRect", b"(Landroid/graphics/RectF;Landroid/graphics/RectF;)Z",
  false,
)

///|
/// Apply this matrix to the src rectangle, and write the transformed rectangle into dst.
/// Docs: <https://developer.android.com/reference/android/graphics/Matrix#mapRect(android.graphics.RectF,%20android.graphics.RectF)>
pub fn[T0 : IsRectF, T1 : IsRectF] Matrix::map_rect_rect_f(
  self : Matrix,
  dst : T0,
  src : T1,
) -> Bool {
  let args = m_matrix__map_rect_rect_f.borrow_args(2)
  let held0 = dst.as_rect_f().as_jobject()
  args.set_obj(0, held0)
  let held1 = src.as_rect_f().as_jobject()
  args.set_obj(1, held1)
  let value = m_matrix__map_rect_rect_f.invoke_bool(self.0, args)
  m_matrix__map_rect_rect_f.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_matrix__map_vectors : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Matrix", b"mapVectors", b"([F)V", false,
)

///|
/// Apply this matrix to the array of 2D vectors, and write the transformed vectors back into the array.
/// Docs: <https://developer.android.com/reference/android/graphics/Matrix#mapVectors(float[])>
pub fn Matrix::map_vectors(
  self : Matrix,
  vecs : @JniRuntime.JFloatArray,
) -> Unit {
  m_matrix__map_vectors.invoke_void_obj(self.0, vecs.as_jobject())
}

///|
let m_matrix__map_vectors_array_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Matrix", b"mapVectors", b"([F[F)V", false,
)

///|
/// Apply this matrix to the array of 2D vectors specified by src, and write the transformed vectors into the array of vectors specified by dst.
/// Docs: <https://developer.android.com/reference/android/graphics/Matrix#mapVectors(float[],%20float[])>
pub fn Matrix::map_vectors_array_float(
  self : Matrix,
  dst : @JniRuntime.JFloatArray,
  src : @JniRuntime.JFloatArray,
) -> Unit {
  m_matrix__map_vectors_array_float.invoke_void_obj_obj(
    self.0,
    dst.as_jobject(),
    src.as_jobject(),
  )
}

///|
let m_matrix__map_vectors_int_array_float_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Matrix", b"mapVectors", b"([FI[FII)V", false,
)

///|
/// Apply this matrix to the array of 2D vectors specified by src, and write the transformed vectors into the array of vectors specified by dst.
/// Docs: <https://developer.android.com/reference/android/graphics/Matrix#mapVectors(float[],%20int,%20float[],%20int,%20int)>
pub fn Matrix::map_vectors_int_array_float_int_int(
  self : Matrix,
  dst : @JniRuntime.JFloatArray,
  dst_index : Int32,
  src : @JniRuntime.JFloatArray,
  src_index : Int32,
  vector_count : Int32,
) -> Unit {
  let args = m_matrix__map_vectors_int_array_float_int_int.borrow_args(5)
  let held0 = dst.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, dst_index)
  let held2 = src.as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, src_index)
  args.set_i32(4, vector_count)
  m_matrix__map_vectors_int_array_float_int_int.invoke_void(self.0, args)
  m_matrix__map_vectors_int_array_float_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
}

///|
let m_matrix__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Matrix", b"<init>", b"()V", false,
)

///|
/// Create an identity matrix
/// Docs: <https://developer.android.com/reference/android/graphics/Matrix#Matrix()>
pub fn Matrix::new() -> Matrix {
  let made = m_matrix__new.invoke_new_0()
  match made {
    Some(obj) => Matrix::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Matrix::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_matrix__new_matrix : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Matrix", b"<init>", b"(Landroid/graphics/Matrix;)V", false,
)

///|
/// Create a matrix that is a (deep) copy of src
/// Docs: <https://developer.android.com/reference/android/graphics/Matrix#Matrix(android.graphics.Matrix)>
pub fn[T : IsMatrix] Matrix::new_matrix(src : T) -> Matrix {
  let made = m_matrix__new_matrix.invoke_new_obj(src.as_matrix().as_jobject())
  match made {
    Some(obj) => Matrix::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Matrix::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_matrix__post_concat : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Matrix", b"postConcat", b"(Landroid/graphics/Matrix;)Z", false,
)

///|
/// Postconcats the matrix with the specified matrix.
/// Docs: <https://developer.android.com/reference/android/graphics/Matrix#postConcat(android.graphics.Matrix)>
pub fn[T : IsMatrix] Matrix::post_concat(self : Matrix, other : T) -> Bool {
  let value = m_matrix__post_concat.invoke_bool_obj(
    self.0,
    other.as_matrix().as_jobject(),
  )
  value
}

///|
let m_matrix__post_rotate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Matrix", b"postRotate", b"(F)Z", false,
)

///|
/// Postconcats the matrix with the specified rotation.
/// Docs: <https://developer.android.com/reference/android/graphics/Matrix#postRotate(float)>
pub fn Matrix::post_rotate(self : Matrix, degrees : Float) -> Bool {
  let args = m_matrix__post_rotate.borrow_args(1)
  args.set_f32(0, degrees)
  let value = m_matrix__post_rotate.invoke_bool(self.0, args)
  m_matrix__post_rotate.release_args()
  value
}

///|
let m_matrix__post_rotate_float_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Matrix", b"postRotate", b"(FFF)Z", false,
)

///|
/// Postconcats the matrix with the specified rotation.
/// Docs: <https://developer.android.com/reference/android/graphics/Matrix#postRotate(float,%20float,%20float)>
pub fn Matrix::post_rotate_float_float(
  self : Matrix,
  degrees : Float,
  px : Float,
  py : Float,
) -> Bool {
  let args = m_matrix__post_rotate_float_float.borrow_args(3)
  args.set_f32(0, degrees)
  args.set_f32(1, px)
  args.set_f32(2, py)
  let value = m_matrix__post_rotate_float_float.invoke_bool(self.0, args)
  m_matrix__post_rotate_float_float.release_args()
  value
}

///|
let m_matrix__post_scale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Matrix", b"postScale", b"(FF)Z", false,
)

///|
/// Postconcats the matrix with the specified scale.
/// Docs: <https://developer.android.com/reference/android/graphics/Matrix#postScale(float,%20float)>
pub fn Matrix::post_scale(self : Matrix, sx : Float, sy : Float) -> Bool {
  let args = m_matrix__post_scale.borrow_args(2)
  args.set_f32(0, sx)
  args.set_f32(1, sy)
  let value = m_matrix__post_scale.invoke_bool(self.0, args)
  m_matrix__post_scale.release_args()
  value
}

///|
let m_matrix__post_scale_float_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Matrix", b"postScale", b"(FFFF)Z", false,
)

///|
/// Postconcats the matrix with the specified scale.
/// Docs: <https://developer.android.com/reference/android/graphics/Matrix#postScale(float,%20float,%20float,%20float)>
pub fn Matrix::post_scale_float_float(
  self : Matrix,
  sx : Float,
  sy : Float,
  px : Float,
  py : Float,
) -> Bool {
  let args = m_matrix__post_scale_float_float.borrow_args(4)
  args.set_f32(0, sx)
  args.set_f32(1, sy)
  args.set_f32(2, px)
  args.set_f32(3, py)
  let value = m_matrix__post_scale_float_float.invoke_bool(self.0, args)
  m_matrix__post_scale_float_float.release_args()
  value
}

///|
let m_matrix__post_skew : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Matrix", b"postSkew", b"(FF)Z", false,
)

///|
/// Postconcats the matrix with the specified skew.
/// Docs: <https://developer.android.com/reference/android/graphics/Matrix#postSkew(float,%20float)>
pub fn Matrix::post_skew(self : Matrix, kx : Float, ky : Float) -> Bool {
  let args = m_matrix__post_skew.borrow_args(2)
  args.set_f32(0, kx)
  args.set_f32(1, ky)
  let value = m_matrix__post_skew.invoke_bool(self.0, args)
  m_matrix__post_skew.release_args()
  value
}

///|
let m_matrix__post_skew_float_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Matrix", b"postSkew", b"(FFFF)Z", false,
)

///|
/// Postconcats the matrix with the specified skew.
/// Docs: <https://developer.android.com/reference/android/graphics/Matrix#postSkew(float,%20float,%20float,%20float)>
pub fn Matrix::post_skew_float_float(
  self : Matrix,
  kx : Float,
  ky : Float,
  px : Float,
  py : Float,
) -> Bool {
  let args = m_matrix__post_skew_float_float.borrow_args(4)
  args.set_f32(0, kx)
  args.set_f32(1, ky)
  args.set_f32(2, px)
  args.set_f32(3, py)
  let value = m_matrix__post_skew_float_float.invoke_bool(self.0, args)
  m_matrix__post_skew_float_float.release_args()
  value
}

///|
let m_matrix__post_translate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Matrix", b"postTranslate", b"(FF)Z", false,
)

///|
/// Postconcats the matrix with the specified translation.
/// Docs: <https://developer.android.com/reference/android/graphics/Matrix#postTranslate(float,%20float)>
pub fn Matrix::post_translate(self : Matrix, dx : Float, dy : Float) -> Bool {
  let args = m_matrix__post_translate.borrow_args(2)
  args.set_f32(0, dx)
  args.set_f32(1, dy)
  let value = m_matrix__post_translate.invoke_bool(self.0, args)
  m_matrix__post_translate.release_args()
  value
}

///|
let m_matrix__pre_concat : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Matrix", b"preConcat", b"(Landroid/graphics/Matrix;)Z", false,
)

///|
/// Preconcats the matrix with the specified matrix.
/// Docs: <https://developer.android.com/reference/android/graphics/Matrix#preConcat(android.graphics.Matrix)>
pub fn[T : IsMatrix] Matrix::pre_concat(self : Matrix, other : T) -> Bool {
  let value = m_matrix__pre_concat.invoke_bool_obj(
    self.0,
    other.as_matrix().as_jobject(),
  )
  value
}

///|
let m_matrix__pre_rotate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Matrix", b"preRotate", b"(F)Z", false,
)

///|
/// Preconcats the matrix with the specified rotation.
/// Docs: <https://developer.android.com/reference/android/graphics/Matrix#preRotate(float)>
pub fn Matrix::pre_rotate(self : Matrix, degrees : Float) -> Bool {
  let args = m_matrix__pre_rotate.borrow_args(1)
  args.set_f32(0, degrees)
  let value = m_matrix__pre_rotate.invoke_bool(self.0, args)
  m_matrix__pre_rotate.release_args()
  value
}

///|
let m_matrix__pre_rotate_float_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Matrix", b"preRotate", b"(FFF)Z", false,
)

///|
/// Preconcats the matrix with the specified rotation.
/// Docs: <https://developer.android.com/reference/android/graphics/Matrix#preRotate(float,%20float,%20float)>
pub fn Matrix::pre_rotate_float_float(
  self : Matrix,
  degrees : Float,
  px : Float,
  py : Float,
) -> Bool {
  let args = m_matrix__pre_rotate_float_float.borrow_args(3)
  args.set_f32(0, degrees)
  args.set_f32(1, px)
  args.set_f32(2, py)
  let value = m_matrix__pre_rotate_float_float.invoke_bool(self.0, args)
  m_matrix__pre_rotate_float_float.release_args()
  value
}

///|
let m_matrix__pre_scale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Matrix", b"preScale", b"(FF)Z", false,
)

///|
/// Preconcats the matrix with the specified scale.
/// Docs: <https://developer.android.com/reference/android/graphics/Matrix#preScale(float,%20float)>
pub fn Matrix::pre_scale(self : Matrix, sx : Float, sy : Float) -> Bool {
  let args = m_matrix__pre_scale.borrow_args(2)
  args.set_f32(0, sx)
  args.set_f32(1, sy)
  let value = m_matrix__pre_scale.invoke_bool(self.0, args)
  m_matrix__pre_scale.release_args()
  value
}

///|
let m_matrix__pre_scale_float_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Matrix", b"preScale", b"(FFFF)Z", false,
)

///|
/// Preconcats the matrix with the specified scale.
/// Docs: <https://developer.android.com/reference/android/graphics/Matrix#preScale(float,%20float,%20float,%20float)>
pub fn Matrix::pre_scale_float_float(
  self : Matrix,
  sx : Float,
  sy : Float,
  px : Float,
  py : Float,
) -> Bool {
  let args = m_matrix__pre_scale_float_float.borrow_args(4)
  args.set_f32(0, sx)
  args.set_f32(1, sy)
  args.set_f32(2, px)
  args.set_f32(3, py)
  let value = m_matrix__pre_scale_float_float.invoke_bool(self.0, args)
  m_matrix__pre_scale_float_float.release_args()
  value
}

///|
let m_matrix__pre_skew : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Matrix", b"preSkew", b"(FF)Z", false,
)

///|
/// Preconcats the matrix with the specified skew.
/// Docs: <https://developer.android.com/reference/android/graphics/Matrix#preSkew(float,%20float)>
pub fn Matrix::pre_skew(self : Matrix, kx : Float, ky : Float) -> Bool {
  let args = m_matrix__pre_skew.borrow_args(2)
  args.set_f32(0, kx)
  args.set_f32(1, ky)
  let value = m_matrix__pre_skew.invoke_bool(self.0, args)
  m_matrix__pre_skew.release_args()
  value
}

///|
let m_matrix__pre_skew_float_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Matrix", b"preSkew", b"(FFFF)Z", false,
)

///|
/// Preconcats the matrix with the specified skew.
/// Docs: <https://developer.android.com/reference/android/graphics/Matrix#preSkew(float,%20float,%20float,%20float)>
pub fn Matrix::pre_skew_float_float(
  self : Matrix,
  kx : Float,
  ky : Float,
  px : Float,
  py : Float,
) -> Bool {
  let args = m_matrix__pre_skew_float_float.borrow_args(4)
  args.set_f32(0, kx)
  args.set_f32(1, ky)
  args.set_f32(2, px)
  args.set_f32(3, py)
  let value = m_matrix__pre_skew_float_float.invoke_bool(self.0, args)
  m_matrix__pre_skew_float_float.release_args()
  value
}

///|
let m_matrix__pre_translate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Matrix", b"preTranslate", b"(FF)Z", false,
)

///|
/// Preconcats the matrix with the specified translation.
/// Docs: <https://developer.android.com/reference/android/graphics/Matrix#preTranslate(float,%20float)>
pub fn Matrix::pre_translate(self : Matrix, dx : Float, dy : Float) -> Bool {
  let args = m_matrix__pre_translate.borrow_args(2)
  args.set_f32(0, dx)
  args.set_f32(1, dy)
  let value = m_matrix__pre_translate.invoke_bool(self.0, args)
  m_matrix__pre_translate.release_args()
  value
}

///|
let m_matrix__rect_stays_rect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Matrix", b"rectStaysRect", b"()Z", false,
)

///|
/// Returns true if will map a rectangle to another rectangle.
/// Docs: <https://developer.android.com/reference/android/graphics/Matrix#rectStaysRect()>
pub fn Matrix::rect_stays_rect(self : Matrix) -> Bool {
  let value = m_matrix__rect_stays_rect.invoke_bool_0(self.0)
  value
}

///|
let m_matrix__reset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Matrix", b"reset", b"()V", false,
)

///|
/// Set the matrix to identity
/// Docs: <https://developer.android.com/reference/android/graphics/Matrix#reset()>
pub fn Matrix::reset(self : Matrix) -> Unit {
  m_matrix__reset.invoke_void_0(self.0)
}

///|
let m_matrix__set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Matrix", b"set", b"(Landroid/graphics/Matrix;)V", false,
)

///|
/// (deep) copy the src matrix into this matrix.
/// Docs: <https://developer.android.com/reference/android/graphics/Matrix#set(android.graphics.Matrix)>
pub fn[T : IsMatrix] Matrix::set(self : Matrix, src : T) -> Unit {
  m_matrix__set.invoke_void_obj(self.0, src.as_matrix().as_jobject())
}

///|
let m_matrix__set_concat : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Matrix", b"setConcat", b"(Landroid/graphics/Matrix;Landroid/graphics/Matrix;)Z",
  false,
)

///|
/// Set the matrix to the concatenation of the two specified matrices and return true.
/// Docs: <https://developer.android.com/reference/android/graphics/Matrix#setConcat(android.graphics.Matrix,%20android.graphics.Matrix)>
pub fn[T0 : IsMatrix, T1 : IsMatrix] Matrix::set_concat(
  self : Matrix,
  a : T0,
  b : T1,
) -> Bool {
  let args = m_matrix__set_concat.borrow_args(2)
  let held0 = a.as_matrix().as_jobject()
  args.set_obj(0, held0)
  let held1 = b.as_matrix().as_jobject()
  args.set_obj(1, held1)
  let value = m_matrix__set_concat.invoke_bool(self.0, args)
  m_matrix__set_concat.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_matrix__set_poly_to_poly : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Matrix", b"setPolyToPoly", b"([FI[FII)Z", false,
)

///|
/// Set the matrix such that the specified src points would map to the specified dst points.
/// Docs: <https://developer.android.com/reference/android/graphics/Matrix#setPolyToPoly(float[],%20int,%20float[],%20int,%20int)>
pub fn Matrix::set_poly_to_poly(
  self : Matrix,
  src : @JniRuntime.JFloatArray,
  src_index : Int32,
  dst : @JniRuntime.JFloatArray,
  dst_index : Int32,
  point_count : Int32,
) -> Bool {
  let args = m_matrix__set_poly_to_poly.borrow_args(5)
  let held0 = src.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, src_index)
  let held2 = dst.as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, dst_index)
  args.set_i32(4, point_count)
  let value = m_matrix__set_poly_to_poly.invoke_bool(self.0, args)
  m_matrix__set_poly_to_poly.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_matrix__set_rect_to_rect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Matrix", b"setRectToRect", b"(Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/Matrix$ScaleToFit;)Z",
  false,
)

///|
/// Set the matrix to the scale and translate values that map the source rectangle to the destination rectangle, returning true if the result can be represented.
/// Docs: <https://developer.android.com/reference/android/graphics/Matrix#setRectToRect(android.graphics.RectF,%20android.graphics.RectF,%20android.graphics.Matrix.ScaleToFit)>
pub fn[T0 : IsRectF, T1 : IsRectF, T2 : IsMatrix_ScaleToFit] Matrix::set_rect_to_rect(
  self : Matrix,
  src : T0,
  dst : T1,
  stf : T2,
) -> Bool {
  let args = m_matrix__set_rect_to_rect.borrow_args(3)
  let held0 = src.as_rect_f().as_jobject()
  args.set_obj(0, held0)
  let held1 = dst.as_rect_f().as_jobject()
  args.set_obj(1, held1)
  let held2 = stf.as_matrix_scale_to_fit().as_jobject()
  args.set_obj(2, held2)
  let value = m_matrix__set_rect_to_rect.invoke_bool(self.0, args)
  m_matrix__set_rect_to_rect.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_matrix__set_rotate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Matrix", b"setRotate", b"(F)V", false,
)

///|
/// Set the matrix to rotate about (0,0) by the specified number of degrees.
/// Docs: <https://developer.android.com/reference/android/graphics/Matrix#setRotate(float)>
pub fn Matrix::set_rotate(self : Matrix, degrees : Float) -> Unit {
  m_matrix__set_rotate.invoke_void_f32(self.0, degrees)
}

///|
let m_matrix__set_rotate_float_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Matrix", b"setRotate", b"(FFF)V", false,
)

///|
/// Set the matrix to rotate by the specified number of degrees, with a pivot point at (px, py).
/// Docs: <https://developer.android.com/reference/android/graphics/Matrix#setRotate(float,%20float,%20float)>
pub fn Matrix::set_rotate_float_float(
  self : Matrix,
  degrees : Float,
  px : Float,
  py : Float,
) -> Unit {
  let args = m_matrix__set_rotate_float_float.borrow_args(3)
  args.set_f32(0, degrees)
  args.set_f32(1, px)
  args.set_f32(2, py)
  m_matrix__set_rotate_float_float.invoke_void(self.0, args)
  m_matrix__set_rotate_float_float.release_args()
}

///|
let m_matrix__set_scale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Matrix", b"setScale", b"(FF)V", false,
)

///|
/// Set the matrix to scale by sx and sy.
/// Docs: <https://developer.android.com/reference/android/graphics/Matrix#setScale(float,%20float)>
pub fn Matrix::set_scale(self : Matrix, sx : Float, sy : Float) -> Unit {
  m_matrix__set_scale.invoke_void_f32_f32(self.0, sx, sy)
}

///|
let m_matrix__set_scale_float_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Matrix", b"setScale", b"(FFFF)V", false,
)

///|
/// Set the matrix to scale by sx and sy, with a pivot point at (px, py).
/// Docs: <https://developer.android.com/reference/android/graphics/Matrix#setScale(float,%20float,%20float,%20float)>
pub fn Matrix::set_scale_float_float(
  self : Matrix,
  sx : Float,
  sy : Float,
  px : Float,
  py : Float,
) -> Unit {
  m_matrix__set_scale_float_float.invoke_void_f32_f32_f32_f32(
    self.0,
    sx,
    sy,
    px,
    py,
  )
}

///|
let m_matrix__set_sin_cos : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Matrix", b"setSinCos", b"(FF)V", false,
)

///|
/// Set the matrix to rotate by the specified sine and cosine values.
/// Docs: <https://developer.android.com/reference/android/graphics/Matrix#setSinCos(float,%20float)>
pub fn Matrix::set_sin_cos(
  self : Matrix,
  sin_value : Float,
  cos_value : Float,
) -> Unit {
  m_matrix__set_sin_cos.invoke_void_f32_f32(self.0, sin_value, cos_value)
}

///|
let m_matrix__set_sin_cos_float_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Matrix", b"setSinCos", b"(FFFF)V", false,
)

///|
/// Set the matrix to rotate by the specified sine and cosine values, with a pivot point at (px, py).
/// Docs: <https://developer.android.com/reference/android/graphics/Matrix#setSinCos(float,%20float,%20float,%20float)>
pub fn Matrix::set_sin_cos_float_float(
  self : Matrix,
  sin_value : Float,
  cos_value : Float,
  px : Float,
  py : Float,
) -> Unit {
  m_matrix__set_sin_cos_float_float.invoke_void_f32_f32_f32_f32(
    self.0,
    sin_value,
    cos_value,
    px,
    py,
  )
}

///|
let m_matrix__set_skew : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Matrix", b"setSkew", b"(FF)V", false,
)

///|
/// Set the matrix to skew by sx and sy.
/// Docs: <https://developer.android.com/reference/android/graphics/Matrix#setSkew(float,%20float)>
pub fn Matrix::set_skew(self : Matrix, kx : Float, ky : Float) -> Unit {
  m_matrix__set_skew.invoke_void_f32_f32(self.0, kx, ky)
}

///|
let m_matrix__set_skew_float_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Matrix", b"setSkew", b"(FFFF)V", false,
)

///|
/// Set the matrix to skew by sx and sy, with a pivot point at (px, py).
/// Docs: <https://developer.android.com/reference/android/graphics/Matrix#setSkew(float,%20float,%20float,%20float)>
pub fn Matrix::set_skew_float_float(
  self : Matrix,
  kx : Float,
  ky : Float,
  px : Float,
  py : Float,
) -> Unit {
  m_matrix__set_skew_float_float.invoke_void_f32_f32_f32_f32(
    self.0,
    kx,
    ky,
    px,
    py,
  )
}

///|
let m_matrix__set_translate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Matrix", b"setTranslate", b"(FF)V", false,
)

///|
/// Set the matrix to translate by (dx, dy).
/// Docs: <https://developer.android.com/reference/android/graphics/Matrix#setTranslate(float,%20float)>
pub fn Matrix::set_translate(self : Matrix, dx : Float, dy : Float) -> Unit {
  m_matrix__set_translate.invoke_void_f32_f32(self.0, dx, dy)
}

///|
let m_matrix__set_values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Matrix", b"setValues", b"([F)V", false,
)

///|
/// Copy 9 values from the array into the matrix.
/// Docs: <https://developer.android.com/reference/android/graphics/Matrix#setValues(float[])>
pub fn Matrix::set_values(
  self : Matrix,
  values : @JniRuntime.JFloatArray,
) -> Unit {
  m_matrix__set_values.invoke_void_obj(self.0, values.as_jobject())
}

///|
let m_matrix__to_short_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Matrix", b"toShortString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Matrix#toShortString()>
pub fn Matrix::to_short_string(self : Matrix) -> String? {
  let value = m_matrix__to_short_string.invoke_string_0(self.0)
  value
}

///|
let m_matrix__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Matrix", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Matrix#toString()>
pub fn Matrix::to_string_(self : Matrix) -> String? {
  let value = m_matrix__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] Matrix::cast(obj : T) -> Matrix? {
  @JniRuntime.cast(obj.as_jobject())
}
