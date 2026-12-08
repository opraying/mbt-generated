///|
/// Docs: <https://developer.android.com/reference/java/security/Security>
/// java: java.security.Security
pub struct Security(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Security with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Security with fn from_jobject(obj) {
  Security(obj)
}

///|
pub impl @JniRuntime.JavaObject for Security with fn static_class_name() {
  Some(b"java/security/Security")
}

///|
pub impl Eq for Security with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Security with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Security with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Security with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Security with Eq::{equal, not_equal}

///|
pub extend Security with Hash::{hash_combine, hash}

///|
pub extend Security with Show::{output, to_string}

///|
pub impl @debug.Debug for Security with fn to_repr(self) {
  @debug.Repr::opaque_("Security", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Security with @debug.Debug::{to_repr}

///|
pub(open) trait IsSecurity {
  fn as_security(Self) -> Security
}

///|
pub impl IsSecurity for Security with fn as_security(self) {
  self
}

///|
pub extend Security with IsSecurity::{as_security}

///|
pub fn Security::as_object(self : Security) -> @JniRuntime.JObject {
  self.0
}

///|
let m_security__add_provider : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Security", b"addProvider", b"(Ljava/security/Provider;)I", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Security#addProvider(java.security.Provider)>
pub fn[T : IsProvider] Security::add_provider(provider : T) -> Int32 {
  let value = m_security__add_provider.invoke_static_i32_obj(
    provider.as_provider().as_jobject(),
  )
  value
}

///|
let m_security__get_algorithm_property : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Security", b"getAlgorithmProperty", b"(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Security#getAlgorithmProperty(java.lang.String,%20java.lang.String)>
pub fn Security::get_algorithm_property(
  alg_name : String,
  prop_name : String,
) -> String? {
  let args = m_security__get_algorithm_property.borrow_args(2)
  args.set_string(0, alg_name)
  args.set_string(1, prop_name)
  let value = m_security__get_algorithm_property.invoke_static_string(args)
  args.drop_locals()
  m_security__get_algorithm_property.release_args()
  value
}

///|
let m_security__get_algorithms : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Security", b"getAlgorithms", b"(Ljava/lang/String;)Ljava/util/Set;",
  true,
)

///|
/// signature: (Ljava/lang/String;)Ljava/util/Set<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/java/security/Security#getAlgorithms(java.lang.String)>
pub fn Security::get_algorithms(service_name : String) -> @JniRuntime.JObject? {
  let args = m_security__get_algorithms.borrow_args(1)
  args.set_string(0, service_name)
  let value = m_security__get_algorithms.invoke_static_obj(args)
  args.drop_locals()
  m_security__get_algorithms.release_args()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
let m_security__get_property : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Security", b"getProperty", b"(Ljava/lang/String;)Ljava/lang/String;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Security#getProperty(java.lang.String)>
pub fn Security::get_property(key : String) -> String? {
  let args = m_security__get_property.borrow_args(1)
  args.set_string(0, key)
  let value = m_security__get_property.invoke_static_string(args)
  args.drop_locals()
  m_security__get_property.release_args()
  value
}

///|
let m_security__get_provider : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Security", b"getProvider", b"(Ljava/lang/String;)Ljava/security/Provider;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Security#getProvider(java.lang.String)>
pub fn Security::get_provider(name : String) -> Provider? {
  let args = m_security__get_provider.borrow_args(1)
  args.set_string(0, name)
  let value = m_security__get_provider.invoke_static_obj(args)
  args.drop_locals()
  m_security__get_provider.release_args()
  match value {
    None => None
    Some(obj) => Some(Provider::from_jobject(obj))
  }
}

///|
let m_security__get_providers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Security", b"getProviders", b"(Ljava/lang/String;)[Ljava/security/Provider;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Security#getProviders(java.lang.String)>
pub fn Security::get_providers(
  filter : String,
) -> @JniRuntime.JObjectArray[Provider]? {
  let args = m_security__get_providers.borrow_args(1)
  args.set_string(0, filter)
  let value = m_security__get_providers.invoke_static_obj(args)
  args.drop_locals()
  m_security__get_providers.release_args()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_security__get_providers_map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Security", b"getProviders", b"(Ljava/util/Map;)[Ljava/security/Provider;",
  true,
)

///|
/// signature: (Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;)[Ljava/security/Provider;
/// Docs: <https://developer.android.com/reference/java/security/Security#getProviders(java.util.Map)>
pub fn Security::get_providers_map(
  filter : @JniRuntime.JObject,
) -> @JniRuntime.JObjectArray[Provider]? {
  let value = m_security__get_providers_map.invoke_static_obj_obj(
    filter.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_security__insert_provider_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Security", b"insertProviderAt", b"(Ljava/security/Provider;I)I",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Security#insertProviderAt(java.security.Provider,%20int)>
pub fn[T : IsProvider] Security::insert_provider_at(
  provider : T,
  position : Int32,
) -> Int32 {
  let args = m_security__insert_provider_at.borrow_args(2)
  let held0 = provider.as_provider().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, position)
  let value = m_security__insert_provider_at.invoke_static_i32(args)
  m_security__insert_provider_at.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_security__providers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Security", b"getProviders", b"()[Ljava/security/Provider;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Security#getProviders()>
pub fn Security::providers() -> @JniRuntime.JObjectArray[Provider]? {
  let value = m_security__providers.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_security__remove_provider : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Security", b"removeProvider", b"(Ljava/lang/String;)V", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Security#removeProvider(java.lang.String)>
pub fn Security::remove_provider(name : String) -> Unit {
  let args = m_security__remove_provider.borrow_args(1)
  args.set_string(0, name)
  m_security__remove_provider.invoke_static_void(args)
  args.drop_locals()
  m_security__remove_provider.release_args()
}

///|
let m_security__set_property : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Security", b"setProperty", b"(Ljava/lang/String;Ljava/lang/String;)V",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Security#setProperty(java.lang.String,%20java.lang.String)>
pub fn Security::set_property(key : String, datum : String) -> Unit {
  let args = m_security__set_property.borrow_args(2)
  args.set_string(0, key)
  args.set_string(1, datum)
  m_security__set_property.invoke_static_void(args)
  args.drop_locals()
  m_security__set_property.release_args()
}

///|
pub fn[T : @JniRuntime.JavaObject] Security::cast(obj : T) -> Security? {
  @JniRuntime.cast(obj.as_jobject())
}
