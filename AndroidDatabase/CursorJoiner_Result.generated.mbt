///|
/// signature: Ljava/lang/Enum<Landroid/database/CursorJoiner$Result;>;
/// Docs: <https://developer.android.com/reference/android/database/CursorJoiner.Result>
/// java: android.database.CursorJoiner$Result
pub struct CursorJoiner_Result(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CursorJoiner_Result with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CursorJoiner_Result with fn from_jobject(
  obj,
) {
  CursorJoiner_Result(obj)
}

///|
pub impl @JniRuntime.JavaObject for CursorJoiner_Result with fn static_class_name() {
  Some(b"android/database/CursorJoiner$Result")
}

///|
pub impl Eq for CursorJoiner_Result with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CursorJoiner_Result with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CursorJoiner_Result with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CursorJoiner_Result with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CursorJoiner_Result with Eq::{equal, not_equal}

///|
pub extend CursorJoiner_Result with Hash::{hash_combine, hash}

///|
pub extend CursorJoiner_Result with Show::{output, to_string}

///|
pub impl @debug.Debug for CursorJoiner_Result with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CursorJoiner_Result",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CursorJoiner_Result with @debug.Debug::{to_repr}

///|
pub(open) trait IsCursorJoiner_Result {
  fn as_cursor_joiner_result(Self) -> CursorJoiner_Result
}

///|
pub impl IsCursorJoiner_Result for CursorJoiner_Result with fn as_cursor_joiner_result(
  self,
) {
  self
}

///|
pub extend CursorJoiner_Result with IsCursorJoiner_Result::{
  as_cursor_joiner_result,
}

///|
pub impl @JavaIo.IsSerializable for CursorJoiner_Result with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend CursorJoiner_Result with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsComparable for CursorJoiner_Result with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend CursorJoiner_Result with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsEnum for CursorJoiner_Result with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend CursorJoiner_Result with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for CursorJoiner_Result with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CursorJoiner_Result with @JavaLang.IsObject::{as_object}

///|
let f_cursor_joiner_result__both : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/database/CursorJoiner$Result", b"BOTH", b"Landroid/database/CursorJoiner$Result;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorJoiner.Result#BOTH>
pub fn CursorJoiner_Result::get_both() -> CursorJoiner_Result {
  match f_cursor_joiner_result__both.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CursorJoiner_Result::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CursorJoiner_Result::from_jobject(obj)
  }
}

///|
let f_cursor_joiner_result__left : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/database/CursorJoiner$Result", b"LEFT", b"Landroid/database/CursorJoiner$Result;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorJoiner.Result#LEFT>
pub fn CursorJoiner_Result::get_left() -> CursorJoiner_Result {
  match f_cursor_joiner_result__left.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CursorJoiner_Result::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CursorJoiner_Result::from_jobject(obj)
  }
}

///|
let f_cursor_joiner_result__right : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/database/CursorJoiner$Result", b"RIGHT", b"Landroid/database/CursorJoiner$Result;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorJoiner.Result#RIGHT>
pub fn CursorJoiner_Result::get_right() -> CursorJoiner_Result {
  match f_cursor_joiner_result__right.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CursorJoiner_Result::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CursorJoiner_Result::from_jobject(obj)
  }
}

///|
let m_cursor_joiner_result__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CursorJoiner$Result", b"valueOf", b"(Ljava/lang/String;)Landroid/database/CursorJoiner$Result;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorJoiner.Result#valueOf(java.lang.String)>
pub fn CursorJoiner_Result::value_of(name : String) -> CursorJoiner_Result? {
  let args = m_cursor_joiner_result__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_cursor_joiner_result__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_cursor_joiner_result__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(CursorJoiner_Result::from_jobject(obj))
  }
}

///|
let m_cursor_joiner_result__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CursorJoiner$Result", b"values", b"()[Landroid/database/CursorJoiner$Result;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorJoiner.Result#values()>
pub fn CursorJoiner_Result::values() -> @JniRuntime.JObjectArray[
  CursorJoiner_Result,
]? {
  let value = m_cursor_joiner_result__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] CursorJoiner_Result::cast(
  obj : T,
) -> CursorJoiner_Result? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn CursorJoiner_Result::name(self : CursorJoiner_Result) -> String {
  let super_ : @JavaLang.Enum[CursorJoiner_Result] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn CursorJoiner_Result::ordinal(self : CursorJoiner_Result) -> Int32 {
  let super_ : @JavaLang.Enum[CursorJoiner_Result] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn CursorJoiner_Result::to_string_(self : CursorJoiner_Result) -> String {
  let super_ : @JavaLang.Enum[CursorJoiner_Result] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] CursorJoiner_Result::equals(
  self : CursorJoiner_Result,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[CursorJoiner_Result] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn CursorJoiner_Result::hash_code(self : CursorJoiner_Result) -> Int32 {
  let super_ : @JavaLang.Enum[CursorJoiner_Result] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn CursorJoiner_Result::clone(
  self : CursorJoiner_Result,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[CursorJoiner_Result] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsCursorJoiner_Result] CursorJoiner_Result::compare_to(
  self : CursorJoiner_Result,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[CursorJoiner_Result] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_cursor_joiner_result())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn CursorJoiner_Result::declaring_class(
  self : CursorJoiner_Result,
) -> @JavaLang.Class[CursorJoiner_Result] {
  let super_ : @JavaLang.Enum[CursorJoiner_Result] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn CursorJoiner_Result::finalize(self : CursorJoiner_Result) -> Unit {
  let super_ : @JavaLang.Enum[CursorJoiner_Result] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
