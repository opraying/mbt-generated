///|
/// signature: Ljava/lang/Enum<Landroid/graphics/Region$Op;>;
/// Docs: <https://developer.android.com/reference/android/graphics/Region.Op>
/// java: android.graphics.Region$Op
pub struct Region_Op(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Region_Op with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Region_Op with fn from_jobject(obj) {
  Region_Op(obj)
}

///|
pub impl @JniRuntime.JavaObject for Region_Op with fn static_class_name() {
  Some(b"android/graphics/Region$Op")
}

///|
pub impl Eq for Region_Op with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Region_Op with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Region_Op with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Region_Op with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Region_Op with Eq::{equal, not_equal}

///|
pub extend Region_Op with Hash::{hash_combine, hash}

///|
pub extend Region_Op with Show::{output, to_string}

///|
pub impl @debug.Debug for Region_Op with fn to_repr(self) {
  @debug.Repr::opaque_("Region_Op", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Region_Op with @debug.Debug::{to_repr}

///|
pub(open) trait IsRegion_Op {
  fn as_region_op(Self) -> Region_Op
}

///|
pub impl IsRegion_Op for Region_Op with fn as_region_op(self) {
  self
}

///|
pub extend Region_Op with IsRegion_Op::{as_region_op}

///|
pub impl @JavaIo.IsSerializable for Region_Op with fn as_serializable(self) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend Region_Op with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsComparable for Region_Op with fn as_comparable(self) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend Region_Op with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsEnum for Region_Op with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend Region_Op with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for Region_Op with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Region_Op with @JavaLang.IsObject::{as_object}

///|
let f_region_op__difference : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/Region$Op", b"DIFFERENCE", b"Landroid/graphics/Region$Op;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Region.Op#DIFFERENCE>
pub fn Region_Op::get_difference() -> Region_Op {
  match f_region_op__difference.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Region_Op::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Region_Op::from_jobject(obj)
  }
}

///|
let f_region_op__intersect : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/Region$Op", b"INTERSECT", b"Landroid/graphics/Region$Op;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Region.Op#INTERSECT>
pub fn Region_Op::get_intersect() -> Region_Op {
  match f_region_op__intersect.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Region_Op::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Region_Op::from_jobject(obj)
  }
}

///|
let f_region_op__replace : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/Region$Op", b"REPLACE", b"Landroid/graphics/Region$Op;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Region.Op#REPLACE>
pub fn Region_Op::get_replace() -> Region_Op {
  match f_region_op__replace.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Region_Op::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Region_Op::from_jobject(obj)
  }
}

///|
let f_region_op__reverse_difference : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/Region$Op", b"REVERSE_DIFFERENCE", b"Landroid/graphics/Region$Op;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Region.Op#REVERSE_DIFFERENCE>
pub fn Region_Op::get_reverse_difference() -> Region_Op {
  match f_region_op__reverse_difference.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Region_Op::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Region_Op::from_jobject(obj)
  }
}

///|
let f_region_op__union : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/Region$Op", b"UNION", b"Landroid/graphics/Region$Op;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Region.Op#UNION>
pub fn Region_Op::get_union() -> Region_Op {
  match f_region_op__union.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Region_Op::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Region_Op::from_jobject(obj)
  }
}

///|
let f_region_op__xor : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/Region$Op", b"XOR", b"Landroid/graphics/Region$Op;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Region.Op#XOR>
pub fn Region_Op::get_xor() -> Region_Op {
  match f_region_op__xor.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Region_Op::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Region_Op::from_jobject(obj)
  }
}

///|
let m_region_op__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Region$Op", b"valueOf", b"(Ljava/lang/String;)Landroid/graphics/Region$Op;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Region.Op#valueOf(java.lang.String)>
pub fn Region_Op::value_of(name : String) -> Region_Op? {
  let args = m_region_op__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_region_op__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_region_op__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(Region_Op::from_jobject(obj))
  }
}

///|
let m_region_op__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Region$Op", b"values", b"()[Landroid/graphics/Region$Op;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Region.Op#values()>
pub fn Region_Op::values() -> @JniRuntime.JObjectArray[Region_Op]? {
  let value = m_region_op__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Region_Op::cast(obj : T) -> Region_Op? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn Region_Op::name(self : Region_Op) -> String {
  let super_ : @JavaLang.Enum[Region_Op] = @JavaLang.Enum::from_jobject(self.0)
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn Region_Op::ordinal(self : Region_Op) -> Int32 {
  let super_ : @JavaLang.Enum[Region_Op] = @JavaLang.Enum::from_jobject(self.0)
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn Region_Op::to_string_(self : Region_Op) -> String {
  let super_ : @JavaLang.Enum[Region_Op] = @JavaLang.Enum::from_jobject(self.0)
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Region_Op::equals(
  self : Region_Op,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[Region_Op] = @JavaLang.Enum::from_jobject(self.0)
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn Region_Op::hash_code(self : Region_Op) -> Int32 {
  let super_ : @JavaLang.Enum[Region_Op] = @JavaLang.Enum::from_jobject(self.0)
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn Region_Op::clone(
  self : Region_Op,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[Region_Op] = @JavaLang.Enum::from_jobject(self.0)
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsRegion_Op] Region_Op::compare_to(self : Region_Op, o : T) -> Int32 {
  let super_ : @JavaLang.Enum[Region_Op] = @JavaLang.Enum::from_jobject(self.0)
  super_.compare_to(o.as_region_op())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn Region_Op::declaring_class(
  self : Region_Op,
) -> @JavaLang.Class[Region_Op] {
  let super_ : @JavaLang.Enum[Region_Op] = @JavaLang.Enum::from_jobject(self.0)
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn Region_Op::finalize(self : Region_Op) -> Unit {
  let super_ : @JavaLang.Enum[Region_Op] = @JavaLang.Enum::from_jobject(self.0)
  super_.finalize()
}
