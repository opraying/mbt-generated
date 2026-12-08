///|
/// A Sorted list implementation that can keep items in order and also notify for changes in the list such that it can be bound to a `RecyclerView.Adapter` RecyclerView.Adapter}.
/// signature: <T:Ljava/lang/Object;>Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SortedList>
/// java: androidx.recyclerview.widget.SortedList
pub struct SortedList[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for SortedList[T] with fn as_jobject(self) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for SortedList[T] with fn from_jobject(obj) {
  SortedList(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for SortedList[T] with fn static_class_name() {
  Some(b"androidx/recyclerview/widget/SortedList")
}

///|
pub impl[T] Eq for SortedList[T] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T] Hash for SortedList[T] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for SortedList[T] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SortedList with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SortedList with Eq::{equal, not_equal}

///|
pub extend SortedList with Hash::{hash_combine, hash}

///|
pub extend SortedList with Show::{output, to_string}

///|
pub impl[T] @debug.Debug for SortedList[T] with fn to_repr(self) {
  @debug.Repr::opaque_("SortedList", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend SortedList with @debug.Debug::{to_repr}

///|
pub(open) trait IsSortedList {
  fn as_sorted_list(Self) -> SortedList[@JniRuntime.JObject]
}

///|
pub impl[T] IsSortedList for SortedList[T] with fn as_sorted_list(self) {
  SortedList::from_jobject(self.0)
}

///|
pub extend SortedList with IsSortedList::{as_sorted_list}

///|
pub impl[T] @JavaLang.IsObject for SortedList[T] with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SortedList with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SortedList#INVALID_POSITION>
pub const SortedList_INVALID_POSITION : Int32 = -1

///|
let m_sorted_list__add : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/SortedList", b"add", b"(Ljava/lang/Object;)I", false,
)

///|
/// Adds the given item to the list.
/// signature: (TT;)I
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SortedList#add(java.lang.Object)>
pub fn[T : @JniRuntime.JavaObject] SortedList::add(
  self : SortedList[T],
  item : T,
) -> Int32 {
  let value = m_sorted_list__add.invoke_i32_obj(self.0, item.as_jobject())
  value
}

///|
let m_sorted_list__add_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/SortedList", b"addAll", b"(Ljava/util/Collection;)V",
  false,
)

///|
/// Adds the given items to the list.
/// signature: (Ljava/util/Collection<TT;>;)V
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SortedList#addAll(java.util.Collection)>
pub fn[T, W : @JavaUtil.IsCollection] SortedList::add_all(
  self : SortedList[T],
  items : W,
) -> Unit {
  m_sorted_list__add_all.invoke_void_obj(
    self.0,
    items.as_collection().as_jobject(),
  )
}

///|
let m_sorted_list__add_all_array_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/SortedList", b"addAll", b"([Ljava/lang/Object;)V",
  false,
)

///|
/// Adds the given items to the list.
/// signature: ([TT;)V
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SortedList#addAll(java.lang.Object[])>
pub fn[T] SortedList::add_all_array_object(
  self : SortedList[T],
  items : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> Unit {
  m_sorted_list__add_all_array_object.invoke_void_obj(
    self.0,
    items.as_jobject(),
  )
}

///|
let m_sorted_list__add_all_array_object_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/SortedList", b"addAll", b"([Ljava/lang/Object;Z)V",
  false,
)

///|
/// Adds the given items to the list.
/// signature: ([TT;Z)V
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SortedList#addAll(java.lang.Object[],%20boolean)>
pub fn[T] SortedList::add_all_array_object_bool(
  self : SortedList[T],
  items : @JniRuntime.JObjectArray[@JavaLang.Object],
  may_modify_input : Bool,
) -> Unit {
  let args = m_sorted_list__add_all_array_object_bool.borrow_args(2)
  let held0 = items.as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, may_modify_input)
  m_sorted_list__add_all_array_object_bool.invoke_void(self.0, args)
  m_sorted_list__add_all_array_object_bool.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_sorted_list__begin_batched_updates : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/SortedList", b"beginBatchedUpdates", b"()V", false,
)

///|
/// Batches adapter updates that happen after calling this method and before calling `#endBatchedUpdates()`.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SortedList#beginBatchedUpdates()>
pub fn[T] SortedList::begin_batched_updates(self : SortedList[T]) -> Unit {
  m_sorted_list__begin_batched_updates.invoke_void_0(self.0)
}

///|
let m_sorted_list__clear : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/SortedList", b"clear", b"()V", false,
)

///|
/// Removes all items from the SortedList.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SortedList#clear()>
pub fn[T] SortedList::clear(self : SortedList[T]) -> Unit {
  m_sorted_list__clear.invoke_void_0(self.0)
}

///|
let m_sorted_list__end_batched_updates : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/SortedList", b"endBatchedUpdates", b"()V", false,
)

///|
/// Ends the update transaction and dispatches any remaining event to the callback.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SortedList#endBatchedUpdates()>
pub fn[T] SortedList::end_batched_updates(self : SortedList[T]) -> Unit {
  m_sorted_list__end_batched_updates.invoke_void_0(self.0)
}

///|
let m_sorted_list__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/SortedList", b"get", b"(I)Ljava/lang/Object;", false,
)

///|
/// Returns the item at the given index.
/// signature: (I)TT;
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SortedList#get(int)>
pub fn[T : @JniRuntime.JavaObject] SortedList::get(
  self : SortedList[T],
  index : Int32,
) -> T? {
  let value = m_sorted_list__get.invoke_obj_i32(self.0, index)
  match value {
    None => None
    Some(obj) => Some(T::from_jobject(obj))
  }
}

///|
let m_sorted_list__index_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/SortedList", b"indexOf", b"(Ljava/lang/Object;)I",
  false,
)

///|
/// Returns the position of the provided item.
/// signature: (TT;)I
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SortedList#indexOf(java.lang.Object)>
pub fn[T : @JniRuntime.JavaObject] SortedList::index_of(
  self : SortedList[T],
  item : T,
) -> Int32 {
  let value = m_sorted_list__index_of.invoke_i32_obj(self.0, item.as_jobject())
  value
}

///|
let m_sorted_list__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/SortedList", b"<init>", b"(Ljava/lang/Class;Landroidx/recyclerview/widget/SortedList$Callback;)V",
  false,
)

///|
/// Creates a new SortedList of type T.
/// signature: (Ljava/lang/Class<TT;>;Landroidx/recyclerview/widget/SortedList$Callback<TT;>;)V
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SortedList#SortedList(java.lang.Class,%20androidx.recyclerview.widget.SortedList.Callback)>
pub fn[T, T0 : @JavaLang.IsClass, T1 : IsSortedList_Callback] SortedList::new(
  klass : T0,
  callback : T1,
) -> SortedList[T] {
  let args = m_sorted_list__new.borrow_args(2)
  let held0 = klass.as_class().as_jobject()
  args.set_obj(0, held0)
  let held1 = callback.as_sorted_list_callback().as_jobject()
  args.set_obj(1, held1)
  let made = m_sorted_list__new.invoke_new(args)
  m_sorted_list__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => SortedList::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SortedList::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_sorted_list__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/SortedList", b"<init>", b"(Ljava/lang/Class;Landroidx/recyclerview/widget/SortedList$Callback;I)V",
  false,
)

///|
/// Creates a new SortedList of type T.
/// signature: (Ljava/lang/Class<TT;>;Landroidx/recyclerview/widget/SortedList$Callback<TT;>;I)V
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SortedList#SortedList(java.lang.Class,%20androidx.recyclerview.widget.SortedList.Callback,%20int)>
pub fn[T, T0 : @JavaLang.IsClass, T1 : IsSortedList_Callback] SortedList::new_int(
  klass : T0,
  callback : T1,
  initial_capacity : Int32,
) -> SortedList[T] {
  let args = m_sorted_list__new_int.borrow_args(3)
  let held0 = klass.as_class().as_jobject()
  args.set_obj(0, held0)
  let held1 = callback.as_sorted_list_callback().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, initial_capacity)
  let made = m_sorted_list__new_int.invoke_new(args)
  m_sorted_list__new_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => SortedList::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SortedList::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_sorted_list__recalculate_position_of_item_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/SortedList", b"recalculatePositionOfItemAt", b"(I)V",
  false,
)

///|
/// This method can be used to recalculate the position of the item at the given index, without triggering an `Callback#onChanged(int, int)` callback.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SortedList#recalculatePositionOfItemAt(int)>
pub fn[T] SortedList::recalculate_position_of_item_at(
  self : SortedList[T],
  index : Int32,
) -> Unit {
  m_sorted_list__recalculate_position_of_item_at.invoke_void_i32(self.0, index)
}

///|
let m_sorted_list__remove : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/SortedList", b"remove", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Removes the provided item from the list and calls `Callback#onRemoved(int, int)`.
/// signature: (TT;)Z
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SortedList#remove(java.lang.Object)>
pub fn[T : @JniRuntime.JavaObject] SortedList::remove(
  self : SortedList[T],
  item : T,
) -> Bool {
  let value = m_sorted_list__remove.invoke_bool_obj(self.0, item.as_jobject())
  value
}

///|
let m_sorted_list__remove_item_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/SortedList", b"removeItemAt", b"(I)Ljava/lang/Object;",
  false,
)

///|
/// Removes the item at the given index and calls `Callback#onRemoved(int, int)`.
/// signature: (I)TT;
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SortedList#removeItemAt(int)>
pub fn[T : @JniRuntime.JavaObject] SortedList::remove_item_at(
  self : SortedList[T],
  index : Int32,
) -> T? {
  let value = m_sorted_list__remove_item_at.invoke_obj_i32(self.0, index)
  match value {
    None => None
    Some(obj) => Some(T::from_jobject(obj))
  }
}

///|
let m_sorted_list__replace_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/SortedList", b"replaceAll", b"(Ljava/util/Collection;)V",
  false,
)

///|
/// Replaces the current items with the new items, dispatching `ListUpdateCallback` events for each change detected as appropriate.
/// signature: (Ljava/util/Collection<TT;>;)V
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SortedList#replaceAll(java.util.Collection)>
pub fn[T, W : @JavaUtil.IsCollection] SortedList::replace_all(
  self : SortedList[T],
  items : W,
) -> Unit {
  m_sorted_list__replace_all.invoke_void_obj(
    self.0,
    items.as_collection().as_jobject(),
  )
}

///|
let m_sorted_list__replace_all_array_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/SortedList", b"replaceAll", b"([Ljava/lang/Object;)V",
  false,
)

///|
/// Replaces the current items with the new items, dispatching `ListUpdateCallback` events for each change detected as appropriate.
/// signature: ([TT;)V
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SortedList#replaceAll(java.lang.Object[])>
pub fn[T] SortedList::replace_all_array_object(
  self : SortedList[T],
  items : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> Unit {
  m_sorted_list__replace_all_array_object.invoke_void_obj(
    self.0,
    items.as_jobject(),
  )
}

///|
let m_sorted_list__replace_all_array_object_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/SortedList", b"replaceAll", b"([Ljava/lang/Object;Z)V",
  false,
)

///|
/// Replaces the current items with the new items, dispatching `ListUpdateCallback` events for each change detected as appropriate.
/// signature: ([TT;Z)V
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SortedList#replaceAll(java.lang.Object[],%20boolean)>
pub fn[T] SortedList::replace_all_array_object_bool(
  self : SortedList[T],
  items : @JniRuntime.JObjectArray[@JavaLang.Object],
  may_modify_input : Bool,
) -> Unit {
  let args = m_sorted_list__replace_all_array_object_bool.borrow_args(2)
  let held0 = items.as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, may_modify_input)
  m_sorted_list__replace_all_array_object_bool.invoke_void(self.0, args)
  m_sorted_list__replace_all_array_object_bool.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_sorted_list__size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/SortedList", b"size", b"()I", false,
)

///|
/// The number of items in the list.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SortedList#size()>
pub fn[T] SortedList::size(self : SortedList[T]) -> Int32 {
  let value = m_sorted_list__size.invoke_i32_0(self.0)
  value
}

///|
let m_sorted_list__update_item_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/SortedList", b"updateItemAt", b"(ILjava/lang/Object;)V",
  false,
)

///|
/// Updates the item at the given index and calls `Callback#onChanged(int, int)` and/or `Callback#onMoved(int, int)` if necessary.
/// signature: (ITT;)V
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SortedList#updateItemAt(int,%20java.lang.Object)>
pub fn[T : @JniRuntime.JavaObject] SortedList::update_item_at(
  self : SortedList[T],
  index : Int32,
  item : T,
) -> Unit {
  m_sorted_list__update_item_at.invoke_void_i32_obj(
    self.0,
    index,
    item.as_jobject(),
  )
}

///|
pub fn[W : @JniRuntime.JavaObject, T] SortedList::cast(
  obj : W,
) -> SortedList[T]? {
  @JniRuntime.cast(obj.as_jobject())
}
