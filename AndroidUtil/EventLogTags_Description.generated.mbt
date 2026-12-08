///|
/// Docs: <https://developer.android.com/reference/android/util/EventLogTags.Description>
/// java: android.util.EventLogTags$Description
pub struct EventLogTags_Description(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for EventLogTags_Description with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for EventLogTags_Description with fn from_jobject(
  obj,
) {
  EventLogTags_Description(obj)
}

///|
pub impl @JniRuntime.JavaObject for EventLogTags_Description with fn static_class_name() {
  Some(b"android/util/EventLogTags$Description")
}

///|
pub impl Eq for EventLogTags_Description with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for EventLogTags_Description with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for EventLogTags_Description with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend EventLogTags_Description with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend EventLogTags_Description with Eq::{equal, not_equal}

///|
pub extend EventLogTags_Description with Hash::{hash_combine, hash}

///|
pub extend EventLogTags_Description with Show::{output, to_string}

///|
pub impl @debug.Debug for EventLogTags_Description with fn to_repr(self) {
  @debug.Repr::opaque_(
    "EventLogTags_Description",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend EventLogTags_Description with @debug.Debug::{to_repr}

///|
pub(open) trait IsEventLogTags_Description {
  fn as_event_log_tags_description(Self) -> EventLogTags_Description
}

///|
pub impl IsEventLogTags_Description for EventLogTags_Description with fn as_event_log_tags_description(
  self,
) {
  self
}

///|
pub extend EventLogTags_Description with IsEventLogTags_Description::{
  as_event_log_tags_description,
}

///|
pub impl @JavaLang.IsObject for EventLogTags_Description with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend EventLogTags_Description with @JavaLang.IsObject::{as_object}

///|
let f_event_log_tags_description__m_name : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/util/EventLogTags$Description", b"mName", b"Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/EventLogTags.Description#mName>
pub fn EventLogTags_Description::get_m_name(
  self : EventLogTags_Description,
) -> String? {
  match f_event_log_tags_description__m_name.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
let f_event_log_tags_description__m_tag : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/util/EventLogTags$Description", b"mTag", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/EventLogTags.Description#mTag>
pub fn EventLogTags_Description::get_m_tag(
  self : EventLogTags_Description,
) -> Int32 {
  f_event_log_tags_description__m_tag.get_i32(self.0)
}

///|
pub fn[T : @JniRuntime.JavaObject] EventLogTags_Description::cast(
  obj : T,
) -> EventLogTags_Description? {
  @JniRuntime.cast(obj.as_jobject())
}
