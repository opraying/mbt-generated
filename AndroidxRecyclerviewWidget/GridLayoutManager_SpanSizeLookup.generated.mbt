///|
/// A helper class to provide the number of spans each item occupies.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/GridLayoutManager.SpanSizeLookup>
/// java: androidx.recyclerview.widget.GridLayoutManager$SpanSizeLookup
pub struct GridLayoutManager_SpanSizeLookup(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for GridLayoutManager_SpanSizeLookup with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for GridLayoutManager_SpanSizeLookup with fn from_jobject(
  obj,
) {
  GridLayoutManager_SpanSizeLookup(obj)
}

///|
pub impl @JniRuntime.JavaObject for GridLayoutManager_SpanSizeLookup with fn static_class_name() {
  Some(b"androidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup")
}

///|
pub impl Eq for GridLayoutManager_SpanSizeLookup with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for GridLayoutManager_SpanSizeLookup with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for GridLayoutManager_SpanSizeLookup with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend GridLayoutManager_SpanSizeLookup with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend GridLayoutManager_SpanSizeLookup with Eq::{equal, not_equal}

///|
pub extend GridLayoutManager_SpanSizeLookup with Hash::{hash_combine, hash}

///|
pub extend GridLayoutManager_SpanSizeLookup with Show::{output, to_string}

///|
pub impl @debug.Debug for GridLayoutManager_SpanSizeLookup with fn to_repr(self) {
  @debug.Repr::opaque_(
    "GridLayoutManager_SpanSizeLookup",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend GridLayoutManager_SpanSizeLookup with @debug.Debug::{to_repr}

///|
pub(open) trait IsGridLayoutManager_SpanSizeLookup {
  fn as_grid_layout_manager_span_size_lookup(Self) -> GridLayoutManager_SpanSizeLookup
}

///|
pub impl IsGridLayoutManager_SpanSizeLookup for GridLayoutManager_SpanSizeLookup with fn as_grid_layout_manager_span_size_lookup(
  self,
) {
  self
}

///|
pub extend GridLayoutManager_SpanSizeLookup with IsGridLayoutManager_SpanSizeLookup::{
  as_grid_layout_manager_span_size_lookup,
}

///|
pub impl @JavaLang.IsObject for GridLayoutManager_SpanSizeLookup with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend GridLayoutManager_SpanSizeLookup with @JavaLang.IsObject::{as_object}

///|
let m_grid_layout_manager_span_size_lookup__get_span_group_index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup", b"getSpanGroupIndex",
  b"(II)I", false,
)

///|
/// Returns the index of the group this position belongs.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/GridLayoutManager.SpanSizeLookup#getSpanGroupIndex(int,%20int)>
pub fn GridLayoutManager_SpanSizeLookup::get_span_group_index(
  self : GridLayoutManager_SpanSizeLookup,
  adapter_position : Int32,
  span_count : Int32,
) -> Int32 {
  let value = m_grid_layout_manager_span_size_lookup__get_span_group_index.invoke_i32_i32_i32(
    self.0,
    adapter_position,
    span_count,
  )
  value
}

///|
let m_grid_layout_manager_span_size_lookup__get_span_index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup", b"getSpanIndex",
  b"(II)I", false,
)

///|
/// Returns the final span index of the provided position.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/GridLayoutManager.SpanSizeLookup#getSpanIndex(int,%20int)>
pub fn GridLayoutManager_SpanSizeLookup::get_span_index(
  self : GridLayoutManager_SpanSizeLookup,
  position : Int32,
  span_count : Int32,
) -> Int32 {
  let value = m_grid_layout_manager_span_size_lookup__get_span_index.invoke_i32_i32_i32(
    self.0,
    position,
    span_count,
  )
  value
}

///|
let m_grid_layout_manager_span_size_lookup__get_span_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup", b"getSpanSize",
  b"(I)I", false,
)

///|
/// Returns the number of span occupied by the item at position.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/GridLayoutManager.SpanSizeLookup#getSpanSize(int)>
pub fn GridLayoutManager_SpanSizeLookup::get_span_size(
  self : GridLayoutManager_SpanSizeLookup,
  position : Int32,
) -> Int32 {
  let value = m_grid_layout_manager_span_size_lookup__get_span_size.invoke_i32_i32(
    self.0,
    position,
  )
  value
}

///|
let m_grid_layout_manager_span_size_lookup__invalidate_span_group_index_cache : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup", b"invalidateSpanGroupIndexCache",
  b"()V", false,
)

///|
/// Clears the span group index cache.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/GridLayoutManager.SpanSizeLookup#invalidateSpanGroupIndexCache()>
pub fn GridLayoutManager_SpanSizeLookup::invalidate_span_group_index_cache(
  self : GridLayoutManager_SpanSizeLookup,
) -> Unit {
  m_grid_layout_manager_span_size_lookup__invalidate_span_group_index_cache.invoke_void_0(
    self.0,
  )
}

///|
let m_grid_layout_manager_span_size_lookup__invalidate_span_index_cache : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup", b"invalidateSpanIndexCache",
  b"()V", false,
)

///|
/// Clears the span index cache.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/GridLayoutManager.SpanSizeLookup#invalidateSpanIndexCache()>
pub fn GridLayoutManager_SpanSizeLookup::invalidate_span_index_cache(
  self : GridLayoutManager_SpanSizeLookup,
) -> Unit {
  m_grid_layout_manager_span_size_lookup__invalidate_span_index_cache.invoke_void_0(
    self.0,
  )
}

///|
let m_grid_layout_manager_span_size_lookup__is_span_group_index_cache_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup", b"isSpanGroupIndexCacheEnabled",
  b"()Z", false,
)

///|
/// Returns whether results of `#getSpanGroupIndex(int, int)` method are cached or not.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/GridLayoutManager.SpanSizeLookup#isSpanGroupIndexCacheEnabled()>
pub fn GridLayoutManager_SpanSizeLookup::is_span_group_index_cache_enabled(
  self : GridLayoutManager_SpanSizeLookup,
) -> Bool {
  let value = m_grid_layout_manager_span_size_lookup__is_span_group_index_cache_enabled.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_grid_layout_manager_span_size_lookup__is_span_index_cache_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup", b"isSpanIndexCacheEnabled",
  b"()Z", false,
)

///|
/// Returns whether results of `#getSpanIndex(int, int)` method are cached or not.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/GridLayoutManager.SpanSizeLookup#isSpanIndexCacheEnabled()>
pub fn GridLayoutManager_SpanSizeLookup::is_span_index_cache_enabled(
  self : GridLayoutManager_SpanSizeLookup,
) -> Bool {
  let value = m_grid_layout_manager_span_size_lookup__is_span_index_cache_enabled.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_grid_layout_manager_span_size_lookup__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup", b"<init>", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/GridLayoutManager.SpanSizeLookup#SpanSizeLookup()>
pub fn GridLayoutManager_SpanSizeLookup::new() -> GridLayoutManager_SpanSizeLookup {
  let made = m_grid_layout_manager_span_size_lookup__new.invoke_new_0()
  match made {
    Some(obj) => GridLayoutManager_SpanSizeLookup::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      GridLayoutManager_SpanSizeLookup::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_grid_layout_manager_span_size_lookup__set_span_group_index_cache_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup", b"setSpanGroupIndexCacheEnabled",
  b"(Z)V", false,
)

///|
/// Sets whether the results of `#getSpanGroupIndex(int, int)` method should be cached or not.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/GridLayoutManager.SpanSizeLookup#setSpanGroupIndexCacheEnabled(boolean)>
pub fn GridLayoutManager_SpanSizeLookup::set_span_group_index_cache_enabled(
  self : GridLayoutManager_SpanSizeLookup,
  cache_span_group_indices : Bool,
) -> Unit {
  m_grid_layout_manager_span_size_lookup__set_span_group_index_cache_enabled.invoke_void_bool(
    self.0,
    cache_span_group_indices,
  )
}

///|
let m_grid_layout_manager_span_size_lookup__set_span_index_cache_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup", b"setSpanIndexCacheEnabled",
  b"(Z)V", false,
)

///|
/// Sets whether the results of `#getSpanIndex(int, int)` method should be cached or not.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/GridLayoutManager.SpanSizeLookup#setSpanIndexCacheEnabled(boolean)>
pub fn GridLayoutManager_SpanSizeLookup::set_span_index_cache_enabled(
  self : GridLayoutManager_SpanSizeLookup,
  cache_span_indices : Bool,
) -> Unit {
  m_grid_layout_manager_span_size_lookup__set_span_index_cache_enabled.invoke_void_bool(
    self.0,
    cache_span_indices,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] GridLayoutManager_SpanSizeLookup::cast(
  obj : T,
) -> GridLayoutManager_SpanSizeLookup? {
  @JniRuntime.cast(obj.as_jobject())
}
