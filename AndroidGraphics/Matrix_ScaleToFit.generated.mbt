///|
/// Controls how the src rect should align into the dst rect for setRectToRect().
/// signature: Ljava/lang/Enum<Landroid/graphics/Matrix$ScaleToFit;>;
/// Docs: <https://developer.android.com/reference/android/graphics/Matrix.ScaleToFit>
/// java: android.graphics.Matrix$ScaleToFit
pub struct Matrix_ScaleToFit(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Matrix_ScaleToFit with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Matrix_ScaleToFit with fn from_jobject(obj) {
  Matrix_ScaleToFit(obj)
}

///|
pub impl @JniRuntime.JavaObject for Matrix_ScaleToFit with fn static_class_name() {
  Some(b"android/graphics/Matrix$ScaleToFit")
}

///|
pub impl Eq for Matrix_ScaleToFit with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Matrix_ScaleToFit with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Matrix_ScaleToFit with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Matrix_ScaleToFit with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Matrix_ScaleToFit with Eq::{equal, not_equal}

///|
pub extend Matrix_ScaleToFit with Hash::{hash_combine, hash}

///|
pub extend Matrix_ScaleToFit with Show::{output, to_string}

///|
pub impl @debug.Debug for Matrix_ScaleToFit with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Matrix_ScaleToFit",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Matrix_ScaleToFit with @debug.Debug::{to_repr}

///|
pub(open) trait IsMatrix_ScaleToFit {
  fn as_matrix_scale_to_fit(Self) -> Matrix_ScaleToFit
}

///|
pub impl IsMatrix_ScaleToFit for Matrix_ScaleToFit with fn as_matrix_scale_to_fit(
  self,
) {
  self
}

///|
pub extend Matrix_ScaleToFit with IsMatrix_ScaleToFit::{as_matrix_scale_to_fit}

///|
pub impl @JavaIo.IsSerializable for Matrix_ScaleToFit with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend Matrix_ScaleToFit with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsComparable for Matrix_ScaleToFit with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend Matrix_ScaleToFit with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsEnum for Matrix_ScaleToFit with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend Matrix_ScaleToFit with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for Matrix_ScaleToFit with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Matrix_ScaleToFit with @JavaLang.IsObject::{as_object}

///|
let f_matrix_scale_to_fit__center : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/Matrix$ScaleToFit", b"CENTER", b"Landroid/graphics/Matrix$ScaleToFit;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Matrix.ScaleToFit#CENTER>
pub fn Matrix_ScaleToFit::get_center() -> Matrix_ScaleToFit {
  match f_matrix_scale_to_fit__center.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Matrix_ScaleToFit::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Matrix_ScaleToFit::from_jobject(obj)
  }
}

///|
let f_matrix_scale_to_fit__end : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/Matrix$ScaleToFit", b"END", b"Landroid/graphics/Matrix$ScaleToFit;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Matrix.ScaleToFit#END>
pub fn Matrix_ScaleToFit::get_end() -> Matrix_ScaleToFit {
  match f_matrix_scale_to_fit__end.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Matrix_ScaleToFit::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Matrix_ScaleToFit::from_jobject(obj)
  }
}

///|
let f_matrix_scale_to_fit__fill : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/Matrix$ScaleToFit", b"FILL", b"Landroid/graphics/Matrix$ScaleToFit;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Matrix.ScaleToFit#FILL>
pub fn Matrix_ScaleToFit::get_fill() -> Matrix_ScaleToFit {
  match f_matrix_scale_to_fit__fill.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Matrix_ScaleToFit::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Matrix_ScaleToFit::from_jobject(obj)
  }
}

///|
let f_matrix_scale_to_fit__start : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/Matrix$ScaleToFit", b"START", b"Landroid/graphics/Matrix$ScaleToFit;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Matrix.ScaleToFit#START>
pub fn Matrix_ScaleToFit::get_start() -> Matrix_ScaleToFit {
  match f_matrix_scale_to_fit__start.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Matrix_ScaleToFit::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Matrix_ScaleToFit::from_jobject(obj)
  }
}

///|
let m_matrix_scale_to_fit__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Matrix$ScaleToFit", b"valueOf", b"(Ljava/lang/String;)Landroid/graphics/Matrix$ScaleToFit;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Matrix.ScaleToFit#valueOf(java.lang.String)>
pub fn Matrix_ScaleToFit::value_of(name : String) -> Matrix_ScaleToFit? {
  let args = m_matrix_scale_to_fit__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_matrix_scale_to_fit__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_matrix_scale_to_fit__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(Matrix_ScaleToFit::from_jobject(obj))
  }
}

///|
let m_matrix_scale_to_fit__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Matrix$ScaleToFit", b"values", b"()[Landroid/graphics/Matrix$ScaleToFit;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Matrix.ScaleToFit#values()>
pub fn Matrix_ScaleToFit::values() -> @JniRuntime.JObjectArray[
  Matrix_ScaleToFit,
]? {
  let value = m_matrix_scale_to_fit__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Matrix_ScaleToFit::cast(
  obj : T,
) -> Matrix_ScaleToFit? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn Matrix_ScaleToFit::name(self : Matrix_ScaleToFit) -> String {
  let super_ : @JavaLang.Enum[Matrix_ScaleToFit] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn Matrix_ScaleToFit::ordinal(self : Matrix_ScaleToFit) -> Int32 {
  let super_ : @JavaLang.Enum[Matrix_ScaleToFit] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn Matrix_ScaleToFit::to_string_(self : Matrix_ScaleToFit) -> String {
  let super_ : @JavaLang.Enum[Matrix_ScaleToFit] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Matrix_ScaleToFit::equals(
  self : Matrix_ScaleToFit,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[Matrix_ScaleToFit] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn Matrix_ScaleToFit::hash_code(self : Matrix_ScaleToFit) -> Int32 {
  let super_ : @JavaLang.Enum[Matrix_ScaleToFit] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn Matrix_ScaleToFit::clone(
  self : Matrix_ScaleToFit,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[Matrix_ScaleToFit] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsMatrix_ScaleToFit] Matrix_ScaleToFit::compare_to(
  self : Matrix_ScaleToFit,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[Matrix_ScaleToFit] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_matrix_scale_to_fit())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn Matrix_ScaleToFit::declaring_class(
  self : Matrix_ScaleToFit,
) -> @JavaLang.Class[Matrix_ScaleToFit] {
  let super_ : @JavaLang.Enum[Matrix_ScaleToFit] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn Matrix_ScaleToFit::finalize(self : Matrix_ScaleToFit) -> Unit {
  let super_ : @JavaLang.Enum[Matrix_ScaleToFit] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
