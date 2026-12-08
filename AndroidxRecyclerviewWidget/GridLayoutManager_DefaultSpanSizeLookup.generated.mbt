///|
/// Default implementation for `SpanSizeLookup`.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/GridLayoutManager.DefaultSpanSizeLookup>
/// java: androidx.recyclerview.widget.GridLayoutManager$DefaultSpanSizeLookup
pub struct GridLayoutManager_DefaultSpanSizeLookup(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for GridLayoutManager_DefaultSpanSizeLookup with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for GridLayoutManager_DefaultSpanSizeLookup with fn from_jobject(
  obj,
) {
  GridLayoutManager_DefaultSpanSizeLookup(obj)
}

///|
pub impl @JniRuntime.JavaObject for GridLayoutManager_DefaultSpanSizeLookup with fn static_class_name() {
  Some(b"androidx/recyclerview/widget/GridLayoutManager$DefaultSpanSizeLookup")
}

///|
pub impl Eq for GridLayoutManager_DefaultSpanSizeLookup with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for GridLayoutManager_DefaultSpanSizeLookup with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for GridLayoutManager_DefaultSpanSizeLookup with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend GridLayoutManager_DefaultSpanSizeLookup with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend GridLayoutManager_DefaultSpanSizeLookup with Eq::{equal, not_equal}

///|
pub extend GridLayoutManager_DefaultSpanSizeLookup with Hash::{
  hash_combine,
  hash,
}

///|
pub extend GridLayoutManager_DefaultSpanSizeLookup with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for GridLayoutManager_DefaultSpanSizeLookup with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "GridLayoutManager_DefaultSpanSizeLookup",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend GridLayoutManager_DefaultSpanSizeLookup with @debug.Debug::{to_repr}

///|
pub(open) trait IsGridLayoutManager_DefaultSpanSizeLookup {
  fn as_grid_layout_manager_default_span_size_lookup(Self) -> GridLayoutManager_DefaultSpanSizeLookup
}

///|
pub impl IsGridLayoutManager_DefaultSpanSizeLookup for GridLayoutManager_DefaultSpanSizeLookup with fn as_grid_layout_manager_default_span_size_lookup(
  self,
) {
  self
}

///|
pub extend GridLayoutManager_DefaultSpanSizeLookup with IsGridLayoutManager_DefaultSpanSizeLookup::{
  as_grid_layout_manager_default_span_size_lookup,
}

///|
pub impl IsGridLayoutManager_SpanSizeLookup for GridLayoutManager_DefaultSpanSizeLookup with fn as_grid_layout_manager_span_size_lookup(
  self,
) {
  GridLayoutManager_SpanSizeLookup::from_jobject(self.0)
}

///|
pub extend GridLayoutManager_DefaultSpanSizeLookup with IsGridLayoutManager_SpanSizeLookup::{
  as_grid_layout_manager_span_size_lookup,
}

///|
pub impl @JavaLang.IsObject for GridLayoutManager_DefaultSpanSizeLookup with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend GridLayoutManager_DefaultSpanSizeLookup with @JavaLang.IsObject::{
  as_object,
}

///|
let m_grid_layout_manager_default_span_size_lookup__get_span_index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/GridLayoutManager$DefaultSpanSizeLookup", b"getSpanIndex",
  b"(II)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/GridLayoutManager.DefaultSpanSizeLookup#getSpanIndex(int,%20int)>
pub fn GridLayoutManager_DefaultSpanSizeLookup::get_span_index(
  self : GridLayoutManager_DefaultSpanSizeLookup,
  position : Int32,
  span_count : Int32,
) -> Int32 {
  let value = m_grid_layout_manager_default_span_size_lookup__get_span_index.invoke_i32_i32_i32(
    self.0,
    position,
    span_count,
  )
  value
}

///|
let m_grid_layout_manager_default_span_size_lookup__get_span_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/GridLayoutManager$DefaultSpanSizeLookup", b"getSpanSize",
  b"(I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/GridLayoutManager.DefaultSpanSizeLookup#getSpanSize(int)>
pub fn GridLayoutManager_DefaultSpanSizeLookup::get_span_size(
  self : GridLayoutManager_DefaultSpanSizeLookup,
  position : Int32,
) -> Int32 {
  let value = m_grid_layout_manager_default_span_size_lookup__get_span_size.invoke_i32_i32(
    self.0,
    position,
  )
  value
}

///|
let m_grid_layout_manager_default_span_size_lookup__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/GridLayoutManager$DefaultSpanSizeLookup", b"<init>",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/GridLayoutManager.DefaultSpanSizeLookup#DefaultSpanSizeLookup()>
pub fn GridLayoutManager_DefaultSpanSizeLookup::new() -> GridLayoutManager_DefaultSpanSizeLookup {
  let made = m_grid_layout_manager_default_span_size_lookup__new.invoke_new_0()
  match made {
    Some(obj) => GridLayoutManager_DefaultSpanSizeLookup::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      GridLayoutManager_DefaultSpanSizeLookup::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] GridLayoutManager_DefaultSpanSizeLookup::cast(
  obj : T,
) -> GridLayoutManager_DefaultSpanSizeLookup? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Sets whether the results of `#getSpanIndex(int, int)` method should be cached or not.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/GridLayoutManager.SpanSizeLookup#setSpanIndexCacheEnabled(boolean)>
pub fn GridLayoutManager_DefaultSpanSizeLookup::set_span_index_cache_enabled(
  self : GridLayoutManager_DefaultSpanSizeLookup,
  cache_span_indices : Bool,
) -> Unit {
  self
  .as_grid_layout_manager_span_size_lookup()
  .set_span_index_cache_enabled(cache_span_indices)
}

///|
/// Sets whether the results of `#getSpanGroupIndex(int, int)` method should be cached or not.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/GridLayoutManager.SpanSizeLookup#setSpanGroupIndexCacheEnabled(boolean)>
pub fn GridLayoutManager_DefaultSpanSizeLookup::set_span_group_index_cache_enabled(
  self : GridLayoutManager_DefaultSpanSizeLookup,
  cache_span_group_indices : Bool,
) -> Unit {
  self
  .as_grid_layout_manager_span_size_lookup()
  .set_span_group_index_cache_enabled(cache_span_group_indices)
}

///|
/// Clears the span index cache.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/GridLayoutManager.SpanSizeLookup#invalidateSpanIndexCache()>
pub fn GridLayoutManager_DefaultSpanSizeLookup::invalidate_span_index_cache(
  self : GridLayoutManager_DefaultSpanSizeLookup,
) -> Unit {
  self.as_grid_layout_manager_span_size_lookup().invalidate_span_index_cache()
}

///|
/// Clears the span group index cache.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/GridLayoutManager.SpanSizeLookup#invalidateSpanGroupIndexCache()>
pub fn GridLayoutManager_DefaultSpanSizeLookup::invalidate_span_group_index_cache(
  self : GridLayoutManager_DefaultSpanSizeLookup,
) -> Unit {
  self
  .as_grid_layout_manager_span_size_lookup()
  .invalidate_span_group_index_cache()
}

///|
/// Returns whether results of `#getSpanIndex(int, int)` method are cached or not.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/GridLayoutManager.SpanSizeLookup#isSpanIndexCacheEnabled()>
pub fn GridLayoutManager_DefaultSpanSizeLookup::is_span_index_cache_enabled(
  self : GridLayoutManager_DefaultSpanSizeLookup,
) -> Bool {
  self.as_grid_layout_manager_span_size_lookup().is_span_index_cache_enabled()
}

///|
/// Returns whether results of `#getSpanGroupIndex(int, int)` method are cached or not.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/GridLayoutManager.SpanSizeLookup#isSpanGroupIndexCacheEnabled()>
pub fn GridLayoutManager_DefaultSpanSizeLookup::is_span_group_index_cache_enabled(
  self : GridLayoutManager_DefaultSpanSizeLookup,
) -> Bool {
  self
  .as_grid_layout_manager_span_size_lookup()
  .is_span_group_index_cache_enabled()
}

///|
/// Returns the index of the group this position belongs.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/GridLayoutManager.SpanSizeLookup#getSpanGroupIndex(int,%20int)>
pub fn GridLayoutManager_DefaultSpanSizeLookup::get_span_group_index(
  self : GridLayoutManager_DefaultSpanSizeLookup,
  adapter_position : Int32,
  span_count : Int32,
) -> Int32 {
  self
  .as_grid_layout_manager_span_size_lookup()
  .get_span_group_index(adapter_position, span_count)
}
