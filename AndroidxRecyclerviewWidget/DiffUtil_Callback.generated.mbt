///|
/// A Callback class used by DiffUtil while calculating the diff between two lists.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/DiffUtil.Callback>
/// java: androidx.recyclerview.widget.DiffUtil$Callback
pub struct DiffUtil_Callback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DiffUtil_Callback with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DiffUtil_Callback with fn from_jobject(obj) {
  DiffUtil_Callback(obj)
}

///|
pub impl @JniRuntime.JavaObject for DiffUtil_Callback with fn static_class_name() {
  Some(b"androidx/recyclerview/widget/DiffUtil$Callback")
}

///|
pub impl Eq for DiffUtil_Callback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DiffUtil_Callback with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DiffUtil_Callback with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DiffUtil_Callback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DiffUtil_Callback with Eq::{equal, not_equal}

///|
pub extend DiffUtil_Callback with Hash::{hash_combine, hash}

///|
pub extend DiffUtil_Callback with Show::{output, to_string}

///|
pub impl @debug.Debug for DiffUtil_Callback with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DiffUtil_Callback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DiffUtil_Callback with @debug.Debug::{to_repr}

///|
pub(open) trait IsDiffUtil_Callback {
  fn as_diff_util_callback(Self) -> DiffUtil_Callback
}

///|
pub impl IsDiffUtil_Callback for DiffUtil_Callback with fn as_diff_util_callback(
  self,
) {
  self
}

///|
pub extend DiffUtil_Callback with IsDiffUtil_Callback::{as_diff_util_callback}

///|
pub impl @JavaLang.IsObject for DiffUtil_Callback with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DiffUtil_Callback with @JavaLang.IsObject::{as_object}

///|
let m_diff_util_callback__are_contents_the_same : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/DiffUtil$Callback", b"areContentsTheSame", b"(II)Z",
  false,
)

///|
/// Called by the DiffUtil when it wants to check whether two items have the same data.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/DiffUtil.Callback#areContentsTheSame(int,%20int)>
pub fn DiffUtil_Callback::are_contents_the_same(
  self : DiffUtil_Callback,
  old_item_position : Int32,
  new_item_position : Int32,
) -> Bool {
  let args = m_diff_util_callback__are_contents_the_same.borrow_args(2)
  args.set_i32(0, old_item_position)
  args.set_i32(1, new_item_position)
  let value = m_diff_util_callback__are_contents_the_same.invoke_bool(
    self.0,
    args,
  )
  m_diff_util_callback__are_contents_the_same.release_args()
  value
}

///|
let m_diff_util_callback__are_items_the_same : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/DiffUtil$Callback", b"areItemsTheSame", b"(II)Z",
  false,
)

///|
/// Called by the DiffUtil to decide whether two object represent the same Item.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/DiffUtil.Callback#areItemsTheSame(int,%20int)>
pub fn DiffUtil_Callback::are_items_the_same(
  self : DiffUtil_Callback,
  old_item_position : Int32,
  new_item_position : Int32,
) -> Bool {
  let args = m_diff_util_callback__are_items_the_same.borrow_args(2)
  args.set_i32(0, old_item_position)
  args.set_i32(1, new_item_position)
  let value = m_diff_util_callback__are_items_the_same.invoke_bool(self.0, args)
  m_diff_util_callback__are_items_the_same.release_args()
  value
}

///|
let m_diff_util_callback__get_change_payload : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/DiffUtil$Callback", b"getChangePayload", b"(II)Ljava/lang/Object;",
  false,
)

///|
/// When `#areItemsTheSame(int, int)` returns `true` for two items and `#areContentsTheSame(int, int)` returns false for them, DiffUtil calls this method to get a payload about the change.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/DiffUtil.Callback#getChangePayload(int,%20int)>
pub fn DiffUtil_Callback::get_change_payload(
  self : DiffUtil_Callback,
  old_item_position : Int32,
  new_item_position : Int32,
) -> @JavaLang.Object? {
  let value = m_diff_util_callback__get_change_payload.invoke_obj_i32_i32(
    self.0,
    old_item_position,
    new_item_position,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_diff_util_callback__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/DiffUtil$Callback", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/DiffUtil.Callback#Callback()>
pub fn DiffUtil_Callback::new() -> DiffUtil_Callback {
  let made = m_diff_util_callback__new.invoke_new_0()
  match made {
    Some(obj) => DiffUtil_Callback::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DiffUtil_Callback::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_diff_util_callback__new_list_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/DiffUtil$Callback", b"getNewListSize", b"()I", false,
)

///|
/// Returns the size of the new list.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/DiffUtil.Callback#getNewListSize()>
pub fn DiffUtil_Callback::new_list_size(self : DiffUtil_Callback) -> Int32 {
  let value = m_diff_util_callback__new_list_size.invoke_i32_0(self.0)
  value
}

///|
let m_diff_util_callback__old_list_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/DiffUtil$Callback", b"getOldListSize", b"()I", false,
)

///|
/// Returns the size of the old list.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/DiffUtil.Callback#getOldListSize()>
pub fn DiffUtil_Callback::old_list_size(self : DiffUtil_Callback) -> Int32 {
  let value = m_diff_util_callback__old_list_size.invoke_i32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] DiffUtil_Callback::cast(
  obj : T,
) -> DiffUtil_Callback? {
  @JniRuntime.cast(obj.as_jobject())
}
