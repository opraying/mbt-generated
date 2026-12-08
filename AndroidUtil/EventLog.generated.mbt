///|
/// Access to the system diagnostic event record.
/// Docs: <https://developer.android.com/reference/android/util/EventLog>
/// java: android.util.EventLog
pub struct EventLog(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for EventLog with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for EventLog with fn from_jobject(obj) {
  EventLog(obj)
}

///|
pub impl @JniRuntime.JavaObject for EventLog with fn static_class_name() {
  Some(b"android/util/EventLog")
}

///|
pub impl Eq for EventLog with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for EventLog with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for EventLog with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend EventLog with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend EventLog with Eq::{equal, not_equal}

///|
pub extend EventLog with Hash::{hash_combine, hash}

///|
pub extend EventLog with Show::{output, to_string}

///|
pub impl @debug.Debug for EventLog with fn to_repr(self) {
  @debug.Repr::opaque_("EventLog", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend EventLog with @debug.Debug::{to_repr}

///|
pub(open) trait IsEventLog {
  fn as_event_log(Self) -> EventLog
}

///|
pub impl IsEventLog for EventLog with fn as_event_log(self) {
  self
}

///|
pub extend EventLog with IsEventLog::{as_event_log}

///|
pub impl @JavaLang.IsObject for EventLog with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend EventLog with @JavaLang.IsObject::{as_object}

///|
let m_event_log__get_tag_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/EventLog", b"getTagCode", b"(Ljava/lang/String;)I", true,
)

///|
/// Get the event type tag code associated with an event name.
/// Docs: <https://developer.android.com/reference/android/util/EventLog#getTagCode(java.lang.String)>
pub fn EventLog::get_tag_code(name : String) -> Int32 {
  let args = m_event_log__get_tag_code.borrow_args(1)
  args.set_string(0, name)
  let value = m_event_log__get_tag_code.invoke_static_i32(args)
  args.drop_locals()
  m_event_log__get_tag_code.release_args()
  value
}

///|
let m_event_log__get_tag_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/EventLog", b"getTagName", b"(I)Ljava/lang/String;", true,
)

///|
/// Get the name associated with an event type tag code.
/// Docs: <https://developer.android.com/reference/android/util/EventLog#getTagName(int)>
pub fn EventLog::get_tag_name(tag : Int32) -> String? {
  let value = m_event_log__get_tag_name.invoke_static_string_i32(tag)
  value
}

///|
let m_event_log__read_events : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/EventLog", b"readEvents", b"([ILjava/util/Collection;)V", true,
)

///|
/// Read events from the log, filtered by type.
/// signature: ([ILjava/util/Collection<Landroid/util/EventLog$Event;>;)V
/// Docs: <https://developer.android.com/reference/android/util/EventLog#readEvents(int[],%20java.util.Collection)>
pub fn[T : @JavaUtil.IsCollection] EventLog::read_events(
  tags : @JniRuntime.JIntArray,
  output_ : T,
) -> Unit raise @JniRuntime.JniError {
  let args = m_event_log__read_events.borrow_args(2)
  let held0 = tags.as_jobject()
  args.set_obj(0, held0)
  let held1 = output_.as_collection().as_jobject()
  args.set_obj(1, held1)
  m_event_log__read_events.invoke_static_void(args)
  m_event_log__read_events.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
}

///|
let m_event_log__write_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/EventLog", b"writeEvent", b"(ILjava/lang/String;)I", true,
)

///|
/// Record an event log message.
/// Docs: <https://developer.android.com/reference/android/util/EventLog#writeEvent(int,%20java.lang.String)>
pub fn EventLog::write_event(tag : Int32, str : String) -> Int32 {
  let args = m_event_log__write_event.borrow_args(2)
  args.set_i32(0, tag)
  args.set_string(1, str)
  let value = m_event_log__write_event.invoke_static_i32(args)
  args.drop_locals()
  m_event_log__write_event.release_args()
  value
}

///|
let m_event_log__write_event_array_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/EventLog", b"writeEvent", b"(I[Ljava/lang/Object;)I", true,
)

///|
/// Record an event log message.
/// Docs: <https://developer.android.com/reference/android/util/EventLog#writeEvent(int,%20java.lang.Object[])>
pub fn EventLog::write_event_array_object(
  tag : Int32,
  list : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> Int32 {
  let args = m_event_log__write_event_array_object.borrow_args(2)
  args.set_i32(0, tag)
  let held1 = list.as_jobject()
  args.set_obj(1, held1)
  let value = m_event_log__write_event_array_object.invoke_static_i32(args)
  m_event_log__write_event_array_object.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_event_log__write_event_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/EventLog", b"writeEvent", b"(IF)I", true,
)

///|
/// Record an event log message.
/// Docs: <https://developer.android.com/reference/android/util/EventLog#writeEvent(int,%20float)>
pub fn EventLog::write_event_float(tag : Int32, value : Float) -> Int32 {
  let args = m_event_log__write_event_float.borrow_args(2)
  args.set_i32(0, tag)
  args.set_f32(1, value)
  let value = m_event_log__write_event_float.invoke_static_i32(args)
  m_event_log__write_event_float.release_args()
  value
}

///|
let m_event_log__write_event_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/EventLog", b"writeEvent", b"(II)I", true,
)

///|
/// Record an event log message.
/// Docs: <https://developer.android.com/reference/android/util/EventLog#writeEvent(int,%20int)>
pub fn EventLog::write_event_int(tag : Int32, value : Int32) -> Int32 {
  let args = m_event_log__write_event_int.borrow_args(2)
  args.set_i32(0, tag)
  args.set_i32(1, value)
  let value = m_event_log__write_event_int.invoke_static_i32(args)
  m_event_log__write_event_int.release_args()
  value
}

///|
let m_event_log__write_event_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/EventLog", b"writeEvent", b"(IJ)I", true,
)

///|
/// Record an event log message.
/// Docs: <https://developer.android.com/reference/android/util/EventLog#writeEvent(int,%20long)>
pub fn EventLog::write_event_long(tag : Int32, value : Int64) -> Int32 {
  let args = m_event_log__write_event_long.borrow_args(2)
  args.set_i32(0, tag)
  args.set_i64(1, value)
  let value = m_event_log__write_event_long.invoke_static_i32(args)
  m_event_log__write_event_long.release_args()
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] EventLog::cast(obj : T) -> EventLog? {
  @JniRuntime.cast(obj.as_jobject())
}
