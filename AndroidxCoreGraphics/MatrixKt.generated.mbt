///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/MatrixKt>
/// java: androidx.core.graphics.MatrixKt
pub struct MatrixKt(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MatrixKt with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MatrixKt with fn from_jobject(obj) {
  MatrixKt(obj)
}

///|
pub impl @JniRuntime.JavaObject for MatrixKt with fn static_class_name() {
  Some(b"androidx/core/graphics/MatrixKt")
}

///|
pub impl Eq for MatrixKt with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MatrixKt with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MatrixKt with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MatrixKt with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MatrixKt with Eq::{equal, not_equal}

///|
pub extend MatrixKt with Hash::{hash_combine, hash}

///|
pub extend MatrixKt with Show::{output, to_string}

///|
pub impl @debug.Debug for MatrixKt with fn to_repr(self) {
  @debug.Repr::opaque_("MatrixKt", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend MatrixKt with @debug.Debug::{to_repr}

///|
pub(open) trait IsMatrixKt {
  fn as_matrix_kt(Self) -> MatrixKt
}

///|
pub impl IsMatrixKt for MatrixKt with fn as_matrix_kt(self) {
  self
}

///|
pub extend MatrixKt with IsMatrixKt::{as_matrix_kt}

///|
pub impl @JavaLang.IsObject for MatrixKt with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MatrixKt with @JavaLang.IsObject::{as_object}

///|
let m_matrix_kt__rotation_matrix : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/MatrixKt", b"rotationMatrix", b"(FFF)Landroid/graphics/Matrix;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/MatrixKt#rotationMatrix(float,%20float,%20float)>
pub fn MatrixKt::rotation_matrix(
  degrees : Float,
  px : Float,
  py : Float,
) -> @AndroidGraphics.Matrix {
  let args = m_matrix_kt__rotation_matrix.borrow_args(3)
  args.set_f32(0, degrees)
  args.set_f32(1, px)
  args.set_f32(2, py)
  let value = m_matrix_kt__rotation_matrix.invoke_static_obj(args)
  m_matrix_kt__rotation_matrix.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Matrix::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Matrix::from_jobject(obj)
  }
}

///|
let m_matrix_kt__scale_matrix : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/MatrixKt", b"scaleMatrix", b"(FF)Landroid/graphics/Matrix;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/MatrixKt#scaleMatrix(float,%20float)>
pub fn MatrixKt::scale_matrix(
  sx : Float,
  sy : Float,
) -> @AndroidGraphics.Matrix {
  let args = m_matrix_kt__scale_matrix.borrow_args(2)
  args.set_f32(0, sx)
  args.set_f32(1, sy)
  let value = m_matrix_kt__scale_matrix.invoke_static_obj(args)
  m_matrix_kt__scale_matrix.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Matrix::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Matrix::from_jobject(obj)
  }
}

///|
let m_matrix_kt__times : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/MatrixKt", b"times", b"(Landroid/graphics/Matrix;Landroid/graphics/Matrix;)Landroid/graphics/Matrix;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/MatrixKt#times(android.graphics.Matrix,%20android.graphics.Matrix)>
pub fn[T0 : @AndroidGraphics.IsMatrix, T1 : @AndroidGraphics.IsMatrix] MatrixKt::times(
  receiver : T0,
  m : T1,
) -> @AndroidGraphics.Matrix {
  let args = m_matrix_kt__times.borrow_args(2)
  let held0 = receiver.as_matrix().as_jobject()
  args.set_obj(0, held0)
  let held1 = m.as_matrix().as_jobject()
  args.set_obj(1, held1)
  let value = m_matrix_kt__times.invoke_static_obj(args)
  m_matrix_kt__times.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Matrix::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Matrix::from_jobject(obj)
  }
}

///|
let m_matrix_kt__translation_matrix : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/MatrixKt", b"translationMatrix", b"(FF)Landroid/graphics/Matrix;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/MatrixKt#translationMatrix(float,%20float)>
pub fn MatrixKt::translation_matrix(
  tx : Float,
  ty : Float,
) -> @AndroidGraphics.Matrix {
  let args = m_matrix_kt__translation_matrix.borrow_args(2)
  args.set_f32(0, tx)
  args.set_f32(1, ty)
  let value = m_matrix_kt__translation_matrix.invoke_static_obj(args)
  m_matrix_kt__translation_matrix.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Matrix::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Matrix::from_jobject(obj)
  }
}

///|
let m_matrix_kt__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/MatrixKt", b"values", b"(Landroid/graphics/Matrix;)[F",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/MatrixKt#values(android.graphics.Matrix)>
pub fn[T : @AndroidGraphics.IsMatrix] MatrixKt::values(
  receiver : T,
) -> @JniRuntime.JFloatArray {
  let value = m_matrix_kt__values.invoke_static_obj_obj(
    receiver.as_matrix().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JFloatArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JFloatArray::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] MatrixKt::cast(obj : T) -> MatrixKt? {
  @JniRuntime.cast(obj.as_jobject())
}
