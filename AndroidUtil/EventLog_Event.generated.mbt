///|
/// A previously logged event read from the logs.
/// Docs: <https://developer.android.com/reference/android/util/EventLog.Event>
/// java: android.util.EventLog$Event
pub struct EventLog_Event(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for EventLog_Event with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for EventLog_Event with fn from_jobject(obj) {
  EventLog_Event(obj)
}

///|
pub impl @JniRuntime.JavaObject for EventLog_Event with fn static_class_name() {
  Some(b"android/util/EventLog$Event")
}

///|
pub impl Eq for EventLog_Event with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for EventLog_Event with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for EventLog_Event with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend EventLog_Event with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend EventLog_Event with Eq::{equal, not_equal}

///|
pub extend EventLog_Event with Hash::{hash_combine, hash}

///|
pub extend EventLog_Event with Show::{output, to_string}

///|
pub impl @debug.Debug for EventLog_Event with fn to_repr(self) {
  @debug.Repr::opaque_(
    "EventLog_Event",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend EventLog_Event with @debug.Debug::{to_repr}

///|
pub(open) trait IsEventLog_Event {
  fn as_event_log_event(Self) -> EventLog_Event
}

///|
pub impl IsEventLog_Event for EventLog_Event with fn as_event_log_event(self) {
  self
}

///|
pub extend EventLog_Event with IsEventLog_Event::{as_event_log_event}

///|
pub impl @JavaLang.IsObject for EventLog_Event with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend EventLog_Event with @JavaLang.IsObject::{as_object}

///|
let m_event_log_event__data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/EventLog$Event", b"getData", b"()Ljava/lang/Object;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/EventLog.Event#getData()>
pub fn EventLog_Event::data(self : EventLog_Event) -> @JavaLang.Object? {
  let value = m_event_log_event__data.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_event_log_event__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/EventLog$Event", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/EventLog.Event#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] EventLog_Event::equals(
  self : EventLog_Event,
  o : T?,
) -> Bool {
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_event_log_event__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_event_log_event__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/EventLog$Event", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/EventLog.Event#hashCode()>
pub fn EventLog_Event::hash_code(self : EventLog_Event) -> Int32 {
  let value = m_event_log_event__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_event_log_event__process_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/EventLog$Event", b"getProcessId", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/EventLog.Event#getProcessId()>
pub fn EventLog_Event::process_id(self : EventLog_Event) -> Int32 {
  let value = m_event_log_event__process_id.invoke_i32_0(self.0)
  value
}

///|
let m_event_log_event__tag : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/EventLog$Event", b"getTag", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/EventLog.Event#getTag()>
pub fn EventLog_Event::tag(self : EventLog_Event) -> Int32 {
  let value = m_event_log_event__tag.invoke_i32_0(self.0)
  value
}

///|
let m_event_log_event__thread_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/EventLog$Event", b"getThreadId", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/EventLog.Event#getThreadId()>
pub fn EventLog_Event::thread_id(self : EventLog_Event) -> Int32 {
  let value = m_event_log_event__thread_id.invoke_i32_0(self.0)
  value
}

///|
let m_event_log_event__time_nanos : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/EventLog$Event", b"getTimeNanos", b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/EventLog.Event#getTimeNanos()>
pub fn EventLog_Event::time_nanos(self : EventLog_Event) -> Int64 {
  let value = m_event_log_event__time_nanos.invoke_i64_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] EventLog_Event::cast(
  obj : T,
) -> EventLog_Event? {
  @JniRuntime.cast(obj.as_jobject())
}
