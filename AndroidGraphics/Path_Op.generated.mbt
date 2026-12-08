///|
/// The logical operations that can be performed when combining two paths.
/// signature: Ljava/lang/Enum<Landroid/graphics/Path$Op;>;
/// Docs: <https://developer.android.com/reference/android/graphics/Path.Op>
/// java: android.graphics.Path$Op
pub struct Path_Op(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Path_Op with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Path_Op with fn from_jobject(obj) {
  Path_Op(obj)
}

///|
pub impl @JniRuntime.JavaObject for Path_Op with fn static_class_name() {
  Some(b"android/graphics/Path$Op")
}

///|
pub impl Eq for Path_Op with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Path_Op with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Path_Op with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Path_Op with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Path_Op with Eq::{equal, not_equal}

///|
pub extend Path_Op with Hash::{hash_combine, hash}

///|
pub extend Path_Op with Show::{output, to_string}

///|
pub impl @debug.Debug for Path_Op with fn to_repr(self) {
  @debug.Repr::opaque_("Path_Op", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Path_Op with @debug.Debug::{to_repr}

///|
pub(open) trait IsPath_Op {
  fn as_path_op(Self) -> Path_Op
}

///|
pub impl IsPath_Op for Path_Op with fn as_path_op(self) {
  self
}

///|
pub extend Path_Op with IsPath_Op::{as_path_op}

///|
pub impl @JavaIo.IsSerializable for Path_Op with fn as_serializable(self) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend Path_Op with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsComparable for Path_Op with fn as_comparable(self) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend Path_Op with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsEnum for Path_Op with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend Path_Op with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for Path_Op with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Path_Op with @JavaLang.IsObject::{as_object}

///|
let f_path_op__difference : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/Path$Op", b"DIFFERENCE", b"Landroid/graphics/Path$Op;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Path.Op#DIFFERENCE>
pub fn Path_Op::get_difference() -> Path_Op {
  match f_path_op__difference.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Path_Op::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Path_Op::from_jobject(obj)
  }
}

///|
let f_path_op__intersect : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/Path$Op", b"INTERSECT", b"Landroid/graphics/Path$Op;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Path.Op#INTERSECT>
pub fn Path_Op::get_intersect() -> Path_Op {
  match f_path_op__intersect.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Path_Op::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Path_Op::from_jobject(obj)
  }
}

///|
let f_path_op__reverse_difference : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/Path$Op", b"REVERSE_DIFFERENCE", b"Landroid/graphics/Path$Op;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Path.Op#REVERSE_DIFFERENCE>
pub fn Path_Op::get_reverse_difference() -> Path_Op {
  match f_path_op__reverse_difference.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Path_Op::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Path_Op::from_jobject(obj)
  }
}

///|
let f_path_op__union : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/Path$Op", b"UNION", b"Landroid/graphics/Path$Op;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Path.Op#UNION>
pub fn Path_Op::get_union() -> Path_Op {
  match f_path_op__union.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Path_Op::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Path_Op::from_jobject(obj)
  }
}

///|
let f_path_op__xor : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/Path$Op", b"XOR", b"Landroid/graphics/Path$Op;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Path.Op#XOR>
pub fn Path_Op::get_xor() -> Path_Op {
  match f_path_op__xor.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Path_Op::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Path_Op::from_jobject(obj)
  }
}

///|
let m_path_op__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Path$Op", b"valueOf", b"(Ljava/lang/String;)Landroid/graphics/Path$Op;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Path.Op#valueOf(java.lang.String)>
pub fn Path_Op::value_of(name : String) -> Path_Op? {
  let args = m_path_op__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_path_op__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_path_op__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(Path_Op::from_jobject(obj))
  }
}

///|
let m_path_op__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Path$Op", b"values", b"()[Landroid/graphics/Path$Op;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Path.Op#values()>
pub fn Path_Op::values() -> @JniRuntime.JObjectArray[Path_Op]? {
  let value = m_path_op__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Path_Op::cast(obj : T) -> Path_Op? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn Path_Op::name(self : Path_Op) -> String {
  let super_ : @JavaLang.Enum[Path_Op] = @JavaLang.Enum::from_jobject(self.0)
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn Path_Op::ordinal(self : Path_Op) -> Int32 {
  let super_ : @JavaLang.Enum[Path_Op] = @JavaLang.Enum::from_jobject(self.0)
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn Path_Op::to_string_(self : Path_Op) -> String {
  let super_ : @JavaLang.Enum[Path_Op] = @JavaLang.Enum::from_jobject(self.0)
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Path_Op::equals(
  self : Path_Op,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[Path_Op] = @JavaLang.Enum::from_jobject(self.0)
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn Path_Op::hash_code(self : Path_Op) -> Int32 {
  let super_ : @JavaLang.Enum[Path_Op] = @JavaLang.Enum::from_jobject(self.0)
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn Path_Op::clone(
  self : Path_Op,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[Path_Op] = @JavaLang.Enum::from_jobject(self.0)
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsPath_Op] Path_Op::compare_to(self : Path_Op, o : T) -> Int32 {
  let super_ : @JavaLang.Enum[Path_Op] = @JavaLang.Enum::from_jobject(self.0)
  super_.compare_to(o.as_path_op())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn Path_Op::declaring_class(self : Path_Op) -> @JavaLang.Class[Path_Op] {
  let super_ : @JavaLang.Enum[Path_Op] = @JavaLang.Enum::from_jobject(self.0)
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn Path_Op::finalize(self : Path_Op) -> Unit {
  let super_ : @JavaLang.Enum[Path_Op] = @JavaLang.Enum::from_jobject(self.0)
  super_.finalize()
}
