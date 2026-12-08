///|
/// A base class for managing the instance state of a `Preference`.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference.BaseSavedState>
/// java: androidx.preference.Preference$BaseSavedState
pub struct Preference_BaseSavedState(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Preference_BaseSavedState with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Preference_BaseSavedState with fn from_jobject(
  obj,
) {
  Preference_BaseSavedState(obj)
}

///|
pub impl @JniRuntime.JavaObject for Preference_BaseSavedState with fn static_class_name() {
  Some(b"androidx/preference/Preference$BaseSavedState")
}

///|
pub impl Eq for Preference_BaseSavedState with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Preference_BaseSavedState with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Preference_BaseSavedState with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Preference_BaseSavedState with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Preference_BaseSavedState with Eq::{equal, not_equal}

///|
pub extend Preference_BaseSavedState with Hash::{hash_combine, hash}

///|
pub extend Preference_BaseSavedState with Show::{output, to_string}

///|
pub impl @debug.Debug for Preference_BaseSavedState with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Preference_BaseSavedState",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Preference_BaseSavedState with @debug.Debug::{to_repr}

///|
pub(open) trait IsPreference_BaseSavedState {
  fn as_preference_base_saved_state(Self) -> Preference_BaseSavedState
}

///|
pub impl IsPreference_BaseSavedState for Preference_BaseSavedState with fn as_preference_base_saved_state(
  self,
) {
  self
}

///|
pub extend Preference_BaseSavedState with IsPreference_BaseSavedState::{
  as_preference_base_saved_state,
}

///|
pub impl @AndroidOs.IsParcelable for Preference_BaseSavedState with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend Preference_BaseSavedState with @AndroidOs.IsParcelable::{
  as_parcelable,
}

///|
pub impl @AndroidView.IsAbsSavedState for Preference_BaseSavedState with fn as_abs_saved_state(
  self,
) {
  @AndroidView.AbsSavedState::from_jobject(self.0)
}

///|
pub extend Preference_BaseSavedState with @AndroidView.IsAbsSavedState::{
  as_abs_saved_state,
}

///|
pub impl @JavaLang.IsObject for Preference_BaseSavedState with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Preference_BaseSavedState with @JavaLang.IsObject::{as_object}

///|
let f_preference_base_saved_state__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/preference/Preference$BaseSavedState", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroidx/preference/Preference$BaseSavedState;>;
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference.BaseSavedState#CREATOR>
pub fn Preference_BaseSavedState::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_preference_base_saved_state__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
let m_preference_base_saved_state__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference$BaseSavedState", b"<init>", b"(Landroid/os/Parcel;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference.BaseSavedState#BaseSavedState(android.os.Parcel)>
pub fn[T : @AndroidOs.IsParcel] Preference_BaseSavedState::new(
  source : T,
) -> Preference_BaseSavedState {
  let made = m_preference_base_saved_state__new.invoke_new_obj(
    source.as_parcel().as_jobject(),
  )
  match made {
    Some(obj) => Preference_BaseSavedState::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Preference_BaseSavedState::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_preference_base_saved_state__new_parcelable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference$BaseSavedState", b"<init>", b"(Landroid/os/Parcelable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference.BaseSavedState#BaseSavedState(android.os.Parcelable)>
pub fn[T : @AndroidOs.IsParcelable] Preference_BaseSavedState::new_parcelable(
  super_state : T,
) -> Preference_BaseSavedState {
  let made = m_preference_base_saved_state__new_parcelable.invoke_new_obj(
    super_state.as_parcelable().as_jobject(),
  )
  match made {
    Some(obj) => Preference_BaseSavedState::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Preference_BaseSavedState::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Preference_BaseSavedState::cast(
  obj : T,
) -> Preference_BaseSavedState? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/view/AbsSavedState#getSuperState()>
pub fn Preference_BaseSavedState::super_state(
  self : Preference_BaseSavedState,
) -> @AndroidOs.Parcelable? {
  self.as_abs_saved_state().super_state()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/AbsSavedState#describeContents()>
pub fn Preference_BaseSavedState::describe_contents(
  self : Preference_BaseSavedState,
) -> Int32 {
  self.as_abs_saved_state().describe_contents()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/AbsSavedState#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] Preference_BaseSavedState::write_to_parcel(
  self : Preference_BaseSavedState,
  dest : T,
  flags : Int32,
) -> Unit {
  self.as_abs_saved_state().write_to_parcel(dest, flags)
}
