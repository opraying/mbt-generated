///|
/// signature: <T:Ljava/lang/Object;>Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ThreadUtil.MainThreadCallback>
/// java: androidx.recyclerview.widget.ThreadUtil$MainThreadCallback
pub struct ThreadUtil_MainThreadCallback[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for ThreadUtil_MainThreadCallback[T] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for ThreadUtil_MainThreadCallback[T] with fn from_jobject(
  obj,
) {
  ThreadUtil_MainThreadCallback(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for ThreadUtil_MainThreadCallback[T] with fn static_class_name() {
  Some(b"androidx/recyclerview/widget/ThreadUtil$MainThreadCallback")
}

///|
pub impl[T] Eq for ThreadUtil_MainThreadCallback[T] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T] Hash for ThreadUtil_MainThreadCallback[T] with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for ThreadUtil_MainThreadCallback[T] with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ThreadUtil_MainThreadCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ThreadUtil_MainThreadCallback with Eq::{equal, not_equal}

///|
pub extend ThreadUtil_MainThreadCallback with Hash::{hash_combine, hash}

///|
pub extend ThreadUtil_MainThreadCallback with Show::{output, to_string}

///|
pub impl[T] @debug.Debug for ThreadUtil_MainThreadCallback[T] with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ThreadUtil_MainThreadCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ThreadUtil_MainThreadCallback with @debug.Debug::{to_repr}

///|
pub(open) trait IsThreadUtil_MainThreadCallback {
  fn as_thread_util_main_thread_callback(Self) -> ThreadUtil_MainThreadCallback[
    @JniRuntime.JObject,
  ]
}

///|
pub impl[T] IsThreadUtil_MainThreadCallback for ThreadUtil_MainThreadCallback[T] with fn as_thread_util_main_thread_callback(
  self,
) {
  ThreadUtil_MainThreadCallback::from_jobject(self.0)
}

///|
pub extend ThreadUtil_MainThreadCallback with IsThreadUtil_MainThreadCallback::{
  as_thread_util_main_thread_callback,
}

///|
pub impl[T] @JavaLang.IsObject for ThreadUtil_MainThreadCallback[T] with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ThreadUtil_MainThreadCallback with @JavaLang.IsObject::{as_object}

///|
let m_thread_util_main_thread_callback__add_tile : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/ThreadUtil$MainThreadCallback", b"addTile", b"(ILandroidx/recyclerview/widget/TileList$Tile;)V",
  false,
)

///|
/// signature: (ILandroidx/recyclerview/widget/TileList$Tile<TT;>;)V
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ThreadUtil.MainThreadCallback#addTile(int,%20androidx.recyclerview.widget.TileList.Tile)>
pub fn[T, W : IsTileList_Tile] ThreadUtil_MainThreadCallback::add_tile(
  self : ThreadUtil_MainThreadCallback[T],
  generation : Int32,
  tile : W,
) -> Unit {
  m_thread_util_main_thread_callback__add_tile.invoke_void_i32_obj(
    self.0,
    generation,
    tile.as_tile_list_tile().as_jobject(),
  )
}

///|
let m_thread_util_main_thread_callback__remove_tile : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/ThreadUtil$MainThreadCallback", b"removeTile", b"(II)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ThreadUtil.MainThreadCallback#removeTile(int,%20int)>
pub fn[T] ThreadUtil_MainThreadCallback::remove_tile(
  self : ThreadUtil_MainThreadCallback[T],
  generation : Int32,
  position : Int32,
) -> Unit {
  m_thread_util_main_thread_callback__remove_tile.invoke_void_i32_i32(
    self.0,
    generation,
    position,
  )
}

///|
let m_thread_util_main_thread_callback__update_item_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/ThreadUtil$MainThreadCallback", b"updateItemCount",
  b"(II)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ThreadUtil.MainThreadCallback#updateItemCount(int,%20int)>
pub fn[T] ThreadUtil_MainThreadCallback::update_item_count(
  self : ThreadUtil_MainThreadCallback[T],
  generation : Int32,
  item_count : Int32,
) -> Unit {
  m_thread_util_main_thread_callback__update_item_count.invoke_void_i32_i32(
    self.0,
    generation,
    item_count,
  )
}

///|
pub fn[W : @JniRuntime.JavaObject, T] ThreadUtil_MainThreadCallback::cast(
  obj : W,
) -> ThreadUtil_MainThreadCallback[T]? {
  @JniRuntime.cast(obj.as_jobject())
}
