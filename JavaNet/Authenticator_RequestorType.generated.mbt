///|
/// signature: Ljava/lang/Enum<Ljava/net/Authenticator$RequestorType;>;
/// Docs: <https://developer.android.com/reference/java/net/Authenticator.RequestorType>
/// java: java.net.Authenticator$RequestorType
pub struct Authenticator_RequestorType(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Authenticator_RequestorType with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Authenticator_RequestorType with fn from_jobject(
  obj,
) {
  Authenticator_RequestorType(obj)
}

///|
pub impl @JniRuntime.JavaObject for Authenticator_RequestorType with fn static_class_name() {
  Some(b"java/net/Authenticator$RequestorType")
}

///|
pub impl Eq for Authenticator_RequestorType with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Authenticator_RequestorType with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Authenticator_RequestorType with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Authenticator_RequestorType with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Authenticator_RequestorType with Eq::{equal, not_equal}

///|
pub extend Authenticator_RequestorType with Hash::{hash_combine, hash}

///|
pub extend Authenticator_RequestorType with Show::{output, to_string}

///|
pub impl @debug.Debug for Authenticator_RequestorType with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Authenticator_RequestorType",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Authenticator_RequestorType with @debug.Debug::{to_repr}

///|
pub(open) trait IsAuthenticator_RequestorType {
  fn as_authenticator_requestor_type(Self) -> Authenticator_RequestorType
}

///|
pub impl IsAuthenticator_RequestorType for Authenticator_RequestorType with fn as_authenticator_requestor_type(
  self,
) {
  self
}

///|
pub extend Authenticator_RequestorType with IsAuthenticator_RequestorType::{
  as_authenticator_requestor_type,
}

///|
pub impl @JavaIo.IsSerializable for Authenticator_RequestorType with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend Authenticator_RequestorType with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsComparable for Authenticator_RequestorType with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend Authenticator_RequestorType with @JavaLang.IsComparable::{
  as_comparable,
}

///|
pub impl @JavaLang.IsEnum for Authenticator_RequestorType with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend Authenticator_RequestorType with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for Authenticator_RequestorType with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Authenticator_RequestorType with @JavaLang.IsObject::{as_object}

///|
let f_authenticator_requestor_type__proxy : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/net/Authenticator$RequestorType", b"PROXY", b"Ljava/net/Authenticator$RequestorType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Authenticator.RequestorType#PROXY>
pub fn Authenticator_RequestorType::get_proxy() -> Authenticator_RequestorType {
  match f_authenticator_requestor_type__proxy.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Authenticator_RequestorType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Authenticator_RequestorType::from_jobject(obj)
  }
}

///|
let f_authenticator_requestor_type__server : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/net/Authenticator$RequestorType", b"SERVER", b"Ljava/net/Authenticator$RequestorType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Authenticator.RequestorType#SERVER>
pub fn Authenticator_RequestorType::get_server() -> Authenticator_RequestorType {
  match f_authenticator_requestor_type__server.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Authenticator_RequestorType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Authenticator_RequestorType::from_jobject(obj)
  }
}

///|
let m_authenticator_requestor_type__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Authenticator$RequestorType", b"valueOf", b"(Ljava/lang/String;)Ljava/net/Authenticator$RequestorType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Authenticator.RequestorType#valueOf(java.lang.String)>
pub fn Authenticator_RequestorType::value_of(
  name : String,
) -> Authenticator_RequestorType? {
  let args = m_authenticator_requestor_type__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_authenticator_requestor_type__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_authenticator_requestor_type__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(Authenticator_RequestorType::from_jobject(obj))
  }
}

///|
let m_authenticator_requestor_type__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Authenticator$RequestorType", b"values", b"()[Ljava/net/Authenticator$RequestorType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Authenticator.RequestorType#values()>
pub fn Authenticator_RequestorType::values() -> @JniRuntime.JObjectArray[
  Authenticator_RequestorType,
]? {
  let value = m_authenticator_requestor_type__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Authenticator_RequestorType::cast(
  obj : T,
) -> Authenticator_RequestorType? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn Authenticator_RequestorType::name(
  self : Authenticator_RequestorType,
) -> String {
  let super_ : @JavaLang.Enum[Authenticator_RequestorType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn Authenticator_RequestorType::ordinal(
  self : Authenticator_RequestorType,
) -> Int32 {
  let super_ : @JavaLang.Enum[Authenticator_RequestorType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn Authenticator_RequestorType::to_string_(
  self : Authenticator_RequestorType,
) -> String {
  let super_ : @JavaLang.Enum[Authenticator_RequestorType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Authenticator_RequestorType::equals(
  self : Authenticator_RequestorType,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[Authenticator_RequestorType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn Authenticator_RequestorType::hash_code(
  self : Authenticator_RequestorType,
) -> Int32 {
  let super_ : @JavaLang.Enum[Authenticator_RequestorType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn Authenticator_RequestorType::clone(
  self : Authenticator_RequestorType,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[Authenticator_RequestorType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsAuthenticator_RequestorType] Authenticator_RequestorType::compare_to(
  self : Authenticator_RequestorType,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[Authenticator_RequestorType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_authenticator_requestor_type())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn Authenticator_RequestorType::declaring_class(
  self : Authenticator_RequestorType,
) -> @JavaLang.Class[Authenticator_RequestorType] {
  let super_ : @JavaLang.Enum[Authenticator_RequestorType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn Authenticator_RequestorType::finalize(
  self : Authenticator_RequestorType,
) -> Unit {
  let super_ : @JavaLang.Enum[Authenticator_RequestorType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
