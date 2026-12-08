///|
/// Interface for LayoutManagers to request items to be prefetched, based on position, with specified distance from viewport, which indicates priority.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager.LayoutPrefetchRegistry>
/// java: androidx.recyclerview.widget.RecyclerView$LayoutManager$LayoutPrefetchRegistry
pub struct RecyclerView_LayoutManager_LayoutPrefetchRegistry(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for RecyclerView_LayoutManager_LayoutPrefetchRegistry with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RecyclerView_LayoutManager_LayoutPrefetchRegistry with fn from_jobject(
  obj,
) {
  RecyclerView_LayoutManager_LayoutPrefetchRegistry(obj)
}

///|
pub impl @JniRuntime.JavaObject for RecyclerView_LayoutManager_LayoutPrefetchRegistry with fn static_class_name() {
  Some(
    b"androidx/recyclerview/widget/RecyclerView$LayoutManager$LayoutPrefetchRegistry",
  )
}

///|
pub impl Eq for RecyclerView_LayoutManager_LayoutPrefetchRegistry with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for RecyclerView_LayoutManager_LayoutPrefetchRegistry with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RecyclerView_LayoutManager_LayoutPrefetchRegistry with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RecyclerView_LayoutManager_LayoutPrefetchRegistry with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RecyclerView_LayoutManager_LayoutPrefetchRegistry with Eq::{
  equal,
  not_equal,
}

///|
pub extend RecyclerView_LayoutManager_LayoutPrefetchRegistry with Hash::{
  hash_combine,
  hash,
}

///|
pub extend RecyclerView_LayoutManager_LayoutPrefetchRegistry with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for RecyclerView_LayoutManager_LayoutPrefetchRegistry with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "RecyclerView_LayoutManager_LayoutPrefetchRegistry",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RecyclerView_LayoutManager_LayoutPrefetchRegistry with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsRecyclerView_LayoutManager_LayoutPrefetchRegistry {
  fn as_recycler_view_layout_manager_layout_prefetch_registry(Self) -> RecyclerView_LayoutManager_LayoutPrefetchRegistry
}

///|
pub impl IsRecyclerView_LayoutManager_LayoutPrefetchRegistry for RecyclerView_LayoutManager_LayoutPrefetchRegistry with fn as_recycler_view_layout_manager_layout_prefetch_registry(
  self,
) {
  self
}

///|
pub extend RecyclerView_LayoutManager_LayoutPrefetchRegistry with IsRecyclerView_LayoutManager_LayoutPrefetchRegistry::{
  as_recycler_view_layout_manager_layout_prefetch_registry,
}

///|
pub impl @JavaLang.IsObject for RecyclerView_LayoutManager_LayoutPrefetchRegistry with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RecyclerView_LayoutManager_LayoutPrefetchRegistry with @JavaLang.IsObject::{
  as_object,
}

///|
let m_recycler_view_layout_manager_layout_prefetch_registry__add_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$LayoutManager$LayoutPrefetchRegistry",
  b"addPosition", b"(II)V", false,
)

///|
/// Requests an an item to be prefetched, based on position, with a specified distance, indicating priority.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutManager.LayoutPrefetchRegistry#addPosition(int,%20int)>
pub fn RecyclerView_LayoutManager_LayoutPrefetchRegistry::add_position(
  self : RecyclerView_LayoutManager_LayoutPrefetchRegistry,
  layout_position : Int32,
  pixel_distance : Int32,
) -> Unit {
  m_recycler_view_layout_manager_layout_prefetch_registry__add_position.invoke_void_i32_i32(
    self.0,
    layout_position,
    pixel_distance,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] RecyclerView_LayoutManager_LayoutPrefetchRegistry::cast(
  obj : T,
) -> RecyclerView_LayoutManager_LayoutPrefetchRegistry? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.recyclerview.widget.RecyclerView$LayoutManager$LayoutPrefetchRegistry.addPosition`.
pub fn RecyclerView_LayoutManager_LayoutPrefetchRegistry::implement(
  add_position : (Int32, Int32) -> Unit raise?,
) -> RecyclerView_LayoutManager_LayoutPrefetchRegistry raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [
      b"androidx/recyclerview/widget/RecyclerView$LayoutManager$LayoutPrefetchRegistry",
    ],
    (__sig, __args) => {
      if __sig == "addPosition(II)V" && __args.length() >= 2 {
        let __a0 = @JniRuntime.unbox_int(__args[0])
        let __a1 = @JniRuntime.unbox_int(__args[1])
        add_position(__a0, __a1)
        None
      } else {
        None
      }
    },
  )
  RecyclerView_LayoutManager_LayoutPrefetchRegistry::from_jobject(__proxy)
}
