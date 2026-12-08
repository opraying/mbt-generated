///|
/// Docs: <https://developer.android.com/reference/java/net/SocketOptions>
/// java: java.net.SocketOptions
pub struct SocketOptions(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SocketOptions with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SocketOptions with fn from_jobject(obj) {
  SocketOptions(obj)
}

///|
pub impl @JniRuntime.JavaObject for SocketOptions with fn static_class_name() {
  Some(b"java/net/SocketOptions")
}

///|
pub impl Eq for SocketOptions with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SocketOptions with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SocketOptions with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SocketOptions with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SocketOptions with Eq::{equal, not_equal}

///|
pub extend SocketOptions with Hash::{hash_combine, hash}

///|
pub extend SocketOptions with Show::{output, to_string}

///|
pub impl @debug.Debug for SocketOptions with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SocketOptions",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SocketOptions with @debug.Debug::{to_repr}

///|
pub(open) trait IsSocketOptions {
  fn as_socket_options(Self) -> SocketOptions
}

///|
pub impl IsSocketOptions for SocketOptions with fn as_socket_options(self) {
  self
}

///|
pub extend SocketOptions with IsSocketOptions::{as_socket_options}

///|
pub impl @JavaLang.IsObject for SocketOptions with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SocketOptions with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/java/net/SocketOptions#IP_MULTICAST_IF>
pub const SocketOptions_IP_MULTICAST_IF : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/java/net/SocketOptions#IP_MULTICAST_IF2>
pub const SocketOptions_IP_MULTICAST_IF2 : Int32 = 31

///|
/// Docs: <https://developer.android.com/reference/java/net/SocketOptions#IP_MULTICAST_LOOP>
pub const SocketOptions_IP_MULTICAST_LOOP : Int32 = 18

///|
/// Docs: <https://developer.android.com/reference/java/net/SocketOptions#IP_TOS>
pub const SocketOptions_IP_TOS : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/java/net/SocketOptions#SO_BINDADDR>
pub const SocketOptions_SO_BINDADDR : Int32 = 15

///|
/// Docs: <https://developer.android.com/reference/java/net/SocketOptions#SO_BROADCAST>
pub const SocketOptions_SO_BROADCAST : Int32 = 32

///|
/// Docs: <https://developer.android.com/reference/java/net/SocketOptions#SO_KEEPALIVE>
pub const SocketOptions_SO_KEEPALIVE : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/java/net/SocketOptions#SO_LINGER>
pub const SocketOptions_SO_LINGER : Int32 = 128

///|
/// Docs: <https://developer.android.com/reference/java/net/SocketOptions#SO_OOBINLINE>
pub const SocketOptions_SO_OOBINLINE : Int32 = 4099

///|
/// Docs: <https://developer.android.com/reference/java/net/SocketOptions#SO_RCVBUF>
pub const SocketOptions_SO_RCVBUF : Int32 = 4098

///|
/// Docs: <https://developer.android.com/reference/java/net/SocketOptions#SO_REUSEADDR>
pub const SocketOptions_SO_REUSEADDR : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/java/net/SocketOptions#SO_REUSEPORT>
pub const SocketOptions_SO_REUSEPORT : Int32 = 14

///|
/// Docs: <https://developer.android.com/reference/java/net/SocketOptions#SO_SNDBUF>
pub const SocketOptions_SO_SNDBUF : Int32 = 4097

///|
/// Docs: <https://developer.android.com/reference/java/net/SocketOptions#SO_TIMEOUT>
pub const SocketOptions_SO_TIMEOUT : Int32 = 4102

///|
/// Docs: <https://developer.android.com/reference/java/net/SocketOptions#TCP_NODELAY>
pub const SocketOptions_TCP_NODELAY : Int32 = 1

///|
let m_socket_options__get_option : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/SocketOptions", b"getOption", b"(I)Ljava/lang/Object;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/SocketOptions#getOption(int)>
pub fn SocketOptions::get_option(
  self : SocketOptions,
  arg0 : Int32,
) -> @JavaLang.Object? raise @JniRuntime.JniError {
  let value = m_socket_options__get_option.invoke_obj_i32(self.0, arg0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_socket_options__set_option : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/SocketOptions", b"setOption", b"(ILjava/lang/Object;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/SocketOptions#setOption(int,%20java.lang.Object)>
pub fn[T : @JavaLang.IsObject] SocketOptions::set_option(
  self : SocketOptions,
  arg0 : Int32,
  arg1 : T,
) -> Unit raise @JniRuntime.JniError {
  m_socket_options__set_option.invoke_void_i32_obj(
    self.0,
    arg0,
    arg1.as_object().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
pub fn[T : @JniRuntime.JavaObject] SocketOptions::cast(
  obj : T,
) -> SocketOptions? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `java.net.SocketOptions`.
pub fn SocketOptions::implement(
  set_option? : (Int32, @JavaLang.Object?) -> Unit raise?,
  get_option? : (Int32) -> @JavaLang.Object? raise?,
) -> SocketOptions raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"java/net/SocketOptions"], (
    __sig,
    __args,
  ) => {
    if __sig == "setOption(ILjava/lang/Object;)V" && __args.length() >= 2 {
      match set_option {
        None => None
        Some(__cb) => {
          let __a0 = @JniRuntime.unbox_int(__args[0])
          let __a1 : @JavaLang.Object? = match __args[1] {
            None => None
            Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
          }
          __cb(__a0, __a1)
          None
        }
      }
    } else if __sig == "getOption(I)Ljava/lang/Object;" && __args.length() >= 1 {
      match get_option {
        None => None
        Some(__cb) => {
          let __a0 = @JniRuntime.unbox_int(__args[0])
          match __cb(__a0) {
            None => None
            Some(__v) => Some(__v.as_jobject())
          }
        }
      }
    } else {
      None
    }
  })
  SocketOptions::from_jobject(__proxy)
}
