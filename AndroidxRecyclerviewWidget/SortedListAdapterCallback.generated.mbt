///|
/// A `SortedList.Callback` implementation that can bind a `SortedList` to a `RecyclerView.Adapter`.
/// signature: <T2:Ljava/lang/Object;>Landroidx/recyclerview/widget/SortedList$Callback<TT2;>;
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SortedListAdapterCallback>
/// java: androidx.recyclerview.widget.SortedListAdapterCallback
pub struct SortedListAdapterCallback[T2](@JniRuntime.JObject)

///|
pub impl[T2] @JniRuntime.JavaObject for SortedListAdapterCallback[T2] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[T2] @JniRuntime.JavaObject for SortedListAdapterCallback[T2] with fn from_jobject(
  obj,
) {
  SortedListAdapterCallback(obj)
}

///|
pub impl[T2] @JniRuntime.JavaObject for SortedListAdapterCallback[T2] with fn static_class_name() {
  Some(b"androidx/recyclerview/widget/SortedListAdapterCallback")
}

///|
pub impl[T2] Eq for SortedListAdapterCallback[T2] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T2] Hash for SortedListAdapterCallback[T2] with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T2] Show for SortedListAdapterCallback[T2] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SortedListAdapterCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SortedListAdapterCallback with Eq::{equal, not_equal}

///|
pub extend SortedListAdapterCallback with Hash::{hash_combine, hash}

///|
pub extend SortedListAdapterCallback with Show::{output, to_string}

///|
pub impl[T2] @debug.Debug for SortedListAdapterCallback[T2] with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "SortedListAdapterCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SortedListAdapterCallback with @debug.Debug::{to_repr}

///|
pub(open) trait IsSortedListAdapterCallback {
  fn as_sorted_list_adapter_callback(Self) -> SortedListAdapterCallback[
    @JniRuntime.JObject,
  ]
}

///|
pub impl[T2] IsSortedListAdapterCallback for SortedListAdapterCallback[T2] with fn as_sorted_list_adapter_callback(
  self,
) {
  SortedListAdapterCallback::from_jobject(self.0)
}

///|
pub extend SortedListAdapterCallback with IsSortedListAdapterCallback::{
  as_sorted_list_adapter_callback,
}

///|
pub impl[T2] IsListUpdateCallback for SortedListAdapterCallback[T2] with fn as_list_update_callback(
  self,
) {
  ListUpdateCallback::from_jobject(self.0)
}

///|
pub extend SortedListAdapterCallback with IsListUpdateCallback::{
  as_list_update_callback,
}

///|
pub impl[T2] IsSortedList_Callback for SortedListAdapterCallback[T2] with fn as_sorted_list_callback(
  self,
) {
  SortedList_Callback::from_jobject(self.0)
}

///|
pub extend SortedListAdapterCallback with IsSortedList_Callback::{
  as_sorted_list_callback,
}

///|
pub impl[T2] @JavaLang.IsObject for SortedListAdapterCallback[T2] with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SortedListAdapterCallback with @JavaLang.IsObject::{as_object}

///|
pub impl[T2] @JavaUtil.IsComparator for SortedListAdapterCallback[T2] with fn as_comparator(
  self,
) {
  @JavaUtil.Comparator::from_jobject(self.0)
}

///|
pub extend SortedListAdapterCallback with @JavaUtil.IsComparator::{
  as_comparator,
}

///|
let m_sorted_list_adapter_callback__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/SortedListAdapterCallback", b"<init>", b"(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V",
  false,
)

///|
/// Creates a `SortedList.Callback` that will forward data change events to the provided Adapter.
/// signature: (Landroidx/recyclerview/widget/RecyclerView$Adapter<*>;)V
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SortedListAdapterCallback#SortedListAdapterCallback(androidx.recyclerview.widget.RecyclerView.Adapter)>
pub fn[T2, T : IsRecyclerView_Adapter] SortedListAdapterCallback::new(
  adapter : T,
) -> SortedListAdapterCallback[T2] {
  let made = m_sorted_list_adapter_callback__new.invoke_new_obj(
    adapter.as_recycler_view_adapter().as_jobject(),
  )
  match made {
    Some(obj) => SortedListAdapterCallback::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SortedListAdapterCallback::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_sorted_list_adapter_callback__on_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/SortedListAdapterCallback", b"onChanged", b"(II)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SortedListAdapterCallback#onChanged(int,%20int)>
pub fn[T2] SortedListAdapterCallback::on_changed(
  self : SortedListAdapterCallback[T2],
  position : Int32,
  count : Int32,
) -> Unit {
  m_sorted_list_adapter_callback__on_changed.invoke_void_i32_i32(
    self.0,
    position,
    count,
  )
}

///|
let m_sorted_list_adapter_callback__on_changed_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/SortedListAdapterCallback", b"onChanged", b"(IILjava/lang/Object;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SortedListAdapterCallback#onChanged(int,%20int,%20java.lang.Object)>
pub fn[T2, T : @JavaLang.IsObject] SortedListAdapterCallback::on_changed_object(
  self : SortedListAdapterCallback[T2],
  position : Int32,
  count : Int32,
  payload : T,
) -> Unit {
  let args = m_sorted_list_adapter_callback__on_changed_object.borrow_args(3)
  args.set_i32(0, position)
  args.set_i32(1, count)
  let held2 = payload.as_object().as_jobject()
  args.set_obj(2, held2)
  m_sorted_list_adapter_callback__on_changed_object.invoke_void(self.0, args)
  m_sorted_list_adapter_callback__on_changed_object.release_args()
  @JniRuntime.keepalive(held2)
}

///|
let m_sorted_list_adapter_callback__on_inserted : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/SortedListAdapterCallback", b"onInserted", b"(II)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SortedListAdapterCallback#onInserted(int,%20int)>
pub fn[T2] SortedListAdapterCallback::on_inserted(
  self : SortedListAdapterCallback[T2],
  position : Int32,
  count : Int32,
) -> Unit {
  m_sorted_list_adapter_callback__on_inserted.invoke_void_i32_i32(
    self.0,
    position,
    count,
  )
}

///|
let m_sorted_list_adapter_callback__on_moved : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/SortedListAdapterCallback", b"onMoved", b"(II)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SortedListAdapterCallback#onMoved(int,%20int)>
pub fn[T2] SortedListAdapterCallback::on_moved(
  self : SortedListAdapterCallback[T2],
  from_position : Int32,
  to_position : Int32,
) -> Unit {
  m_sorted_list_adapter_callback__on_moved.invoke_void_i32_i32(
    self.0,
    from_position,
    to_position,
  )
}

///|
let m_sorted_list_adapter_callback__on_removed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/SortedListAdapterCallback", b"onRemoved", b"(II)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SortedListAdapterCallback#onRemoved(int,%20int)>
pub fn[T2] SortedListAdapterCallback::on_removed(
  self : SortedListAdapterCallback[T2],
  position : Int32,
  count : Int32,
) -> Unit {
  m_sorted_list_adapter_callback__on_removed.invoke_void_i32_i32(
    self.0,
    position,
    count,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject, T2] SortedListAdapterCallback::cast(
  obj : T,
) -> SortedListAdapterCallback[T2]? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Similar to `java.util.Comparator#compare(Object, Object)`, should compare two and return how they should be ordered.
/// signature: (TT2;TT2;)I
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SortedList.Callback#compare(java.lang.Object,%20java.lang.Object)>
pub fn[T2 : @JniRuntime.JavaObject] SortedListAdapterCallback::compare(
  self : SortedListAdapterCallback[T2],
  o1 : T2,
  o2 : T2,
) -> Int32 {
  let super_ : SortedList_Callback[T2] = SortedList_Callback::from_jobject(
    self.0,
  )
  super_.compare(o1, o2)
}

///|
/// Called by the SortedList when it wants to check whether two items have the same data or not.
/// signature: (TT2;TT2;)Z
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SortedList.Callback#areContentsTheSame(java.lang.Object,%20java.lang.Object)>
pub fn[T2 : @JniRuntime.JavaObject] SortedListAdapterCallback::are_contents_the_same(
  self : SortedListAdapterCallback[T2],
  old_item : T2,
  new_item : T2,
) -> Bool {
  let super_ : SortedList_Callback[T2] = SortedList_Callback::from_jobject(
    self.0,
  )
  super_.are_contents_the_same(old_item, new_item)
}

///|
/// Called by the SortedList to decide whether two objects represent the same Item or not.
/// signature: (TT2;TT2;)Z
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SortedList.Callback#areItemsTheSame(java.lang.Object,%20java.lang.Object)>
pub fn[T2 : @JniRuntime.JavaObject] SortedListAdapterCallback::are_items_the_same(
  self : SortedListAdapterCallback[T2],
  item1 : T2,
  item2 : T2,
) -> Bool {
  let super_ : SortedList_Callback[T2] = SortedList_Callback::from_jobject(
    self.0,
  )
  super_.are_items_the_same(item1, item2)
}

///|
/// When `#areItemsTheSame(T2, T2)` returns `true` for two items and `#areContentsTheSame(T2, T2)` returns false for them, `Callback` calls this method to get a payload about the change.
/// signature: (TT2;TT2;)Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SortedList.Callback#getChangePayload(java.lang.Object,%20java.lang.Object)>
pub fn[T2 : @JniRuntime.JavaObject] SortedListAdapterCallback::get_change_payload(
  self : SortedListAdapterCallback[T2],
  item1 : T2,
  item2 : T2,
) -> @JavaLang.Object? {
  let super_ : SortedList_Callback[T2] = SortedList_Callback::from_jobject(
    self.0,
  )
  super_.get_change_payload(item1, item2)
}

///|
/// Indicates whether some other object is &quot;equal to&quot; this comparator.
/// Docs: <https://developer.android.com/reference/java/util/Comparator#equals(java.lang.Object)>
pub fn[T2, T : @JavaLang.IsObject] SortedListAdapterCallback::equals(
  self : SortedListAdapterCallback[T2],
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
pub fn[T2] SortedListAdapterCallback::reversed(
  self : SortedListAdapterCallback[T2],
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
pub fn[T2, T : @JavaUtil.IsComparator] SortedListAdapterCallback::then_comparing(
  self : SortedListAdapterCallback[T2],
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
pub fn[T2, T0 : @JavaUtilFunction.IsFunction, T1 : @JavaUtil.IsComparator] SortedListAdapterCallback::then_comparing_function_comparator(
  self : SortedListAdapterCallback[T2],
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
pub fn[T2, T : @JavaUtilFunction.IsFunction] SortedListAdapterCallback::then_comparing_function(
  self : SortedListAdapterCallback[T2],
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
pub fn[T2, T : @JavaUtilFunction.IsToIntFunction] SortedListAdapterCallback::then_comparing_int(
  self : SortedListAdapterCallback[T2],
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
pub fn[T2, T : @JavaUtilFunction.IsToLongFunction] SortedListAdapterCallback::then_comparing_long(
  self : SortedListAdapterCallback[T2],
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
pub fn[T2, T : @JavaUtilFunction.IsToDoubleFunction] SortedListAdapterCallback::then_comparing_double(
  self : SortedListAdapterCallback[T2],
  key_extractor : T,
) -> @JavaUtil.Comparator[T2]? {
  let super_ : @JavaUtil.Comparator[T2] = @JavaUtil.Comparator::from_jobject(
    self.0,
  )
  super_.then_comparing_double(key_extractor)
}
