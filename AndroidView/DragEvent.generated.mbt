///|
/// Represents an event that is sent out by the system at various times during a drag and drop operation.
/// Docs: <https://developer.android.com/reference/android/view/DragEvent>
/// java: android.view.DragEvent
pub struct DragEvent(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DragEvent with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DragEvent with fn from_jobject(obj) {
  DragEvent(obj)
}

///|
pub impl @JniRuntime.JavaObject for DragEvent with fn static_class_name() {
  Some(b"android/view/DragEvent")
}

///|
pub impl Eq for DragEvent with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DragEvent with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DragEvent with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DragEvent with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DragEvent with Eq::{equal, not_equal}

///|
pub extend DragEvent with Hash::{hash_combine, hash}

///|
pub extend DragEvent with Show::{output, to_string}

///|
pub impl @debug.Debug for DragEvent with fn to_repr(self) {
  @debug.Repr::opaque_("DragEvent", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend DragEvent with @debug.Debug::{to_repr}

///|
pub(open) trait IsDragEvent {
  fn as_drag_event(Self) -> DragEvent
}

///|
pub impl IsDragEvent for DragEvent with fn as_drag_event(self) {
  self
}

///|
pub extend DragEvent with IsDragEvent::{as_drag_event}

///|
pub impl @AndroidOs.IsParcelable for DragEvent with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend DragEvent with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for DragEvent with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DragEvent with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/view/DragEvent#ACTION_DRAG_ENDED>
pub const DragEvent_ACTION_DRAG_ENDED : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/view/DragEvent#ACTION_DRAG_ENTERED>
pub const DragEvent_ACTION_DRAG_ENTERED : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/view/DragEvent#ACTION_DRAG_EXITED>
pub const DragEvent_ACTION_DRAG_EXITED : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/android/view/DragEvent#ACTION_DRAG_LOCATION>
pub const DragEvent_ACTION_DRAG_LOCATION : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/view/DragEvent#ACTION_DRAG_STARTED>
pub const DragEvent_ACTION_DRAG_STARTED : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/DragEvent#ACTION_DROP>
pub const DragEvent_ACTION_DROP : Int32 = 3

///|
let f_drag_event__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/DragEvent", b"CREATOR", b"Landroid/os/Parcelable$Creator;", true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/view/DragEvent;>;
/// Docs: <https://developer.android.com/reference/android/view/DragEvent#CREATOR>
pub fn DragEvent::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_drag_event__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
let m_drag_event__action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/DragEvent", b"getAction", b"()I", false,
)

///|
/// Inspect the action value of this event.
/// Docs: <https://developer.android.com/reference/android/view/DragEvent#getAction()>
pub fn DragEvent::action(self : DragEvent) -> Int32 {
  let value = m_drag_event__action.invoke_i32_0(self.0)
  value
}

///|
let m_drag_event__clip_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/DragEvent", b"getClipData", b"()Landroid/content/ClipData;", false,
)

///|
/// Returns the `android.content.ClipData` object sent to the system as part of the call to `android.view.View#startDragAndDrop(ClipData,View.DragShadowBuilder,Object,int)` startDragAndDrop()}.
/// Docs: <https://developer.android.com/reference/android/view/DragEvent#getClipData()>
pub fn DragEvent::clip_data(self : DragEvent) -> @AndroidContent.ClipData? {
  let value = m_drag_event__clip_data.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.ClipData::from_jobject(obj))
  }
}

///|
let m_drag_event__clip_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/DragEvent", b"getClipDescription", b"()Landroid/content/ClipDescription;",
  false,
)

///|
/// Returns the `android.content.ClipDescription` object contained in the `android.content.ClipData` object sent to the system as part of the call to `android.view.View#startDragAndDrop(ClipData,View.DragShadowBuilder,Object` startDragAndDrop()}.
/// Docs: <https://developer.android.com/reference/android/view/DragEvent#getClipDescription()>
pub fn DragEvent::clip_description(
  self : DragEvent,
) -> @AndroidContent.ClipDescription? {
  let value = m_drag_event__clip_description.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.ClipDescription::from_jobject(obj))
  }
}

///|
let m_drag_event__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/DragEvent", b"describeContents", b"()I", false,
)

///|
/// Returns information about the `android.os.Parcel` representation of this DragEvent object.
/// Docs: <https://developer.android.com/reference/android/view/DragEvent#describeContents()>
pub fn DragEvent::describe_contents(self : DragEvent) -> Int32 {
  let value = m_drag_event__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_drag_event__local_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/DragEvent", b"getLocalState", b"()Ljava/lang/Object;", false,
)

///|
/// Returns the local state object sent to the system as part of the call to `android.view.View#startDragAndDrop(ClipData,View.DragShadowBuilder,Object,int)` startDragAndDrop()}.
/// Docs: <https://developer.android.com/reference/android/view/DragEvent#getLocalState()>
pub fn DragEvent::local_state(self : DragEvent) -> @JavaLang.Object? {
  let value = m_drag_event__local_state.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_drag_event__result : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/DragEvent", b"getResult", b"()Z", false,
)

///|
/// Returns an indication of the result of the drag and drop operation.
/// Docs: <https://developer.android.com/reference/android/view/DragEvent#getResult()>
pub fn DragEvent::result(self : DragEvent) -> Bool {
  let value = m_drag_event__result.invoke_bool_0(self.0)
  value
}

///|
let m_drag_event__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/DragEvent", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Returns a string containing a concise, human-readable representation of this DragEvent object.
/// Docs: <https://developer.android.com/reference/android/view/DragEvent#toString()>
pub fn DragEvent::to_string_(self : DragEvent) -> String? {
  let value = m_drag_event__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_drag_event__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/DragEvent", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Creates a `android.os.Parcel` object from this DragEvent object.
/// Docs: <https://developer.android.com/reference/android/view/DragEvent#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] DragEvent::write_to_parcel(
  self : DragEvent,
  dest : T,
  flags : Int32,
) -> Unit {
  m_drag_event__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
let m_drag_event__x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/DragEvent", b"getX", b"()F", false,
)

///|
/// Gets the X coordinate of the drag point.
/// Docs: <https://developer.android.com/reference/android/view/DragEvent#getX()>
pub fn DragEvent::x(self : DragEvent) -> Float {
  let value = m_drag_event__x.invoke_f32_0(self.0)
  value
}

///|
let m_drag_event__y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/DragEvent", b"getY", b"()F", false,
)

///|
/// Gets the Y coordinate of the drag point.
/// Docs: <https://developer.android.com/reference/android/view/DragEvent#getY()>
pub fn DragEvent::y(self : DragEvent) -> Float {
  let value = m_drag_event__y.invoke_f32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] DragEvent::cast(obj : T) -> DragEvent? {
  @JniRuntime.cast(obj.as_jobject())
}
