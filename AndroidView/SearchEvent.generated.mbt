///|
/// Class that contains information about an event that triggers a search.
/// Docs: <https://developer.android.com/reference/android/view/SearchEvent>
/// java: android.view.SearchEvent
pub struct SearchEvent(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SearchEvent with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SearchEvent with fn from_jobject(obj) {
  SearchEvent(obj)
}

///|
pub impl @JniRuntime.JavaObject for SearchEvent with fn static_class_name() {
  Some(b"android/view/SearchEvent")
}

///|
pub impl Eq for SearchEvent with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SearchEvent with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SearchEvent with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SearchEvent with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SearchEvent with Eq::{equal, not_equal}

///|
pub extend SearchEvent with Hash::{hash_combine, hash}

///|
pub extend SearchEvent with Show::{output, to_string}

///|
pub impl @debug.Debug for SearchEvent with fn to_repr(self) {
  @debug.Repr::opaque_("SearchEvent", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend SearchEvent with @debug.Debug::{to_repr}

///|
pub(open) trait IsSearchEvent {
  fn as_search_event(Self) -> SearchEvent
}

///|
pub impl IsSearchEvent for SearchEvent with fn as_search_event(self) {
  self
}

///|
pub extend SearchEvent with IsSearchEvent::{as_search_event}

///|
pub impl @JavaLang.IsObject for SearchEvent with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SearchEvent with @JavaLang.IsObject::{as_object}

///|
let m_search_event__input_device : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/SearchEvent", b"getInputDevice", b"()Landroid/view/InputDevice;",
  false,
)

///|
/// Returns the `InputDevice` that triggered the search.
/// Docs: <https://developer.android.com/reference/android/view/SearchEvent#getInputDevice()>
pub fn SearchEvent::input_device(self : SearchEvent) -> InputDevice? {
  let value = m_search_event__input_device.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(InputDevice::from_jobject(obj))
  }
}

///|
let m_search_event__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/SearchEvent", b"<init>", b"(Landroid/view/InputDevice;)V", false,
)

///|
/// Create a new search event.
/// Docs: <https://developer.android.com/reference/android/view/SearchEvent#SearchEvent(android.view.InputDevice)>
pub fn[T : IsInputDevice] SearchEvent::new(input_device : T) -> SearchEvent {
  let made = m_search_event__new.invoke_new_obj(
    input_device.as_input_device().as_jobject(),
  )
  match made {
    Some(obj) => SearchEvent::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SearchEvent::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] SearchEvent::cast(obj : T) -> SearchEvent? {
  @JniRuntime.cast(obj.as_jobject())
}
