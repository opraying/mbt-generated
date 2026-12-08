///|
/// A utility class that supports asynchronous content loading.
/// signature: <T:Ljava/lang/Object;>Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/AsyncListUtil>
/// java: androidx.recyclerview.widget.AsyncListUtil
pub struct AsyncListUtil[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for AsyncListUtil[T] with fn as_jobject(self) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for AsyncListUtil[T] with fn from_jobject(
  obj,
) {
  AsyncListUtil(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for AsyncListUtil[T] with fn static_class_name() {
  Some(b"androidx/recyclerview/widget/AsyncListUtil")
}

///|
pub impl[T] Eq for AsyncListUtil[T] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T] Hash for AsyncListUtil[T] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for AsyncListUtil[T] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AsyncListUtil with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AsyncListUtil with Eq::{equal, not_equal}

///|
pub extend AsyncListUtil with Hash::{hash_combine, hash}

///|
pub extend AsyncListUtil with Show::{output, to_string}

///|
pub impl[T] @debug.Debug for AsyncListUtil[T] with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AsyncListUtil",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AsyncListUtil with @debug.Debug::{to_repr}

///|
pub(open) trait IsAsyncListUtil {
  fn as_async_list_util(Self) -> AsyncListUtil[@JniRuntime.JObject]
}

///|
pub impl[T] IsAsyncListUtil for AsyncListUtil[T] with fn as_async_list_util(
  self,
) {
  AsyncListUtil::from_jobject(self.0)
}

///|
pub extend AsyncListUtil with IsAsyncListUtil::{as_async_list_util}

///|
pub impl[T] @JavaLang.IsObject for AsyncListUtil[T] with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AsyncListUtil with @JavaLang.IsObject::{as_object}

///|
let m_async_list_util__get_item : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/AsyncListUtil", b"getItem", b"(I)Ljava/lang/Object;",
  false,
)

///|
/// Returns the data item at the given position or null if it has not been loaded yet.
/// signature: (I)TT;
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/AsyncListUtil#getItem(int)>
pub fn[T : @JniRuntime.JavaObject] AsyncListUtil::get_item(
  self : AsyncListUtil[T],
  position : Int32,
) -> T? {
  let value = m_async_list_util__get_item.invoke_obj_i32(self.0, position)
  match value {
    None => None
    Some(obj) => Some(T::from_jobject(obj))
  }
}

///|
let m_async_list_util__item_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/AsyncListUtil", b"getItemCount", b"()I", false,
)

///|
/// Returns the number of items in the data set.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/AsyncListUtil#getItemCount()>
pub fn[T] AsyncListUtil::item_count(self : AsyncListUtil[T]) -> Int32 {
  let value = m_async_list_util__item_count.invoke_i32_0(self.0)
  value
}

///|
let m_async_list_util__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/AsyncListUtil", b"<init>", b"(Ljava/lang/Class;ILandroidx/recyclerview/widget/AsyncListUtil$DataCallback;Landroidx/recyclerview/widget/AsyncListUtil$ViewCallback;)V",
  false,
)

///|
/// Creates an AsyncListUtil.
/// signature: (Ljava/lang/Class<TT;>;ILandroidx/recyclerview/widget/AsyncListUtil$DataCallback<TT;>;Landroidx/recyclerview/widget/AsyncListUtil$ViewCallback;)V
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/AsyncListUtil#AsyncListUtil(java.lang.Class,%20int,%20androidx.recyclerview.widget.AsyncListUtil.DataCallback,%20androidx.recyclerview.widget.AsyncListUtil.ViewCallback)>
pub fn[
  T,
  T0 : @JavaLang.IsClass,
  T2 : IsAsyncListUtil_DataCallback,
  T3 : IsAsyncListUtil_ViewCallback,
] AsyncListUtil::new(
  klass : T0,
  tile_size : Int32,
  data_callback : T2,
  view_callback : T3,
) -> AsyncListUtil[T] {
  let args = m_async_list_util__new.borrow_args(4)
  let held0 = klass.as_class().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, tile_size)
  let held2 = data_callback.as_async_list_util_data_callback().as_jobject()
  args.set_obj(2, held2)
  let held3 = view_callback.as_async_list_util_view_callback().as_jobject()
  args.set_obj(3, held3)
  let made = m_async_list_util__new.invoke_new(args)
  m_async_list_util__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  match made {
    Some(obj) => AsyncListUtil::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AsyncListUtil::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_async_list_util__on_range_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/AsyncListUtil", b"onRangeChanged", b"()V", false,
)

///|
/// Updates the currently visible item range.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/AsyncListUtil#onRangeChanged()>
pub fn[T] AsyncListUtil::on_range_changed(self : AsyncListUtil[T]) -> Unit {
  m_async_list_util__on_range_changed.invoke_void_0(self.0)
}

///|
let m_async_list_util__refresh : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/AsyncListUtil", b"refresh", b"()V", false,
)

///|
/// Forces reloading the data.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/AsyncListUtil#refresh()>
pub fn[T] AsyncListUtil::refresh(self : AsyncListUtil[T]) -> Unit {
  m_async_list_util__refresh.invoke_void_0(self.0)
}

///|
pub fn[W : @JniRuntime.JavaObject, T] AsyncListUtil::cast(
  obj : W,
) -> AsyncListUtil[T]? {
  @JniRuntime.cast(obj.as_jobject())
}
