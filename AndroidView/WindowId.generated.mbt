///|
/// Safe identifier for a window.
/// Docs: <https://developer.android.com/reference/android/view/WindowId>
/// java: android.view.WindowId
pub struct WindowId(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WindowId with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WindowId with fn from_jobject(obj) {
  WindowId(obj)
}

///|
pub impl @JniRuntime.JavaObject for WindowId with fn static_class_name() {
  Some(b"android/view/WindowId")
}

///|
pub impl Eq for WindowId with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WindowId with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WindowId with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WindowId with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WindowId with Eq::{equal, not_equal}

///|
pub extend WindowId with Hash::{hash_combine, hash}

///|
pub extend WindowId with Show::{output, to_string}

///|
pub impl @debug.Debug for WindowId with fn to_repr(self) {
  @debug.Repr::opaque_("WindowId", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend WindowId with @debug.Debug::{to_repr}

///|
pub(open) trait IsWindowId {
  fn as_window_id(Self) -> WindowId
}

///|
pub impl IsWindowId for WindowId with fn as_window_id(self) {
  self
}

///|
pub extend WindowId with IsWindowId::{as_window_id}

///|
pub impl @AndroidOs.IsParcelable for WindowId with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend WindowId with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for WindowId with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WindowId with @JavaLang.IsObject::{as_object}

///|
let f_window_id__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/WindowId", b"CREATOR", b"Landroid/os/Parcelable$Creator;", true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/view/WindowId;>;
/// Docs: <https://developer.android.com/reference/android/view/WindowId#CREATOR>
pub fn WindowId::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_window_id__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
let m_window_id__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowId", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowId#describeContents()>
pub fn WindowId::describe_contents(self : WindowId) -> Int32 {
  let value = m_window_id__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_window_id__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowId", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Comparison operator on two IntentSender objects, such that true is returned then they both represent the same operation from the same package.
/// Docs: <https://developer.android.com/reference/android/view/WindowId#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] WindowId::equals(
  self : WindowId,
  other_obj : T?,
) -> Bool {
  let held0 = match other_obj {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_window_id__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_window_id__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowId", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowId#hashCode()>
pub fn WindowId::hash_code(self : WindowId) -> Int32 {
  let value = m_window_id__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_window_id__is_focused : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowId", b"isFocused", b"()Z", false,
)

///|
/// Retrieve the current focus state of the associated window.
/// Docs: <https://developer.android.com/reference/android/view/WindowId#isFocused()>
pub fn WindowId::is_focused(self : WindowId) -> Bool {
  let value = m_window_id__is_focused.invoke_bool_0(self.0)
  value
}

///|
let m_window_id__register_focus_observer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowId", b"registerFocusObserver", b"(Landroid/view/WindowId$FocusObserver;)V",
  false,
)

///|
/// Start monitoring for changes in the focus state of the window.
/// Docs: <https://developer.android.com/reference/android/view/WindowId#registerFocusObserver(android.view.WindowId.FocusObserver)>
pub fn[T : IsWindowId_FocusObserver] WindowId::register_focus_observer(
  self : WindowId,
  observer : T,
) -> Unit {
  m_window_id__register_focus_observer.invoke_void_obj(
    self.0,
    observer.as_window_id_focus_observer().as_jobject(),
  )
}

///|
let m_window_id__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowId", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowId#toString()>
pub fn WindowId::to_string_(self : WindowId) -> String? {
  let value = m_window_id__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_window_id__unregister_focus_observer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowId", b"unregisterFocusObserver", b"(Landroid/view/WindowId$FocusObserver;)V",
  false,
)

///|
/// Stop monitoring changes in the focus state of the window.
/// Docs: <https://developer.android.com/reference/android/view/WindowId#unregisterFocusObserver(android.view.WindowId.FocusObserver)>
pub fn[T : IsWindowId_FocusObserver] WindowId::unregister_focus_observer(
  self : WindowId,
  observer : T,
) -> Unit {
  m_window_id__unregister_focus_observer.invoke_void_obj(
    self.0,
    observer.as_window_id_focus_observer().as_jobject(),
  )
}

///|
let m_window_id__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowId", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowId#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] WindowId::write_to_parcel(
  self : WindowId,
  out : T,
  flags : Int32,
) -> Unit {
  m_window_id__write_to_parcel.invoke_void_obj_i32(
    self.0,
    out.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] WindowId::cast(obj : T) -> WindowId? {
  @JniRuntime.cast(obj.as_jobject())
}
