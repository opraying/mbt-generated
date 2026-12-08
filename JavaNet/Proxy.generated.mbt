///|
/// Docs: <https://developer.android.com/reference/java/net/Proxy>
/// java: java.net.Proxy
pub struct Proxy(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Proxy with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Proxy with fn from_jobject(obj) {
  Proxy(obj)
}

///|
pub impl @JniRuntime.JavaObject for Proxy with fn static_class_name() {
  Some(b"java/net/Proxy")
}

///|
pub impl Eq for Proxy with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Proxy with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Proxy with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Proxy with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Proxy with Eq::{equal, not_equal}

///|
pub extend Proxy with Hash::{hash_combine, hash}

///|
pub extend Proxy with Show::{output, to_string}

///|
pub impl @debug.Debug for Proxy with fn to_repr(self) {
  @debug.Repr::opaque_("Proxy", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Proxy with @debug.Debug::{to_repr}

///|
pub(open) trait IsProxy {
  fn as_proxy(Self) -> Proxy
}

///|
pub impl IsProxy for Proxy with fn as_proxy(self) {
  self
}

///|
pub extend Proxy with IsProxy::{as_proxy}

///|
pub impl @JavaLang.IsObject for Proxy with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Proxy with @JavaLang.IsObject::{as_object}

///|
let f_proxy__no_proxy : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/net/Proxy", b"NO_PROXY", b"Ljava/net/Proxy;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Proxy#NO_PROXY>
pub fn Proxy::get_no_proxy() -> Proxy? {
  match f_proxy__no_proxy.get_static_obj() {
    None => None
    Some(obj) => Some(Proxy::from_jobject(obj))
  }
}

///|
let m_proxy__address : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Proxy", b"address", b"()Ljava/net/SocketAddress;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Proxy#address()>
pub fn Proxy::address(self : Proxy) -> SocketAddress? {
  let value = m_proxy__address.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(SocketAddress::from_jobject(obj))
  }
}

///|
let m_proxy__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Proxy", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Proxy#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Proxy::equals(self : Proxy, obj : T) -> Bool {
  let value = m_proxy__equals.invoke_bool_obj(
    self.0,
    obj.as_object().as_jobject(),
  )
  value
}

///|
let m_proxy__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Proxy", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Proxy#hashCode()>
pub fn Proxy::hash_code(self : Proxy) -> Int32 {
  let value = m_proxy__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_proxy__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Proxy", b"<init>", b"(Ljava/net/Proxy$Type;Ljava/net/SocketAddress;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Proxy#Proxy(java.net.Proxy.Type,%20java.net.SocketAddress)>
pub fn[T0 : IsProxy_Type, T1 : IsSocketAddress] Proxy::new(
  type_ : T0,
  sa : T1,
) -> Proxy {
  let args = m_proxy__new.borrow_args(2)
  let held0 = type_.as_proxy_type().as_jobject()
  args.set_obj(0, held0)
  let held1 = sa.as_socket_address().as_jobject()
  args.set_obj(1, held1)
  let made = m_proxy__new.invoke_new(args)
  m_proxy__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => Proxy::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Proxy::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_proxy__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Proxy", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Proxy#toString()>
pub fn Proxy::to_string_(self : Proxy) -> String? {
  let value = m_proxy__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_proxy__type_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Proxy", b"type", b"()Ljava/net/Proxy$Type;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Proxy#type()>
pub fn Proxy::type_(self : Proxy) -> Proxy_Type? {
  let value = m_proxy__type_.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Proxy_Type::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Proxy::cast(obj : T) -> Proxy? {
  @JniRuntime.cast(obj.as_jobject())
}
