///|
/// Docs: <https://developer.android.com/reference/java/security/DomainLoadStoreParameter>
/// java: java.security.DomainLoadStoreParameter
pub struct DomainLoadStoreParameter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DomainLoadStoreParameter with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DomainLoadStoreParameter with fn from_jobject(
  obj,
) {
  DomainLoadStoreParameter(obj)
}

///|
pub impl @JniRuntime.JavaObject for DomainLoadStoreParameter with fn static_class_name() {
  Some(b"java/security/DomainLoadStoreParameter")
}

///|
pub impl Eq for DomainLoadStoreParameter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DomainLoadStoreParameter with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DomainLoadStoreParameter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DomainLoadStoreParameter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DomainLoadStoreParameter with Eq::{equal, not_equal}

///|
pub extend DomainLoadStoreParameter with Hash::{hash_combine, hash}

///|
pub extend DomainLoadStoreParameter with Show::{output, to_string}

///|
pub impl @debug.Debug for DomainLoadStoreParameter with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DomainLoadStoreParameter",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DomainLoadStoreParameter with @debug.Debug::{to_repr}

///|
pub(open) trait IsDomainLoadStoreParameter {
  fn as_domain_load_store_parameter(Self) -> DomainLoadStoreParameter
}

///|
pub impl IsDomainLoadStoreParameter for DomainLoadStoreParameter with fn as_domain_load_store_parameter(
  self,
) {
  self
}

///|
pub extend DomainLoadStoreParameter with IsDomainLoadStoreParameter::{
  as_domain_load_store_parameter,
}

///|
pub fn DomainLoadStoreParameter::as_object(
  self : DomainLoadStoreParameter,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl IsKeyStore_LoadStoreParameter for DomainLoadStoreParameter with fn as_key_store_load_store_parameter(
  self,
) {
  KeyStore_LoadStoreParameter::from_jobject(self.0)
}

///|
pub extend DomainLoadStoreParameter with IsKeyStore_LoadStoreParameter::{
  as_key_store_load_store_parameter,
}

///|
let m_domain_load_store_parameter__configuration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/DomainLoadStoreParameter", b"getConfiguration", b"()Ljava/net/URI;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/DomainLoadStoreParameter#getConfiguration()>
pub fn DomainLoadStoreParameter::configuration(
  self : DomainLoadStoreParameter,
) -> @JniRuntime.JObject? {
  let value = m_domain_load_store_parameter__configuration.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
let m_domain_load_store_parameter__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/DomainLoadStoreParameter", b"<init>", b"(Ljava/net/URI;Ljava/util/Map;)V",
  false,
)

///|
/// signature: (Ljava/net/URI;Ljava/util/Map<Ljava/lang/String;Ljava/security/KeyStore$ProtectionParameter;>;)V
/// Docs: <https://developer.android.com/reference/java/security/DomainLoadStoreParameter#DomainLoadStoreParameter(java.net.URI,%20java.util.Map)>
pub fn DomainLoadStoreParameter::new(
  configuration : @JniRuntime.JObject,
  protection_params : @JniRuntime.JObject,
) -> DomainLoadStoreParameter {
  let args = m_domain_load_store_parameter__new.borrow_args(2)
  let held0 = configuration.as_jobject()
  args.set_obj(0, held0)
  let held1 = protection_params.as_jobject()
  args.set_obj(1, held1)
  let made = m_domain_load_store_parameter__new.invoke_new(args)
  m_domain_load_store_parameter__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => DomainLoadStoreParameter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DomainLoadStoreParameter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_domain_load_store_parameter__protection_parameter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/DomainLoadStoreParameter", b"getProtectionParameter", b"()Ljava/security/KeyStore$ProtectionParameter;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/DomainLoadStoreParameter#getProtectionParameter()>
pub fn DomainLoadStoreParameter::protection_parameter(
  self : DomainLoadStoreParameter,
) -> KeyStore_ProtectionParameter? {
  let value = m_domain_load_store_parameter__protection_parameter.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(KeyStore_ProtectionParameter::from_jobject(obj))
  }
}

///|
let m_domain_load_store_parameter__protection_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/DomainLoadStoreParameter", b"getProtectionParams", b"()Ljava/util/Map;",
  false,
)

///|
/// signature: ()Ljava/util/Map<Ljava/lang/String;Ljava/security/KeyStore$ProtectionParameter;>;
/// Docs: <https://developer.android.com/reference/java/security/DomainLoadStoreParameter#getProtectionParams()>
pub fn DomainLoadStoreParameter::protection_params(
  self : DomainLoadStoreParameter,
) -> @JniRuntime.JObject? {
  let value = m_domain_load_store_parameter__protection_params.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DomainLoadStoreParameter::cast(
  obj : T,
) -> DomainLoadStoreParameter? {
  @JniRuntime.cast(obj.as_jobject())
}
