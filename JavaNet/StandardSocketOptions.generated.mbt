///|
/// Docs: <https://developer.android.com/reference/java/net/StandardSocketOptions>
/// java: java.net.StandardSocketOptions
pub struct StandardSocketOptions(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for StandardSocketOptions with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for StandardSocketOptions with fn from_jobject(
  obj,
) {
  StandardSocketOptions(obj)
}

///|
pub impl @JniRuntime.JavaObject for StandardSocketOptions with fn static_class_name() {
  Some(b"java/net/StandardSocketOptions")
}

///|
pub impl Eq for StandardSocketOptions with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for StandardSocketOptions with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for StandardSocketOptions with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend StandardSocketOptions with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend StandardSocketOptions with Eq::{equal, not_equal}

///|
pub extend StandardSocketOptions with Hash::{hash_combine, hash}

///|
pub extend StandardSocketOptions with Show::{output, to_string}

///|
pub impl @debug.Debug for StandardSocketOptions with fn to_repr(self) {
  @debug.Repr::opaque_(
    "StandardSocketOptions",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend StandardSocketOptions with @debug.Debug::{to_repr}

///|
pub(open) trait IsStandardSocketOptions {
  fn as_standard_socket_options(Self) -> StandardSocketOptions
}

///|
pub impl IsStandardSocketOptions for StandardSocketOptions with fn as_standard_socket_options(
  self,
) {
  self
}

///|
pub extend StandardSocketOptions with IsStandardSocketOptions::{
  as_standard_socket_options,
}

///|
pub impl @JavaLang.IsObject for StandardSocketOptions with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend StandardSocketOptions with @JavaLang.IsObject::{as_object}

///|
let f_standard_socket_options__ip_multicast_if : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/net/StandardSocketOptions", b"IP_MULTICAST_IF", b"Ljava/net/SocketOption;",
  true,
)

///|
/// signature: Ljava/net/SocketOption<Ljava/net/NetworkInterface;>;
/// Docs: <https://developer.android.com/reference/java/net/StandardSocketOptions#IP_MULTICAST_IF>
pub fn StandardSocketOptions::get_ip_multicast_if() -> SocketOption[
  @JniRuntime.JObject,
]? {
  match f_standard_socket_options__ip_multicast_if.get_static_obj() {
    None => None
    Some(obj) => Some(SocketOption::from_jobject(obj))
  }
}

///|
let f_standard_socket_options__ip_multicast_loop : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/net/StandardSocketOptions", b"IP_MULTICAST_LOOP", b"Ljava/net/SocketOption;",
  true,
)

///|
/// signature: Ljava/net/SocketOption<Ljava/lang/Boolean;>;
/// Docs: <https://developer.android.com/reference/java/net/StandardSocketOptions#IP_MULTICAST_LOOP>
pub fn StandardSocketOptions::get_ip_multicast_loop() -> SocketOption[
  @JniRuntime.JObject,
]? {
  match f_standard_socket_options__ip_multicast_loop.get_static_obj() {
    None => None
    Some(obj) => Some(SocketOption::from_jobject(obj))
  }
}

///|
let f_standard_socket_options__ip_multicast_ttl : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/net/StandardSocketOptions", b"IP_MULTICAST_TTL", b"Ljava/net/SocketOption;",
  true,
)

///|
/// signature: Ljava/net/SocketOption<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/java/net/StandardSocketOptions#IP_MULTICAST_TTL>
pub fn StandardSocketOptions::get_ip_multicast_ttl() -> SocketOption[
  @JniRuntime.JObject,
]? {
  match f_standard_socket_options__ip_multicast_ttl.get_static_obj() {
    None => None
    Some(obj) => Some(SocketOption::from_jobject(obj))
  }
}

///|
let f_standard_socket_options__ip_tos : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/net/StandardSocketOptions", b"IP_TOS", b"Ljava/net/SocketOption;", true,
)

///|
/// signature: Ljava/net/SocketOption<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/java/net/StandardSocketOptions#IP_TOS>
pub fn StandardSocketOptions::get_ip_tos() -> SocketOption[@JniRuntime.JObject]? {
  match f_standard_socket_options__ip_tos.get_static_obj() {
    None => None
    Some(obj) => Some(SocketOption::from_jobject(obj))
  }
}

///|
let f_standard_socket_options__so_broadcast : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/net/StandardSocketOptions", b"SO_BROADCAST", b"Ljava/net/SocketOption;",
  true,
)

///|
/// signature: Ljava/net/SocketOption<Ljava/lang/Boolean;>;
/// Docs: <https://developer.android.com/reference/java/net/StandardSocketOptions#SO_BROADCAST>
pub fn StandardSocketOptions::get_so_broadcast() -> SocketOption[
  @JniRuntime.JObject,
]? {
  match f_standard_socket_options__so_broadcast.get_static_obj() {
    None => None
    Some(obj) => Some(SocketOption::from_jobject(obj))
  }
}

///|
let f_standard_socket_options__so_keepalive : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/net/StandardSocketOptions", b"SO_KEEPALIVE", b"Ljava/net/SocketOption;",
  true,
)

///|
/// signature: Ljava/net/SocketOption<Ljava/lang/Boolean;>;
/// Docs: <https://developer.android.com/reference/java/net/StandardSocketOptions#SO_KEEPALIVE>
pub fn StandardSocketOptions::get_so_keepalive() -> SocketOption[
  @JniRuntime.JObject,
]? {
  match f_standard_socket_options__so_keepalive.get_static_obj() {
    None => None
    Some(obj) => Some(SocketOption::from_jobject(obj))
  }
}

///|
let f_standard_socket_options__so_linger : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/net/StandardSocketOptions", b"SO_LINGER", b"Ljava/net/SocketOption;", true,
)

///|
/// signature: Ljava/net/SocketOption<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/java/net/StandardSocketOptions#SO_LINGER>
pub fn StandardSocketOptions::get_so_linger() -> SocketOption[
  @JniRuntime.JObject,
]? {
  match f_standard_socket_options__so_linger.get_static_obj() {
    None => None
    Some(obj) => Some(SocketOption::from_jobject(obj))
  }
}

///|
let f_standard_socket_options__so_rcvbuf : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/net/StandardSocketOptions", b"SO_RCVBUF", b"Ljava/net/SocketOption;", true,
)

///|
/// signature: Ljava/net/SocketOption<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/java/net/StandardSocketOptions#SO_RCVBUF>
pub fn StandardSocketOptions::get_so_rcvbuf() -> SocketOption[
  @JniRuntime.JObject,
]? {
  match f_standard_socket_options__so_rcvbuf.get_static_obj() {
    None => None
    Some(obj) => Some(SocketOption::from_jobject(obj))
  }
}

///|
let f_standard_socket_options__so_reuseaddr : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/net/StandardSocketOptions", b"SO_REUSEADDR", b"Ljava/net/SocketOption;",
  true,
)

///|
/// signature: Ljava/net/SocketOption<Ljava/lang/Boolean;>;
/// Docs: <https://developer.android.com/reference/java/net/StandardSocketOptions#SO_REUSEADDR>
pub fn StandardSocketOptions::get_so_reuseaddr() -> SocketOption[
  @JniRuntime.JObject,
]? {
  match f_standard_socket_options__so_reuseaddr.get_static_obj() {
    None => None
    Some(obj) => Some(SocketOption::from_jobject(obj))
  }
}

///|
let f_standard_socket_options__so_reuseport : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/net/StandardSocketOptions", b"SO_REUSEPORT", b"Ljava/net/SocketOption;",
  true,
)

///|
/// signature: Ljava/net/SocketOption<Ljava/lang/Boolean;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/net/StandardSocketOptions#SO_REUSEPORT>
pub fn StandardSocketOptions::get_so_reuseport() -> SocketOption[
  @JniRuntime.JObject,
]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  match f_standard_socket_options__so_reuseport.get_static_obj() {
    None => None
    Some(obj) => Some(SocketOption::from_jobject(obj))
  }
}

///|
pub fn StandardSocketOptions::so_reuseport_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let f_standard_socket_options__so_sndbuf : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/net/StandardSocketOptions", b"SO_SNDBUF", b"Ljava/net/SocketOption;", true,
)

///|
/// signature: Ljava/net/SocketOption<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/java/net/StandardSocketOptions#SO_SNDBUF>
pub fn StandardSocketOptions::get_so_sndbuf() -> SocketOption[
  @JniRuntime.JObject,
]? {
  match f_standard_socket_options__so_sndbuf.get_static_obj() {
    None => None
    Some(obj) => Some(SocketOption::from_jobject(obj))
  }
}

///|
let f_standard_socket_options__tcp_nodelay : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/net/StandardSocketOptions", b"TCP_NODELAY", b"Ljava/net/SocketOption;",
  true,
)

///|
/// signature: Ljava/net/SocketOption<Ljava/lang/Boolean;>;
/// Docs: <https://developer.android.com/reference/java/net/StandardSocketOptions#TCP_NODELAY>
pub fn StandardSocketOptions::get_tcp_nodelay() -> SocketOption[
  @JniRuntime.JObject,
]? {
  match f_standard_socket_options__tcp_nodelay.get_static_obj() {
    None => None
    Some(obj) => Some(SocketOption::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] StandardSocketOptions::cast(
  obj : T,
) -> StandardSocketOptions? {
  @JniRuntime.cast(obj.as_jobject())
}
