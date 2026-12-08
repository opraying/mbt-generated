///|
/// This class holds the information about the result of a `DiffUtil#calculateDiff(Callback, boolean)` call.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/DiffUtil.DiffResult>
/// java: androidx.recyclerview.widget.DiffUtil$DiffResult
pub struct DiffUtil_DiffResult(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DiffUtil_DiffResult with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DiffUtil_DiffResult with fn from_jobject(
  obj,
) {
  DiffUtil_DiffResult(obj)
}

///|
pub impl @JniRuntime.JavaObject for DiffUtil_DiffResult with fn static_class_name() {
  Some(b"androidx/recyclerview/widget/DiffUtil$DiffResult")
}

///|
pub impl Eq for DiffUtil_DiffResult with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DiffUtil_DiffResult with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DiffUtil_DiffResult with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DiffUtil_DiffResult with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DiffUtil_DiffResult with Eq::{equal, not_equal}

///|
pub extend DiffUtil_DiffResult with Hash::{hash_combine, hash}

///|
pub extend DiffUtil_DiffResult with Show::{output, to_string}

///|
pub impl @debug.Debug for DiffUtil_DiffResult with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DiffUtil_DiffResult",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DiffUtil_DiffResult with @debug.Debug::{to_repr}

///|
pub(open) trait IsDiffUtil_DiffResult {
  fn as_diff_util_diff_result(Self) -> DiffUtil_DiffResult
}

///|
pub impl IsDiffUtil_DiffResult for DiffUtil_DiffResult with fn as_diff_util_diff_result(
  self,
) {
  self
}

///|
pub extend DiffUtil_DiffResult with IsDiffUtil_DiffResult::{
  as_diff_util_diff_result,
}

///|
pub impl @JavaLang.IsObject for DiffUtil_DiffResult with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DiffUtil_DiffResult with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/DiffUtil.DiffResult#NO_POSITION>
pub const DiffUtil_DiffResult_NO_POSITION : Int32 = -1

///|
let m_diff_util_diff_result__convert_new_position_to_old : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/DiffUtil$DiffResult", b"convertNewPositionToOld",
  b"(I)I", false,
)

///|
/// Given a position in the new list, returns the position in the old list, or `NO_POSITION` if it was removed.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/DiffUtil.DiffResult#convertNewPositionToOld(int)>
pub fn DiffUtil_DiffResult::convert_new_position_to_old(
  self : DiffUtil_DiffResult,
  new_list_position : Int32,
) -> Int32 {
  let value = m_diff_util_diff_result__convert_new_position_to_old.invoke_i32_i32(
    self.0,
    new_list_position,
  )
  value
}

///|
let m_diff_util_diff_result__convert_old_position_to_new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/DiffUtil$DiffResult", b"convertOldPositionToNew",
  b"(I)I", false,
)

///|
/// Given a position in the old list, returns the position in the new list, or `NO_POSITION` if it was removed.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/DiffUtil.DiffResult#convertOldPositionToNew(int)>
pub fn DiffUtil_DiffResult::convert_old_position_to_new(
  self : DiffUtil_DiffResult,
  old_list_position : Int32,
) -> Int32 {
  let value = m_diff_util_diff_result__convert_old_position_to_new.invoke_i32_i32(
    self.0,
    old_list_position,
  )
  value
}

///|
let m_diff_util_diff_result__dispatch_updates_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/DiffUtil$DiffResult", b"dispatchUpdatesTo", b"(Landroidx/recyclerview/widget/ListUpdateCallback;)V",
  false,
)

///|
/// Dispatches update operations to the given Callback.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/DiffUtil.DiffResult#dispatchUpdatesTo(androidx.recyclerview.widget.ListUpdateCallback)>
pub fn[T : IsListUpdateCallback] DiffUtil_DiffResult::dispatch_updates_to(
  self : DiffUtil_DiffResult,
  update_callback : T,
) -> Unit {
  m_diff_util_diff_result__dispatch_updates_to.invoke_void_obj(
    self.0,
    update_callback.as_list_update_callback().as_jobject(),
  )
}

///|
let m_diff_util_diff_result__dispatch_updates_to_adapter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/DiffUtil$DiffResult", b"dispatchUpdatesTo", b"(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V",
  false,
)

///|
/// Dispatches the update events to the given adapter.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/DiffUtil.DiffResult#dispatchUpdatesTo(androidx.recyclerview.widget.RecyclerView.Adapter)>
pub fn[T : IsRecyclerView_Adapter] DiffUtil_DiffResult::dispatch_updates_to_adapter(
  self : DiffUtil_DiffResult,
  adapter : T,
) -> Unit {
  m_diff_util_diff_result__dispatch_updates_to_adapter.invoke_void_obj(
    self.0,
    adapter.as_recycler_view_adapter().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] DiffUtil_DiffResult::cast(
  obj : T,
) -> DiffUtil_DiffResult? {
  @JniRuntime.cast(obj.as_jobject())
}
