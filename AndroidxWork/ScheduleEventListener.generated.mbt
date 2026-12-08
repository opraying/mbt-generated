///|
/// Docs: <https://developer.android.com/reference/androidx/work/ScheduleEventListener>
/// java: androidx.work.ScheduleEventListener
pub struct ScheduleEventListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ScheduleEventListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ScheduleEventListener with fn from_jobject(
  obj,
) {
  ScheduleEventListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for ScheduleEventListener with fn static_class_name() {
  Some(b"androidx/work/ScheduleEventListener")
}

///|
pub impl Eq for ScheduleEventListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ScheduleEventListener with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ScheduleEventListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ScheduleEventListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ScheduleEventListener with Eq::{equal, not_equal}

///|
pub extend ScheduleEventListener with Hash::{hash_combine, hash}

///|
pub extend ScheduleEventListener with Show::{output, to_string}

///|
pub impl @debug.Debug for ScheduleEventListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ScheduleEventListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ScheduleEventListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsScheduleEventListener {
  fn as_schedule_event_listener(Self) -> ScheduleEventListener
}

///|
pub impl IsScheduleEventListener for ScheduleEventListener with fn as_schedule_event_listener(
  self,
) {
  self
}

///|
pub extend ScheduleEventListener with IsScheduleEventListener::{
  as_schedule_event_listener,
}

///|
pub impl @JavaLang.IsObject for ScheduleEventListener with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ScheduleEventListener with @JavaLang.IsObject::{as_object}

///|
pub fn[T : @JniRuntime.JavaObject] ScheduleEventListener::cast(
  obj : T,
) -> ScheduleEventListener? {
  @JniRuntime.cast(obj.as_jobject())
}
