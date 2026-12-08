///|
/// Docs: <https://developer.android.com/reference/java/nio/file/StandardWatchEventKinds>
/// java: java.nio.file.StandardWatchEventKinds
pub struct StandardWatchEventKinds(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for StandardWatchEventKinds with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for StandardWatchEventKinds with fn from_jobject(
  obj,
) {
  StandardWatchEventKinds(obj)
}

///|
pub impl @JniRuntime.JavaObject for StandardWatchEventKinds with fn static_class_name() {
  Some(b"java/nio/file/StandardWatchEventKinds")
}

///|
pub impl Eq for StandardWatchEventKinds with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for StandardWatchEventKinds with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for StandardWatchEventKinds with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend StandardWatchEventKinds with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend StandardWatchEventKinds with Eq::{equal, not_equal}

///|
pub extend StandardWatchEventKinds with Hash::{hash_combine, hash}

///|
pub extend StandardWatchEventKinds with Show::{output, to_string}

///|
pub impl @debug.Debug for StandardWatchEventKinds with fn to_repr(self) {
  @debug.Repr::opaque_(
    "StandardWatchEventKinds",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend StandardWatchEventKinds with @debug.Debug::{to_repr}

///|
pub(open) trait IsStandardWatchEventKinds {
  fn as_standard_watch_event_kinds(Self) -> StandardWatchEventKinds
}

///|
pub impl IsStandardWatchEventKinds for StandardWatchEventKinds with fn as_standard_watch_event_kinds(
  self,
) {
  self
}

///|
pub extend StandardWatchEventKinds with IsStandardWatchEventKinds::{
  as_standard_watch_event_kinds,
}

///|
pub impl @JavaLang.IsObject for StandardWatchEventKinds with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend StandardWatchEventKinds with @JavaLang.IsObject::{as_object}

///|
let f_standard_watch_event_kinds__entry_create : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/nio/file/StandardWatchEventKinds", b"ENTRY_CREATE", b"Ljava/nio/file/WatchEvent$Kind;",
  true,
)

///|
/// signature: Ljava/nio/file/WatchEvent$Kind<Ljava/nio/file/Path;>;
/// Docs: <https://developer.android.com/reference/java/nio/file/StandardWatchEventKinds#ENTRY_CREATE>
pub fn StandardWatchEventKinds::get_entry_create() -> WatchEvent_Kind[
  @JniRuntime.JObject,
]? {
  match f_standard_watch_event_kinds__entry_create.get_static_obj() {
    None => None
    Some(obj) => Some(WatchEvent_Kind::from_jobject(obj))
  }
}

///|
let f_standard_watch_event_kinds__entry_delete : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/nio/file/StandardWatchEventKinds", b"ENTRY_DELETE", b"Ljava/nio/file/WatchEvent$Kind;",
  true,
)

///|
/// signature: Ljava/nio/file/WatchEvent$Kind<Ljava/nio/file/Path;>;
/// Docs: <https://developer.android.com/reference/java/nio/file/StandardWatchEventKinds#ENTRY_DELETE>
pub fn StandardWatchEventKinds::get_entry_delete() -> WatchEvent_Kind[
  @JniRuntime.JObject,
]? {
  match f_standard_watch_event_kinds__entry_delete.get_static_obj() {
    None => None
    Some(obj) => Some(WatchEvent_Kind::from_jobject(obj))
  }
}

///|
let f_standard_watch_event_kinds__entry_modify : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/nio/file/StandardWatchEventKinds", b"ENTRY_MODIFY", b"Ljava/nio/file/WatchEvent$Kind;",
  true,
)

///|
/// signature: Ljava/nio/file/WatchEvent$Kind<Ljava/nio/file/Path;>;
/// Docs: <https://developer.android.com/reference/java/nio/file/StandardWatchEventKinds#ENTRY_MODIFY>
pub fn StandardWatchEventKinds::get_entry_modify() -> WatchEvent_Kind[
  @JniRuntime.JObject,
]? {
  match f_standard_watch_event_kinds__entry_modify.get_static_obj() {
    None => None
    Some(obj) => Some(WatchEvent_Kind::from_jobject(obj))
  }
}

///|
let f_standard_watch_event_kinds__overflow : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/nio/file/StandardWatchEventKinds", b"OVERFLOW", b"Ljava/nio/file/WatchEvent$Kind;",
  true,
)

///|
/// signature: Ljava/nio/file/WatchEvent$Kind<Ljava/lang/Object;>;
/// Docs: <https://developer.android.com/reference/java/nio/file/StandardWatchEventKinds#OVERFLOW>
pub fn StandardWatchEventKinds::get_overflow() -> WatchEvent_Kind[
  @JniRuntime.JObject,
]? {
  match f_standard_watch_event_kinds__overflow.get_static_obj() {
    None => None
    Some(obj) => Some(WatchEvent_Kind::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] StandardWatchEventKinds::cast(
  obj : T,
) -> StandardWatchEventKinds? {
  @JniRuntime.cast(obj.as_jobject())
}
