///|
/// Docs: <https://developer.android.com/reference/java/security/Provider.Service>
/// java: java.security.Provider$Service
pub struct Provider_Service(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Provider_Service with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Provider_Service with fn from_jobject(obj) {
  Provider_Service(obj)
}

///|
pub impl @JniRuntime.JavaObject for Provider_Service with fn static_class_name() {
  Some(b"java/security/Provider$Service")
}

///|
pub impl Eq for Provider_Service with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Provider_Service with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Provider_Service with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Provider_Service with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Provider_Service with Eq::{equal, not_equal}

///|
pub extend Provider_Service with Hash::{hash_combine, hash}

///|
pub extend Provider_Service with Show::{output, to_string}

///|
pub impl @debug.Debug for Provider_Service with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Provider_Service",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Provider_Service with @debug.Debug::{to_repr}

///|
pub(open) trait IsProvider_Service {
  fn as_provider_service(Self) -> Provider_Service
}

///|
pub impl IsProvider_Service for Provider_Service with fn as_provider_service(
  self,
) {
  self
}

///|
pub extend Provider_Service with IsProvider_Service::{as_provider_service}

///|
pub fn Provider_Service::as_object(
  self : Provider_Service,
) -> @JniRuntime.JObject {
  self.0
}

///|
let m_provider_service__algorithm : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Provider$Service", b"getAlgorithm", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Provider.Service#getAlgorithm()>
pub fn Provider_Service::algorithm(self : Provider_Service) -> String? {
  let value = m_provider_service__algorithm.invoke_string_0(self.0)
  value
}

///|
let m_provider_service__class_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Provider$Service", b"getClassName", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Provider.Service#getClassName()>
pub fn Provider_Service::class_name(self : Provider_Service) -> String? {
  let value = m_provider_service__class_name.invoke_string_0(self.0)
  value
}

///|
let m_provider_service__get_attribute : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Provider$Service", b"getAttribute", b"(Ljava/lang/String;)Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Provider.Service#getAttribute(java.lang.String)>
pub fn Provider_Service::get_attribute(
  self : Provider_Service,
  name : String,
) -> String? {
  let args = m_provider_service__get_attribute.borrow_args(1)
  args.set_string(0, name)
  let value = m_provider_service__get_attribute.invoke_string(self.0, args)
  args.drop_locals()
  m_provider_service__get_attribute.release_args()
  value
}

///|
let m_provider_service__get_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Provider$Service", b"getType", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Provider.Service#getType()>
pub fn Provider_Service::get_type(self : Provider_Service) -> String? {
  let value = m_provider_service__get_type.invoke_string_0(self.0)
  value
}

///|
let m_provider_service__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Provider$Service", b"<init>", b"(Ljava/security/Provider;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/Map;)V",
  false,
)

///|
/// signature: (Ljava/security/Provider;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;)V
/// Docs: <https://developer.android.com/reference/java/security/Provider.Service#Service(java.security.Provider,%20java.lang.String,%20java.lang.String,%20java.lang.String,%20java.util.List,%20java.util.Map)>
pub fn[T : IsProvider] Provider_Service::new(
  provider : T,
  type_ : String,
  algorithm : String,
  class_name : String,
  aliases : @JniRuntime.JObject,
  attributes : @JniRuntime.JObject,
) -> Provider_Service {
  let args = m_provider_service__new.borrow_args(6)
  let held0 = provider.as_provider().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, type_)
  args.set_string(2, algorithm)
  args.set_string(3, class_name)
  let held4 = aliases.as_jobject()
  args.set_obj(4, held4)
  let held5 = attributes.as_jobject()
  args.set_obj(5, held5)
  let made = m_provider_service__new.invoke_new(args)
  args.drop_locals()
  m_provider_service__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
  match made {
    Some(obj) => Provider_Service::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Provider_Service::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_provider_service__new_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Provider$Service", b"newInstance", b"(Ljava/lang/Object;)Ljava/lang/Object;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Provider.Service#newInstance(java.lang.Object)>
pub fn Provider_Service::new_instance(
  self : Provider_Service,
  constructor_parameter : @JniRuntime.JObject,
) -> @JniRuntime.JObject? raise @JniRuntime.JniError {
  let value = m_provider_service__new_instance.invoke_obj_obj(
    self.0,
    constructor_parameter.as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
let m_provider_service__provider : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Provider$Service", b"getProvider", b"()Ljava/security/Provider;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Provider.Service#getProvider()>
pub fn Provider_Service::provider(self : Provider_Service) -> Provider? {
  let value = m_provider_service__provider.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Provider::from_jobject(obj))
  }
}

///|
let m_provider_service__supports_parameter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Provider$Service", b"supportsParameter", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Provider.Service#supportsParameter(java.lang.Object)>
pub fn Provider_Service::supports_parameter(
  self : Provider_Service,
  parameter : @JniRuntime.JObject,
) -> Bool {
  let value = m_provider_service__supports_parameter.invoke_bool_obj(
    self.0,
    parameter.as_jobject(),
  )
  value
}

///|
let m_provider_service__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Provider$Service", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Provider.Service#toString()>
pub fn Provider_Service::to_string_(self : Provider_Service) -> String? {
  let value = m_provider_service__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] Provider_Service::cast(
  obj : T,
) -> Provider_Service? {
  @JniRuntime.cast(obj.as_jobject())
}
