///|
/// signature: <T:Ljava/lang/Object;>Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/java/nio/file/WatchEvent.Kind>
/// java: java.nio.file.WatchEvent$Kind
pub struct WatchEvent_Kind[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for WatchEvent_Kind[T] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for WatchEvent_Kind[T] with fn from_jobject(
  obj,
) {
  WatchEvent_Kind(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for WatchEvent_Kind[T] with fn static_class_name() {
  Some(b"java/nio/file/WatchEvent$Kind")
}

///|
pub impl[T] Eq for WatchEvent_Kind[T] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T] Hash for WatchEvent_Kind[T] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for WatchEvent_Kind[T] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WatchEvent_Kind with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WatchEvent_Kind with Eq::{equal, not_equal}

///|
pub extend WatchEvent_Kind with Hash::{hash_combine, hash}

///|
pub extend WatchEvent_Kind with Show::{output, to_string}

///|
pub impl[T] @debug.Debug for WatchEvent_Kind[T] with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WatchEvent_Kind",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WatchEvent_Kind with @debug.Debug::{to_repr}

///|
pub(open) trait IsWatchEvent_Kind {
  fn as_watch_event_kind(Self) -> WatchEvent_Kind[@JniRuntime.JObject]
}

///|
pub impl[T] IsWatchEvent_Kind for WatchEvent_Kind[T] with fn as_watch_event_kind(
  self,
) {
  WatchEvent_Kind::from_jobject(self.0)
}

///|
pub extend WatchEvent_Kind with IsWatchEvent_Kind::{as_watch_event_kind}

///|
pub impl[T] @JavaLang.IsObject for WatchEvent_Kind[T] with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WatchEvent_Kind with @JavaLang.IsObject::{as_object}

///|
let m_watch_event_kind__name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/WatchEvent$Kind", b"name", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/WatchEvent.Kind#name()>
pub fn[T] WatchEvent_Kind::name(self : WatchEvent_Kind[T]) -> String? {
  let value = m_watch_event_kind__name.invoke_string_0(self.0)
  value
}

///|
let m_watch_event_kind__type_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/WatchEvent$Kind", b"type", b"()Ljava/lang/Class;", false,
)

///|
/// signature: ()Ljava/lang/Class<TT;>;
/// Docs: <https://developer.android.com/reference/java/nio/file/WatchEvent.Kind#type()>
pub fn[T] WatchEvent_Kind::type_(
  self : WatchEvent_Kind[T],
) -> @JavaLang.Class[T]? {
  let value = m_watch_event_kind__type_.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Class::from_jobject(obj))
  }
}

///|
pub fn[W : @JniRuntime.JavaObject, T] WatchEvent_Kind::cast(
  obj : W,
) -> WatchEvent_Kind[T]? {
  @JniRuntime.cast(obj.as_jobject())
}
