///|
/// The callback that links `AsyncListUtil` with the list view.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/AsyncListUtil.ViewCallback>
/// java: androidx.recyclerview.widget.AsyncListUtil$ViewCallback
pub struct AsyncListUtil_ViewCallback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AsyncListUtil_ViewCallback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AsyncListUtil_ViewCallback with fn from_jobject(
  obj,
) {
  AsyncListUtil_ViewCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for AsyncListUtil_ViewCallback with fn static_class_name() {
  Some(b"androidx/recyclerview/widget/AsyncListUtil$ViewCallback")
}

///|
pub impl Eq for AsyncListUtil_ViewCallback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AsyncListUtil_ViewCallback with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AsyncListUtil_ViewCallback with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AsyncListUtil_ViewCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AsyncListUtil_ViewCallback with Eq::{equal, not_equal}

///|
pub extend AsyncListUtil_ViewCallback with Hash::{hash_combine, hash}

///|
pub extend AsyncListUtil_ViewCallback with Show::{output, to_string}

///|
pub impl @debug.Debug for AsyncListUtil_ViewCallback with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AsyncListUtil_ViewCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AsyncListUtil_ViewCallback with @debug.Debug::{to_repr}

///|
pub(open) trait IsAsyncListUtil_ViewCallback {
  fn as_async_list_util_view_callback(Self) -> AsyncListUtil_ViewCallback
}

///|
pub impl IsAsyncListUtil_ViewCallback for AsyncListUtil_ViewCallback with fn as_async_list_util_view_callback(
  self,
) {
  self
}

///|
pub extend AsyncListUtil_ViewCallback with IsAsyncListUtil_ViewCallback::{
  as_async_list_util_view_callback,
}

///|
pub impl @JavaLang.IsObject for AsyncListUtil_ViewCallback with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AsyncListUtil_ViewCallback with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/AsyncListUtil.ViewCallback#HINT_SCROLL_ASC>
pub const AsyncListUtil_ViewCallback_HINT_SCROLL_ASC : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/AsyncListUtil.ViewCallback#HINT_SCROLL_DESC>
pub const AsyncListUtil_ViewCallback_HINT_SCROLL_DESC : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/AsyncListUtil.ViewCallback#HINT_SCROLL_NONE>
pub const AsyncListUtil_ViewCallback_HINT_SCROLL_NONE : Int32 = 0

///|
let m_async_list_util_view_callback__extend_range_into : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/AsyncListUtil$ViewCallback", b"extendRangeInto",
  b"([I[II)V", false,
)

///|
/// Compute a wider range of items that will be loaded for smoother scrolling.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/AsyncListUtil.ViewCallback#extendRangeInto(int[],%20int[],%20int)>
pub fn AsyncListUtil_ViewCallback::extend_range_into(
  self : AsyncListUtil_ViewCallback,
  range : @JniRuntime.JIntArray,
  out_range : @JniRuntime.JIntArray,
  scroll_hint : Int32,
) -> Unit {
  let args = m_async_list_util_view_callback__extend_range_into.borrow_args(3)
  let held0 = range.as_jobject()
  args.set_obj(0, held0)
  let held1 = out_range.as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, scroll_hint)
  m_async_list_util_view_callback__extend_range_into.invoke_void(self.0, args)
  m_async_list_util_view_callback__extend_range_into.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_async_list_util_view_callback__get_item_range_into : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/AsyncListUtil$ViewCallback", b"getItemRangeInto",
  b"([I)V", false,
)

///|
/// Compute the range of visible item positions.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/AsyncListUtil.ViewCallback#getItemRangeInto(int[])>
pub fn AsyncListUtil_ViewCallback::get_item_range_into(
  self : AsyncListUtil_ViewCallback,
  out_range : @JniRuntime.JIntArray,
) -> Unit {
  m_async_list_util_view_callback__get_item_range_into.invoke_void_obj(
    self.0,
    out_range.as_jobject(),
  )
}

///|
let m_async_list_util_view_callback__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/AsyncListUtil$ViewCallback", b"<init>", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/AsyncListUtil.ViewCallback#ViewCallback()>
pub fn AsyncListUtil_ViewCallback::new() -> AsyncListUtil_ViewCallback {
  let made = m_async_list_util_view_callback__new.invoke_new_0()
  match made {
    Some(obj) => AsyncListUtil_ViewCallback::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AsyncListUtil_ViewCallback::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_async_list_util_view_callback__on_data_refresh : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/AsyncListUtil$ViewCallback", b"onDataRefresh", b"()V",
  false,
)

///|
/// Called when the entire data set has changed.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/AsyncListUtil.ViewCallback#onDataRefresh()>
pub fn AsyncListUtil_ViewCallback::on_data_refresh(
  self : AsyncListUtil_ViewCallback,
) -> Unit {
  m_async_list_util_view_callback__on_data_refresh.invoke_void_0(self.0)
}

///|
let m_async_list_util_view_callback__on_item_loaded : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/AsyncListUtil$ViewCallback", b"onItemLoaded", b"(I)V",
  false,
)

///|
/// Called when an item at the given position is loaded.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/AsyncListUtil.ViewCallback#onItemLoaded(int)>
pub fn AsyncListUtil_ViewCallback::on_item_loaded(
  self : AsyncListUtil_ViewCallback,
  position : Int32,
) -> Unit {
  m_async_list_util_view_callback__on_item_loaded.invoke_void_i32(
    self.0,
    position,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] AsyncListUtil_ViewCallback::cast(
  obj : T,
) -> AsyncListUtil_ViewCallback? {
  @JniRuntime.cast(obj.as_jobject())
}
