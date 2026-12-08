///|
/// State information that has been retrieved from a fragment instance through `FragmentManager#saveFragmentInstanceState(Fragment)` FragmentManager.saveFragmentInstanceState}.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment.SavedState>
/// java: androidx.fragment.app.Fragment$SavedState
pub struct Fragment_SavedState(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Fragment_SavedState with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Fragment_SavedState with fn from_jobject(
  obj,
) {
  Fragment_SavedState(obj)
}

///|
pub impl @JniRuntime.JavaObject for Fragment_SavedState with fn static_class_name() {
  Some(b"androidx/fragment/app/Fragment$SavedState")
}

///|
pub impl Eq for Fragment_SavedState with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Fragment_SavedState with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Fragment_SavedState with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Fragment_SavedState with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Fragment_SavedState with Eq::{equal, not_equal}

///|
pub extend Fragment_SavedState with Hash::{hash_combine, hash}

///|
pub extend Fragment_SavedState with Show::{output, to_string}

///|
pub impl @debug.Debug for Fragment_SavedState with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Fragment_SavedState",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Fragment_SavedState with @debug.Debug::{to_repr}

///|
pub(open) trait IsFragment_SavedState {
  fn as_fragment_saved_state(Self) -> Fragment_SavedState
}

///|
pub impl IsFragment_SavedState for Fragment_SavedState with fn as_fragment_saved_state(
  self,
) {
  self
}

///|
pub extend Fragment_SavedState with IsFragment_SavedState::{
  as_fragment_saved_state,
}

///|
pub impl @AndroidOs.IsParcelable for Fragment_SavedState with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend Fragment_SavedState with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for Fragment_SavedState with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Fragment_SavedState with @JavaLang.IsObject::{as_object}

///|
let f_fragment_saved_state__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/fragment/app/Fragment$SavedState", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroidx/fragment/app/Fragment$SavedState;>;
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment.SavedState#CREATOR>
pub fn Fragment_SavedState::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
]? {
  match f_fragment_saved_state__creator.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidOs.Parcelable_Creator::from_jobject(obj))
  }
}

///|
let m_fragment_saved_state__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/Fragment$SavedState", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment.SavedState#describeContents()>
pub fn Fragment_SavedState::describe_contents(
  self : Fragment_SavedState,
) -> Int32 {
  let value = m_fragment_saved_state__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_fragment_saved_state__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/Fragment$SavedState", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/Fragment.SavedState#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] Fragment_SavedState::write_to_parcel(
  self : Fragment_SavedState,
  dest : T,
  flags : Int32,
) -> Unit {
  m_fragment_saved_state__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] Fragment_SavedState::cast(
  obj : T,
) -> Fragment_SavedState? {
  @JniRuntime.cast(obj.as_jobject())
}
