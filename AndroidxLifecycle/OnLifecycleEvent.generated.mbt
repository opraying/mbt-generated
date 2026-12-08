///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/OnLifecycleEvent>
/// java: androidx.lifecycle.OnLifecycleEvent
pub struct OnLifecycleEvent(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for OnLifecycleEvent with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for OnLifecycleEvent with fn from_jobject(obj) {
  OnLifecycleEvent(obj)
}

///|
pub impl @JniRuntime.JavaObject for OnLifecycleEvent with fn static_class_name() {
  Some(b"androidx/lifecycle/OnLifecycleEvent")
}

///|
pub impl Eq for OnLifecycleEvent with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for OnLifecycleEvent with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for OnLifecycleEvent with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend OnLifecycleEvent with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend OnLifecycleEvent with Eq::{equal, not_equal}

///|
pub extend OnLifecycleEvent with Hash::{hash_combine, hash}

///|
pub extend OnLifecycleEvent with Show::{output, to_string}

///|
pub impl @debug.Debug for OnLifecycleEvent with fn to_repr(self) {
  @debug.Repr::opaque_(
    "OnLifecycleEvent",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend OnLifecycleEvent with @debug.Debug::{to_repr}

///|
pub(open) trait IsOnLifecycleEvent {
  fn as_on_lifecycle_event(Self) -> OnLifecycleEvent
}

///|
pub impl IsOnLifecycleEvent for OnLifecycleEvent with fn as_on_lifecycle_event(
  self,
) {
  self
}

///|
pub extend OnLifecycleEvent with IsOnLifecycleEvent::{as_on_lifecycle_event}

///|
pub impl @JavaLang.IsObject for OnLifecycleEvent with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend OnLifecycleEvent with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLangAnnotation.IsAnnotation for OnLifecycleEvent with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend OnLifecycleEvent with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
let m_on_lifecycle_event__value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/OnLifecycleEvent", b"value", b"()Landroidx/lifecycle/Lifecycle$Event;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/OnLifecycleEvent#value()>
pub fn OnLifecycleEvent::value(self : OnLifecycleEvent) -> Lifecycle_Event? {
  let value = m_on_lifecycle_event__value.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Lifecycle_Event::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] OnLifecycleEvent::cast(
  obj : T,
) -> OnLifecycleEvent? {
  @JniRuntime.cast(obj.as_jobject())
}
