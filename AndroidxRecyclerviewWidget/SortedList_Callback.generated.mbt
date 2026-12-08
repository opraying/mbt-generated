///|
/// The class that controls the behavior of the `SortedList`.
/// signature: <T2:Ljava/lang/Object;>Ljava/lang/Object;Ljava/util/Comparator<TT2;>;Landroidx/recyclerview/widget/ListUpdateCallback;
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SortedList.Callback>
/// java: androidx.recyclerview.widget.SortedList$Callback
pub struct SortedList_Callback[T2](@JniRuntime.JObject)

///|
pub impl[T2] @JniRuntime.JavaObject for SortedList_Callback[T2] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[T2] @JniRuntime.JavaObject for SortedList_Callback[T2] with fn from_jobject(
  obj,
) {
  SortedList_Callback(obj)
}

///|
pub impl[T2] @JniRuntime.JavaObject for SortedList_Callback[T2] with fn static_class_name() {
  Some(b"androidx/recyclerview/widget/SortedList$Callback")
}

///|
pub impl[T2] Eq for SortedList_Callback[T2] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T2] Hash for SortedList_Callback[T2] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T2] Show for SortedList_Callback[T2] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SortedList_Callback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SortedList_Callback with Eq::{equal, not_equal}

///|
pub extend SortedList_Callback with Hash::{hash_combine, hash}

///|
pub extend SortedList_Callback with Show::{output, to_string}

///|
pub impl[T2] @debug.Debug for SortedList_Callback[T2] with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SortedList_Callback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SortedList_Callback with @debug.Debug::{to_repr}

///|
pub(open) trait IsSortedList_Callback {
  fn as_sorted_list_callback(Self) -> SortedList_Callback[@JniRuntime.JObject]
}

///|
pub impl[T2] IsSortedList_Callback for SortedList_Callback[T2] with fn as_sorted_list_callback(
  self,
) {
  SortedList_Callback::from_jobject(self.0)
}

///|
pub extend SortedList_Callback with IsSortedList_Callback::{
  as_sorted_list_callback,
}

///|
pub impl[T2] IsListUpdateCallback for SortedList_Callback[T2] with fn as_list_update_callback(
  self,
) {
  ListUpdateCallback::from_jobject(self.0)
}

///|
pub extend SortedList_Callback with IsListUpdateCallback::{
  as_list_update_callback,
}

///|
pub impl[T2] @JavaLang.IsObject for SortedList_Callback[T2] with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SortedList_Callback with @JavaLang.IsObject::{as_object}

///|
pub impl[T2] @JavaUtil.IsComparator for SortedList_Callback[T2] with fn as_comparator(
  self,
) {
  @JavaUtil.Comparator::from_jobject(self.0)
}

///|
pub extend SortedList_Callback with @JavaUtil.IsComparator::{as_comparator}

///|
let m_sorted_list_callback__are_contents_the_same : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/SortedList$Callback", b"areContentsTheSame", b"(Ljava/lang/Object;Ljava/lang/Object;)Z",
  false,
)

///|
/// Called by the SortedList when it wants to check whether two items have the same data or not.
/// signature: (TT2;TT2;)Z
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SortedList.Callback#areContentsTheSame(java.lang.Object,%20java.lang.Object)>
pub fn[T2 : @JniRuntime.JavaObject] SortedList_Callback::are_contents_the_same(
  self : SortedList_Callback[T2],
  old_item : T2,
  new_item : T2,
) -> Bool {
  let args = m_sorted_list_callback__are_contents_the_same.borrow_args(2)
  let held0 = old_item.as_jobject()
  args.set_obj(0, held0)
  let held1 = new_item.as_jobject()
  args.set_obj(1, held1)
  let value = m_sorted_list_callback__are_contents_the_same.invoke_bool(
    self.0,
    args,
  )
  m_sorted_list_callback__are_contents_the_same.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_sorted_list_callback__are_items_the_same : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/SortedList$Callback", b"areItemsTheSame", b"(Ljava/lang/Object;Ljava/lang/Object;)Z",
  false,
)

///|
/// Called by the SortedList to decide whether two objects represent the same Item or not.
/// signature: (TT2;TT2;)Z
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SortedList.Callback#areItemsTheSame(java.lang.Object,%20java.lang.Object)>
pub fn[T2 : @JniRuntime.JavaObject] SortedList_Callback::are_items_the_same(
  self : SortedList_Callback[T2],
  item1 : T2,
  item2 : T2,
) -> Bool {
  let args = m_sorted_list_callback__are_items_the_same.borrow_args(2)
  let held0 = item1.as_jobject()
  args.set_obj(0, held0)
  let held1 = item2.as_jobject()
  args.set_obj(1, held1)
  let value = m_sorted_list_callback__are_items_the_same.invoke_bool(
    self.0,
    args,
  )
  m_sorted_list_callback__are_items_the_same.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_sorted_list_callback__compare : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/SortedList$Callback", b"compare", b"(Ljava/lang/Object;Ljava/lang/Object;)I",
  false,
)

///|
/// Similar to `java.util.Comparator#compare(Object, Object)`, should compare two and return how they should be ordered.
/// signature: (TT2;TT2;)I
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SortedList.Callback#compare(java.lang.Object,%20java.lang.Object)>
pub fn[T2 : @JniRuntime.JavaObject] SortedList_Callback::compare(
  self : SortedList_Callback[T2],
  o1 : T2,
  o2 : T2,
) -> Int32 {
  let args = m_sorted_list_callback__compare.borrow_args(2)
  let held0 = o1.as_jobject()
  args.set_obj(0, held0)
  let held1 = o2.as_jobject()
  args.set_obj(1, held1)
  let value = m_sorted_list_callback__compare.invoke_i32(self.0, args)
  m_sorted_list_callback__compare.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_sorted_list_callback__get_change_payload : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/SortedList$Callback", b"getChangePayload", b"(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;",
  false,
)

///|
/// When `#areItemsTheSame(T2, T2)` returns `true` for two items and `#areContentsTheSame(T2, T2)` returns false for them, `Callback` calls this method to get a payload about the change.
/// signature: (TT2;TT2;)Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SortedList.Callback#getChangePayload(java.lang.Object,%20java.lang.Object)>
pub fn[T2 : @JniRuntime.JavaObject] SortedList_Callback::get_change_payload(
  self : SortedList_Callback[T2],
  item1 : T2,
  item2 : T2,
) -> @JavaLang.Object? {
  let value = m_sorted_list_callback__get_change_payload.invoke_obj_obj_obj(
    self.0,
    item1.as_jobject(),
    item2.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_sorted_list_callback__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/SortedList$Callback", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SortedList.Callback#Callback()>
pub fn[T2] SortedList_Callback::new() -> SortedList_Callback[T2] {
  let made = m_sorted_list_callback__new.invoke_new_0()
  match made {
    Some(obj) => SortedList_Callback::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SortedList_Callback::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_sorted_list_callback__on_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/SortedList$Callback", b"onChanged", b"(II)V", false,
)

///|
/// Called by the SortedList when the item at the given position is updated.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SortedList.Callback#onChanged(int,%20int)>
pub fn[T2] SortedList_Callback::on_changed(
  self : SortedList_Callback[T2],
  position : Int32,
  count : Int32,
) -> Unit {
  m_sorted_list_callback__on_changed.invoke_void_i32_i32(
    self.0,
    position,
    count,
  )
}

///|
let m_sorted_list_callback__on_changed_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/SortedList$Callback", b"onChanged", b"(IILjava/lang/Object;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SortedList.Callback#onChanged(int,%20int,%20java.lang.Object)>
pub fn[T2, T : @JavaLang.IsObject] SortedList_Callback::on_changed_object(
  self : SortedList_Callback[T2],
  position : Int32,
  count : Int32,
  payload : T,
) -> Unit {
  let args = m_sorted_list_callback__on_changed_object.borrow_args(3)
  args.set_i32(0, position)
  args.set_i32(1, count)
  let held2 = payload.as_object().as_jobject()
  args.set_obj(2, held2)
  m_sorted_list_callback__on_changed_object.invoke_void(self.0, args)
  m_sorted_list_callback__on_changed_object.release_args()
  @JniRuntime.keepalive(held2)
}

///|
pub fn[T : @JniRuntime.JavaObject, T2] SortedList_Callback::cast(
  obj : T,
) -> SortedList_Callback[T2]? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Indicates whether some other object is &quot;equal to&quot; this comparator.
/// Docs: <https://developer.android.com/reference/java/util/Comparator#equals(java.lang.Object)>
pub fn[T2, T : @JavaLang.IsObject] SortedList_Callback::equals(
  self : SortedList_Callback[T2],
  obj : T,
) -> Bool {
  let super_ : @JavaUtil.Comparator[T2] = @JavaUtil.Comparator::from_jobject(
    self.0,
  )
  super_.equals(obj)
}

///|
/// Returns a comparator that imposes the reverse ordering of this comparator.
/// signature: ()Ljava/util/Comparator<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Comparator#reversed()>
pub fn[T2] SortedList_Callback::reversed(
  self : SortedList_Callback[T2],
) -> @JavaUtil.Comparator[T2]? {
  let super_ : @JavaUtil.Comparator[T2] = @JavaUtil.Comparator::from_jobject(
    self.0,
  )
  super_.reversed()
}

///|
/// Returns a lexicographic-order comparator with another comparator.
/// signature: (Ljava/util/Comparator<-TT;>;)Ljava/util/Comparator<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Comparator#thenComparing(java.util.Comparator)>
pub fn[T2, T : @JavaUtil.IsComparator] SortedList_Callback::then_comparing(
  self : SortedList_Callback[T2],
  other : T,
) -> @JavaUtil.Comparator[T2]? {
  let super_ : @JavaUtil.Comparator[T2] = @JavaUtil.Comparator::from_jobject(
    self.0,
  )
  super_.then_comparing(other)
}

///|
/// Returns a lexicographic-order comparator with a function that extracts a key to be compared with the given `Comparator`.
/// signature: <U:Ljava/lang/Object;>(Ljava/util/function/Function<-TT;+TU;>;Ljava/util/Comparator<-TU;>;)Ljava/util/Comparator<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Comparator#thenComparing(java.util.function.Function,%20java.util.Comparator)>
pub fn[T2, T0 : @JavaUtilFunction.IsFunction, T1 : @JavaUtil.IsComparator] SortedList_Callback::then_comparing_function_comparator(
  self : SortedList_Callback[T2],
  key_extractor : T0,
  key_comparator : T1,
) -> @JavaUtil.Comparator[T2]? {
  let super_ : @JavaUtil.Comparator[T2] = @JavaUtil.Comparator::from_jobject(
    self.0,
  )
  super_.then_comparing_function_comparator(key_extractor, key_comparator)
}

///|
/// Returns a lexicographic-order comparator with a function that extracts a `Comparable` sort key.
/// signature: <U::Ljava/lang/Comparable<-TU;>;>(Ljava/util/function/Function<-TT;+TU;>;)Ljava/util/Comparator<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Comparator#thenComparing(java.util.function.Function)>
pub fn[T2, T : @JavaUtilFunction.IsFunction] SortedList_Callback::then_comparing_function(
  self : SortedList_Callback[T2],
  key_extractor : T,
) -> @JavaUtil.Comparator[T2]? {
  let super_ : @JavaUtil.Comparator[T2] = @JavaUtil.Comparator::from_jobject(
    self.0,
  )
  super_.then_comparing_function(key_extractor)
}

///|
/// Returns a lexicographic-order comparator with a function that extracts an `int` sort key.
/// signature: (Ljava/util/function/ToIntFunction<-TT;>;)Ljava/util/Comparator<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Comparator#thenComparingInt(java.util.function.ToIntFunction)>
pub fn[T2, T : @JavaUtilFunction.IsToIntFunction] SortedList_Callback::then_comparing_int(
  self : SortedList_Callback[T2],
  key_extractor : T,
) -> @JavaUtil.Comparator[T2]? {
  let super_ : @JavaUtil.Comparator[T2] = @JavaUtil.Comparator::from_jobject(
    self.0,
  )
  super_.then_comparing_int(key_extractor)
}

///|
/// Returns a lexicographic-order comparator with a function that extracts a `long` sort key.
/// signature: (Ljava/util/function/ToLongFunction<-TT;>;)Ljava/util/Comparator<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Comparator#thenComparingLong(java.util.function.ToLongFunction)>
pub fn[T2, T : @JavaUtilFunction.IsToLongFunction] SortedList_Callback::then_comparing_long(
  self : SortedList_Callback[T2],
  key_extractor : T,
) -> @JavaUtil.Comparator[T2]? {
  let super_ : @JavaUtil.Comparator[T2] = @JavaUtil.Comparator::from_jobject(
    self.0,
  )
  super_.then_comparing_long(key_extractor)
}

///|
/// Returns a lexicographic-order comparator with a function that extracts a `double` sort key.
/// signature: (Ljava/util/function/ToDoubleFunction<-TT;>;)Ljava/util/Comparator<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Comparator#thenComparingDouble(java.util.function.ToDoubleFunction)>
pub fn[T2, T : @JavaUtilFunction.IsToDoubleFunction] SortedList_Callback::then_comparing_double(
  self : SortedList_Callback[T2],
  key_extractor : T,
) -> @JavaUtil.Comparator[T2]? {
  let super_ : @JavaUtil.Comparator[T2] = @JavaUtil.Comparator::from_jobject(
    self.0,
  )
  super_.then_comparing_double(key_extractor)
}

///|
/// Called when `count` number of items are inserted at the given position.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ListUpdateCallback#onInserted(int,%20int)>
pub fn[T2] SortedList_Callback::on_inserted(
  self : SortedList_Callback[T2],
  position : Int32,
  count : Int32,
) -> Unit {
  self.as_list_update_callback().on_inserted(position, count)
}

///|
/// Called when `count` number of items are removed from the given position.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ListUpdateCallback#onRemoved(int,%20int)>
pub fn[T2] SortedList_Callback::on_removed(
  self : SortedList_Callback[T2],
  position : Int32,
  count : Int32,
) -> Unit {
  self.as_list_update_callback().on_removed(position, count)
}

///|
/// Called when an item changes its position in the list.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ListUpdateCallback#onMoved(int,%20int)>
pub fn[T2] SortedList_Callback::on_moved(
  self : SortedList_Callback[T2],
  from_position : Int32,
  to_position : Int32,
) -> Unit {
  self.as_list_update_callback().on_moved(from_position, to_position)
}
