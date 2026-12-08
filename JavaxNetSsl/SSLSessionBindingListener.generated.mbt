///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLSessionBindingListener>
/// java: javax.net.ssl.SSLSessionBindingListener
pub struct SSLSessionBindingListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SSLSessionBindingListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SSLSessionBindingListener with fn from_jobject(
  obj,
) {
  SSLSessionBindingListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for SSLSessionBindingListener with fn static_class_name() {
  Some(b"javax/net/ssl/SSLSessionBindingListener")
}

///|
pub impl Eq for SSLSessionBindingListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SSLSessionBindingListener with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SSLSessionBindingListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SSLSessionBindingListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SSLSessionBindingListener with Eq::{equal, not_equal}

///|
pub extend SSLSessionBindingListener with Hash::{hash_combine, hash}

///|
pub extend SSLSessionBindingListener with Show::{output, to_string}

///|
pub impl @debug.Debug for SSLSessionBindingListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SSLSessionBindingListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SSLSessionBindingListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsSSLSessionBindingListener {
  fn as_ssl_session_binding_listener(Self) -> SSLSessionBindingListener
}

///|
pub impl IsSSLSessionBindingListener for SSLSessionBindingListener with fn as_ssl_session_binding_listener(
  self,
) {
  self
}

///|
pub extend SSLSessionBindingListener with IsSSLSessionBindingListener::{
  as_ssl_session_binding_listener,
}

///|
pub impl @JavaLang.IsObject for SSLSessionBindingListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SSLSessionBindingListener with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaUtil.IsEventListener for SSLSessionBindingListener with fn as_event_listener(
  self,
) {
  @JavaUtil.EventListener::from_jobject(self.0)
}

///|
pub extend SSLSessionBindingListener with @JavaUtil.IsEventListener::{
  as_event_listener,
}

///|
let m_ssl_session_binding_listener__value_bound : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLSessionBindingListener", b"valueBound", b"(Ljavax/net/ssl/SSLSessionBindingEvent;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLSessionBindingListener#valueBound(javax.net.ssl.SSLSessionBindingEvent)>
pub fn[T : IsSSLSessionBindingEvent] SSLSessionBindingListener::value_bound(
  self : SSLSessionBindingListener,
  arg0 : T,
) -> Unit {
  m_ssl_session_binding_listener__value_bound.invoke_void_obj(
    self.0,
    arg0.as_ssl_session_binding_event().as_jobject(),
  )
}

///|
let m_ssl_session_binding_listener__value_unbound : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLSessionBindingListener", b"valueUnbound", b"(Ljavax/net/ssl/SSLSessionBindingEvent;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLSessionBindingListener#valueUnbound(javax.net.ssl.SSLSessionBindingEvent)>
pub fn[T : IsSSLSessionBindingEvent] SSLSessionBindingListener::value_unbound(
  self : SSLSessionBindingListener,
  arg0 : T,
) -> Unit {
  m_ssl_session_binding_listener__value_unbound.invoke_void_obj(
    self.0,
    arg0.as_ssl_session_binding_event().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] SSLSessionBindingListener::cast(
  obj : T,
) -> SSLSessionBindingListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `javax.net.ssl.SSLSessionBindingListener`.
pub fn SSLSessionBindingListener::implement(
  value_bound? : (SSLSessionBindingEvent?) -> Unit raise?,
  value_unbound? : (SSLSessionBindingEvent?) -> Unit raise?,
) -> SSLSessionBindingListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"javax/net/ssl/SSLSessionBindingListener"],
    (__sig, __args) => {
      if __sig == "valueBound(Ljavax/net/ssl/SSLSessionBindingEvent;)V" &&
        __args.length() >= 1 {
        match value_bound {
          None => None
          Some(__cb) => {
            let __a0 : SSLSessionBindingEvent? = match __args[0] {
              None => None
              Some(obj) => Some(SSLSessionBindingEvent::from_jobject(obj))
            }
            __cb(__a0)
            None
          }
        }
      } else if __sig == "valueUnbound(Ljavax/net/ssl/SSLSessionBindingEvent;)V" &&
        __args.length() >= 1 {
        match value_unbound {
          None => None
          Some(__cb) => {
            let __a0 : SSLSessionBindingEvent? = match __args[0] {
              None => None
              Some(obj) => Some(SSLSessionBindingEvent::from_jobject(obj))
            }
            __cb(__a0)
            None
          }
        }
      } else {
        None
      }
    },
  )
  SSLSessionBindingListener::from_jobject(__proxy)
}
