///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/HandshakeCompletedListener>
/// java: javax.net.ssl.HandshakeCompletedListener
pub struct HandshakeCompletedListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for HandshakeCompletedListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for HandshakeCompletedListener with fn from_jobject(
  obj,
) {
  HandshakeCompletedListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for HandshakeCompletedListener with fn static_class_name() {
  Some(b"javax/net/ssl/HandshakeCompletedListener")
}

///|
pub impl Eq for HandshakeCompletedListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for HandshakeCompletedListener with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for HandshakeCompletedListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend HandshakeCompletedListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend HandshakeCompletedListener with Eq::{equal, not_equal}

///|
pub extend HandshakeCompletedListener with Hash::{hash_combine, hash}

///|
pub extend HandshakeCompletedListener with Show::{output, to_string}

///|
pub impl @debug.Debug for HandshakeCompletedListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "HandshakeCompletedListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend HandshakeCompletedListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsHandshakeCompletedListener {
  fn as_handshake_completed_listener(Self) -> HandshakeCompletedListener
}

///|
pub impl IsHandshakeCompletedListener for HandshakeCompletedListener with fn as_handshake_completed_listener(
  self,
) {
  self
}

///|
pub extend HandshakeCompletedListener with IsHandshakeCompletedListener::{
  as_handshake_completed_listener,
}

///|
pub impl @JavaLang.IsObject for HandshakeCompletedListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend HandshakeCompletedListener with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaUtil.IsEventListener for HandshakeCompletedListener with fn as_event_listener(
  self,
) {
  @JavaUtil.EventListener::from_jobject(self.0)
}

///|
pub extend HandshakeCompletedListener with @JavaUtil.IsEventListener::{
  as_event_listener,
}

///|
let m_handshake_completed_listener__handshake_completed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/HandshakeCompletedListener", b"handshakeCompleted", b"(Ljavax/net/ssl/HandshakeCompletedEvent;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/HandshakeCompletedListener#handshakeCompleted(javax.net.ssl.HandshakeCompletedEvent)>
pub fn[T : IsHandshakeCompletedEvent] HandshakeCompletedListener::handshake_completed(
  self : HandshakeCompletedListener,
  arg0 : T,
) -> Unit {
  m_handshake_completed_listener__handshake_completed.invoke_void_obj(
    self.0,
    arg0.as_handshake_completed_event().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] HandshakeCompletedListener::cast(
  obj : T,
) -> HandshakeCompletedListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `javax.net.ssl.HandshakeCompletedListener.handshakeCompleted`.
pub fn HandshakeCompletedListener::implement(
  handshake_completed : (HandshakeCompletedEvent?) -> Unit raise?,
) -> HandshakeCompletedListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"javax/net/ssl/HandshakeCompletedListener"],
    (__sig, __args) => {
      if __sig == "handshakeCompleted(Ljavax/net/ssl/HandshakeCompletedEvent;)V" &&
        __args.length() >= 1 {
        let __a0 : HandshakeCompletedEvent? = match __args[0] {
          None => None
          Some(obj) => Some(HandshakeCompletedEvent::from_jobject(obj))
        }
        handshake_completed(__a0)
        None
      } else {
        None
      }
    },
  )
  HandshakeCompletedListener::from_jobject(__proxy)
}
