///|
/// The Join specifies the treatment where lines and curve segments join on a stroked path.
/// signature: Ljava/lang/Enum<Landroid/graphics/Paint$Join;>;
/// Docs: <https://developer.android.com/reference/android/graphics/Paint.Join>
/// java: android.graphics.Paint$Join
pub struct Paint_Join(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Paint_Join with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Paint_Join with fn from_jobject(obj) {
  Paint_Join(obj)
}

///|
pub impl @JniRuntime.JavaObject for Paint_Join with fn static_class_name() {
  Some(b"android/graphics/Paint$Join")
}

///|
pub impl Eq for Paint_Join with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Paint_Join with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Paint_Join with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Paint_Join with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Paint_Join with Eq::{equal, not_equal}

///|
pub extend Paint_Join with Hash::{hash_combine, hash}

///|
pub extend Paint_Join with Show::{output, to_string}

///|
pub impl @debug.Debug for Paint_Join with fn to_repr(self) {
  @debug.Repr::opaque_("Paint_Join", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Paint_Join with @debug.Debug::{to_repr}

///|
pub(open) trait IsPaint_Join {
  fn as_paint_join(Self) -> Paint_Join
}

///|
pub impl IsPaint_Join for Paint_Join with fn as_paint_join(self) {
  self
}

///|
pub extend Paint_Join with IsPaint_Join::{as_paint_join}

///|
pub impl @JavaIo.IsSerializable for Paint_Join with fn as_serializable(self) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend Paint_Join with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsComparable for Paint_Join with fn as_comparable(self) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend Paint_Join with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsEnum for Paint_Join with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend Paint_Join with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for Paint_Join with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Paint_Join with @JavaLang.IsObject::{as_object}

///|
let f_paint_join__bevel : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/Paint$Join", b"BEVEL", b"Landroid/graphics/Paint$Join;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Paint.Join#BEVEL>
pub fn Paint_Join::get_bevel() -> Paint_Join {
  match f_paint_join__bevel.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Paint_Join::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Paint_Join::from_jobject(obj)
  }
}

///|
let f_paint_join__miter : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/Paint$Join", b"MITER", b"Landroid/graphics/Paint$Join;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Paint.Join#MITER>
pub fn Paint_Join::get_miter() -> Paint_Join {
  match f_paint_join__miter.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Paint_Join::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Paint_Join::from_jobject(obj)
  }
}

///|
let f_paint_join__round : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/Paint$Join", b"ROUND", b"Landroid/graphics/Paint$Join;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Paint.Join#ROUND>
pub fn Paint_Join::get_round() -> Paint_Join {
  match f_paint_join__round.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Paint_Join::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Paint_Join::from_jobject(obj)
  }
}

///|
let m_paint_join__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint$Join", b"valueOf", b"(Ljava/lang/String;)Landroid/graphics/Paint$Join;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Paint.Join#valueOf(java.lang.String)>
pub fn Paint_Join::value_of(name : String) -> Paint_Join? {
  let args = m_paint_join__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_paint_join__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_paint_join__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(Paint_Join::from_jobject(obj))
  }
}

///|
let m_paint_join__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint$Join", b"values", b"()[Landroid/graphics/Paint$Join;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Paint.Join#values()>
pub fn Paint_Join::values() -> @JniRuntime.JObjectArray[Paint_Join]? {
  let value = m_paint_join__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Paint_Join::cast(obj : T) -> Paint_Join? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn Paint_Join::name(self : Paint_Join) -> String {
  let super_ : @JavaLang.Enum[Paint_Join] = @JavaLang.Enum::from_jobject(self.0)
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn Paint_Join::ordinal(self : Paint_Join) -> Int32 {
  let super_ : @JavaLang.Enum[Paint_Join] = @JavaLang.Enum::from_jobject(self.0)
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn Paint_Join::to_string_(self : Paint_Join) -> String {
  let super_ : @JavaLang.Enum[Paint_Join] = @JavaLang.Enum::from_jobject(self.0)
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Paint_Join::equals(
  self : Paint_Join,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[Paint_Join] = @JavaLang.Enum::from_jobject(self.0)
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn Paint_Join::hash_code(self : Paint_Join) -> Int32 {
  let super_ : @JavaLang.Enum[Paint_Join] = @JavaLang.Enum::from_jobject(self.0)
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn Paint_Join::clone(
  self : Paint_Join,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[Paint_Join] = @JavaLang.Enum::from_jobject(self.0)
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsPaint_Join] Paint_Join::compare_to(
  self : Paint_Join,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[Paint_Join] = @JavaLang.Enum::from_jobject(self.0)
  super_.compare_to(o.as_paint_join())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn Paint_Join::declaring_class(
  self : Paint_Join,
) -> @JavaLang.Class[Paint_Join] {
  let super_ : @JavaLang.Enum[Paint_Join] = @JavaLang.Enum::from_jobject(self.0)
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn Paint_Join::finalize(self : Paint_Join) -> Unit {
  let super_ : @JavaLang.Enum[Paint_Join] = @JavaLang.Enum::from_jobject(self.0)
  super_.finalize()
}
