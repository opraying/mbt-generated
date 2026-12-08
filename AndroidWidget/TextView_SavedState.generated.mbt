///|
/// User interface state that is stored by TextView for implementing `View#onSaveInstanceState`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView.SavedState>
/// java: android.widget.TextView$SavedState
pub struct TextView_SavedState(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TextView_SavedState with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TextView_SavedState with fn from_jobject(
  obj,
) {
  TextView_SavedState(obj)
}

///|
pub impl @JniRuntime.JavaObject for TextView_SavedState with fn static_class_name() {
  Some(b"android/widget/TextView$SavedState")
}

///|
pub impl Eq for TextView_SavedState with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TextView_SavedState with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TextView_SavedState with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TextView_SavedState with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TextView_SavedState with Eq::{equal, not_equal}

///|
pub extend TextView_SavedState with Hash::{hash_combine, hash}

///|
pub extend TextView_SavedState with Show::{output, to_string}

///|
pub impl @debug.Debug for TextView_SavedState with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TextView_SavedState",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TextView_SavedState with @debug.Debug::{to_repr}

///|
pub(open) trait IsTextView_SavedState {
  fn as_text_view_saved_state(Self) -> TextView_SavedState
}

///|
pub impl IsTextView_SavedState for TextView_SavedState with fn as_text_view_saved_state(
  self,
) {
  self
}

///|
pub extend TextView_SavedState with IsTextView_SavedState::{
  as_text_view_saved_state,
}

///|
pub impl @AndroidOs.IsParcelable for TextView_SavedState with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend TextView_SavedState with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @AndroidView.IsAbsSavedState for TextView_SavedState with fn as_abs_saved_state(
  self,
) {
  @AndroidView.AbsSavedState::from_jobject(self.0)
}

///|
pub extend TextView_SavedState with @AndroidView.IsAbsSavedState::{
  as_abs_saved_state,
}

///|
pub impl @AndroidView.IsView_BaseSavedState for TextView_SavedState with fn as_view_base_saved_state(
  self,
) {
  @AndroidView.View_BaseSavedState::from_jobject(self.0)
}

///|
pub extend TextView_SavedState with @AndroidView.IsView_BaseSavedState::{
  as_view_base_saved_state,
}

///|
pub impl @JavaLang.IsObject for TextView_SavedState with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TextView_SavedState with @JavaLang.IsObject::{as_object}

///|
let f_text_view_saved_state__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/widget/TextView$SavedState", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/widget/TextView$SavedState;>;
/// Docs: <https://developer.android.com/reference/android/widget/TextView.SavedState#CREATOR>
pub fn TextView_SavedState::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_text_view_saved_state__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
let m_text_view_saved_state__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView$SavedState", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView.SavedState#toString()>
pub fn TextView_SavedState::to_string_(self : TextView_SavedState) -> String? {
  let value = m_text_view_saved_state__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_text_view_saved_state__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TextView$SavedState", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView.SavedState#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] TextView_SavedState::write_to_parcel(
  self : TextView_SavedState,
  out : T,
  flags : Int32,
) -> Unit {
  m_text_view_saved_state__write_to_parcel.invoke_void_obj_i32(
    self.0,
    out.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] TextView_SavedState::cast(
  obj : T,
) -> TextView_SavedState? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/view/AbsSavedState#getSuperState()>
pub fn TextView_SavedState::super_state(
  self : TextView_SavedState,
) -> @AndroidOs.Parcelable? {
  self.as_abs_saved_state().super_state()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/AbsSavedState#describeContents()>
pub fn TextView_SavedState::describe_contents(
  self : TextView_SavedState,
) -> Int32 {
  self.as_abs_saved_state().describe_contents()
}
