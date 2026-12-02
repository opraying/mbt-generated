/// This is public so that the CREATOR can be accessed on cold launch.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.SavedState>
/// java: androidx.recyclerview.widget.RecyclerView$SavedState
pub struct RecyclerView_SavedState(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for RecyclerView_SavedState with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for RecyclerView_SavedState with from_jobject(obj) {
  RecyclerView_SavedState(obj)
}

pub impl @JniRuntime.JavaObject for RecyclerView_SavedState with static_class_name() {
  Some(b"androidx/recyclerview/widget/RecyclerView$SavedState")
}

pub impl Eq for RecyclerView_SavedState with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for RecyclerView_SavedState with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for RecyclerView_SavedState with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend RecyclerView_SavedState with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend RecyclerView_SavedState with Eq::{equal, not_equal}

pub extend RecyclerView_SavedState with Hash::{hash_combine, hash}

pub extend RecyclerView_SavedState with Show::{output, to_string}

pub impl @debug.Debug for RecyclerView_SavedState with to_repr(self) {
  @debug.Repr::opaque_("RecyclerView_SavedState", @debug.Repr::literal(self.0.to_string()))
}

pub extend RecyclerView_SavedState with @debug.Debug::{to_repr}

pub(open) trait IsRecyclerView_SavedState {
  as_recycler_view_saved_state(Self) -> RecyclerView_SavedState
}

pub impl IsRecyclerView_SavedState for RecyclerView_SavedState with as_recycler_view_saved_state(self) {
  self
}

pub extend RecyclerView_SavedState with IsRecyclerView_SavedState::{as_recycler_view_saved_state}

pub impl @AndroidOs.IsParcelable for RecyclerView_SavedState with as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

pub extend RecyclerView_SavedState with @AndroidOs.IsParcelable::{as_parcelable}

pub impl @AndroidxCustomviewView.IsAbsSavedState for RecyclerView_SavedState with as_abs_saved_state(self) {
  @AndroidxCustomviewView.AbsSavedState::from_jobject(self.0)
}

pub extend RecyclerView_SavedState with @AndroidxCustomviewView.IsAbsSavedState::{as_abs_saved_state}

pub impl @JavaLang.IsObject for RecyclerView_SavedState with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend RecyclerView_SavedState with @JavaLang.IsObject::{as_object}

let f_recycler_view_saved_state__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(b"androidx/recyclerview/widget/RecyclerView$SavedState", b"CREATOR", b"Landroid/os/Parcelable$Creator;", true)
/// signature: Landroid/os/Parcelable$Creator<Landroidx/recyclerview/widget/RecyclerView$SavedState;>;
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.SavedState#CREATOR>
pub fn RecyclerView_SavedState::get_creator() -> @AndroidOs.Parcelable_Creator[@JniRuntime.JObject]? {
  match f_recycler_view_saved_state__creator.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidOs.Parcelable_Creator::from_jobject(obj))
  }
}

let m_recycler_view_saved_state__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/recyclerview/widget/RecyclerView$SavedState", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false)
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.SavedState#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] RecyclerView_SavedState::write_to_parcel(self : RecyclerView_SavedState, dest : T, flags : Int) -> Unit {
  let args = m_recycler_view_saved_state__write_to_parcel.borrow_args(2)
  let held0 = dest.as_parcel().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, flags)
  m_recycler_view_saved_state__write_to_parcel.invoke_void(self.0, args)
  m_recycler_view_saved_state__write_to_parcel.release_args()
  @JniRuntime.keepalive(held0)
}

pub fn[T : @JniRuntime.JavaObject] RecyclerView_SavedState::cast(obj : T) -> RecyclerView_SavedState? {
  @JniRuntime.cast(obj.as_jobject())
}

