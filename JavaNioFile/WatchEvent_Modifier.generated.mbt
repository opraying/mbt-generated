///|
/// Docs: <https://developer.android.com/reference/java/nio/file/WatchEvent.Modifier>
/// java: java.nio.file.WatchEvent$Modifier
pub struct WatchEvent_Modifier(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WatchEvent_Modifier with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WatchEvent_Modifier with fn from_jobject(
  obj,
) {
  WatchEvent_Modifier(obj)
}

///|
pub impl @JniRuntime.JavaObject for WatchEvent_Modifier with fn static_class_name() {
  Some(b"java/nio/file/WatchEvent$Modifier")
}

///|
pub impl Eq for WatchEvent_Modifier with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WatchEvent_Modifier with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WatchEvent_Modifier with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WatchEvent_Modifier with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WatchEvent_Modifier with Eq::{equal, not_equal}

///|
pub extend WatchEvent_Modifier with Hash::{hash_combine, hash}

///|
pub extend WatchEvent_Modifier with Show::{output, to_string}

///|
pub impl @debug.Debug for WatchEvent_Modifier with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WatchEvent_Modifier",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WatchEvent_Modifier with @debug.Debug::{to_repr}

///|
pub(open) trait IsWatchEvent_Modifier {
  fn as_watch_event_modifier(Self) -> WatchEvent_Modifier
}

///|
pub impl IsWatchEvent_Modifier for WatchEvent_Modifier with fn as_watch_event_modifier(
  self,
) {
  self
}

///|
pub extend WatchEvent_Modifier with IsWatchEvent_Modifier::{
  as_watch_event_modifier,
}

///|
pub impl @JavaLang.IsObject for WatchEvent_Modifier with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WatchEvent_Modifier with @JavaLang.IsObject::{as_object}

///|
let m_watch_event_modifier__name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/WatchEvent$Modifier", b"name", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/WatchEvent.Modifier#name()>
pub fn WatchEvent_Modifier::name(self : WatchEvent_Modifier) -> String? {
  let value = m_watch_event_modifier__name.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] WatchEvent_Modifier::cast(
  obj : T,
) -> WatchEvent_Modifier? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `java.nio.file.WatchEvent$Modifier.name`.
pub fn WatchEvent_Modifier::implement(
  name : () -> String? raise?,
) -> WatchEvent_Modifier raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"java/nio/file/WatchEvent$Modifier"],
    (__sig, _args) => {
      if __sig == "name()Ljava/lang/String;" {
        match name() {
          None => None
          Some(__s) => @JniRuntime.jstring(__s)
        }
      } else {
        None
      }
    },
  )
  WatchEvent_Modifier::from_jobject(__proxy)
}
