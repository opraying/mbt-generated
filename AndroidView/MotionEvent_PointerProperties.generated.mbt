///|
/// Transfer object for pointer properties.
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent.PointerProperties>
/// java: android.view.MotionEvent$PointerProperties
pub struct MotionEvent_PointerProperties(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MotionEvent_PointerProperties with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MotionEvent_PointerProperties with fn from_jobject(
  obj,
) {
  MotionEvent_PointerProperties(obj)
}

///|
pub impl @JniRuntime.JavaObject for MotionEvent_PointerProperties with fn static_class_name() {
  Some(b"android/view/MotionEvent$PointerProperties")
}

///|
pub impl Eq for MotionEvent_PointerProperties with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MotionEvent_PointerProperties with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MotionEvent_PointerProperties with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MotionEvent_PointerProperties with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MotionEvent_PointerProperties with Eq::{equal, not_equal}

///|
pub extend MotionEvent_PointerProperties with Hash::{hash_combine, hash}

///|
pub extend MotionEvent_PointerProperties with Show::{output, to_string}

///|
pub impl @debug.Debug for MotionEvent_PointerProperties with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MotionEvent_PointerProperties",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MotionEvent_PointerProperties with @debug.Debug::{to_repr}

///|
pub(open) trait IsMotionEvent_PointerProperties {
  fn as_motion_event_pointer_properties(Self) -> MotionEvent_PointerProperties
}

///|
pub impl IsMotionEvent_PointerProperties for MotionEvent_PointerProperties with fn as_motion_event_pointer_properties(
  self,
) {
  self
}

///|
pub extend MotionEvent_PointerProperties with IsMotionEvent_PointerProperties::{
  as_motion_event_pointer_properties,
}

///|
pub impl @JavaLang.IsObject for MotionEvent_PointerProperties with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MotionEvent_PointerProperties with @JavaLang.IsObject::{as_object}

///|
let f_motion_event_pointer_properties__id : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/MotionEvent$PointerProperties", b"id", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent.PointerProperties#id>
pub fn MotionEvent_PointerProperties::get_id(
  self : MotionEvent_PointerProperties,
) -> Int32 {
  f_motion_event_pointer_properties__id.get_i32(self.0)
}

///|
pub fn MotionEvent_PointerProperties::set_id(
  self : MotionEvent_PointerProperties,
  value : Int32,
) -> Unit {
  f_motion_event_pointer_properties__id.set_i32(self.0, value)
}

///|
let f_motion_event_pointer_properties__tool_type : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/MotionEvent$PointerProperties", b"toolType", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent.PointerProperties#toolType>
pub fn MotionEvent_PointerProperties::get_tool_type(
  self : MotionEvent_PointerProperties,
) -> Int32 {
  f_motion_event_pointer_properties__tool_type.get_i32(self.0)
}

///|
pub fn MotionEvent_PointerProperties::set_tool_type(
  self : MotionEvent_PointerProperties,
  value : Int32,
) -> Unit {
  f_motion_event_pointer_properties__tool_type.set_i32(self.0, value)
}

///|
let m_motion_event_pointer_properties__clear : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent$PointerProperties", b"clear", b"()V", false,
)

///|
/// Resets the pointer properties to their initial values.
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent.PointerProperties#clear()>
pub fn MotionEvent_PointerProperties::clear(
  self : MotionEvent_PointerProperties,
) -> Unit {
  m_motion_event_pointer_properties__clear.invoke_void_0(self.0)
}

///|
let m_motion_event_pointer_properties__copy_from : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent$PointerProperties", b"copyFrom", b"(Landroid/view/MotionEvent$PointerProperties;)V",
  false,
)

///|
/// Copies the contents of another pointer properties object.
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent.PointerProperties#copyFrom(android.view.MotionEvent.PointerProperties)>
pub fn[T : IsMotionEvent_PointerProperties] MotionEvent_PointerProperties::copy_from(
  self : MotionEvent_PointerProperties,
  other : T,
) -> Unit {
  m_motion_event_pointer_properties__copy_from.invoke_void_obj(
    self.0,
    other.as_motion_event_pointer_properties().as_jobject(),
  )
}

///|
let m_motion_event_pointer_properties__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent$PointerProperties", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent.PointerProperties#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] MotionEvent_PointerProperties::equals(
  self : MotionEvent_PointerProperties,
  other : T?,
) -> Bool {
  let held0 = match other {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_motion_event_pointer_properties__equals.invoke_bool_obj(
    self.0,
    held0,
  )
  value
}

///|
let m_motion_event_pointer_properties__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent$PointerProperties", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent.PointerProperties#hashCode()>
pub fn MotionEvent_PointerProperties::hash_code(
  self : MotionEvent_PointerProperties,
) -> Int32 {
  let value = m_motion_event_pointer_properties__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_motion_event_pointer_properties__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent$PointerProperties", b"<init>", b"()V", false,
)

///|
/// Creates a pointer properties object with an invalid pointer id.
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent.PointerProperties#PointerProperties()>
pub fn MotionEvent_PointerProperties::new() -> MotionEvent_PointerProperties {
  let made = m_motion_event_pointer_properties__new.invoke_new_0()
  match made {
    Some(obj) => MotionEvent_PointerProperties::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MotionEvent_PointerProperties::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_motion_event_pointer_properties__new_pointer_properties : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent$PointerProperties", b"<init>", b"(Landroid/view/MotionEvent$PointerProperties;)V",
  false,
)

///|
/// Creates a pointer properties object as a copy of the contents of another pointer properties object.
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent.PointerProperties#PointerProperties(android.view.MotionEvent.PointerProperties)>
pub fn[T : IsMotionEvent_PointerProperties] MotionEvent_PointerProperties::new_pointer_properties(
  other : T,
) -> MotionEvent_PointerProperties {
  let made = m_motion_event_pointer_properties__new_pointer_properties.invoke_new_obj(
    other.as_motion_event_pointer_properties().as_jobject(),
  )
  match made {
    Some(obj) => MotionEvent_PointerProperties::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MotionEvent_PointerProperties::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] MotionEvent_PointerProperties::cast(
  obj : T,
) -> MotionEvent_PointerProperties? {
  @JniRuntime.cast(obj.as_jobject())
}
