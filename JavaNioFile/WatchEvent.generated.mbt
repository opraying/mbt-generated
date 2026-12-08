///|
/// signature: <T:Ljava/lang/Object;>Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/java/nio/file/WatchEvent>
/// java: java.nio.file.WatchEvent
pub struct WatchEvent[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for WatchEvent[T] with fn as_jobject(self) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for WatchEvent[T] with fn from_jobject(obj) {
  WatchEvent(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for WatchEvent[T] with fn static_class_name() {
  Some(b"java/nio/file/WatchEvent")
}

///|
pub impl[T] Eq for WatchEvent[T] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T] Hash for WatchEvent[T] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for WatchEvent[T] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WatchEvent with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WatchEvent with Eq::{equal, not_equal}

///|
pub extend WatchEvent with Hash::{hash_combine, hash}

///|
pub extend WatchEvent with Show::{output, to_string}

///|
pub impl[T] @debug.Debug for WatchEvent[T] with fn to_repr(self) {
  @debug.Repr::opaque_("WatchEvent", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend WatchEvent with @debug.Debug::{to_repr}

///|
pub(open) trait IsWatchEvent {
  fn as_watch_event(Self) -> WatchEvent[@JniRuntime.JObject]
}

///|
pub impl[T] IsWatchEvent for WatchEvent[T] with fn as_watch_event(self) {
  WatchEvent::from_jobject(self.0)
}

///|
pub extend WatchEvent with IsWatchEvent::{as_watch_event}

///|
pub impl[T] @JavaLang.IsObject for WatchEvent[T] with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WatchEvent with @JavaLang.IsObject::{as_object}

///|
let m_watch_event__context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/WatchEvent", b"context", b"()Ljava/lang/Object;", false,
)

///|
/// signature: ()TT;
/// Docs: <https://developer.android.com/reference/java/nio/file/WatchEvent#context()>
pub fn[T : @JniRuntime.JavaObject] WatchEvent::context(
  self : WatchEvent[T],
) -> T? {
  let value = m_watch_event__context.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(T::from_jobject(obj))
  }
}

///|
let m_watch_event__count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/WatchEvent", b"count", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/WatchEvent#count()>
pub fn[T] WatchEvent::count(self : WatchEvent[T]) -> Int32 {
  let value = m_watch_event__count.invoke_i32_0(self.0)
  value
}

///|
let m_watch_event__kind : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/WatchEvent", b"kind", b"()Ljava/nio/file/WatchEvent$Kind;", false,
)

///|
/// signature: ()Ljava/nio/file/WatchEvent$Kind<TT;>;
/// Docs: <https://developer.android.com/reference/java/nio/file/WatchEvent#kind()>
pub fn[T] WatchEvent::kind(self : WatchEvent[T]) -> WatchEvent_Kind[T]? {
  let value = m_watch_event__kind.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(WatchEvent_Kind::from_jobject(obj))
  }
}

///|
pub fn[W : @JniRuntime.JavaObject, T] WatchEvent::cast(
  obj : W,
) -> WatchEvent[T]? {
  @JniRuntime.cast(obj.as_jobject())
}
