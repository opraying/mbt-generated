///|
/// The root class from which all event state objects shall be derived.
/// Docs: <https://developer.android.com/reference/java/util/EventObject>
/// java: java.util.EventObject
pub struct EventObject(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for EventObject with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for EventObject with fn from_jobject(obj) {
  EventObject(obj)
}

///|
pub impl @JniRuntime.JavaObject for EventObject with fn static_class_name() {
  Some(b"java/util/EventObject")
}

///|
pub impl Eq for EventObject with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for EventObject with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for EventObject with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend EventObject with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend EventObject with Eq::{equal, not_equal}

///|
pub extend EventObject with Hash::{hash_combine, hash}

///|
pub extend EventObject with Show::{output, to_string}

///|
pub impl @debug.Debug for EventObject with fn to_repr(self) {
  @debug.Repr::opaque_("EventObject", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend EventObject with @debug.Debug::{to_repr}

///|
pub(open) trait IsEventObject {
  fn as_event_object(Self) -> EventObject
}

///|
pub impl IsEventObject for EventObject with fn as_event_object(self) {
  self
}

///|
pub extend EventObject with IsEventObject::{as_event_object}

///|
pub impl @JavaIo.IsSerializable for EventObject with fn as_serializable(self) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend EventObject with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsObject for EventObject with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend EventObject with @JavaLang.IsObject::{as_object}

///|
let f_event_object__source : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/util/EventObject", b"source", b"Ljava/lang/Object;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/EventObject#source>
pub fn EventObject::get_source(self : EventObject) -> @JavaLang.Object? {
  match f_event_object__source.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
pub fn EventObject::set_source(
  self : EventObject,
  value : @JavaLang.Object,
) -> Unit {
  f_event_object__source.set_obj(self.0, Some(value.as_jobject()))
}

///|
let m_event_object__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/EventObject", b"<init>", b"(Ljava/lang/Object;)V", false,
)

///|
/// Constructs a prototypical Event.
/// Docs: <https://developer.android.com/reference/java/util/EventObject#EventObject(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] EventObject::new(source : T) -> EventObject {
  let made = m_event_object__new.invoke_new_obj(source.as_object().as_jobject())
  match made {
    Some(obj) => EventObject::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      EventObject::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_event_object__source : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/EventObject", b"getSource", b"()Ljava/lang/Object;", false,
)

///|
/// The object on which the Event initially occurred.
/// Docs: <https://developer.android.com/reference/java/util/EventObject#getSource()>
pub fn EventObject::source(self : EventObject) -> @JavaLang.Object? {
  let value = m_event_object__source.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_event_object__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/EventObject", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Returns a String representation of this EventObject.
/// Docs: <https://developer.android.com/reference/java/util/EventObject#toString()>
pub fn EventObject::to_string_(self : EventObject) -> String? {
  let value = m_event_object__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] EventObject::cast(obj : T) -> EventObject? {
  @JniRuntime.cast(obj.as_jobject())
}
