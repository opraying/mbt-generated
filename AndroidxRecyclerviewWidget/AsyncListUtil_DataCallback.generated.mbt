///|
/// The callback that provides data access for `AsyncListUtil`.
/// signature: <T:Ljava/lang/Object;>Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/AsyncListUtil.DataCallback>
/// java: androidx.recyclerview.widget.AsyncListUtil$DataCallback
pub struct AsyncListUtil_DataCallback[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for AsyncListUtil_DataCallback[T] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for AsyncListUtil_DataCallback[T] with fn from_jobject(
  obj,
) {
  AsyncListUtil_DataCallback(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for AsyncListUtil_DataCallback[T] with fn static_class_name() {
  Some(b"androidx/recyclerview/widget/AsyncListUtil$DataCallback")
}

///|
pub impl[T] Eq for AsyncListUtil_DataCallback[T] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T] Hash for AsyncListUtil_DataCallback[T] with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for AsyncListUtil_DataCallback[T] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AsyncListUtil_DataCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AsyncListUtil_DataCallback with Eq::{equal, not_equal}

///|
pub extend AsyncListUtil_DataCallback with Hash::{hash_combine, hash}

///|
pub extend AsyncListUtil_DataCallback with Show::{output, to_string}

///|
pub impl[T] @debug.Debug for AsyncListUtil_DataCallback[T] with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AsyncListUtil_DataCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AsyncListUtil_DataCallback with @debug.Debug::{to_repr}

///|
pub(open) trait IsAsyncListUtil_DataCallback {
  fn as_async_list_util_data_callback(Self) -> AsyncListUtil_DataCallback[
    @JniRuntime.JObject,
  ]
}

///|
pub impl[T] IsAsyncListUtil_DataCallback for AsyncListUtil_DataCallback[T] with fn as_async_list_util_data_callback(
  self,
) {
  AsyncListUtil_DataCallback::from_jobject(self.0)
}

///|
pub extend AsyncListUtil_DataCallback with IsAsyncListUtil_DataCallback::{
  as_async_list_util_data_callback,
}

///|
pub impl[T] @JavaLang.IsObject for AsyncListUtil_DataCallback[T] with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AsyncListUtil_DataCallback with @JavaLang.IsObject::{as_object}

///|
let m_async_list_util_data_callback__fill_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/AsyncListUtil$DataCallback", b"fillData", b"([Ljava/lang/Object;II)V",
  false,
)

///|
/// Fill the given tile.
/// signature: ([TT;II)V
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/AsyncListUtil.DataCallback#fillData(java.lang.Object[],%20int,%20int)>
pub fn[T] AsyncListUtil_DataCallback::fill_data(
  self : AsyncListUtil_DataCallback[T],
  data : @JniRuntime.JObjectArray[@JavaLang.Object],
  start_position : Int32,
  item_count : Int32,
) -> Unit {
  m_async_list_util_data_callback__fill_data.invoke_void_obj_i32_i32(
    self.0,
    data.as_jobject(),
    start_position,
    item_count,
  )
}

///|
let m_async_list_util_data_callback__max_cached_tiles : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/AsyncListUtil$DataCallback", b"getMaxCachedTiles",
  b"()I", false,
)

///|
/// Returns tile cache size limit (in tiles).
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/AsyncListUtil.DataCallback#getMaxCachedTiles()>
pub fn[T] AsyncListUtil_DataCallback::max_cached_tiles(
  self : AsyncListUtil_DataCallback[T],
) -> Int32 {
  let value = m_async_list_util_data_callback__max_cached_tiles.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_async_list_util_data_callback__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/AsyncListUtil$DataCallback", b"<init>", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/AsyncListUtil.DataCallback#DataCallback()>
pub fn[T] AsyncListUtil_DataCallback::new() -> AsyncListUtil_DataCallback[T] {
  let made = m_async_list_util_data_callback__new.invoke_new_0()
  match made {
    Some(obj) => AsyncListUtil_DataCallback::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AsyncListUtil_DataCallback::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_async_list_util_data_callback__recycle_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/AsyncListUtil$DataCallback", b"recycleData", b"([Ljava/lang/Object;I)V",
  false,
)

///|
/// Recycle the objects created in `#fillData` if necessary.
/// signature: ([TT;I)V
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/AsyncListUtil.DataCallback#recycleData(java.lang.Object[],%20int)>
pub fn[T] AsyncListUtil_DataCallback::recycle_data(
  self : AsyncListUtil_DataCallback[T],
  data : @JniRuntime.JObjectArray[@JavaLang.Object],
  item_count : Int32,
) -> Unit {
  m_async_list_util_data_callback__recycle_data.invoke_void_obj_i32(
    self.0,
    data.as_jobject(),
    item_count,
  )
}

///|
let m_async_list_util_data_callback__refresh_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/AsyncListUtil$DataCallback", b"refreshData", b"()I",
  false,
)

///|
/// Refresh the data set and return the new data item count.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/AsyncListUtil.DataCallback#refreshData()>
pub fn[T] AsyncListUtil_DataCallback::refresh_data(
  self : AsyncListUtil_DataCallback[T],
) -> Int32 {
  let value = m_async_list_util_data_callback__refresh_data.invoke_i32_0(self.0)
  value
}

///|
pub fn[W : @JniRuntime.JavaObject, T] AsyncListUtil_DataCallback::cast(
  obj : W,
) -> AsyncListUtil_DataCallback[T]? {
  @JniRuntime.cast(obj.as_jobject())
}
