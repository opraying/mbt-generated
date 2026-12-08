///|
/// Callback for calculating the diff between two non-null items in a list.
/// signature: <T:Ljava/lang/Object;>Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/DiffUtil.ItemCallback>
/// java: androidx.recyclerview.widget.DiffUtil$ItemCallback
pub struct DiffUtil_ItemCallback[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for DiffUtil_ItemCallback[T] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for DiffUtil_ItemCallback[T] with fn from_jobject(
  obj,
) {
  DiffUtil_ItemCallback(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for DiffUtil_ItemCallback[T] with fn static_class_name() {
  Some(b"androidx/recyclerview/widget/DiffUtil$ItemCallback")
}

///|
pub impl[T] Eq for DiffUtil_ItemCallback[T] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T] Hash for DiffUtil_ItemCallback[T] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for DiffUtil_ItemCallback[T] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DiffUtil_ItemCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DiffUtil_ItemCallback with Eq::{equal, not_equal}

///|
pub extend DiffUtil_ItemCallback with Hash::{hash_combine, hash}

///|
pub extend DiffUtil_ItemCallback with Show::{output, to_string}

///|
pub impl[T] @debug.Debug for DiffUtil_ItemCallback[T] with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DiffUtil_ItemCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DiffUtil_ItemCallback with @debug.Debug::{to_repr}

///|
pub(open) trait IsDiffUtil_ItemCallback {
  fn as_diff_util_item_callback(Self) -> DiffUtil_ItemCallback[
    @JniRuntime.JObject,
  ]
}

///|
pub impl[T] IsDiffUtil_ItemCallback for DiffUtil_ItemCallback[T] with fn as_diff_util_item_callback(
  self,
) {
  DiffUtil_ItemCallback::from_jobject(self.0)
}

///|
pub extend DiffUtil_ItemCallback with IsDiffUtil_ItemCallback::{
  as_diff_util_item_callback,
}

///|
pub impl[T] @JavaLang.IsObject for DiffUtil_ItemCallback[T] with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DiffUtil_ItemCallback with @JavaLang.IsObject::{as_object}

///|
let m_diff_util_item_callback__are_contents_the_same : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/DiffUtil$ItemCallback", b"areContentsTheSame", b"(Ljava/lang/Object;Ljava/lang/Object;)Z",
  false,
)

///|
/// Called to check whether two items have the same data.
/// signature: (TT;TT;)Z
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/DiffUtil.ItemCallback#areContentsTheSame(java.lang.Object,%20java.lang.Object)>
pub fn[T : @JniRuntime.JavaObject] DiffUtil_ItemCallback::are_contents_the_same(
  self : DiffUtil_ItemCallback[T],
  old_item : T,
  new_item : T,
) -> Bool {
  let args = m_diff_util_item_callback__are_contents_the_same.borrow_args(2)
  let held0 = old_item.as_jobject()
  args.set_obj(0, held0)
  let held1 = new_item.as_jobject()
  args.set_obj(1, held1)
  let value = m_diff_util_item_callback__are_contents_the_same.invoke_bool(
    self.0,
    args,
  )
  m_diff_util_item_callback__are_contents_the_same.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_diff_util_item_callback__are_items_the_same : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/DiffUtil$ItemCallback", b"areItemsTheSame", b"(Ljava/lang/Object;Ljava/lang/Object;)Z",
  false,
)

///|
/// Called to check whether two objects represent the same item.
/// signature: (TT;TT;)Z
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/DiffUtil.ItemCallback#areItemsTheSame(java.lang.Object,%20java.lang.Object)>
pub fn[T : @JniRuntime.JavaObject] DiffUtil_ItemCallback::are_items_the_same(
  self : DiffUtil_ItemCallback[T],
  old_item : T,
  new_item : T,
) -> Bool {
  let args = m_diff_util_item_callback__are_items_the_same.borrow_args(2)
  let held0 = old_item.as_jobject()
  args.set_obj(0, held0)
  let held1 = new_item.as_jobject()
  args.set_obj(1, held1)
  let value = m_diff_util_item_callback__are_items_the_same.invoke_bool(
    self.0,
    args,
  )
  m_diff_util_item_callback__are_items_the_same.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_diff_util_item_callback__get_change_payload : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/DiffUtil$ItemCallback", b"getChangePayload", b"(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;",
  false,
)

///|
/// When `#areItemsTheSame(T, T)` returns `true` for two items and `#areContentsTheSame(T, T)` returns false for them, this method is called to get a payload about the change.
/// signature: (TT;TT;)Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/DiffUtil.ItemCallback#getChangePayload(java.lang.Object,%20java.lang.Object)>
pub fn[T : @JniRuntime.JavaObject] DiffUtil_ItemCallback::get_change_payload(
  self : DiffUtil_ItemCallback[T],
  old_item : T,
  new_item : T,
) -> @JavaLang.Object? {
  let value = m_diff_util_item_callback__get_change_payload.invoke_obj_obj_obj(
    self.0,
    old_item.as_jobject(),
    new_item.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_diff_util_item_callback__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/DiffUtil$ItemCallback", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/DiffUtil.ItemCallback#ItemCallback()>
pub fn[T] DiffUtil_ItemCallback::new() -> DiffUtil_ItemCallback[T] {
  let made = m_diff_util_item_callback__new.invoke_new_0()
  match made {
    Some(obj) => DiffUtil_ItemCallback::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DiffUtil_ItemCallback::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[W : @JniRuntime.JavaObject, T] DiffUtil_ItemCallback::cast(
  obj : W,
) -> DiffUtil_ItemCallback[T]? {
  @JniRuntime.cast(obj.as_jobject())
}
