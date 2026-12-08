///|
/// Docs: <https://developer.android.com/reference/java/net/Authenticator>
/// java: java.net.Authenticator
pub struct Authenticator(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Authenticator with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Authenticator with fn from_jobject(obj) {
  Authenticator(obj)
}

///|
pub impl @JniRuntime.JavaObject for Authenticator with fn static_class_name() {
  Some(b"java/net/Authenticator")
}

///|
pub impl Eq for Authenticator with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Authenticator with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Authenticator with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Authenticator with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Authenticator with Eq::{equal, not_equal}

///|
pub extend Authenticator with Hash::{hash_combine, hash}

///|
pub extend Authenticator with Show::{output, to_string}

///|
pub impl @debug.Debug for Authenticator with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Authenticator",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Authenticator with @debug.Debug::{to_repr}

///|
pub(open) trait IsAuthenticator {
  fn as_authenticator(Self) -> Authenticator
}

///|
pub impl IsAuthenticator for Authenticator with fn as_authenticator(self) {
  self
}

///|
pub extend Authenticator with IsAuthenticator::{as_authenticator}

///|
pub impl @JavaLang.IsObject for Authenticator with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Authenticator with @JavaLang.IsObject::{as_object}

///|
let m_authenticator__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Authenticator", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Authenticator#Authenticator()>
pub fn Authenticator::new() -> Authenticator {
  let made = m_authenticator__new.invoke_new_0()
  match made {
    Some(obj) => Authenticator::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Authenticator::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_authenticator__password_authentication : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Authenticator", b"getPasswordAuthentication", b"()Ljava/net/PasswordAuthentication;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Authenticator#getPasswordAuthentication()>
pub fn Authenticator::password_authentication(
  self : Authenticator,
) -> PasswordAuthentication? {
  let value = m_authenticator__password_authentication.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(PasswordAuthentication::from_jobject(obj))
  }
}

///|
let m_authenticator__request_password_authentication : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Authenticator", b"requestPasswordAuthentication", b"(Ljava/net/InetAddress;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/net/PasswordAuthentication;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Authenticator#requestPasswordAuthentication(java.net.InetAddress,%20int,%20java.lang.String,%20java.lang.String,%20java.lang.String)>
pub fn[T : IsInetAddress] Authenticator::request_password_authentication(
  addr : T,
  port : Int32,
  protocol : String,
  prompt : String,
  scheme : String,
) -> PasswordAuthentication? {
  let args = m_authenticator__request_password_authentication.borrow_args(5)
  let held0 = addr.as_inet_address().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, port)
  args.set_string(2, protocol)
  args.set_string(3, prompt)
  args.set_string(4, scheme)
  let value = m_authenticator__request_password_authentication.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_authenticator__request_password_authentication.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(PasswordAuthentication::from_jobject(obj))
  }
}

///|
let m_authenticator__request_password_authentication_string_inet_address_int_string_string_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Authenticator", b"requestPasswordAuthentication", b"(Ljava/lang/String;Ljava/net/InetAddress;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/net/PasswordAuthentication;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Authenticator#requestPasswordAuthentication(java.lang.String,%20java.net.InetAddress,%20int,%20java.lang.String,%20java.lang.String,%20java.lang.String)>
pub fn[T : IsInetAddress] Authenticator::request_password_authentication_string_inet_address_int_string_string_string(
  host : String,
  addr : T,
  port : Int32,
  protocol : String,
  prompt : String,
  scheme : String,
) -> PasswordAuthentication? {
  let args = m_authenticator__request_password_authentication_string_inet_address_int_string_string_string.borrow_args(
    6,
  )
  args.set_string(0, host)
  let held1 = addr.as_inet_address().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, port)
  args.set_string(3, protocol)
  args.set_string(4, prompt)
  args.set_string(5, scheme)
  let value = m_authenticator__request_password_authentication_string_inet_address_int_string_string_string.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_authenticator__request_password_authentication_string_inet_address_int_string_string_string.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(PasswordAuthentication::from_jobject(obj))
  }
}

///|
let m_authenticator__request_password_authentication_string_inet_address_int_string_string_string_url_requestor_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Authenticator", b"requestPasswordAuthentication", b"(Ljava/lang/String;Ljava/net/InetAddress;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/net/URL;Ljava/net/Authenticator$RequestorType;)Ljava/net/PasswordAuthentication;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Authenticator#requestPasswordAuthentication(java.lang.String,%20java.net.InetAddress,%20int,%20java.lang.String,%20java.lang.String,%20java.lang.String,%20java.net.URL,%20java.net.Authenticator.RequestorType)>
pub fn[T1 : IsInetAddress, T6 : IsURL, T7 : IsAuthenticator_RequestorType] Authenticator::request_password_authentication_string_inet_address_int_string_string_string_url_requestor_type(
  host : String,
  addr : T1,
  port : Int32,
  protocol : String,
  prompt : String,
  scheme : String,
  url : T6,
  req_type : T7,
) -> PasswordAuthentication? {
  let args = m_authenticator__request_password_authentication_string_inet_address_int_string_string_string_url_requestor_type.borrow_args(
    8,
  )
  args.set_string(0, host)
  let held1 = addr.as_inet_address().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, port)
  args.set_string(3, protocol)
  args.set_string(4, prompt)
  args.set_string(5, scheme)
  let held6 = url.as_url().as_jobject()
  args.set_obj(6, held6)
  let held7 = req_type.as_authenticator_requestor_type().as_jobject()
  args.set_obj(7, held7)
  let value = m_authenticator__request_password_authentication_string_inet_address_int_string_string_string_url_requestor_type.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_authenticator__request_password_authentication_string_inet_address_int_string_string_string_url_requestor_type.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held6)
  @JniRuntime.keepalive(held7)
  match value {
    None => None
    Some(obj) => Some(PasswordAuthentication::from_jobject(obj))
  }
}

///|
let m_authenticator__requesting_host : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Authenticator", b"getRequestingHost", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Authenticator#getRequestingHost()>
pub fn Authenticator::requesting_host(self : Authenticator) -> String? {
  let value = m_authenticator__requesting_host.invoke_string_0(self.0)
  value
}

///|
let m_authenticator__requesting_port : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Authenticator", b"getRequestingPort", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Authenticator#getRequestingPort()>
pub fn Authenticator::requesting_port(self : Authenticator) -> Int32 {
  let value = m_authenticator__requesting_port.invoke_i32_0(self.0)
  value
}

///|
let m_authenticator__requesting_prompt : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Authenticator", b"getRequestingPrompt", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Authenticator#getRequestingPrompt()>
pub fn Authenticator::requesting_prompt(self : Authenticator) -> String? {
  let value = m_authenticator__requesting_prompt.invoke_string_0(self.0)
  value
}

///|
let m_authenticator__requesting_protocol : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Authenticator", b"getRequestingProtocol", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Authenticator#getRequestingProtocol()>
pub fn Authenticator::requesting_protocol(self : Authenticator) -> String? {
  let value = m_authenticator__requesting_protocol.invoke_string_0(self.0)
  value
}

///|
let m_authenticator__requesting_scheme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Authenticator", b"getRequestingScheme", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Authenticator#getRequestingScheme()>
pub fn Authenticator::requesting_scheme(self : Authenticator) -> String? {
  let value = m_authenticator__requesting_scheme.invoke_string_0(self.0)
  value
}

///|
let m_authenticator__requesting_site : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Authenticator", b"getRequestingSite", b"()Ljava/net/InetAddress;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Authenticator#getRequestingSite()>
pub fn Authenticator::requesting_site(self : Authenticator) -> InetAddress? {
  let value = m_authenticator__requesting_site.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(InetAddress::from_jobject(obj))
  }
}

///|
let m_authenticator__requesting_url : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Authenticator", b"getRequestingURL", b"()Ljava/net/URL;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Authenticator#getRequestingURL()>
pub fn Authenticator::requesting_url(self : Authenticator) -> URL? {
  let value = m_authenticator__requesting_url.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(URL::from_jobject(obj))
  }
}

///|
let m_authenticator__requestor_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Authenticator", b"getRequestorType", b"()Ljava/net/Authenticator$RequestorType;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Authenticator#getRequestorType()>
pub fn Authenticator::requestor_type(
  self : Authenticator,
) -> Authenticator_RequestorType? {
  let value = m_authenticator__requestor_type.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Authenticator_RequestorType::from_jobject(obj))
  }
}

///|
let m_authenticator__set_default : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Authenticator", b"setDefault", b"(Ljava/net/Authenticator;)V", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Authenticator#setDefault(java.net.Authenticator)>
pub fn[T : IsAuthenticator] Authenticator::set_default(a : T) -> Unit {
  m_authenticator__set_default.invoke_static_void_obj(
    a.as_authenticator().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] Authenticator::cast(
  obj : T,
) -> Authenticator? {
  @JniRuntime.cast(obj.as_jobject())
}
