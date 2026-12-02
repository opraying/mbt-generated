/// Docs: <https://developer.android.com/reference/java/nio/file/Watchable>
/// java: java.nio.file.Watchable
pub struct Watchable(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for Watchable with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for Watchable with from_jobject(obj) {
  Watchable(obj)
}

pub impl @JniRuntime.JavaObject for Watchable with static_class_name() {
  Some(b"java/nio/file/Watchable")
}

pub impl Eq for Watchable with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for Watchable with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for Watchable with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend Watchable with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend Watchable with Eq::{equal, not_equal}

pub extend Watchable with Hash::{hash_combine, hash}

pub extend Watchable with Show::{output, to_string}

pub impl @debug.Debug for Watchable with to_repr(self) {
  @debug.Repr::opaque_("Watchable", @debug.Repr::literal(self.0.to_string()))
}

pub extend Watchable with @debug.Debug::{to_repr}

pub(open) trait IsWatchable {
  as_watchable(Self) -> Watchable
}

pub impl IsWatchable for Watchable with as_watchable(self) {
  self
}

pub extend Watchable with IsWatchable::{as_watchable}

pub impl @JavaLang.IsObject for Watchable with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend Watchable with @JavaLang.IsObject::{as_object}

let m_watchable__register : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/nio/file/Watchable", b"register", b"(Ljava/nio/file/WatchService;[Ljava/nio/file/WatchEvent$Kind;)Ljava/nio/file/WatchKey;", false)
/// signature: (Ljava/nio/file/WatchService;[Ljava/nio/file/WatchEvent$Kind<*>;)Ljava/nio/file/WatchKey;
/// Docs: <https://developer.android.com/reference/java/nio/file/Watchable#register(java.nio.file.WatchService,%20java.nio.file.WatchEvent.Kind[])>
pub fn[T : IsWatchService] Watchable::register(self : Watchable, arg0 : T, arg1 : @JniRuntime.JObjectArray[WatchEvent_Kind[@JniRuntime.JObject]]) -> WatchKey? raise @JniRuntime.JniError {
  let args = m_watchable__register.borrow_args(2)
  let held0 = arg0.as_watch_service().as_jobject()
  args.set_obj(0, held0)
  let held1 = arg1.as_jobject()
  args.set_obj(1, held1)
  let value = m_watchable__register.invoke_obj(self.0, args)
  m_watchable__register.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(WatchKey::from_jobject(obj))
  }
}

let m_watchable__register_array_modifier : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/nio/file/Watchable", b"register", b"(Ljava/nio/file/WatchService;[Ljava/nio/file/WatchEvent$Kind;[Ljava/nio/file/WatchEvent$Modifier;)Ljava/nio/file/WatchKey;", false)
/// signature: (Ljava/nio/file/WatchService;[Ljava/nio/file/WatchEvent$Kind<*>;[Ljava/nio/file/WatchEvent$Modifier;)Ljava/nio/file/WatchKey;
/// Docs: <https://developer.android.com/reference/java/nio/file/Watchable#register(java.nio.file.WatchService,%20java.nio.file.WatchEvent.Kind[],%20java.nio.file.WatchEvent.Modifier[])>
pub fn[T : IsWatchService] Watchable::register_array_modifier(self : Watchable, arg0 : T, arg1 : @JniRuntime.JObjectArray[WatchEvent_Kind[@JniRuntime.JObject]], arg2 : @JniRuntime.JObjectArray[WatchEvent_Modifier]) -> WatchKey? raise @JniRuntime.JniError {
  let args = m_watchable__register_array_modifier.borrow_args(3)
  let held0 = arg0.as_watch_service().as_jobject()
  args.set_obj(0, held0)
  let held1 = arg1.as_jobject()
  args.set_obj(1, held1)
  let held2 = arg2.as_jobject()
  args.set_obj(2, held2)
  let value = m_watchable__register_array_modifier.invoke_obj(self.0, args)
  m_watchable__register_array_modifier.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(WatchKey::from_jobject(obj))
  }
}

pub fn[T : @JniRuntime.JavaObject] Watchable::cast(obj : T) -> Watchable? {
  @JniRuntime.cast(obj.as_jobject())
}

