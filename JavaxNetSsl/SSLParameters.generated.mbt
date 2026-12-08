///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLParameters>
/// java: javax.net.ssl.SSLParameters
pub struct SSLParameters(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SSLParameters with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SSLParameters with fn from_jobject(obj) {
  SSLParameters(obj)
}

///|
pub impl @JniRuntime.JavaObject for SSLParameters with fn static_class_name() {
  Some(b"javax/net/ssl/SSLParameters")
}

///|
pub impl Eq for SSLParameters with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SSLParameters with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SSLParameters with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SSLParameters with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SSLParameters with Eq::{equal, not_equal}

///|
pub extend SSLParameters with Hash::{hash_combine, hash}

///|
pub extend SSLParameters with Show::{output, to_string}

///|
pub impl @debug.Debug for SSLParameters with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SSLParameters",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SSLParameters with @debug.Debug::{to_repr}

///|
pub(open) trait IsSSLParameters {
  fn as_ssl_parameters(Self) -> SSLParameters
}

///|
pub impl IsSSLParameters for SSLParameters with fn as_ssl_parameters(self) {
  self
}

///|
pub extend SSLParameters with IsSSLParameters::{as_ssl_parameters}

///|
pub impl @JavaLang.IsObject for SSLParameters with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SSLParameters with @JavaLang.IsObject::{as_object}

///|
let m_ssl_parameters__algorithm_constraints : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLParameters", b"getAlgorithmConstraints", b"()Ljava/security/AlgorithmConstraints;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLParameters#getAlgorithmConstraints()>
pub fn SSLParameters::algorithm_constraints(
  self : SSLParameters,
) -> @JavaSecurity.AlgorithmConstraints? {
  let value = m_ssl_parameters__algorithm_constraints.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaSecurity.AlgorithmConstraints::from_jobject(obj))
  }
}

///|
let m_ssl_parameters__application_protocols : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLParameters", b"getApplicationProtocols", b"()[Ljava/lang/String;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLParameters#getApplicationProtocols()>
pub fn SSLParameters::application_protocols(
  self : SSLParameters,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_ssl_parameters__application_protocols.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn SSLParameters::application_protocols_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_ssl_parameters__cipher_suites : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLParameters", b"getCipherSuites", b"()[Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLParameters#getCipherSuites()>
pub fn SSLParameters::cipher_suites(
  self : SSLParameters,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let value = m_ssl_parameters__cipher_suites.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_ssl_parameters__endpoint_identification_algorithm : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLParameters", b"getEndpointIdentificationAlgorithm", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLParameters#getEndpointIdentificationAlgorithm()>
pub fn SSLParameters::endpoint_identification_algorithm(
  self : SSLParameters,
) -> String? {
  let value = m_ssl_parameters__endpoint_identification_algorithm.invoke_string_0(
    self.0,
  )
  value
}

///|
let m_ssl_parameters__need_client_auth : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLParameters", b"getNeedClientAuth", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLParameters#getNeedClientAuth()>
pub fn SSLParameters::need_client_auth(self : SSLParameters) -> Bool {
  let value = m_ssl_parameters__need_client_auth.invoke_bool_0(self.0)
  value
}

///|
let m_ssl_parameters__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLParameters", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLParameters#SSLParameters()>
pub fn SSLParameters::new() -> SSLParameters {
  let made = m_ssl_parameters__new.invoke_new_0()
  match made {
    Some(obj) => SSLParameters::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SSLParameters::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_ssl_parameters__new_array_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLParameters", b"<init>", b"([Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLParameters#SSLParameters(java.lang.String[])>
pub fn SSLParameters::new_array_string(
  cipher_suites : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> SSLParameters {
  let made = m_ssl_parameters__new_array_string.invoke_new_obj(
    cipher_suites.as_jobject(),
  )
  match made {
    Some(obj) => SSLParameters::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SSLParameters::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_ssl_parameters__new_array_string_array_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLParameters", b"<init>", b"([Ljava/lang/String;[Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLParameters#SSLParameters(java.lang.String[],%20java.lang.String[])>
pub fn SSLParameters::new_array_string_array_string(
  cipher_suites : @JniRuntime.JObjectArray[@JavaLang.JString],
  protocols : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> SSLParameters {
  let args = m_ssl_parameters__new_array_string_array_string.borrow_args(2)
  let held0 = cipher_suites.as_jobject()
  args.set_obj(0, held0)
  let held1 = protocols.as_jobject()
  args.set_obj(1, held1)
  let made = m_ssl_parameters__new_array_string_array_string.invoke_new(args)
  m_ssl_parameters__new_array_string_array_string.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => SSLParameters::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SSLParameters::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_ssl_parameters__protocols : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLParameters", b"getProtocols", b"()[Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLParameters#getProtocols()>
pub fn SSLParameters::protocols(
  self : SSLParameters,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let value = m_ssl_parameters__protocols.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_ssl_parameters__server_names : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLParameters", b"getServerNames", b"()Ljava/util/List;", false,
)

///|
/// signature: ()Ljava/util/List<Ljavax/net/ssl/SNIServerName;>;
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLParameters#getServerNames()>
pub fn SSLParameters::server_names(
  self : SSLParameters,
) -> @JavaUtil.List[SNIServerName]? {
  let value = m_ssl_parameters__server_names.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
let m_ssl_parameters__set_algorithm_constraints : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLParameters", b"setAlgorithmConstraints", b"(Ljava/security/AlgorithmConstraints;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLParameters#setAlgorithmConstraints(java.security.AlgorithmConstraints)>
pub fn[T : @JavaSecurity.IsAlgorithmConstraints] SSLParameters::set_algorithm_constraints(
  self : SSLParameters,
  constraints : T,
) -> Unit {
  m_ssl_parameters__set_algorithm_constraints.invoke_void_obj(
    self.0,
    constraints.as_algorithm_constraints().as_jobject(),
  )
}

///|
let m_ssl_parameters__set_application_protocols : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLParameters", b"setApplicationProtocols", b"([Ljava/lang/String;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLParameters#setApplicationProtocols(java.lang.String[])>
pub fn SSLParameters::set_application_protocols(
  self : SSLParameters,
  protocols : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_ssl_parameters__set_application_protocols.invoke_void_obj(
    self.0,
    protocols.as_jobject(),
  )
}

///|
pub fn SSLParameters::set_application_protocols_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_ssl_parameters__set_cipher_suites : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLParameters", b"setCipherSuites", b"([Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLParameters#setCipherSuites(java.lang.String[])>
pub fn SSLParameters::set_cipher_suites(
  self : SSLParameters,
  cipher_suites : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> Unit {
  m_ssl_parameters__set_cipher_suites.invoke_void_obj(
    self.0,
    cipher_suites.as_jobject(),
  )
}

///|
let m_ssl_parameters__set_endpoint_identification_algorithm : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLParameters", b"setEndpointIdentificationAlgorithm", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLParameters#setEndpointIdentificationAlgorithm(java.lang.String)>
pub fn SSLParameters::set_endpoint_identification_algorithm(
  self : SSLParameters,
  algorithm : String,
) -> Unit {
  let args = m_ssl_parameters__set_endpoint_identification_algorithm.borrow_args(
    1,
  )
  args.set_string(0, algorithm)
  m_ssl_parameters__set_endpoint_identification_algorithm.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_ssl_parameters__set_endpoint_identification_algorithm.release_args()
}

///|
let m_ssl_parameters__set_need_client_auth : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLParameters", b"setNeedClientAuth", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLParameters#setNeedClientAuth(boolean)>
pub fn SSLParameters::set_need_client_auth(
  self : SSLParameters,
  need_client_auth : Bool,
) -> Unit {
  m_ssl_parameters__set_need_client_auth.invoke_void_bool(
    self.0,
    need_client_auth,
  )
}

///|
let m_ssl_parameters__set_protocols : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLParameters", b"setProtocols", b"([Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLParameters#setProtocols(java.lang.String[])>
pub fn SSLParameters::set_protocols(
  self : SSLParameters,
  protocols : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> Unit {
  m_ssl_parameters__set_protocols.invoke_void_obj(
    self.0,
    protocols.as_jobject(),
  )
}

///|
let m_ssl_parameters__set_server_names : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLParameters", b"setServerNames", b"(Ljava/util/List;)V", false,
)

///|
/// signature: (Ljava/util/List<Ljavax/net/ssl/SNIServerName;>;)V
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLParameters#setServerNames(java.util.List)>
pub fn[T : @JavaUtil.IsList] SSLParameters::set_server_names(
  self : SSLParameters,
  server_names : T,
) -> Unit {
  m_ssl_parameters__set_server_names.invoke_void_obj(
    self.0,
    server_names.as_list().as_jobject(),
  )
}

///|
let m_ssl_parameters__set_sni_matchers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLParameters", b"setSNIMatchers", b"(Ljava/util/Collection;)V",
  false,
)

///|
/// signature: (Ljava/util/Collection<Ljavax/net/ssl/SNIMatcher;>;)V
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLParameters#setSNIMatchers(java.util.Collection)>
pub fn[T : @JavaUtil.IsCollection] SSLParameters::set_sni_matchers(
  self : SSLParameters,
  matchers : T,
) -> Unit {
  m_ssl_parameters__set_sni_matchers.invoke_void_obj(
    self.0,
    matchers.as_collection().as_jobject(),
  )
}

///|
let m_ssl_parameters__set_use_cipher_suites_order : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLParameters", b"setUseCipherSuitesOrder", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLParameters#setUseCipherSuitesOrder(boolean)>
pub fn SSLParameters::set_use_cipher_suites_order(
  self : SSLParameters,
  honor_order : Bool,
) -> Unit {
  m_ssl_parameters__set_use_cipher_suites_order.invoke_void_bool(
    self.0,
    honor_order,
  )
}

///|
let m_ssl_parameters__set_want_client_auth : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLParameters", b"setWantClientAuth", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLParameters#setWantClientAuth(boolean)>
pub fn SSLParameters::set_want_client_auth(
  self : SSLParameters,
  want_client_auth : Bool,
) -> Unit {
  m_ssl_parameters__set_want_client_auth.invoke_void_bool(
    self.0,
    want_client_auth,
  )
}

///|
let m_ssl_parameters__sni_matchers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLParameters", b"getSNIMatchers", b"()Ljava/util/Collection;",
  false,
)

///|
/// signature: ()Ljava/util/Collection<Ljavax/net/ssl/SNIMatcher;>;
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLParameters#getSNIMatchers()>
pub fn SSLParameters::sni_matchers(
  self : SSLParameters,
) -> @JavaUtil.Collection[SNIMatcher]? {
  let value = m_ssl_parameters__sni_matchers.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Collection::from_jobject(obj))
  }
}

///|
let m_ssl_parameters__use_cipher_suites_order : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLParameters", b"getUseCipherSuitesOrder", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLParameters#getUseCipherSuitesOrder()>
pub fn SSLParameters::use_cipher_suites_order(self : SSLParameters) -> Bool {
  let value = m_ssl_parameters__use_cipher_suites_order.invoke_bool_0(self.0)
  value
}

///|
let m_ssl_parameters__want_client_auth : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLParameters", b"getWantClientAuth", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLParameters#getWantClientAuth()>
pub fn SSLParameters::want_client_auth(self : SSLParameters) -> Bool {
  let value = m_ssl_parameters__want_client_auth.invoke_bool_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] SSLParameters::cast(
  obj : T,
) -> SSLParameters? {
  @JniRuntime.cast(obj.as_jobject())
}
