///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/StaggeredGridLayoutManager.SavedState>
/// java: androidx.recyclerview.widget.StaggeredGridLayoutManager$SavedState
pub struct StaggeredGridLayoutManager_SavedState(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for StaggeredGridLayoutManager_SavedState with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for StaggeredGridLayoutManager_SavedState with fn from_jobject(
  obj,
) {
  StaggeredGridLayoutManager_SavedState(obj)
}

///|
pub impl @JniRuntime.JavaObject for StaggeredGridLayoutManager_SavedState with fn static_class_name() {
  Some(b"androidx/recyclerview/widget/StaggeredGridLayoutManager$SavedState")
}

///|
pub impl Eq for StaggeredGridLayoutManager_SavedState with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for StaggeredGridLayoutManager_SavedState with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for StaggeredGridLayoutManager_SavedState with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend StaggeredGridLayoutManager_SavedState with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend StaggeredGridLayoutManager_SavedState with Eq::{equal, not_equal}

///|
pub extend StaggeredGridLayoutManager_SavedState with Hash::{hash_combine, hash}

///|
pub extend StaggeredGridLayoutManager_SavedState with Show::{output, to_string}

///|
pub impl @debug.Debug for StaggeredGridLayoutManager_SavedState with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "StaggeredGridLayoutManager_SavedState",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend StaggeredGridLayoutManager_SavedState with @debug.Debug::{to_repr}

///|
pub(open) trait IsStaggeredGridLayoutManager_SavedState {
  fn as_staggered_grid_layout_manager_saved_state(Self) -> StaggeredGridLayoutManager_SavedState
}

///|
pub impl IsStaggeredGridLayoutManager_SavedState for StaggeredGridLayoutManager_SavedState with fn as_staggered_grid_layout_manager_saved_state(
  self,
) {
  self
}

///|
pub extend StaggeredGridLayoutManager_SavedState with IsStaggeredGridLayoutManager_SavedState::{
  as_staggered_grid_layout_manager_saved_state,
}

///|
pub impl @AndroidOs.IsParcelable for StaggeredGridLayoutManager_SavedState with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend StaggeredGridLayoutManager_SavedState with @AndroidOs.IsParcelable::{
  as_parcelable,
}

///|
pub impl @JavaLang.IsObject for StaggeredGridLayoutManager_SavedState with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend StaggeredGridLayoutManager_SavedState with @JavaLang.IsObject::{
  as_object,
}

///|
let f_staggered_grid_layout_manager_saved_state__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/recyclerview/widget/StaggeredGridLayoutManager$SavedState", b"CREATOR",
  b"Landroid/os/Parcelable$Creator;", true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroidx/recyclerview/widget/StaggeredGridLayoutManager$SavedState;>;
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/StaggeredGridLayoutManager.SavedState#CREATOR>
pub fn StaggeredGridLayoutManager_SavedState::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
]? {
  match f_staggered_grid_layout_manager_saved_state__creator.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidOs.Parcelable_Creator::from_jobject(obj))
  }
}

///|
let m_staggered_grid_layout_manager_saved_state__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/StaggeredGridLayoutManager$SavedState", b"describeContents",
  b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/StaggeredGridLayoutManager.SavedState#describeContents()>
pub fn StaggeredGridLayoutManager_SavedState::describe_contents(
  self : StaggeredGridLayoutManager_SavedState,
) -> Int32 {
  let value = m_staggered_grid_layout_manager_saved_state__describe_contents.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_staggered_grid_layout_manager_saved_state__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/StaggeredGridLayoutManager$SavedState", b"<init>",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/StaggeredGridLayoutManager.SavedState#SavedState()>
pub fn StaggeredGridLayoutManager_SavedState::new() -> StaggeredGridLayoutManager_SavedState {
  let made = m_staggered_grid_layout_manager_saved_state__new.invoke_new_0()
  match made {
    Some(obj) => StaggeredGridLayoutManager_SavedState::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      StaggeredGridLayoutManager_SavedState::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_staggered_grid_layout_manager_saved_state__new_saved_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/StaggeredGridLayoutManager$SavedState", b"<init>",
  b"(Landroidx/recyclerview/widget/StaggeredGridLayoutManager$SavedState;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/StaggeredGridLayoutManager.SavedState#SavedState(androidx.recyclerview.widget.StaggeredGridLayoutManager.SavedState)>
pub fn[T : IsStaggeredGridLayoutManager_SavedState] StaggeredGridLayoutManager_SavedState::new_saved_state(
  other : T,
) -> StaggeredGridLayoutManager_SavedState {
  let made = m_staggered_grid_layout_manager_saved_state__new_saved_state.invoke_new_obj(
    other.as_staggered_grid_layout_manager_saved_state().as_jobject(),
  )
  match made {
    Some(obj) => StaggeredGridLayoutManager_SavedState::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      StaggeredGridLayoutManager_SavedState::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_staggered_grid_layout_manager_saved_state__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/StaggeredGridLayoutManager$SavedState", b"writeToParcel",
  b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/StaggeredGridLayoutManager.SavedState#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] StaggeredGridLayoutManager_SavedState::write_to_parcel(
  self : StaggeredGridLayoutManager_SavedState,
  dest : T,
  flags : Int32,
) -> Unit {
  m_staggered_grid_layout_manager_saved_state__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] StaggeredGridLayoutManager_SavedState::cast(
  obj : T,
) -> StaggeredGridLayoutManager_SavedState? {
  @JniRuntime.cast(obj.as_jobject())
}
