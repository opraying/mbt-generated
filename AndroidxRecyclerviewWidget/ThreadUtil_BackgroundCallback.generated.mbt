///|
/// signature: <T:Ljava/lang/Object;>Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ThreadUtil.BackgroundCallback>
/// java: androidx.recyclerview.widget.ThreadUtil$BackgroundCallback
pub struct ThreadUtil_BackgroundCallback[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for ThreadUtil_BackgroundCallback[T] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for ThreadUtil_BackgroundCallback[T] with fn from_jobject(
  obj,
) {
  ThreadUtil_BackgroundCallback(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for ThreadUtil_BackgroundCallback[T] with fn static_class_name() {
  Some(b"androidx/recyclerview/widget/ThreadUtil$BackgroundCallback")
}

///|
pub impl[T] Eq for ThreadUtil_BackgroundCallback[T] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T] Hash for ThreadUtil_BackgroundCallback[T] with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for ThreadUtil_BackgroundCallback[T] with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ThreadUtil_BackgroundCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ThreadUtil_BackgroundCallback with Eq::{equal, not_equal}

///|
pub extend ThreadUtil_BackgroundCallback with Hash::{hash_combine, hash}

///|
pub extend ThreadUtil_BackgroundCallback with Show::{output, to_string}

///|
pub impl[T] @debug.Debug for ThreadUtil_BackgroundCallback[T] with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ThreadUtil_BackgroundCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ThreadUtil_BackgroundCallback with @debug.Debug::{to_repr}

///|
pub(open) trait IsThreadUtil_BackgroundCallback {
  fn as_thread_util_background_callback(Self) -> ThreadUtil_BackgroundCallback[
    @JniRuntime.JObject,
  ]
}

///|
pub impl[T] IsThreadUtil_BackgroundCallback for ThreadUtil_BackgroundCallback[T] with fn as_thread_util_background_callback(
  self,
) {
  ThreadUtil_BackgroundCallback::from_jobject(self.0)
}

///|
pub extend ThreadUtil_BackgroundCallback with IsThreadUtil_BackgroundCallback::{
  as_thread_util_background_callback,
}

///|
pub impl[T] @JavaLang.IsObject for ThreadUtil_BackgroundCallback[T] with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ThreadUtil_BackgroundCallback with @JavaLang.IsObject::{as_object}

///|
let m_thread_util_background_callback__load_tile : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/ThreadUtil$BackgroundCallback", b"loadTile", b"(II)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ThreadUtil.BackgroundCallback#loadTile(int,%20int)>
pub fn[T] ThreadUtil_BackgroundCallback::load_tile(
  self : ThreadUtil_BackgroundCallback[T],
  position : Int32,
  scroll_hint : Int32,
) -> Unit {
  m_thread_util_background_callback__load_tile.invoke_void_i32_i32(
    self.0,
    position,
    scroll_hint,
  )
}

///|
let m_thread_util_background_callback__recycle_tile : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/ThreadUtil$BackgroundCallback", b"recycleTile",
  b"(Landroidx/recyclerview/widget/TileList$Tile;)V", false,
)

///|
/// signature: (Landroidx/recyclerview/widget/TileList$Tile<TT;>;)V
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ThreadUtil.BackgroundCallback#recycleTile(androidx.recyclerview.widget.TileList.Tile)>
pub fn[T, W : IsTileList_Tile] ThreadUtil_BackgroundCallback::recycle_tile(
  self : ThreadUtil_BackgroundCallback[T],
  tile : W,
) -> Unit {
  m_thread_util_background_callback__recycle_tile.invoke_void_obj(
    self.0,
    tile.as_tile_list_tile().as_jobject(),
  )
}

///|
let m_thread_util_background_callback__refresh : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/ThreadUtil$BackgroundCallback", b"refresh", b"(I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ThreadUtil.BackgroundCallback#refresh(int)>
pub fn[T] ThreadUtil_BackgroundCallback::refresh(
  self : ThreadUtil_BackgroundCallback[T],
  generation : Int32,
) -> Unit {
  m_thread_util_background_callback__refresh.invoke_void_i32(self.0, generation)
}

///|
let m_thread_util_background_callback__update_range : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/ThreadUtil$BackgroundCallback", b"updateRange",
  b"(IIIII)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ThreadUtil.BackgroundCallback#updateRange(int,%20int,%20int,%20int,%20int)>
pub fn[T] ThreadUtil_BackgroundCallback::update_range(
  self : ThreadUtil_BackgroundCallback[T],
  range_start : Int32,
  range_end : Int32,
  ext_range_start : Int32,
  ext_range_end : Int32,
  scroll_hint : Int32,
) -> Unit {
  let args = m_thread_util_background_callback__update_range.borrow_args(5)
  args.set_i32(0, range_start)
  args.set_i32(1, range_end)
  args.set_i32(2, ext_range_start)
  args.set_i32(3, ext_range_end)
  args.set_i32(4, scroll_hint)
  m_thread_util_background_callback__update_range.invoke_void(self.0, args)
  m_thread_util_background_callback__update_range.release_args()
}

///|
pub fn[W : @JniRuntime.JavaObject, T] ThreadUtil_BackgroundCallback::cast(
  obj : W,
) -> ThreadUtil_BackgroundCallback[T]? {
  @JniRuntime.cast(obj.as_jobject())
}
