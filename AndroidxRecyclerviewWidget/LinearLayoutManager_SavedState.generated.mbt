/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager.SavedState>
/// java: androidx.recyclerview.widget.LinearLayoutManager$SavedState
pub struct LinearLayoutManager_SavedState(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for LinearLayoutManager_SavedState with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for LinearLayoutManager_SavedState with from_jobject(obj) {
  LinearLayoutManager_SavedState(obj)
}

pub impl @JniRuntime.JavaObject for LinearLayoutManager_SavedState with static_class_name() {
  Some(b"androidx/recyclerview/widget/LinearLayoutManager$SavedState")
}

pub impl Eq for LinearLayoutManager_SavedState with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for LinearLayoutManager_SavedState with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for LinearLayoutManager_SavedState with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend LinearLayoutManager_SavedState with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend LinearLayoutManager_SavedState with Eq::{equal, not_equal}

pub extend LinearLayoutManager_SavedState with Hash::{hash_combine, hash}

pub extend LinearLayoutManager_SavedState with Show::{output, to_string}

pub impl @debug.Debug for LinearLayoutManager_SavedState with to_repr(self) {
  @debug.Repr::opaque_("LinearLayoutManager_SavedState", @debug.Repr::literal(self.0.to_string()))
}

pub extend LinearLayoutManager_SavedState with @debug.Debug::{to_repr}

pub(open) trait IsLinearLayoutManager_SavedState {
  as_linear_layout_manager_saved_state(Self) -> LinearLayoutManager_SavedState
}

pub impl IsLinearLayoutManager_SavedState for LinearLayoutManager_SavedState with as_linear_layout_manager_saved_state(self) {
  self
}

pub extend LinearLayoutManager_SavedState with IsLinearLayoutManager_SavedState::{as_linear_layout_manager_saved_state}

pub impl @AndroidOs.IsParcelable for LinearLayoutManager_SavedState with as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

pub extend LinearLayoutManager_SavedState with @AndroidOs.IsParcelable::{as_parcelable}

pub impl @JavaLang.IsObject for LinearLayoutManager_SavedState with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend LinearLayoutManager_SavedState with @JavaLang.IsObject::{as_object}

let f_linear_layout_manager_saved_state__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(b"androidx/recyclerview/widget/LinearLayoutManager$SavedState", b"CREATOR", b"Landroid/os/Parcelable$Creator;", true)
/// signature: Landroid/os/Parcelable$Creator<Landroidx/recyclerview/widget/LinearLayoutManager$SavedState;>;
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager.SavedState#CREATOR>
pub fn LinearLayoutManager_SavedState::get_creator() -> @AndroidOs.Parcelable_Creator[@JniRuntime.JObject]? {
  match f_linear_layout_manager_saved_state__creator.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidOs.Parcelable_Creator::from_jobject(obj))
  }
}

let m_linear_layout_manager_saved_state__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/recyclerview/widget/LinearLayoutManager$SavedState", b"describeContents", b"()I", false)
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager.SavedState#describeContents()>
pub fn LinearLayoutManager_SavedState::describe_contents(self : LinearLayoutManager_SavedState) -> Int {
  let value = m_linear_layout_manager_saved_state__describe_contents.invoke_i32_0(self.0)
  value
}

let m_linear_layout_manager_saved_state__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/recyclerview/widget/LinearLayoutManager$SavedState", b"<init>", b"()V", false)
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager.SavedState#SavedState()>
pub fn LinearLayoutManager_SavedState::new() -> LinearLayoutManager_SavedState {
  let made = m_linear_layout_manager_saved_state__new.invoke_new_0()
  match made {
    Some(obj) => LinearLayoutManager_SavedState::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LinearLayoutManager_SavedState::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_linear_layout_manager_saved_state__new_saved_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/recyclerview/widget/LinearLayoutManager$SavedState", b"<init>", b"(Landroidx/recyclerview/widget/LinearLayoutManager$SavedState;)V", false)
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager.SavedState#SavedState(androidx.recyclerview.widget.LinearLayoutManager.SavedState)>
pub fn[T : IsLinearLayoutManager_SavedState] LinearLayoutManager_SavedState::new_saved_state(other : T) -> LinearLayoutManager_SavedState {
  let made = m_linear_layout_manager_saved_state__new_saved_state.invoke_new_obj(other.as_linear_layout_manager_saved_state().as_jobject())
  match made {
    Some(obj) => LinearLayoutManager_SavedState::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LinearLayoutManager_SavedState::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_linear_layout_manager_saved_state__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/recyclerview/widget/LinearLayoutManager$SavedState", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false)
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager.SavedState#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] LinearLayoutManager_SavedState::write_to_parcel(self : LinearLayoutManager_SavedState, dest : T, flags : Int) -> Unit {
  let args = m_linear_layout_manager_saved_state__write_to_parcel.borrow_args(2)
  let held0 = dest.as_parcel().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, flags)
  m_linear_layout_manager_saved_state__write_to_parcel.invoke_void(self.0, args)
  m_linear_layout_manager_saved_state__write_to_parcel.release_args()
  @JniRuntime.keepalive(held0)
}

pub fn[T : @JniRuntime.JavaObject] LinearLayoutManager_SavedState::cast(obj : T) -> LinearLayoutManager_SavedState? {
  @JniRuntime.cast(obj.as_jobject())
}

