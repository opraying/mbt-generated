///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLSessionBindingEvent>
/// java: javax.net.ssl.SSLSessionBindingEvent
pub struct SSLSessionBindingEvent(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SSLSessionBindingEvent with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SSLSessionBindingEvent with fn from_jobject(
  obj,
) {
  SSLSessionBindingEvent(obj)
}

///|
pub impl @JniRuntime.JavaObject for SSLSessionBindingEvent with fn static_class_name() {
  Some(b"javax/net/ssl/SSLSessionBindingEvent")
}

///|
pub impl Eq for SSLSessionBindingEvent with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SSLSessionBindingEvent with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SSLSessionBindingEvent with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SSLSessionBindingEvent with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SSLSessionBindingEvent with Eq::{equal, not_equal}

///|
pub extend SSLSessionBindingEvent with Hash::{hash_combine, hash}

///|
pub extend SSLSessionBindingEvent with Show::{output, to_string}

///|
pub impl @debug.Debug for SSLSessionBindingEvent with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SSLSessionBindingEvent",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SSLSessionBindingEvent with @debug.Debug::{to_repr}

///|
pub(open) trait IsSSLSessionBindingEvent {
  fn as_ssl_session_binding_event(Self) -> SSLSessionBindingEvent
}

///|
pub impl IsSSLSessionBindingEvent for SSLSessionBindingEvent with fn as_ssl_session_binding_event(
  self,
) {
  self
}

///|
pub extend SSLSessionBindingEvent with IsSSLSessionBindingEvent::{
  as_ssl_session_binding_event,
}

///|
pub impl @JavaIo.IsSerializable for SSLSessionBindingEvent with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend SSLSessionBindingEvent with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsObject for SSLSessionBindingEvent with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SSLSessionBindingEvent with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaUtil.IsEventObject for SSLSessionBindingEvent with fn as_event_object(
  self,
) {
  @JavaUtil.EventObject::from_jobject(self.0)
}

///|
pub extend SSLSessionBindingEvent with @JavaUtil.IsEventObject::{
  as_event_object,
}

///|
let m_ssl_session_binding_event__name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLSessionBindingEvent", b"getName", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLSessionBindingEvent#getName()>
pub fn SSLSessionBindingEvent::name(self : SSLSessionBindingEvent) -> String? {
  let value = m_ssl_session_binding_event__name.invoke_string_0(self.0)
  value
}

///|
let m_ssl_session_binding_event__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLSessionBindingEvent", b"<init>", b"(Ljavax/net/ssl/SSLSession;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLSessionBindingEvent#SSLSessionBindingEvent(javax.net.ssl.SSLSession,%20java.lang.String)>
pub fn[T : IsSSLSession] SSLSessionBindingEvent::new(
  session : T,
  name : String,
) -> SSLSessionBindingEvent {
  let args = m_ssl_session_binding_event__new.borrow_args(2)
  let held0 = session.as_ssl_session().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, name)
  let made = m_ssl_session_binding_event__new.invoke_new(args)
  args.drop_locals()
  m_ssl_session_binding_event__new.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => SSLSessionBindingEvent::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SSLSessionBindingEvent::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_ssl_session_binding_event__session : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLSessionBindingEvent", b"getSession", b"()Ljavax/net/ssl/SSLSession;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLSessionBindingEvent#getSession()>
pub fn SSLSessionBindingEvent::session(
  self : SSLSessionBindingEvent,
) -> SSLSession? {
  let value = m_ssl_session_binding_event__session.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(SSLSession::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] SSLSessionBindingEvent::cast(
  obj : T,
) -> SSLSessionBindingEvent? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// The object on which the Event initially occurred.
/// Docs: <https://developer.android.com/reference/java/util/EventObject#getSource()>
pub fn SSLSessionBindingEvent::source(
  self : SSLSessionBindingEvent,
) -> @JavaLang.Object? {
  self.as_event_object().source()
}

///|
/// Returns a String representation of this EventObject.
/// Docs: <https://developer.android.com/reference/java/util/EventObject#toString()>
pub fn SSLSessionBindingEvent::to_string_(
  self : SSLSessionBindingEvent,
) -> String? {
  self.as_event_object().to_string_()
}
