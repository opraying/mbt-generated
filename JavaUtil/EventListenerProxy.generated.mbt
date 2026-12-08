///|
/// An abstract wrapper class for an `EventListener` class which associates a set of additional parameters with the listener.
/// signature: <T::Ljava/util/EventListener;>Ljava/lang/Object;Ljava/util/EventListener;
/// Docs: <https://developer.android.com/reference/java/util/EventListenerProxy>
/// java: java.util.EventListenerProxy
pub struct EventListenerProxy[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for EventListenerProxy[T] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for EventListenerProxy[T] with fn from_jobject(
  obj,
) {
  EventListenerProxy(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for EventListenerProxy[T] with fn static_class_name() {
  Some(b"java/util/EventListenerProxy")
}

///|
pub impl[T] Eq for EventListenerProxy[T] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T] Hash for EventListenerProxy[T] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for EventListenerProxy[T] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend EventListenerProxy with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend EventListenerProxy with Eq::{equal, not_equal}

///|
pub extend EventListenerProxy with Hash::{hash_combine, hash}

///|
pub extend EventListenerProxy with Show::{output, to_string}

///|
pub impl[T] @debug.Debug for EventListenerProxy[T] with fn to_repr(self) {
  @debug.Repr::opaque_(
    "EventListenerProxy",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend EventListenerProxy with @debug.Debug::{to_repr}

///|
pub(open) trait IsEventListenerProxy {
  fn as_event_listener_proxy(Self) -> EventListenerProxy[@JniRuntime.JObject]
}

///|
pub impl[T] IsEventListenerProxy for EventListenerProxy[T] with fn as_event_listener_proxy(
  self,
) {
  EventListenerProxy::from_jobject(self.0)
}

///|
pub extend EventListenerProxy with IsEventListenerProxy::{
  as_event_listener_proxy,
}

///|
pub impl[T] @JavaLang.IsObject for EventListenerProxy[T] with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend EventListenerProxy with @JavaLang.IsObject::{as_object}

///|
pub impl[T] IsEventListener for EventListenerProxy[T] with fn as_event_listener(
  self,
) {
  EventListener::from_jobject(self.0)
}

///|
pub extend EventListenerProxy with IsEventListener::{as_event_listener}

///|
let m_event_listener_proxy__listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/EventListenerProxy", b"getListener", b"()Ljava/util/EventListener;",
  false,
)

///|
/// Returns the listener associated with the proxy.
/// signature: ()TT;
/// Docs: <https://developer.android.com/reference/java/util/EventListenerProxy#getListener()>
pub fn[T : @JniRuntime.JavaObject] EventListenerProxy::listener(
  self : EventListenerProxy[T],
) -> T? {
  let value = m_event_listener_proxy__listener.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(T::from_jobject(obj))
  }
}

///|
let m_event_listener_proxy__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/EventListenerProxy", b"<init>", b"(Ljava/util/EventListener;)V", false,
)

///|
/// Creates a proxy for the specified listener.
/// signature: (TT;)V
/// Docs: <https://developer.android.com/reference/java/util/EventListenerProxy#EventListenerProxy(java.util.EventListener)>
pub fn[T : @JniRuntime.JavaObject] EventListenerProxy::new(
  listener : T,
) -> EventListenerProxy[T] {
  let made = m_event_listener_proxy__new.invoke_new_obj(listener.as_jobject())
  match made {
    Some(obj) => EventListenerProxy::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      EventListenerProxy::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[W : @JniRuntime.JavaObject, T] EventListenerProxy::cast(
  obj : W,
) -> EventListenerProxy[T]? {
  @JniRuntime.cast(obj.as_jobject())
}
