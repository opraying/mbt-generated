///|
/// Docs: <https://developer.android.com/reference/android/util/EventLogTags>
/// java: android.util.EventLogTags
pub struct EventLogTags(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for EventLogTags with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for EventLogTags with fn from_jobject(obj) {
  EventLogTags(obj)
}

///|
pub impl @JniRuntime.JavaObject for EventLogTags with fn static_class_name() {
  Some(b"android/util/EventLogTags")
}

///|
pub impl Eq for EventLogTags with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for EventLogTags with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for EventLogTags with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend EventLogTags with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend EventLogTags with Eq::{equal, not_equal}

///|
pub extend EventLogTags with Hash::{hash_combine, hash}

///|
pub extend EventLogTags with Show::{output, to_string}

///|
pub impl @debug.Debug for EventLogTags with fn to_repr(self) {
  @debug.Repr::opaque_("EventLogTags", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend EventLogTags with @debug.Debug::{to_repr}

///|
pub(open) trait IsEventLogTags {
  fn as_event_log_tags(Self) -> EventLogTags
}

///|
pub impl IsEventLogTags for EventLogTags with fn as_event_log_tags(self) {
  self
}

///|
pub extend EventLogTags with IsEventLogTags::{as_event_log_tags}

///|
pub impl @JavaLang.IsObject for EventLogTags with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend EventLogTags with @JavaLang.IsObject::{as_object}

///|
let m_event_log_tags__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/EventLogTags", b"get", b"(Ljava/lang/String;)Landroid/util/EventLogTags$Description;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/EventLogTags#get(java.lang.String)>
pub fn EventLogTags::get(
  self : EventLogTags,
  name : String,
) -> EventLogTags_Description? {
  let args = m_event_log_tags__get.borrow_args(1)
  args.set_string(0, name)
  let value = m_event_log_tags__get.invoke_obj(self.0, args)
  args.drop_locals()
  m_event_log_tags__get.release_args()
  match value {
    None => None
    Some(obj) => Some(EventLogTags_Description::from_jobject(obj))
  }
}

///|
let m_event_log_tags__get_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/EventLogTags", b"get", b"(I)Landroid/util/EventLogTags$Description;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/EventLogTags#get(int)>
pub fn EventLogTags::get_int(
  self : EventLogTags,
  tag : Int32,
) -> EventLogTags_Description? {
  let value = m_event_log_tags__get_int.invoke_obj_i32(self.0, tag)
  match value {
    None => None
    Some(obj) => Some(EventLogTags_Description::from_jobject(obj))
  }
}

///|
let m_event_log_tags__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/EventLogTags", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/EventLogTags#EventLogTags()>
pub fn EventLogTags::new() -> EventLogTags raise @JniRuntime.JniError {
  let made = m_event_log_tags__new.invoke_new_0()
  match made {
    Some(obj) => EventLogTags::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_event_log_tags__new_buffered_reader : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/EventLogTags", b"<init>", b"(Ljava/io/BufferedReader;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/EventLogTags#EventLogTags(java.io.BufferedReader)>
pub fn[T : @JavaIo.IsBufferedReader] EventLogTags::new_buffered_reader(
  input : T,
) -> EventLogTags raise @JniRuntime.JniError {
  let made = m_event_log_tags__new_buffered_reader.invoke_new_obj(
    input.as_buffered_reader().as_jobject(),
  )
  match made {
    Some(obj) => EventLogTags::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] EventLogTags::cast(obj : T) -> EventLogTags? {
  @JniRuntime.cast(obj.as_jobject())
}
