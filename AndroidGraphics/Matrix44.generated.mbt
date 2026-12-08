///|
/// The Matrix44 class holds a 4x4 matrix for transforming coordinates.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Matrix44>
/// java: android.graphics.Matrix44
pub struct Matrix44(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Matrix44 with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Matrix44 with fn from_jobject(obj) {
  Matrix44(obj)
}

///|
pub impl @JniRuntime.JavaObject for Matrix44 with fn static_class_name() {
  Some(b"android/graphics/Matrix44")
}

///|
pub impl Eq for Matrix44 with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Matrix44 with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Matrix44 with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Matrix44 with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Matrix44 with Eq::{equal, not_equal}

///|
pub extend Matrix44 with Hash::{hash_combine, hash}

///|
pub extend Matrix44 with Show::{output, to_string}

///|
pub impl @debug.Debug for Matrix44 with fn to_repr(self) {
  @debug.Repr::opaque_("Matrix44", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Matrix44 with @debug.Debug::{to_repr}

///|
pub(open) trait IsMatrix44 {
  fn as_matrix44(Self) -> Matrix44
}

///|
pub impl IsMatrix44 for Matrix44 with fn as_matrix44(self) {
  self
}

///|
pub extend Matrix44 with IsMatrix44::{as_matrix44}

///|
pub impl @JavaLang.IsObject for Matrix44 with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Matrix44 with @JavaLang.IsObject::{as_object}

///|
let m_matrix44__concat : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Matrix44", b"concat", b"(Landroid/graphics/Matrix44;)Landroid/graphics/Matrix44;",
  false,
)

///|
/// Multiplies `this` matrix (A) and provided Matrix (B) in the order of A * B.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Matrix44#concat(android.graphics.Matrix44)>
pub fn[T : IsMatrix44] Matrix44::concat(
  self : Matrix44,
  b : T,
) -> Matrix44 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_matrix44__concat.invoke_obj_obj(
    self.0,
    b.as_matrix44().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Matrix44::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Matrix44::from_jobject(obj)
  }
}

///|
pub fn Matrix44::concat_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_matrix44__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Matrix44", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Matrix44#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Matrix44::equals(
  self : Matrix44,
  obj : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_matrix44__equals.invoke_bool_obj(
    self.0,
    obj.as_object().as_jobject(),
  )
  value
}

///|
pub fn Matrix44::equals_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_matrix44__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Matrix44", b"get", b"(II)F", false,
)

///|
/// Gets the value at the matrix's row and column.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Matrix44#get(int,%20int)>
pub fn Matrix44::get(
  self : Matrix44,
  row : Int32,
  col : Int32,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_matrix44__get.borrow_args(2)
  args.set_i32(0, row)
  args.set_i32(1, col)
  let value = m_matrix44__get.invoke_f32(self.0, args)
  m_matrix44__get.release_args()
  value
}

///|
pub fn Matrix44::get_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_matrix44__get_values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Matrix44", b"getValues", b"([F)V", false,
)

///|
/// Copies matrix values into the provided array in row-major order.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Matrix44#getValues(float[])>
pub fn Matrix44::get_values(
  self : Matrix44,
  dst : @JniRuntime.JFloatArray,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_matrix44__get_values.invoke_void_obj(self.0, dst.as_jobject())
}

///|
pub fn Matrix44::get_values_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_matrix44__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Matrix44", b"hashCode", b"()I", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Matrix44#hashCode()>
pub fn Matrix44::hash_code(self : Matrix44) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_matrix44__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn Matrix44::hash_code_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_matrix44__invert : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Matrix44", b"invert", b"()Z", false,
)

///|
/// Inverts the Matrix44, then return true if successful, false if unable to invert.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Matrix44#invert()>
pub fn Matrix44::invert(self : Matrix44) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_matrix44__invert.invoke_bool_0(self.0)
  value
}

///|
pub fn Matrix44::invert_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_matrix44__is_identity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Matrix44", b"isIdentity", b"()Z", false,
)

///|
/// Returns true if Matrix44 is equal to identity matrix.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Matrix44#isIdentity()>
pub fn Matrix44::is_identity(
  self : Matrix44,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_matrix44__is_identity.invoke_bool_0(self.0)
  value
}

///|
pub fn Matrix44::is_identity_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_matrix44__map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Matrix44", b"map", b"(FFFF)[F", false,
)

///|
/// Multiplies (x, y, z, w) vector by the Matrix44, then returns the new (x, y, z, w).
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Matrix44#map(float,%20float,%20float,%20float)>
pub fn Matrix44::map(
  self : Matrix44,
  x : Float,
  y : Float,
  z : Float,
  w : Float,
) -> @JniRuntime.JFloatArray raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_matrix44__map.borrow_args(4)
  args.set_f32(0, x)
  args.set_f32(1, y)
  args.set_f32(2, z)
  args.set_f32(3, w)
  let value = m_matrix44__map.invoke_obj(self.0, args)
  m_matrix44__map.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JFloatArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JFloatArray::from_jobject(obj)
  }
}

///|
pub fn Matrix44::map_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_matrix44__map_array_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Matrix44", b"map", b"(FFFF[F)V", false,
)

///|
/// Multiplies (x, y, z, w) vector by the Matrix44, then returns the new (x, y, z, w).
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Matrix44#map(float,%20float,%20float,%20float,%20float[])>
pub fn Matrix44::map_array_float(
  self : Matrix44,
  x : Float,
  y : Float,
  z : Float,
  w : Float,
  dst : @JniRuntime.JFloatArray,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_matrix44__map_array_float.invoke_void_f32_f32_f32_f32_obj(
    self.0,
    x,
    y,
    z,
    w,
    dst.as_jobject(),
  )
}

///|
pub fn Matrix44::map_array_float_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_matrix44__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Matrix44", b"<init>", b"()V", false,
)

///|
/// The default Matrix44 constructor will instantiate an identity matrix.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Matrix44#Matrix44()>
pub fn Matrix44::new() -> Matrix44 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let made = m_matrix44__new.invoke_new_0()
  match made {
    Some(obj) => Matrix44::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Matrix44::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn Matrix44::new_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_matrix44__new_matrix : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Matrix44", b"<init>", b"(Landroid/graphics/Matrix;)V", false,
)

///|
/// Creates and returns a Matrix44 by taking the 3x3 Matrix and placing it on the 0 of the z-axis by setting row `2` and column `2` to the identity as seen in the following operation: [
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Matrix44#Matrix44(android.graphics.Matrix)>
pub fn[T : IsMatrix] Matrix44::new_matrix(
  mat : T,
) -> Matrix44 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let made = m_matrix44__new_matrix.invoke_new_obj(mat.as_matrix().as_jobject())
  match made {
    Some(obj) => Matrix44::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Matrix44::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn Matrix44::new_matrix_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_matrix44__reset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Matrix44", b"reset", b"()V", false,
)

///|
/// Sets the Matrix44 to the identity matrix.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Matrix44#reset()>
pub fn Matrix44::reset(self : Matrix44) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_matrix44__reset.invoke_void_0(self.0)
}

///|
pub fn Matrix44::reset_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_matrix44__rotate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Matrix44", b"rotate", b"(FFFF)Landroid/graphics/Matrix44;",
  false,
)

///|
/// Applies a rotation around a given axis, then returns self.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Matrix44#rotate(float,%20float,%20float,%20float)>
pub fn Matrix44::rotate(
  self : Matrix44,
  deg : Float,
  x_comp : Float,
  y_comp : Float,
  z_comp : Float,
) -> Matrix44 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_matrix44__rotate.borrow_args(4)
  args.set_f32(0, deg)
  args.set_f32(1, x_comp)
  args.set_f32(2, y_comp)
  args.set_f32(3, z_comp)
  let value = m_matrix44__rotate.invoke_obj(self.0, args)
  m_matrix44__rotate.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Matrix44::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Matrix44::from_jobject(obj)
  }
}

///|
pub fn Matrix44::rotate_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_matrix44__scale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Matrix44", b"scale", b"(FFF)Landroid/graphics/Matrix44;", false,
)

///|
/// Applies scaling factors to `this` Matrix44, then returns self.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Matrix44#scale(float,%20float,%20float)>
pub fn Matrix44::scale(
  self : Matrix44,
  x : Float,
  y : Float,
  z : Float,
) -> Matrix44 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_matrix44__scale.borrow_args(3)
  args.set_f32(0, x)
  args.set_f32(1, y)
  args.set_f32(2, z)
  let value = m_matrix44__scale.invoke_obj(self.0, args)
  m_matrix44__scale.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Matrix44::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Matrix44::from_jobject(obj)
  }
}

///|
pub fn Matrix44::scale_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_matrix44__set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Matrix44", b"set", b"(IIF)V", false,
)

///|
/// Sets the value at the matrix's row and column to the provided value.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Matrix44#set(int,%20int,%20float)>
pub fn Matrix44::set(
  self : Matrix44,
  row : Int32,
  col : Int32,
  val : Float,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_matrix44__set.borrow_args(3)
  args.set_i32(0, row)
  args.set_i32(1, col)
  args.set_f32(2, val)
  m_matrix44__set.invoke_void(self.0, args)
  m_matrix44__set.release_args()
}

///|
pub fn Matrix44::set_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_matrix44__set_values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Matrix44", b"setValues", b"([F)V", false,
)

///|
/// Replaces the Matrix's values with the values in the provided array.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Matrix44#setValues(float[])>
pub fn Matrix44::set_values(
  self : Matrix44,
  src : @JniRuntime.JFloatArray,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_matrix44__set_values.invoke_void_obj(self.0, src.as_jobject())
}

///|
pub fn Matrix44::set_values_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_matrix44__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Matrix44", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Matrix44#toString()>
pub fn Matrix44::to_string_(
  self : Matrix44,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_matrix44__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn Matrix44::to_string__available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_matrix44__translate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Matrix44", b"translate", b"(FFF)Landroid/graphics/Matrix44;",
  false,
)

///|
/// Applies a translation to `this` Matrix44, then returns self.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Matrix44#translate(float,%20float,%20float)>
pub fn Matrix44::translate(
  self : Matrix44,
  x : Float,
  y : Float,
  z : Float,
) -> Matrix44 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_matrix44__translate.borrow_args(3)
  args.set_f32(0, x)
  args.set_f32(1, y)
  args.set_f32(2, z)
  let value = m_matrix44__translate.invoke_obj(self.0, args)
  m_matrix44__translate.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Matrix44::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Matrix44::from_jobject(obj)
  }
}

///|
pub fn Matrix44::translate_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
pub fn[T : @JniRuntime.JavaObject] Matrix44::cast(obj : T) -> Matrix44? {
  @JniRuntime.cast(obj.as_jobject())
}
