///|
/// signature: Ljava/lang/Enum<Ljava/net/StandardProtocolFamily;>;Ljava/net/ProtocolFamily;
/// Docs: <https://developer.android.com/reference/java/net/StandardProtocolFamily>
/// java: java.net.StandardProtocolFamily
pub struct StandardProtocolFamily(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for StandardProtocolFamily with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for StandardProtocolFamily with fn from_jobject(
  obj,
) {
  StandardProtocolFamily(obj)
}

///|
pub impl @JniRuntime.JavaObject for StandardProtocolFamily with fn static_class_name() {
  Some(b"java/net/StandardProtocolFamily")
}

///|
pub impl Eq for StandardProtocolFamily with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for StandardProtocolFamily with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for StandardProtocolFamily with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend StandardProtocolFamily with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend StandardProtocolFamily with Eq::{equal, not_equal}

///|
pub extend StandardProtocolFamily with Hash::{hash_combine, hash}

///|
pub extend StandardProtocolFamily with Show::{output, to_string}

///|
pub impl @debug.Debug for StandardProtocolFamily with fn to_repr(self) {
  @debug.Repr::opaque_(
    "StandardProtocolFamily",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend StandardProtocolFamily with @debug.Debug::{to_repr}

///|
pub(open) trait IsStandardProtocolFamily {
  fn as_standard_protocol_family(Self) -> StandardProtocolFamily
}

///|
pub impl IsStandardProtocolFamily for StandardProtocolFamily with fn as_standard_protocol_family(
  self,
) {
  self
}

///|
pub extend StandardProtocolFamily with IsStandardProtocolFamily::{
  as_standard_protocol_family,
}

///|
pub impl @JavaIo.IsSerializable for StandardProtocolFamily with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend StandardProtocolFamily with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsComparable for StandardProtocolFamily with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend StandardProtocolFamily with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsEnum for StandardProtocolFamily with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend StandardProtocolFamily with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for StandardProtocolFamily with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend StandardProtocolFamily with @JavaLang.IsObject::{as_object}

///|
pub impl IsProtocolFamily for StandardProtocolFamily with fn as_protocol_family(
  self,
) {
  ProtocolFamily::from_jobject(self.0)
}

///|
pub extend StandardProtocolFamily with IsProtocolFamily::{as_protocol_family}

///|
let f_standard_protocol_family__inet : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/net/StandardProtocolFamily", b"INET", b"Ljava/net/StandardProtocolFamily;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/StandardProtocolFamily#INET>
pub fn StandardProtocolFamily::get_inet() -> StandardProtocolFamily {
  match f_standard_protocol_family__inet.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      StandardProtocolFamily::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StandardProtocolFamily::from_jobject(obj)
  }
}

///|
let f_standard_protocol_family__inet6 : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/net/StandardProtocolFamily", b"INET6", b"Ljava/net/StandardProtocolFamily;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/StandardProtocolFamily#INET6>
pub fn StandardProtocolFamily::get_inet6() -> StandardProtocolFamily {
  match f_standard_protocol_family__inet6.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      StandardProtocolFamily::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StandardProtocolFamily::from_jobject(obj)
  }
}

///|
let f_standard_protocol_family__unix : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/net/StandardProtocolFamily", b"UNIX", b"Ljava/net/StandardProtocolFamily;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/net/StandardProtocolFamily#UNIX>
pub fn StandardProtocolFamily::get_unix() -> StandardProtocolFamily raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_standard_protocol_family__unix.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      StandardProtocolFamily::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StandardProtocolFamily::from_jobject(obj)
  }
}

///|
pub fn StandardProtocolFamily::unix_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_standard_protocol_family__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/StandardProtocolFamily", b"valueOf", b"(Ljava/lang/String;)Ljava/net/StandardProtocolFamily;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/StandardProtocolFamily#valueOf(java.lang.String)>
pub fn StandardProtocolFamily::value_of(
  name : String,
) -> StandardProtocolFamily? {
  let args = m_standard_protocol_family__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_standard_protocol_family__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_standard_protocol_family__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(StandardProtocolFamily::from_jobject(obj))
  }
}

///|
let m_standard_protocol_family__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/StandardProtocolFamily", b"values", b"()[Ljava/net/StandardProtocolFamily;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/StandardProtocolFamily#values()>
pub fn StandardProtocolFamily::values() -> @JniRuntime.JObjectArray[
  StandardProtocolFamily,
]? {
  let value = m_standard_protocol_family__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] StandardProtocolFamily::cast(
  obj : T,
) -> StandardProtocolFamily? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn StandardProtocolFamily::name(self : StandardProtocolFamily) -> String {
  let super_ : @JavaLang.Enum[StandardProtocolFamily] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn StandardProtocolFamily::ordinal(self : StandardProtocolFamily) -> Int32 {
  let super_ : @JavaLang.Enum[StandardProtocolFamily] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn StandardProtocolFamily::to_string_(
  self : StandardProtocolFamily,
) -> String {
  let super_ : @JavaLang.Enum[StandardProtocolFamily] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] StandardProtocolFamily::equals(
  self : StandardProtocolFamily,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[StandardProtocolFamily] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn StandardProtocolFamily::hash_code(
  self : StandardProtocolFamily,
) -> Int32 {
  let super_ : @JavaLang.Enum[StandardProtocolFamily] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn StandardProtocolFamily::clone(
  self : StandardProtocolFamily,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[StandardProtocolFamily] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsStandardProtocolFamily] StandardProtocolFamily::compare_to(
  self : StandardProtocolFamily,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[StandardProtocolFamily] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_standard_protocol_family())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn StandardProtocolFamily::declaring_class(
  self : StandardProtocolFamily,
) -> @JavaLang.Class[StandardProtocolFamily] {
  let super_ : @JavaLang.Enum[StandardProtocolFamily] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn StandardProtocolFamily::finalize(self : StandardProtocolFamily) -> Unit {
  let super_ : @JavaLang.Enum[StandardProtocolFamily] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
