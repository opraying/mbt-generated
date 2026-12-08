///|
/// The namespace that this address exists in.
/// signature: Ljava/lang/Enum<Landroid/net/LocalSocketAddress$Namespace;>;
/// Docs: <https://developer.android.com/reference/android/net/LocalSocketAddress.Namespace>
/// java: android.net.LocalSocketAddress$Namespace
pub struct LocalSocketAddress_Namespace(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LocalSocketAddress_Namespace with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LocalSocketAddress_Namespace with fn from_jobject(
  obj,
) {
  LocalSocketAddress_Namespace(obj)
}

///|
pub impl @JniRuntime.JavaObject for LocalSocketAddress_Namespace with fn static_class_name() {
  Some(b"android/net/LocalSocketAddress$Namespace")
}

///|
pub impl Eq for LocalSocketAddress_Namespace with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LocalSocketAddress_Namespace with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LocalSocketAddress_Namespace with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LocalSocketAddress_Namespace with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LocalSocketAddress_Namespace with Eq::{equal, not_equal}

///|
pub extend LocalSocketAddress_Namespace with Hash::{hash_combine, hash}

///|
pub extend LocalSocketAddress_Namespace with Show::{output, to_string}

///|
pub impl @debug.Debug for LocalSocketAddress_Namespace with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LocalSocketAddress_Namespace",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LocalSocketAddress_Namespace with @debug.Debug::{to_repr}

///|
pub(open) trait IsLocalSocketAddress_Namespace {
  fn as_local_socket_address_namespace(Self) -> LocalSocketAddress_Namespace
}

///|
pub impl IsLocalSocketAddress_Namespace for LocalSocketAddress_Namespace with fn as_local_socket_address_namespace(
  self,
) {
  self
}

///|
pub extend LocalSocketAddress_Namespace with IsLocalSocketAddress_Namespace::{
  as_local_socket_address_namespace,
}

///|
pub impl @JavaIo.IsSerializable for LocalSocketAddress_Namespace with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend LocalSocketAddress_Namespace with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsComparable for LocalSocketAddress_Namespace with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend LocalSocketAddress_Namespace with @JavaLang.IsComparable::{
  as_comparable,
}

///|
pub impl @JavaLang.IsEnum for LocalSocketAddress_Namespace with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend LocalSocketAddress_Namespace with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for LocalSocketAddress_Namespace with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LocalSocketAddress_Namespace with @JavaLang.IsObject::{as_object}

///|
let f_local_socket_address_namespace__abstract : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/net/LocalSocketAddress$Namespace", b"ABSTRACT", b"Landroid/net/LocalSocketAddress$Namespace;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/LocalSocketAddress.Namespace#ABSTRACT>
pub fn LocalSocketAddress_Namespace::get_abstract() -> LocalSocketAddress_Namespace {
  match f_local_socket_address_namespace__abstract.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      LocalSocketAddress_Namespace::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LocalSocketAddress_Namespace::from_jobject(obj)
  }
}

///|
let f_local_socket_address_namespace__filesystem : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/net/LocalSocketAddress$Namespace", b"FILESYSTEM", b"Landroid/net/LocalSocketAddress$Namespace;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/LocalSocketAddress.Namespace#FILESYSTEM>
pub fn LocalSocketAddress_Namespace::get_filesystem() -> LocalSocketAddress_Namespace {
  match f_local_socket_address_namespace__filesystem.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      LocalSocketAddress_Namespace::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LocalSocketAddress_Namespace::from_jobject(obj)
  }
}

///|
let f_local_socket_address_namespace__reserved : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/net/LocalSocketAddress$Namespace", b"RESERVED", b"Landroid/net/LocalSocketAddress$Namespace;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/LocalSocketAddress.Namespace#RESERVED>
pub fn LocalSocketAddress_Namespace::get_reserved() -> LocalSocketAddress_Namespace {
  match f_local_socket_address_namespace__reserved.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      LocalSocketAddress_Namespace::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LocalSocketAddress_Namespace::from_jobject(obj)
  }
}

///|
let m_local_socket_address_namespace__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/LocalSocketAddress$Namespace", b"valueOf", b"(Ljava/lang/String;)Landroid/net/LocalSocketAddress$Namespace;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/LocalSocketAddress.Namespace#valueOf(java.lang.String)>
pub fn LocalSocketAddress_Namespace::value_of(
  name : String,
) -> LocalSocketAddress_Namespace? {
  let args = m_local_socket_address_namespace__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_local_socket_address_namespace__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_local_socket_address_namespace__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(LocalSocketAddress_Namespace::from_jobject(obj))
  }
}

///|
let m_local_socket_address_namespace__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/LocalSocketAddress$Namespace", b"values", b"()[Landroid/net/LocalSocketAddress$Namespace;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/LocalSocketAddress.Namespace#values()>
pub fn LocalSocketAddress_Namespace::values() -> @JniRuntime.JObjectArray[
  LocalSocketAddress_Namespace,
]? {
  let value = m_local_socket_address_namespace__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] LocalSocketAddress_Namespace::cast(
  obj : T,
) -> LocalSocketAddress_Namespace? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn LocalSocketAddress_Namespace::name(
  self : LocalSocketAddress_Namespace,
) -> String {
  let super_ : @JavaLang.Enum[LocalSocketAddress_Namespace] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn LocalSocketAddress_Namespace::ordinal(
  self : LocalSocketAddress_Namespace,
) -> Int32 {
  let super_ : @JavaLang.Enum[LocalSocketAddress_Namespace] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn LocalSocketAddress_Namespace::to_string_(
  self : LocalSocketAddress_Namespace,
) -> String {
  let super_ : @JavaLang.Enum[LocalSocketAddress_Namespace] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] LocalSocketAddress_Namespace::equals(
  self : LocalSocketAddress_Namespace,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[LocalSocketAddress_Namespace] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn LocalSocketAddress_Namespace::hash_code(
  self : LocalSocketAddress_Namespace,
) -> Int32 {
  let super_ : @JavaLang.Enum[LocalSocketAddress_Namespace] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn LocalSocketAddress_Namespace::clone(
  self : LocalSocketAddress_Namespace,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[LocalSocketAddress_Namespace] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsLocalSocketAddress_Namespace] LocalSocketAddress_Namespace::compare_to(
  self : LocalSocketAddress_Namespace,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[LocalSocketAddress_Namespace] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_local_socket_address_namespace())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn LocalSocketAddress_Namespace::declaring_class(
  self : LocalSocketAddress_Namespace,
) -> @JavaLang.Class[LocalSocketAddress_Namespace] {
  let super_ : @JavaLang.Enum[LocalSocketAddress_Namespace] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn LocalSocketAddress_Namespace::finalize(
  self : LocalSocketAddress_Namespace,
) -> Unit {
  let super_ : @JavaLang.Enum[LocalSocketAddress_Namespace] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
