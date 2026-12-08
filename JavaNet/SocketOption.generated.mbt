///|
/// signature: <T:Ljava/lang/Object;>Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/java/net/SocketOption>
/// java: java.net.SocketOption
pub struct SocketOption[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for SocketOption[T] with fn as_jobject(self) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for SocketOption[T] with fn from_jobject(obj) {
  SocketOption(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for SocketOption[T] with fn static_class_name() {
  Some(b"java/net/SocketOption")
}

///|
pub impl[T] Eq for SocketOption[T] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T] Hash for SocketOption[T] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for SocketOption[T] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SocketOption with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SocketOption with Eq::{equal, not_equal}

///|
pub extend SocketOption with Hash::{hash_combine, hash}

///|
pub extend SocketOption with Show::{output, to_string}

///|
pub impl[T] @debug.Debug for SocketOption[T] with fn to_repr(self) {
  @debug.Repr::opaque_("SocketOption", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend SocketOption with @debug.Debug::{to_repr}

///|
pub(open) trait IsSocketOption {
  fn as_socket_option(Self) -> SocketOption[@JniRuntime.JObject]
}

///|
pub impl[T] IsSocketOption for SocketOption[T] with fn as_socket_option(self) {
  SocketOption::from_jobject(self.0)
}

///|
pub extend SocketOption with IsSocketOption::{as_socket_option}

///|
pub impl[T] @JavaLang.IsObject for SocketOption[T] with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SocketOption with @JavaLang.IsObject::{as_object}

///|
let m_socket_option__name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/SocketOption", b"name", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/SocketOption#name()>
pub fn[T] SocketOption::name(self : SocketOption[T]) -> String? {
  let value = m_socket_option__name.invoke_string_0(self.0)
  value
}

///|
let m_socket_option__type_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/SocketOption", b"type", b"()Ljava/lang/Class;", false,
)

///|
/// signature: ()Ljava/lang/Class<TT;>;
/// Docs: <https://developer.android.com/reference/java/net/SocketOption#type()>
pub fn[T] SocketOption::type_(self : SocketOption[T]) -> @JavaLang.Class[T]? {
  let value = m_socket_option__type_.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Class::from_jobject(obj))
  }
}

///|
pub fn[W : @JniRuntime.JavaObject, T] SocketOption::cast(
  obj : W,
) -> SocketOption[T]? {
  @JniRuntime.cast(obj.as_jobject())
}
