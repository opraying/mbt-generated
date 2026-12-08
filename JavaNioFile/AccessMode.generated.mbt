///|
/// signature: Ljava/lang/Enum<Ljava/nio/file/AccessMode;>;
/// Docs: <https://developer.android.com/reference/java/nio/file/AccessMode>
/// java: java.nio.file.AccessMode
pub struct AccessMode(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AccessMode with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AccessMode with fn from_jobject(obj) {
  AccessMode(obj)
}

///|
pub impl @JniRuntime.JavaObject for AccessMode with fn static_class_name() {
  Some(b"java/nio/file/AccessMode")
}

///|
pub impl Eq for AccessMode with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AccessMode with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AccessMode with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AccessMode with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AccessMode with Eq::{equal, not_equal}

///|
pub extend AccessMode with Hash::{hash_combine, hash}

///|
pub extend AccessMode with Show::{output, to_string}

///|
pub impl @debug.Debug for AccessMode with fn to_repr(self) {
  @debug.Repr::opaque_("AccessMode", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend AccessMode with @debug.Debug::{to_repr}

///|
pub(open) trait IsAccessMode {
  fn as_access_mode(Self) -> AccessMode
}

///|
pub impl IsAccessMode for AccessMode with fn as_access_mode(self) {
  self
}

///|
pub extend AccessMode with IsAccessMode::{as_access_mode}

///|
pub impl @JavaIo.IsSerializable for AccessMode with fn as_serializable(self) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend AccessMode with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsComparable for AccessMode with fn as_comparable(self) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend AccessMode with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsEnum for AccessMode with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend AccessMode with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for AccessMode with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AccessMode with @JavaLang.IsObject::{as_object}

///|
let f_access_mode__execute : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/nio/file/AccessMode", b"EXECUTE", b"Ljava/nio/file/AccessMode;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/AccessMode#EXECUTE>
pub fn AccessMode::get_execute() -> AccessMode {
  match f_access_mode__execute.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      AccessMode::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AccessMode::from_jobject(obj)
  }
}

///|
let f_access_mode__read : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/nio/file/AccessMode", b"READ", b"Ljava/nio/file/AccessMode;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/AccessMode#READ>
pub fn AccessMode::get_read() -> AccessMode {
  match f_access_mode__read.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      AccessMode::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AccessMode::from_jobject(obj)
  }
}

///|
let f_access_mode__write : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/nio/file/AccessMode", b"WRITE", b"Ljava/nio/file/AccessMode;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/AccessMode#WRITE>
pub fn AccessMode::get_write() -> AccessMode {
  match f_access_mode__write.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      AccessMode::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AccessMode::from_jobject(obj)
  }
}

///|
let m_access_mode__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/AccessMode", b"valueOf", b"(Ljava/lang/String;)Ljava/nio/file/AccessMode;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/AccessMode#valueOf(java.lang.String)>
pub fn AccessMode::value_of(name : String) -> AccessMode? {
  let args = m_access_mode__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_access_mode__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_access_mode__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(AccessMode::from_jobject(obj))
  }
}

///|
let m_access_mode__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/AccessMode", b"values", b"()[Ljava/nio/file/AccessMode;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/AccessMode#values()>
pub fn AccessMode::values() -> @JniRuntime.JObjectArray[AccessMode]? {
  let value = m_access_mode__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] AccessMode::cast(obj : T) -> AccessMode? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn AccessMode::name(self : AccessMode) -> String {
  let super_ : @JavaLang.Enum[AccessMode] = @JavaLang.Enum::from_jobject(self.0)
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn AccessMode::ordinal(self : AccessMode) -> Int32 {
  let super_ : @JavaLang.Enum[AccessMode] = @JavaLang.Enum::from_jobject(self.0)
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn AccessMode::to_string_(self : AccessMode) -> String {
  let super_ : @JavaLang.Enum[AccessMode] = @JavaLang.Enum::from_jobject(self.0)
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] AccessMode::equals(
  self : AccessMode,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[AccessMode] = @JavaLang.Enum::from_jobject(self.0)
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn AccessMode::hash_code(self : AccessMode) -> Int32 {
  let super_ : @JavaLang.Enum[AccessMode] = @JavaLang.Enum::from_jobject(self.0)
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn AccessMode::clone(
  self : AccessMode,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[AccessMode] = @JavaLang.Enum::from_jobject(self.0)
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsAccessMode] AccessMode::compare_to(
  self : AccessMode,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[AccessMode] = @JavaLang.Enum::from_jobject(self.0)
  super_.compare_to(o.as_access_mode())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn AccessMode::declaring_class(
  self : AccessMode,
) -> @JavaLang.Class[AccessMode] {
  let super_ : @JavaLang.Enum[AccessMode] = @JavaLang.Enum::from_jobject(self.0)
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn AccessMode::finalize(self : AccessMode) -> Unit {
  let super_ : @JavaLang.Enum[AccessMode] = @JavaLang.Enum::from_jobject(self.0)
  super_.finalize()
}
