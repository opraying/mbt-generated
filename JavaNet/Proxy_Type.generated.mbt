///|
/// signature: Ljava/lang/Enum<Ljava/net/Proxy$Type;>;
/// Docs: <https://developer.android.com/reference/java/net/Proxy.Type>
/// java: java.net.Proxy$Type
pub struct Proxy_Type(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Proxy_Type with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Proxy_Type with fn from_jobject(obj) {
  Proxy_Type(obj)
}

///|
pub impl @JniRuntime.JavaObject for Proxy_Type with fn static_class_name() {
  Some(b"java/net/Proxy$Type")
}

///|
pub impl Eq for Proxy_Type with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Proxy_Type with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Proxy_Type with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Proxy_Type with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Proxy_Type with Eq::{equal, not_equal}

///|
pub extend Proxy_Type with Hash::{hash_combine, hash}

///|
pub extend Proxy_Type with Show::{output, to_string}

///|
pub impl @debug.Debug for Proxy_Type with fn to_repr(self) {
  @debug.Repr::opaque_("Proxy_Type", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Proxy_Type with @debug.Debug::{to_repr}

///|
pub(open) trait IsProxy_Type {
  fn as_proxy_type(Self) -> Proxy_Type
}

///|
pub impl IsProxy_Type for Proxy_Type with fn as_proxy_type(self) {
  self
}

///|
pub extend Proxy_Type with IsProxy_Type::{as_proxy_type}

///|
pub impl @JavaIo.IsSerializable for Proxy_Type with fn as_serializable(self) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend Proxy_Type with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsComparable for Proxy_Type with fn as_comparable(self) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend Proxy_Type with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsEnum for Proxy_Type with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend Proxy_Type with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for Proxy_Type with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Proxy_Type with @JavaLang.IsObject::{as_object}

///|
let f_proxy_type__direct : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/net/Proxy$Type", b"DIRECT", b"Ljava/net/Proxy$Type;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Proxy.Type#DIRECT>
pub fn Proxy_Type::get_direct() -> Proxy_Type {
  match f_proxy_type__direct.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Proxy_Type::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Proxy_Type::from_jobject(obj)
  }
}

///|
let f_proxy_type__http : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/net/Proxy$Type", b"HTTP", b"Ljava/net/Proxy$Type;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Proxy.Type#HTTP>
pub fn Proxy_Type::get_http() -> Proxy_Type {
  match f_proxy_type__http.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Proxy_Type::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Proxy_Type::from_jobject(obj)
  }
}

///|
let f_proxy_type__socks : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/net/Proxy$Type", b"SOCKS", b"Ljava/net/Proxy$Type;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Proxy.Type#SOCKS>
pub fn Proxy_Type::get_socks() -> Proxy_Type {
  match f_proxy_type__socks.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Proxy_Type::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Proxy_Type::from_jobject(obj)
  }
}

///|
let m_proxy_type__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Proxy$Type", b"valueOf", b"(Ljava/lang/String;)Ljava/net/Proxy$Type;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Proxy.Type#valueOf(java.lang.String)>
pub fn Proxy_Type::value_of(name : String) -> Proxy_Type? {
  let args = m_proxy_type__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_proxy_type__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_proxy_type__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(Proxy_Type::from_jobject(obj))
  }
}

///|
let m_proxy_type__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Proxy$Type", b"values", b"()[Ljava/net/Proxy$Type;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Proxy.Type#values()>
pub fn Proxy_Type::values() -> @JniRuntime.JObjectArray[Proxy_Type]? {
  let value = m_proxy_type__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Proxy_Type::cast(obj : T) -> Proxy_Type? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn Proxy_Type::name(self : Proxy_Type) -> String {
  let super_ : @JavaLang.Enum[Proxy_Type] = @JavaLang.Enum::from_jobject(self.0)
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn Proxy_Type::ordinal(self : Proxy_Type) -> Int32 {
  let super_ : @JavaLang.Enum[Proxy_Type] = @JavaLang.Enum::from_jobject(self.0)
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn Proxy_Type::to_string_(self : Proxy_Type) -> String {
  let super_ : @JavaLang.Enum[Proxy_Type] = @JavaLang.Enum::from_jobject(self.0)
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Proxy_Type::equals(
  self : Proxy_Type,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[Proxy_Type] = @JavaLang.Enum::from_jobject(self.0)
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn Proxy_Type::hash_code(self : Proxy_Type) -> Int32 {
  let super_ : @JavaLang.Enum[Proxy_Type] = @JavaLang.Enum::from_jobject(self.0)
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn Proxy_Type::clone(
  self : Proxy_Type,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[Proxy_Type] = @JavaLang.Enum::from_jobject(self.0)
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsProxy_Type] Proxy_Type::compare_to(
  self : Proxy_Type,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[Proxy_Type] = @JavaLang.Enum::from_jobject(self.0)
  super_.compare_to(o.as_proxy_type())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn Proxy_Type::declaring_class(
  self : Proxy_Type,
) -> @JavaLang.Class[Proxy_Type] {
  let super_ : @JavaLang.Enum[Proxy_Type] = @JavaLang.Enum::from_jobject(self.0)
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn Proxy_Type::finalize(self : Proxy_Type) -> Unit {
  let super_ : @JavaLang.Enum[Proxy_Type] = @JavaLang.Enum::from_jobject(self.0)
  super_.finalize()
}
