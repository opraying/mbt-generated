///|
/// signature: Ljava/lang/Enum<Landroid/graphics/Interpolator$Result;>;
/// Docs: <https://developer.android.com/reference/android/graphics/Interpolator.Result>
/// java: android.graphics.Interpolator$Result
pub struct Interpolator_Result(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Interpolator_Result with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Interpolator_Result with fn from_jobject(
  obj,
) {
  Interpolator_Result(obj)
}

///|
pub impl @JniRuntime.JavaObject for Interpolator_Result with fn static_class_name() {
  Some(b"android/graphics/Interpolator$Result")
}

///|
pub impl Eq for Interpolator_Result with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Interpolator_Result with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Interpolator_Result with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Interpolator_Result with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Interpolator_Result with Eq::{equal, not_equal}

///|
pub extend Interpolator_Result with Hash::{hash_combine, hash}

///|
pub extend Interpolator_Result with Show::{output, to_string}

///|
pub impl @debug.Debug for Interpolator_Result with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Interpolator_Result",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Interpolator_Result with @debug.Debug::{to_repr}

///|
pub(open) trait IsInterpolator_Result {
  fn as_interpolator_result(Self) -> Interpolator_Result
}

///|
pub impl IsInterpolator_Result for Interpolator_Result with fn as_interpolator_result(
  self,
) {
  self
}

///|
pub extend Interpolator_Result with IsInterpolator_Result::{
  as_interpolator_result,
}

///|
pub impl @JavaIo.IsSerializable for Interpolator_Result with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend Interpolator_Result with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsComparable for Interpolator_Result with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend Interpolator_Result with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsEnum for Interpolator_Result with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend Interpolator_Result with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for Interpolator_Result with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Interpolator_Result with @JavaLang.IsObject::{as_object}

///|
let f_interpolator_result__freeze_end : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/Interpolator$Result", b"FREEZE_END", b"Landroid/graphics/Interpolator$Result;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Interpolator.Result#FREEZE_END>
pub fn Interpolator_Result::get_freeze_end() -> Interpolator_Result {
  match f_interpolator_result__freeze_end.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Interpolator_Result::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Interpolator_Result::from_jobject(obj)
  }
}

///|
let f_interpolator_result__freeze_start : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/Interpolator$Result", b"FREEZE_START", b"Landroid/graphics/Interpolator$Result;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Interpolator.Result#FREEZE_START>
pub fn Interpolator_Result::get_freeze_start() -> Interpolator_Result {
  match f_interpolator_result__freeze_start.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Interpolator_Result::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Interpolator_Result::from_jobject(obj)
  }
}

///|
let f_interpolator_result__normal : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/Interpolator$Result", b"NORMAL", b"Landroid/graphics/Interpolator$Result;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Interpolator.Result#NORMAL>
pub fn Interpolator_Result::get_normal() -> Interpolator_Result {
  match f_interpolator_result__normal.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Interpolator_Result::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Interpolator_Result::from_jobject(obj)
  }
}

///|
let m_interpolator_result__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Interpolator$Result", b"valueOf", b"(Ljava/lang/String;)Landroid/graphics/Interpolator$Result;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Interpolator.Result#valueOf(java.lang.String)>
pub fn Interpolator_Result::value_of(name : String) -> Interpolator_Result? {
  let args = m_interpolator_result__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_interpolator_result__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_interpolator_result__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(Interpolator_Result::from_jobject(obj))
  }
}

///|
let m_interpolator_result__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Interpolator$Result", b"values", b"()[Landroid/graphics/Interpolator$Result;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Interpolator.Result#values()>
pub fn Interpolator_Result::values() -> @JniRuntime.JObjectArray[
  Interpolator_Result,
]? {
  let value = m_interpolator_result__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Interpolator_Result::cast(
  obj : T,
) -> Interpolator_Result? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn Interpolator_Result::name(self : Interpolator_Result) -> String {
  let super_ : @JavaLang.Enum[Interpolator_Result] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn Interpolator_Result::ordinal(self : Interpolator_Result) -> Int32 {
  let super_ : @JavaLang.Enum[Interpolator_Result] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn Interpolator_Result::to_string_(self : Interpolator_Result) -> String {
  let super_ : @JavaLang.Enum[Interpolator_Result] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Interpolator_Result::equals(
  self : Interpolator_Result,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[Interpolator_Result] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn Interpolator_Result::hash_code(self : Interpolator_Result) -> Int32 {
  let super_ : @JavaLang.Enum[Interpolator_Result] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn Interpolator_Result::clone(
  self : Interpolator_Result,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[Interpolator_Result] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsInterpolator_Result] Interpolator_Result::compare_to(
  self : Interpolator_Result,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[Interpolator_Result] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_interpolator_result())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn Interpolator_Result::declaring_class(
  self : Interpolator_Result,
) -> @JavaLang.Class[Interpolator_Result] {
  let super_ : @JavaLang.Enum[Interpolator_Result] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn Interpolator_Result::finalize(self : Interpolator_Result) -> Unit {
  let super_ : @JavaLang.Enum[Interpolator_Result] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
