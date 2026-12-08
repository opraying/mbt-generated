///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEvent>
/// java: android.view.accessibility.AccessibilityEvent
pub struct AccessibilityEvent(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AccessibilityEvent with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AccessibilityEvent with fn from_jobject(obj) {
  AccessibilityEvent(obj)
}

///|
pub impl @JniRuntime.JavaObject for AccessibilityEvent with fn static_class_name() {
  Some(b"android/view/accessibility/AccessibilityEvent")
}

///|
pub impl Eq for AccessibilityEvent with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AccessibilityEvent with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AccessibilityEvent with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AccessibilityEvent with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AccessibilityEvent with Eq::{equal, not_equal}

///|
pub extend AccessibilityEvent with Hash::{hash_combine, hash}

///|
pub extend AccessibilityEvent with Show::{output, to_string}

///|
pub impl @debug.Debug for AccessibilityEvent with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AccessibilityEvent",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AccessibilityEvent with @debug.Debug::{to_repr}

///|
pub(open) trait IsAccessibilityEvent {
  fn as_accessibility_event(Self) -> AccessibilityEvent
}

///|
pub impl IsAccessibilityEvent for AccessibilityEvent with fn as_accessibility_event(
  self,
) {
  self
}

///|
pub extend AccessibilityEvent with IsAccessibilityEvent::{
  as_accessibility_event,
}

///|
pub impl @AndroidOs.IsParcelable for AccessibilityEvent with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend AccessibilityEvent with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl IsAccessibilityRecord for AccessibilityEvent with fn as_accessibility_record(
  self,
) {
  AccessibilityRecord::from_jobject(self.0)
}

///|
pub extend AccessibilityEvent with IsAccessibilityRecord::{
  as_accessibility_record,
}

///|
pub impl @JavaLang.IsObject for AccessibilityEvent with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AccessibilityEvent with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEvent#CONTENT_CHANGE_TYPE_CONTENT_DESCRIPTION>
pub const AccessibilityEvent_CONTENT_CHANGE_TYPE_CONTENT_DESCRIPTION : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEvent#CONTENT_CHANGE_TYPE_CONTENT_INVALID>
pub const AccessibilityEvent_CONTENT_CHANGE_TYPE_CONTENT_INVALID : Int32 = 1024

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEvent#CONTENT_CHANGE_TYPE_DRAG_CANCELLED>
pub const AccessibilityEvent_CONTENT_CHANGE_TYPE_DRAG_CANCELLED : Int32 = 512

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEvent#CONTENT_CHANGE_TYPE_DRAG_DROPPED>
pub const AccessibilityEvent_CONTENT_CHANGE_TYPE_DRAG_DROPPED : Int32 = 256

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEvent#CONTENT_CHANGE_TYPE_DRAG_STARTED>
pub const AccessibilityEvent_CONTENT_CHANGE_TYPE_DRAG_STARTED : Int32 = 128

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEvent#CONTENT_CHANGE_TYPE_ENABLED>
pub const AccessibilityEvent_CONTENT_CHANGE_TYPE_ENABLED : Int32 = 4096

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEvent#CONTENT_CHANGE_TYPE_ERROR>
pub const AccessibilityEvent_CONTENT_CHANGE_TYPE_ERROR : Int32 = 2048

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEvent#CONTENT_CHANGE_TYPE_PANE_APPEARED>
pub const AccessibilityEvent_CONTENT_CHANGE_TYPE_PANE_APPEARED : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEvent#CONTENT_CHANGE_TYPE_PANE_DISAPPEARED>
pub const AccessibilityEvent_CONTENT_CHANGE_TYPE_PANE_DISAPPEARED : Int32 = 32

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEvent#CONTENT_CHANGE_TYPE_PANE_TITLE>
pub const AccessibilityEvent_CONTENT_CHANGE_TYPE_PANE_TITLE : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEvent#CONTENT_CHANGE_TYPE_STATE_DESCRIPTION>
pub const AccessibilityEvent_CONTENT_CHANGE_TYPE_STATE_DESCRIPTION : Int32 = 64

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEvent#CONTENT_CHANGE_TYPE_SUBTREE>
pub const AccessibilityEvent_CONTENT_CHANGE_TYPE_SUBTREE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEvent#CONTENT_CHANGE_TYPE_TEXT>
pub const AccessibilityEvent_CONTENT_CHANGE_TYPE_TEXT : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEvent#CONTENT_CHANGE_TYPE_UNDEFINED>
pub const AccessibilityEvent_CONTENT_CHANGE_TYPE_UNDEFINED : Int32 = 0

///|
let f_accessibility_event__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/accessibility/AccessibilityEvent", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/view/accessibility/AccessibilityEvent;>;
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEvent#CREATOR>
pub fn AccessibilityEvent::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_accessibility_event__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEvent#INVALID_POSITION>
pub const AccessibilityEvent_INVALID_POSITION : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEvent#MAX_TEXT_LENGTH>
pub const AccessibilityEvent_MAX_TEXT_LENGTH : Int32 = 500

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEvent#SPEECH_STATE_LISTENING_END>
pub const AccessibilityEvent_SPEECH_STATE_LISTENING_END : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEvent#SPEECH_STATE_LISTENING_START>
pub const AccessibilityEvent_SPEECH_STATE_LISTENING_START : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEvent#SPEECH_STATE_SPEAKING_END>
pub const AccessibilityEvent_SPEECH_STATE_SPEAKING_END : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEvent#SPEECH_STATE_SPEAKING_START>
pub const AccessibilityEvent_SPEECH_STATE_SPEAKING_START : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEvent#TYPES_ALL_MASK>
pub const AccessibilityEvent_TYPES_ALL_MASK : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEvent#TYPE_ANNOUNCEMENT>
pub const AccessibilityEvent_TYPE_ANNOUNCEMENT : Int32 = 16384

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEvent#TYPE_ASSIST_READING_CONTEXT>
pub const AccessibilityEvent_TYPE_ASSIST_READING_CONTEXT : Int32 = 16777216

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEvent#TYPE_GESTURE_DETECTION_END>
pub const AccessibilityEvent_TYPE_GESTURE_DETECTION_END : Int32 = 524288

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEvent#TYPE_GESTURE_DETECTION_START>
pub const AccessibilityEvent_TYPE_GESTURE_DETECTION_START : Int32 = 262144

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEvent#TYPE_NOTIFICATION_STATE_CHANGED>
pub const AccessibilityEvent_TYPE_NOTIFICATION_STATE_CHANGED : Int32 = 64

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEvent#TYPE_SPEECH_STATE_CHANGE>
pub const AccessibilityEvent_TYPE_SPEECH_STATE_CHANGE : Int32 = 33554432

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEvent#TYPE_TOUCH_EXPLORATION_GESTURE_END>
pub const AccessibilityEvent_TYPE_TOUCH_EXPLORATION_GESTURE_END : Int32 = 1024

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEvent#TYPE_TOUCH_EXPLORATION_GESTURE_START>
pub const AccessibilityEvent_TYPE_TOUCH_EXPLORATION_GESTURE_START : Int32 = 512

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEvent#TYPE_TOUCH_INTERACTION_END>
pub const AccessibilityEvent_TYPE_TOUCH_INTERACTION_END : Int32 = 2097152

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEvent#TYPE_TOUCH_INTERACTION_START>
pub const AccessibilityEvent_TYPE_TOUCH_INTERACTION_START : Int32 = 1048576

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEvent#TYPE_VIEW_ACCESSIBILITY_FOCUSED>
pub const AccessibilityEvent_TYPE_VIEW_ACCESSIBILITY_FOCUSED : Int32 = 32768

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEvent#TYPE_VIEW_ACCESSIBILITY_FOCUS_CLEARED>
pub const AccessibilityEvent_TYPE_VIEW_ACCESSIBILITY_FOCUS_CLEARED : Int32 = 65536

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEvent#TYPE_VIEW_CLICKED>
pub const AccessibilityEvent_TYPE_VIEW_CLICKED : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEvent#TYPE_VIEW_CONTEXT_CLICKED>
pub const AccessibilityEvent_TYPE_VIEW_CONTEXT_CLICKED : Int32 = 8388608

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEvent#TYPE_VIEW_FOCUSED>
pub const AccessibilityEvent_TYPE_VIEW_FOCUSED : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEvent#TYPE_VIEW_HOVER_ENTER>
pub const AccessibilityEvent_TYPE_VIEW_HOVER_ENTER : Int32 = 128

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEvent#TYPE_VIEW_HOVER_EXIT>
pub const AccessibilityEvent_TYPE_VIEW_HOVER_EXIT : Int32 = 256

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEvent#TYPE_VIEW_LONG_CLICKED>
pub const AccessibilityEvent_TYPE_VIEW_LONG_CLICKED : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEvent#TYPE_VIEW_SCROLLED>
pub const AccessibilityEvent_TYPE_VIEW_SCROLLED : Int32 = 4096

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEvent#TYPE_VIEW_SELECTED>
pub const AccessibilityEvent_TYPE_VIEW_SELECTED : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEvent#TYPE_VIEW_TARGETED_BY_SCROLL>
pub const AccessibilityEvent_TYPE_VIEW_TARGETED_BY_SCROLL : Int32 = 67108864

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEvent#TYPE_VIEW_TEXT_CHANGED>
pub const AccessibilityEvent_TYPE_VIEW_TEXT_CHANGED : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEvent#TYPE_VIEW_TEXT_SELECTION_CHANGED>
pub const AccessibilityEvent_TYPE_VIEW_TEXT_SELECTION_CHANGED : Int32 = 8192

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEvent#TYPE_VIEW_TEXT_TRAVERSED_AT_MOVEMENT_GRANULARITY>
pub const AccessibilityEvent_TYPE_VIEW_TEXT_TRAVERSED_AT_MOVEMENT_GRANULARITY : Int32 = 131072

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEvent#TYPE_WINDOWS_CHANGED>
pub const AccessibilityEvent_TYPE_WINDOWS_CHANGED : Int32 = 4194304

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEvent#TYPE_WINDOW_CONTENT_CHANGED>
pub const AccessibilityEvent_TYPE_WINDOW_CONTENT_CHANGED : Int32 = 2048

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEvent#TYPE_WINDOW_STATE_CHANGED>
pub const AccessibilityEvent_TYPE_WINDOW_STATE_CHANGED : Int32 = 32

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEvent#WINDOWS_CHANGE_ACCESSIBILITY_FOCUSED>
pub const AccessibilityEvent_WINDOWS_CHANGE_ACCESSIBILITY_FOCUSED : Int32 = 128

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEvent#WINDOWS_CHANGE_ACTIVE>
pub const AccessibilityEvent_WINDOWS_CHANGE_ACTIVE : Int32 = 32

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEvent#WINDOWS_CHANGE_ADDED>
pub const AccessibilityEvent_WINDOWS_CHANGE_ADDED : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEvent#WINDOWS_CHANGE_BOUNDS>
pub const AccessibilityEvent_WINDOWS_CHANGE_BOUNDS : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEvent#WINDOWS_CHANGE_CHILDREN>
pub const AccessibilityEvent_WINDOWS_CHANGE_CHILDREN : Int32 = 512

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEvent#WINDOWS_CHANGE_FOCUSED>
pub const AccessibilityEvent_WINDOWS_CHANGE_FOCUSED : Int32 = 64

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEvent#WINDOWS_CHANGE_LAYER>
pub const AccessibilityEvent_WINDOWS_CHANGE_LAYER : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEvent#WINDOWS_CHANGE_PARENT>
pub const AccessibilityEvent_WINDOWS_CHANGE_PARENT : Int32 = 256

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEvent#WINDOWS_CHANGE_PIP>
pub const AccessibilityEvent_WINDOWS_CHANGE_PIP : Int32 = 1024

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEvent#WINDOWS_CHANGE_REMOVED>
pub const AccessibilityEvent_WINDOWS_CHANGE_REMOVED : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEvent#WINDOWS_CHANGE_TITLE>
pub const AccessibilityEvent_WINDOWS_CHANGE_TITLE : Int32 = 4

///|
let m_accessibility_event__action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityEvent", b"getAction", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEvent#getAction()>
pub fn AccessibilityEvent::action(self : AccessibilityEvent) -> Int32 {
  let value = m_accessibility_event__action.invoke_i32_0(self.0)
  value
}

///|
let m_accessibility_event__append_record : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityEvent", b"appendRecord", b"(Landroid/view/accessibility/AccessibilityRecord;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEvent#appendRecord(android.view.accessibility.AccessibilityRecord)>
pub fn[T : IsAccessibilityRecord] AccessibilityEvent::append_record(
  self : AccessibilityEvent,
  record : T,
) -> Unit {
  m_accessibility_event__append_record.invoke_void_obj(
    self.0,
    record.as_accessibility_record().as_jobject(),
  )
}

///|
let m_accessibility_event__content_change_types : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityEvent", b"getContentChangeTypes", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEvent#getContentChangeTypes()>
pub fn AccessibilityEvent::content_change_types(
  self : AccessibilityEvent,
) -> Int32 {
  let value = m_accessibility_event__content_change_types.invoke_i32_0(self.0)
  value
}

///|
let m_accessibility_event__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityEvent", b"describeContents", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEvent#describeContents()>
pub fn AccessibilityEvent::describe_contents(
  self : AccessibilityEvent,
) -> Int32 {
  let value = m_accessibility_event__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_accessibility_event__event_time : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityEvent", b"getEventTime", b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEvent#getEventTime()>
pub fn AccessibilityEvent::event_time(self : AccessibilityEvent) -> Int64 {
  let value = m_accessibility_event__event_time.invoke_i64_0(self.0)
  value
}

///|
let m_accessibility_event__event_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityEvent", b"getEventType", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEvent#getEventType()>
pub fn AccessibilityEvent::event_type(self : AccessibilityEvent) -> Int32 {
  let value = m_accessibility_event__event_type.invoke_i32_0(self.0)
  value
}

///|
let m_accessibility_event__event_type_to_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityEvent", b"eventTypeToString", b"(I)Ljava/lang/String;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEvent#eventTypeToString(int)>
pub fn AccessibilityEvent::event_type_to_string(event_type : Int32) -> String? {
  let value = m_accessibility_event__event_type_to_string.invoke_static_string_i32(
    event_type,
  )
  value
}

///|
let m_accessibility_event__get_record : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityEvent", b"getRecord", b"(I)Landroid/view/accessibility/AccessibilityRecord;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEvent#getRecord(int)>
pub fn AccessibilityEvent::get_record(
  self : AccessibilityEvent,
  index : Int32,
) -> AccessibilityRecord? {
  let value = m_accessibility_event__get_record.invoke_obj_i32(self.0, index)
  match value {
    None => None
    Some(obj) => Some(AccessibilityRecord::from_jobject(obj))
  }
}

///|
let m_accessibility_event__init_from_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityEvent", b"initFromParcel", b"(Landroid/os/Parcel;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEvent#initFromParcel(android.os.Parcel)>
pub fn[T : @AndroidOs.IsParcel] AccessibilityEvent::init_from_parcel(
  self : AccessibilityEvent,
  parcel : T,
) -> Unit {
  m_accessibility_event__init_from_parcel.invoke_void_obj(
    self.0,
    parcel.as_parcel().as_jobject(),
  )
}

///|
let m_accessibility_event__is_accessibility_data_sensitive : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityEvent", b"isAccessibilityDataSensitive",
  b"()Z", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEvent#isAccessibilityDataSensitive()>
pub fn AccessibilityEvent::is_accessibility_data_sensitive(
  self : AccessibilityEvent,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_accessibility_event__is_accessibility_data_sensitive.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn AccessibilityEvent::is_accessibility_data_sensitive_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_accessibility_event__movement_granularity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityEvent", b"getMovementGranularity", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEvent#getMovementGranularity()>
pub fn AccessibilityEvent::movement_granularity(
  self : AccessibilityEvent,
) -> Int32 {
  let value = m_accessibility_event__movement_granularity.invoke_i32_0(self.0)
  value
}

///|
let m_accessibility_event__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityEvent", b"<init>", b"()V", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEvent#AccessibilityEvent()>
pub fn AccessibilityEvent::new() -> AccessibilityEvent raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let made = m_accessibility_event__new.invoke_new_0()
  match made {
    Some(obj) => AccessibilityEvent::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AccessibilityEvent::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn AccessibilityEvent::new_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_accessibility_event__new_accessibility_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityEvent", b"<init>", b"(Landroid/view/accessibility/AccessibilityEvent;)V",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEvent#AccessibilityEvent(android.view.accessibility.AccessibilityEvent)>
pub fn[T : IsAccessibilityEvent] AccessibilityEvent::new_accessibility_event(
  event : T,
) -> AccessibilityEvent raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let made = m_accessibility_event__new_accessibility_event.invoke_new_obj(
    event.as_accessibility_event().as_jobject(),
  )
  match made {
    Some(obj) => AccessibilityEvent::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AccessibilityEvent::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn AccessibilityEvent::new_accessibility_event_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_accessibility_event__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityEvent", b"<init>", b"(I)V", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEvent#AccessibilityEvent(int)>
pub fn AccessibilityEvent::new_int(
  event_type : Int32,
) -> AccessibilityEvent raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let made = m_accessibility_event__new_int.invoke_new_i32(event_type)
  match made {
    Some(obj) => AccessibilityEvent::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AccessibilityEvent::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn AccessibilityEvent::new_int_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_accessibility_event__obtain : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityEvent", b"obtain", b"()Landroid/view/accessibility/AccessibilityEvent;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEvent#obtain()>
pub fn AccessibilityEvent::obtain() -> AccessibilityEvent? {
  let value = m_accessibility_event__obtain.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(AccessibilityEvent::from_jobject(obj))
  }
}

///|
let m_accessibility_event__obtain_accessibility_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityEvent", b"obtain", b"(Landroid/view/accessibility/AccessibilityEvent;)Landroid/view/accessibility/AccessibilityEvent;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEvent#obtain(android.view.accessibility.AccessibilityEvent)>
pub fn[T : IsAccessibilityEvent] AccessibilityEvent::obtain_accessibility_event(
  event : T,
) -> AccessibilityEvent? {
  let value = m_accessibility_event__obtain_accessibility_event.invoke_static_obj_obj(
    event.as_accessibility_event().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(AccessibilityEvent::from_jobject(obj))
  }
}

///|
let m_accessibility_event__obtain_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityEvent", b"obtain", b"(I)Landroid/view/accessibility/AccessibilityEvent;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEvent#obtain(int)>
pub fn AccessibilityEvent::obtain_int(
  event_type : Int32,
) -> AccessibilityEvent? {
  let value = m_accessibility_event__obtain_int.invoke_static_obj_i32(
    event_type,
  )
  match value {
    None => None
    Some(obj) => Some(AccessibilityEvent::from_jobject(obj))
  }
}

///|
let m_accessibility_event__package_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityEvent", b"getPackageName", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEvent#getPackageName()>
pub fn AccessibilityEvent::package_name(
  self : AccessibilityEvent,
) -> @JavaLang.CharSequence? {
  let value = m_accessibility_event__package_name.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_accessibility_event__record_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityEvent", b"getRecordCount", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEvent#getRecordCount()>
pub fn AccessibilityEvent::record_count(self : AccessibilityEvent) -> Int32 {
  let value = m_accessibility_event__record_count.invoke_i32_0(self.0)
  value
}

///|
let m_accessibility_event__recycle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityEvent", b"recycle", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEvent#recycle()>
pub fn AccessibilityEvent::recycle(self : AccessibilityEvent) -> Unit {
  m_accessibility_event__recycle.invoke_void_0(self.0)
}

///|
let m_accessibility_event__set_accessibility_data_sensitive : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityEvent", b"setAccessibilityDataSensitive",
  b"(Z)V", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEvent#setAccessibilityDataSensitive(boolean)>
pub fn AccessibilityEvent::set_accessibility_data_sensitive(
  self : AccessibilityEvent,
  accessibility_data_sensitive : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_accessibility_event__set_accessibility_data_sensitive.invoke_void_bool(
    self.0,
    accessibility_data_sensitive,
  )
}

///|
pub fn AccessibilityEvent::set_accessibility_data_sensitive_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_accessibility_event__set_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityEvent", b"setAction", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEvent#setAction(int)>
pub fn AccessibilityEvent::set_action(
  self : AccessibilityEvent,
  action : Int32,
) -> Unit {
  m_accessibility_event__set_action.invoke_void_i32(self.0, action)
}

///|
let m_accessibility_event__set_content_change_types : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityEvent", b"setContentChangeTypes", b"(I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEvent#setContentChangeTypes(int)>
pub fn AccessibilityEvent::set_content_change_types(
  self : AccessibilityEvent,
  change_types : Int32,
) -> Unit {
  m_accessibility_event__set_content_change_types.invoke_void_i32(
    self.0,
    change_types,
  )
}

///|
let m_accessibility_event__set_event_time : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityEvent", b"setEventTime", b"(J)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEvent#setEventTime(long)>
pub fn AccessibilityEvent::set_event_time(
  self : AccessibilityEvent,
  event_time : Int64,
) -> Unit {
  m_accessibility_event__set_event_time.invoke_void_i64(self.0, event_time)
}

///|
let m_accessibility_event__set_event_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityEvent", b"setEventType", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEvent#setEventType(int)>
pub fn AccessibilityEvent::set_event_type(
  self : AccessibilityEvent,
  event_type : Int32,
) -> Unit {
  m_accessibility_event__set_event_type.invoke_void_i32(self.0, event_type)
}

///|
let m_accessibility_event__set_movement_granularity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityEvent", b"setMovementGranularity", b"(I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEvent#setMovementGranularity(int)>
pub fn AccessibilityEvent::set_movement_granularity(
  self : AccessibilityEvent,
  granularity : Int32,
) -> Unit {
  m_accessibility_event__set_movement_granularity.invoke_void_i32(
    self.0,
    granularity,
  )
}

///|
let m_accessibility_event__set_package_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityEvent", b"setPackageName", b"(Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEvent#setPackageName(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] AccessibilityEvent::set_package_name(
  self : AccessibilityEvent,
  package_name : T,
) -> Unit {
  m_accessibility_event__set_package_name.invoke_void_obj(
    self.0,
    package_name.to_char_sequence(),
  )
}

///|
let m_accessibility_event__set_speech_state_change_types : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityEvent", b"setSpeechStateChangeTypes",
  b"(I)V", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEvent#setSpeechStateChangeTypes(int)>
pub fn AccessibilityEvent::set_speech_state_change_types(
  self : AccessibilityEvent,
  state : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_accessibility_event__set_speech_state_change_types.invoke_void_i32(
    self.0,
    state,
  )
}

///|
pub fn AccessibilityEvent::set_speech_state_change_types_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_accessibility_event__speech_state_change_types : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityEvent", b"getSpeechStateChangeTypes",
  b"()I", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEvent#getSpeechStateChangeTypes()>
pub fn AccessibilityEvent::speech_state_change_types(
  self : AccessibilityEvent,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_accessibility_event__speech_state_change_types.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn AccessibilityEvent::speech_state_change_types_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_accessibility_event__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityEvent", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEvent#toString()>
pub fn AccessibilityEvent::to_string_(self : AccessibilityEvent) -> String? {
  let value = m_accessibility_event__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_accessibility_event__window_changes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityEvent", b"getWindowChanges", b"()I",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEvent#getWindowChanges()>
pub fn AccessibilityEvent::window_changes(
  self : AccessibilityEvent,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_accessibility_event__window_changes.invoke_i32_0(self.0)
  value
}

///|
pub fn AccessibilityEvent::window_changes_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_accessibility_event__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityEvent", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityEvent#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] AccessibilityEvent::write_to_parcel(
  self : AccessibilityEvent,
  parcel : T,
  flags : Int32,
) -> Unit {
  m_accessibility_event__write_to_parcel.invoke_void_obj_i32(
    self.0,
    parcel.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] AccessibilityEvent::cast(
  obj : T,
) -> AccessibilityEvent? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#setSource(android.view.View)>
pub fn[T : @AndroidView.IsView] AccessibilityEvent::set_source(
  self : AccessibilityEvent,
  source : T?,
) -> Unit {
  self.as_accessibility_record().set_source(source)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#setSource(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] AccessibilityEvent::set_source_int(
  self : AccessibilityEvent,
  root : T?,
  virtual_descendant_id : Int32,
) -> Unit {
  self.as_accessibility_record().set_source_int(root, virtual_descendant_id)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#getSource()>
pub fn AccessibilityEvent::source(
  self : AccessibilityEvent,
) -> AccessibilityNodeInfo? {
  self.as_accessibility_record().source()
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#getSource(int)>
pub fn AccessibilityEvent::get_source(
  self : AccessibilityEvent,
  prefetching_strategy : Int32,
) -> AccessibilityNodeInfo? raise @JniRuntime.JniError {
  self.as_accessibility_record().get_source(prefetching_strategy)
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#getDisplayId()>
pub fn AccessibilityEvent::display_id(
  self : AccessibilityEvent,
) -> Int32 raise @JniRuntime.JniError {
  self.as_accessibility_record().display_id()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#getWindowId()>
pub fn AccessibilityEvent::window_id(self : AccessibilityEvent) -> Int32 {
  self.as_accessibility_record().window_id()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#isChecked()>
pub fn AccessibilityEvent::is_checked(self : AccessibilityEvent) -> Bool {
  self.as_accessibility_record().is_checked()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#setChecked(boolean)>
pub fn AccessibilityEvent::set_checked(
  self : AccessibilityEvent,
  is_checked : Bool,
) -> Unit {
  self.as_accessibility_record().set_checked(is_checked)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#isEnabled()>
pub fn AccessibilityEvent::is_enabled(self : AccessibilityEvent) -> Bool {
  self.as_accessibility_record().is_enabled()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#setEnabled(boolean)>
pub fn AccessibilityEvent::set_enabled(
  self : AccessibilityEvent,
  is_enabled : Bool,
) -> Unit {
  self.as_accessibility_record().set_enabled(is_enabled)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#isPassword()>
pub fn AccessibilityEvent::is_password(self : AccessibilityEvent) -> Bool {
  self.as_accessibility_record().is_password()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#setPassword(boolean)>
pub fn AccessibilityEvent::set_password(
  self : AccessibilityEvent,
  is_password : Bool,
) -> Unit {
  self.as_accessibility_record().set_password(is_password)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#isFullScreen()>
pub fn AccessibilityEvent::is_full_screen(self : AccessibilityEvent) -> Bool {
  self.as_accessibility_record().is_full_screen()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#setFullScreen(boolean)>
pub fn AccessibilityEvent::set_full_screen(
  self : AccessibilityEvent,
  is_full_screen : Bool,
) -> Unit {
  self.as_accessibility_record().set_full_screen(is_full_screen)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#isScrollable()>
pub fn AccessibilityEvent::is_scrollable(self : AccessibilityEvent) -> Bool {
  self.as_accessibility_record().is_scrollable()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#setScrollable(boolean)>
pub fn AccessibilityEvent::set_scrollable(
  self : AccessibilityEvent,
  scrollable : Bool,
) -> Unit {
  self.as_accessibility_record().set_scrollable(scrollable)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#getItemCount()>
pub fn AccessibilityEvent::item_count(self : AccessibilityEvent) -> Int32 {
  self.as_accessibility_record().item_count()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#setItemCount(int)>
pub fn AccessibilityEvent::set_item_count(
  self : AccessibilityEvent,
  item_count : Int32,
) -> Unit {
  self.as_accessibility_record().set_item_count(item_count)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#getCurrentItemIndex()>
pub fn AccessibilityEvent::current_item_index(
  self : AccessibilityEvent,
) -> Int32 {
  self.as_accessibility_record().current_item_index()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#setCurrentItemIndex(int)>
pub fn AccessibilityEvent::set_current_item_index(
  self : AccessibilityEvent,
  current_item_index : Int32,
) -> Unit {
  self.as_accessibility_record().set_current_item_index(current_item_index)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#getFromIndex()>
pub fn AccessibilityEvent::from_index(self : AccessibilityEvent) -> Int32 {
  self.as_accessibility_record().from_index()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#setFromIndex(int)>
pub fn AccessibilityEvent::set_from_index(
  self : AccessibilityEvent,
  from_index : Int32,
) -> Unit {
  self.as_accessibility_record().set_from_index(from_index)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#getToIndex()>
pub fn AccessibilityEvent::to_index(self : AccessibilityEvent) -> Int32 {
  self.as_accessibility_record().to_index()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#setToIndex(int)>
pub fn AccessibilityEvent::set_to_index(
  self : AccessibilityEvent,
  to_index : Int32,
) -> Unit {
  self.as_accessibility_record().set_to_index(to_index)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#getScrollX()>
pub fn AccessibilityEvent::scroll_x(self : AccessibilityEvent) -> Int32 {
  self.as_accessibility_record().scroll_x()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#setScrollX(int)>
pub fn AccessibilityEvent::set_scroll_x(
  self : AccessibilityEvent,
  scroll_x : Int32,
) -> Unit {
  self.as_accessibility_record().set_scroll_x(scroll_x)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#getScrollY()>
pub fn AccessibilityEvent::scroll_y(self : AccessibilityEvent) -> Int32 {
  self.as_accessibility_record().scroll_y()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#setScrollY(int)>
pub fn AccessibilityEvent::set_scroll_y(
  self : AccessibilityEvent,
  scroll_y : Int32,
) -> Unit {
  self.as_accessibility_record().set_scroll_y(scroll_y)
}

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#getScrollDeltaX()>
pub fn AccessibilityEvent::scroll_delta_x(
  self : AccessibilityEvent,
) -> Int32 raise @JniRuntime.JniError {
  self.as_accessibility_record().scroll_delta_x()
}

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#setScrollDeltaX(int)>
pub fn AccessibilityEvent::set_scroll_delta_x(
  self : AccessibilityEvent,
  scroll_delta_x : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_accessibility_record().set_scroll_delta_x(scroll_delta_x)
}

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#getScrollDeltaY()>
pub fn AccessibilityEvent::scroll_delta_y(
  self : AccessibilityEvent,
) -> Int32 raise @JniRuntime.JniError {
  self.as_accessibility_record().scroll_delta_y()
}

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#setScrollDeltaY(int)>
pub fn AccessibilityEvent::set_scroll_delta_y(
  self : AccessibilityEvent,
  scroll_delta_y : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_accessibility_record().set_scroll_delta_y(scroll_delta_y)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#getMaxScrollX()>
pub fn AccessibilityEvent::max_scroll_x(self : AccessibilityEvent) -> Int32 {
  self.as_accessibility_record().max_scroll_x()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#setMaxScrollX(int)>
pub fn AccessibilityEvent::set_max_scroll_x(
  self : AccessibilityEvent,
  max_scroll_x : Int32,
) -> Unit {
  self.as_accessibility_record().set_max_scroll_x(max_scroll_x)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#getMaxScrollY()>
pub fn AccessibilityEvent::max_scroll_y(self : AccessibilityEvent) -> Int32 {
  self.as_accessibility_record().max_scroll_y()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#setMaxScrollY(int)>
pub fn AccessibilityEvent::set_max_scroll_y(
  self : AccessibilityEvent,
  max_scroll_y : Int32,
) -> Unit {
  self.as_accessibility_record().set_max_scroll_y(max_scroll_y)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#getAddedCount()>
pub fn AccessibilityEvent::added_count(self : AccessibilityEvent) -> Int32 {
  self.as_accessibility_record().added_count()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#setAddedCount(int)>
pub fn AccessibilityEvent::set_added_count(
  self : AccessibilityEvent,
  added_count : Int32,
) -> Unit {
  self.as_accessibility_record().set_added_count(added_count)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#getRemovedCount()>
pub fn AccessibilityEvent::removed_count(self : AccessibilityEvent) -> Int32 {
  self.as_accessibility_record().removed_count()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#setRemovedCount(int)>
pub fn AccessibilityEvent::set_removed_count(
  self : AccessibilityEvent,
  removed_count : Int32,
) -> Unit {
  self.as_accessibility_record().set_removed_count(removed_count)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#getClassName()>
pub fn AccessibilityEvent::class_name(
  self : AccessibilityEvent,
) -> @JavaLang.CharSequence? {
  self.as_accessibility_record().class_name()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#setClassName(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] AccessibilityEvent::set_class_name(
  self : AccessibilityEvent,
  class_name : T,
) -> Unit {
  self.as_accessibility_record().set_class_name(class_name)
}

///|
/// signature: ()Ljava/util/List<Ljava/lang/CharSequence;>;
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#getText()>
pub fn AccessibilityEvent::text(
  self : AccessibilityEvent,
) -> @JavaUtil.List[@JavaLang.CharSequence] {
  self.as_accessibility_record().text()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#getBeforeText()>
pub fn AccessibilityEvent::before_text(
  self : AccessibilityEvent,
) -> @JavaLang.CharSequence? {
  self.as_accessibility_record().before_text()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#setBeforeText(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] AccessibilityEvent::set_before_text(
  self : AccessibilityEvent,
  before_text : T,
) -> Unit {
  self.as_accessibility_record().set_before_text(before_text)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#getContentDescription()>
pub fn AccessibilityEvent::content_description(
  self : AccessibilityEvent,
) -> @JavaLang.CharSequence? {
  self.as_accessibility_record().content_description()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#setContentDescription(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] AccessibilityEvent::set_content_description(
  self : AccessibilityEvent,
  content_description : T,
) -> Unit {
  self.as_accessibility_record().set_content_description(content_description)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#getParcelableData()>
pub fn AccessibilityEvent::parcelable_data(
  self : AccessibilityEvent,
) -> @AndroidOs.Parcelable? {
  self.as_accessibility_record().parcelable_data()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityRecord#setParcelableData(android.os.Parcelable)>
pub fn[T : @AndroidOs.IsParcelable] AccessibilityEvent::set_parcelable_data(
  self : AccessibilityEvent,
  parcelable_data : T?,
) -> Unit {
  self.as_accessibility_record().set_parcelable_data(parcelable_data)
}
