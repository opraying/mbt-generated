///|
/// Docs: <https://developer.android.com/reference/java/nio/file/WatchKey>
/// java: java.nio.file.WatchKey
pub struct WatchKey(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WatchKey with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WatchKey with fn from_jobject(obj) {
  WatchKey(obj)
}

///|
pub impl @JniRuntime.JavaObject for WatchKey with fn static_class_name() {
  Some(b"java/nio/file/WatchKey")
}

///|
pub impl Eq for WatchKey with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WatchKey with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WatchKey with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WatchKey with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WatchKey with Eq::{equal, not_equal}

///|
pub extend WatchKey with Hash::{hash_combine, hash}

///|
pub extend WatchKey with Show::{output, to_string}

///|
pub impl @debug.Debug for WatchKey with fn to_repr(self) {
  @debug.Repr::opaque_("WatchKey", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend WatchKey with @debug.Debug::{to_repr}

///|
pub(open) trait IsWatchKey {
  fn as_watch_key(Self) -> WatchKey
}

///|
pub impl IsWatchKey for WatchKey with fn as_watch_key(self) {
  self
}

///|
pub extend WatchKey with IsWatchKey::{as_watch_key}

///|
pub impl @JavaLang.IsObject for WatchKey with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WatchKey with @JavaLang.IsObject::{as_object}

///|
let m_watch_key__cancel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/WatchKey", b"cancel", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/WatchKey#cancel()>
pub fn WatchKey::cancel(self : WatchKey) -> Unit {
  m_watch_key__cancel.invoke_void_0(self.0)
}

///|
let m_watch_key__is_valid : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/WatchKey", b"isValid", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/WatchKey#isValid()>
pub fn WatchKey::is_valid(self : WatchKey) -> Bool {
  let value = m_watch_key__is_valid.invoke_bool_0(self.0)
  value
}

///|
let m_watch_key__poll_events : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/WatchKey", b"pollEvents", b"()Ljava/util/List;", false,
)

///|
/// signature: ()Ljava/util/List<Ljava/nio/file/WatchEvent<*>;>;
/// Docs: <https://developer.android.com/reference/java/nio/file/WatchKey#pollEvents()>
pub fn WatchKey::poll_events(
  self : WatchKey,
) -> @JavaUtil.List[WatchEvent[@JniRuntime.JObject]]? {
  let value = m_watch_key__poll_events.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
let m_watch_key__reset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/WatchKey", b"reset", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/WatchKey#reset()>
pub fn WatchKey::reset(self : WatchKey) -> Bool {
  let value = m_watch_key__reset.invoke_bool_0(self.0)
  value
}

///|
let m_watch_key__watchable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/WatchKey", b"watchable", b"()Ljava/nio/file/Watchable;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/WatchKey#watchable()>
pub fn WatchKey::watchable(self : WatchKey) -> Watchable? {
  let value = m_watch_key__watchable.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Watchable::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] WatchKey::cast(obj : T) -> WatchKey? {
  @JniRuntime.cast(obj.as_jobject())
}
