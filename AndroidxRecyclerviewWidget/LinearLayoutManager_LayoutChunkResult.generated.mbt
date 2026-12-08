///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager.LayoutChunkResult>
/// java: androidx.recyclerview.widget.LinearLayoutManager$LayoutChunkResult
pub struct LinearLayoutManager_LayoutChunkResult(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LinearLayoutManager_LayoutChunkResult with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LinearLayoutManager_LayoutChunkResult with fn from_jobject(
  obj,
) {
  LinearLayoutManager_LayoutChunkResult(obj)
}

///|
pub impl @JniRuntime.JavaObject for LinearLayoutManager_LayoutChunkResult with fn static_class_name() {
  Some(b"androidx/recyclerview/widget/LinearLayoutManager$LayoutChunkResult")
}

///|
pub impl Eq for LinearLayoutManager_LayoutChunkResult with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LinearLayoutManager_LayoutChunkResult with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LinearLayoutManager_LayoutChunkResult with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LinearLayoutManager_LayoutChunkResult with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LinearLayoutManager_LayoutChunkResult with Eq::{equal, not_equal}

///|
pub extend LinearLayoutManager_LayoutChunkResult with Hash::{hash_combine, hash}

///|
pub extend LinearLayoutManager_LayoutChunkResult with Show::{output, to_string}

///|
pub impl @debug.Debug for LinearLayoutManager_LayoutChunkResult with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LinearLayoutManager_LayoutChunkResult",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LinearLayoutManager_LayoutChunkResult with @debug.Debug::{to_repr}

///|
pub(open) trait IsLinearLayoutManager_LayoutChunkResult {
  fn as_linear_layout_manager_layout_chunk_result(Self) -> LinearLayoutManager_LayoutChunkResult
}

///|
pub impl IsLinearLayoutManager_LayoutChunkResult for LinearLayoutManager_LayoutChunkResult with fn as_linear_layout_manager_layout_chunk_result(
  self,
) {
  self
}

///|
pub extend LinearLayoutManager_LayoutChunkResult with IsLinearLayoutManager_LayoutChunkResult::{
  as_linear_layout_manager_layout_chunk_result,
}

///|
pub impl @JavaLang.IsObject for LinearLayoutManager_LayoutChunkResult with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LinearLayoutManager_LayoutChunkResult with @JavaLang.IsObject::{
  as_object,
}

///|
let f_linear_layout_manager_layout_chunk_result__m_consumed : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/recyclerview/widget/LinearLayoutManager$LayoutChunkResult", b"mConsumed",
  b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager.LayoutChunkResult#mConsumed>
pub fn LinearLayoutManager_LayoutChunkResult::get_m_consumed(
  self : LinearLayoutManager_LayoutChunkResult,
) -> Int32 {
  f_linear_layout_manager_layout_chunk_result__m_consumed.get_i32(self.0)
}

///|
pub fn LinearLayoutManager_LayoutChunkResult::set_m_consumed(
  self : LinearLayoutManager_LayoutChunkResult,
  value : Int32,
) -> Unit {
  f_linear_layout_manager_layout_chunk_result__m_consumed.set_i32(self.0, value)
}

///|
let f_linear_layout_manager_layout_chunk_result__m_finished : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/recyclerview/widget/LinearLayoutManager$LayoutChunkResult", b"mFinished",
  b"Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager.LayoutChunkResult#mFinished>
pub fn LinearLayoutManager_LayoutChunkResult::get_m_finished(
  self : LinearLayoutManager_LayoutChunkResult,
) -> Bool {
  f_linear_layout_manager_layout_chunk_result__m_finished.get_bool(self.0)
}

///|
pub fn LinearLayoutManager_LayoutChunkResult::set_m_finished(
  self : LinearLayoutManager_LayoutChunkResult,
  value : Bool,
) -> Unit {
  f_linear_layout_manager_layout_chunk_result__m_finished.set_bool(
    self.0,
    value,
  )
}

///|
let f_linear_layout_manager_layout_chunk_result__m_focusable : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/recyclerview/widget/LinearLayoutManager$LayoutChunkResult", b"mFocusable",
  b"Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager.LayoutChunkResult#mFocusable>
pub fn LinearLayoutManager_LayoutChunkResult::get_m_focusable(
  self : LinearLayoutManager_LayoutChunkResult,
) -> Bool {
  f_linear_layout_manager_layout_chunk_result__m_focusable.get_bool(self.0)
}

///|
pub fn LinearLayoutManager_LayoutChunkResult::set_m_focusable(
  self : LinearLayoutManager_LayoutChunkResult,
  value : Bool,
) -> Unit {
  f_linear_layout_manager_layout_chunk_result__m_focusable.set_bool(
    self.0,
    value,
  )
}

///|
let f_linear_layout_manager_layout_chunk_result__m_ignore_consumed : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/recyclerview/widget/LinearLayoutManager$LayoutChunkResult", b"mIgnoreConsumed",
  b"Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager.LayoutChunkResult#mIgnoreConsumed>
pub fn LinearLayoutManager_LayoutChunkResult::get_m_ignore_consumed(
  self : LinearLayoutManager_LayoutChunkResult,
) -> Bool {
  f_linear_layout_manager_layout_chunk_result__m_ignore_consumed.get_bool(
    self.0,
  )
}

///|
pub fn LinearLayoutManager_LayoutChunkResult::set_m_ignore_consumed(
  self : LinearLayoutManager_LayoutChunkResult,
  value : Bool,
) -> Unit {
  f_linear_layout_manager_layout_chunk_result__m_ignore_consumed.set_bool(
    self.0,
    value,
  )
}

///|
let m_linear_layout_manager_layout_chunk_result__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/LinearLayoutManager$LayoutChunkResult", b"<init>",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/LinearLayoutManager.LayoutChunkResult#LayoutChunkResult()>
pub fn LinearLayoutManager_LayoutChunkResult::new() -> LinearLayoutManager_LayoutChunkResult {
  let made = m_linear_layout_manager_layout_chunk_result__new.invoke_new_0()
  match made {
    Some(obj) => LinearLayoutManager_LayoutChunkResult::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LinearLayoutManager_LayoutChunkResult::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] LinearLayoutManager_LayoutChunkResult::cast(
  obj : T,
) -> LinearLayoutManager_LayoutChunkResult? {
  @JniRuntime.cast(obj.as_jobject())
}
