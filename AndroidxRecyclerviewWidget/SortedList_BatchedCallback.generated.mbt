/// A callback implementation that can batch notify events dispatched by the SortedList.
/// signature: <T2:Ljava/lang/Object;>Landroidx/recyclerview/widget/SortedList$Callback<TT2;>;
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SortedList.BatchedCallback>
/// java: androidx.recyclerview.widget.SortedList$BatchedCallback
pub struct SortedList_BatchedCallback[T2](@JniRuntime.JObject)

pub impl[T2] @JniRuntime.JavaObject for SortedList_BatchedCallback[T2] with as_jobject(self) {
  self.0
}

pub impl[T2] @JniRuntime.JavaObject for SortedList_BatchedCallback[T2] with from_jobject(obj) {
  SortedList_BatchedCallback(obj)
}

pub impl[T2] @JniRuntime.JavaObject for SortedList_BatchedCallback[T2] with static_class_name() {
  Some(b"androidx/recyclerview/widget/SortedList$BatchedCallback")
}

pub impl[T2] Eq for SortedList_BatchedCallback[T2] with equal(self, other) {
  self.0 == other.0
}

pub impl[T2] Hash for SortedList_BatchedCallback[T2] with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl[T2] Show for SortedList_BatchedCallback[T2] with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend SortedList_BatchedCallback with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend SortedList_BatchedCallback with Eq::{equal, not_equal}

pub extend SortedList_BatchedCallback with Hash::{hash_combine, hash}

pub extend SortedList_BatchedCallback with Show::{output, to_string}

pub impl[T2] @debug.Debug for SortedList_BatchedCallback[T2] with to_repr(self) {
  @debug.Repr::opaque_("SortedList_BatchedCallback", @debug.Repr::literal(self.0.to_string()))
}

pub extend SortedList_BatchedCallback with @debug.Debug::{to_repr}

pub(open) trait IsSortedList_BatchedCallback {
  as_sorted_list_batched_callback(Self) -> SortedList_BatchedCallback[@JniRuntime.JObject]
}

pub impl[T2] IsSortedList_BatchedCallback for SortedList_BatchedCallback[T2] with as_sorted_list_batched_callback(self) {
  SortedList_BatchedCallback::from_jobject(self.0)
}

pub extend SortedList_BatchedCallback with IsSortedList_BatchedCallback::{as_sorted_list_batched_callback}

pub impl[T2] IsListUpdateCallback for SortedList_BatchedCallback[T2] with as_list_update_callback(self) {
  ListUpdateCallback::from_jobject(self.0)
}

pub extend SortedList_BatchedCallback with IsListUpdateCallback::{as_list_update_callback}

pub impl[T2] IsSortedList_Callback for SortedList_BatchedCallback[T2] with as_sorted_list_callback(self) {
  SortedList_Callback::from_jobject(self.0)
}

pub extend SortedList_BatchedCallback with IsSortedList_Callback::{as_sorted_list_callback}

pub impl[T2] @JavaLang.IsObject for SortedList_BatchedCallback[T2] with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend SortedList_BatchedCallback with @JavaLang.IsObject::{as_object}

pub impl[T2] @JavaUtil.IsComparator for SortedList_BatchedCallback[T2] with as_comparator(self) {
  @JavaUtil.Comparator::from_jobject(self.0)
}

pub extend SortedList_BatchedCallback with @JavaUtil.IsComparator::{as_comparator}

let m_sorted_list_batched_callback__are_contents_the_same : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/recyclerview/widget/SortedList$BatchedCallback", b"areContentsTheSame", b"(Ljava/lang/Object;Ljava/lang/Object;)Z", false)
/// signature: (TT2;TT2;)Z
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SortedList.BatchedCallback#areContentsTheSame(java.lang.Object,%20java.lang.Object)>
pub fn[T2 : @JniRuntime.JavaObject] SortedList_BatchedCallback::are_contents_the_same(self : SortedList_BatchedCallback[T2], old_item : T2, new_item : T2) -> Bool {
  let args = m_sorted_list_batched_callback__are_contents_the_same.borrow_args(2)
  let held0 = old_item.as_jobject()
  args.set_obj(0, held0)
  let held1 = new_item.as_jobject()
  args.set_obj(1, held1)
  let value = m_sorted_list_batched_callback__are_contents_the_same.invoke_bool(self.0, args)
  m_sorted_list_batched_callback__are_contents_the_same.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

let m_sorted_list_batched_callback__are_items_the_same : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/recyclerview/widget/SortedList$BatchedCallback", b"areItemsTheSame", b"(Ljava/lang/Object;Ljava/lang/Object;)Z", false)
/// signature: (TT2;TT2;)Z
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SortedList.BatchedCallback#areItemsTheSame(java.lang.Object,%20java.lang.Object)>
pub fn[T2 : @JniRuntime.JavaObject] SortedList_BatchedCallback::are_items_the_same(self : SortedList_BatchedCallback[T2], item1 : T2, item2 : T2) -> Bool {
  let args = m_sorted_list_batched_callback__are_items_the_same.borrow_args(2)
  let held0 = item1.as_jobject()
  args.set_obj(0, held0)
  let held1 = item2.as_jobject()
  args.set_obj(1, held1)
  let value = m_sorted_list_batched_callback__are_items_the_same.invoke_bool(self.0, args)
  m_sorted_list_batched_callback__are_items_the_same.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

let m_sorted_list_batched_callback__compare : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/recyclerview/widget/SortedList$BatchedCallback", b"compare", b"(Ljava/lang/Object;Ljava/lang/Object;)I", false)
/// signature: (TT2;TT2;)I
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SortedList.BatchedCallback#compare(java.lang.Object,%20java.lang.Object)>
pub fn[T2 : @JniRuntime.JavaObject] SortedList_BatchedCallback::compare(self : SortedList_BatchedCallback[T2], o1 : T2, o2 : T2) -> Int {
  let args = m_sorted_list_batched_callback__compare.borrow_args(2)
  let held0 = o1.as_jobject()
  args.set_obj(0, held0)
  let held1 = o2.as_jobject()
  args.set_obj(1, held1)
  let value = m_sorted_list_batched_callback__compare.invoke_i32(self.0, args)
  m_sorted_list_batched_callback__compare.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

let m_sorted_list_batched_callback__dispatch_last_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/recyclerview/widget/SortedList$BatchedCallback", b"dispatchLastEvent", b"()V", false)
/// This method dispatches any pending event notifications to the wrapped Callback.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SortedList.BatchedCallback#dispatchLastEvent()>
pub fn[T2] SortedList_BatchedCallback::dispatch_last_event(self : SortedList_BatchedCallback[T2]) -> Unit {
  m_sorted_list_batched_callback__dispatch_last_event.invoke_void_0(self.0)
}

let m_sorted_list_batched_callback__get_change_payload : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/recyclerview/widget/SortedList$BatchedCallback", b"getChangePayload", b"(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;", false)
/// signature: (TT2;TT2;)Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SortedList.BatchedCallback#getChangePayload(java.lang.Object,%20java.lang.Object)>
pub fn[T2 : @JniRuntime.JavaObject] SortedList_BatchedCallback::get_change_payload(self : SortedList_BatchedCallback[T2], item1 : T2, item2 : T2) -> @JavaLang.Object? {
  let args = m_sorted_list_batched_callback__get_change_payload.borrow_args(2)
  let held0 = item1.as_jobject()
  args.set_obj(0, held0)
  let held1 = item2.as_jobject()
  args.set_obj(1, held1)
  let value = m_sorted_list_batched_callback__get_change_payload.invoke_obj(self.0, args)
  m_sorted_list_batched_callback__get_change_payload.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

let m_sorted_list_batched_callback__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/recyclerview/widget/SortedList$BatchedCallback", b"<init>", b"(Landroidx/recyclerview/widget/SortedList$Callback;)V", false)
/// Creates a new BatchedCallback that wraps the provided Callback.
/// signature: (Landroidx/recyclerview/widget/SortedList$Callback<TT2;>;)V
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SortedList.BatchedCallback#BatchedCallback(androidx.recyclerview.widget.SortedList.Callback)>
pub fn[T2, T : IsSortedList_Callback] SortedList_BatchedCallback::new(wrapped_callback : T) -> SortedList_BatchedCallback[T2] {
  let made = m_sorted_list_batched_callback__new.invoke_new_obj(wrapped_callback.as_sorted_list_callback().as_jobject())
  match made {
    Some(obj) => SortedList_BatchedCallback::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SortedList_BatchedCallback::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_sorted_list_batched_callback__on_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/recyclerview/widget/SortedList$BatchedCallback", b"onChanged", b"(II)V", false)
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SortedList.BatchedCallback#onChanged(int,%20int)>
pub fn[T2] SortedList_BatchedCallback::on_changed(self : SortedList_BatchedCallback[T2], position : Int, count : Int) -> Unit {
  let args = m_sorted_list_batched_callback__on_changed.borrow_args(2)
  args.set_i32(0, position)
  args.set_i32(1, count)
  m_sorted_list_batched_callback__on_changed.invoke_void(self.0, args)
  m_sorted_list_batched_callback__on_changed.release_args()
}

let m_sorted_list_batched_callback__on_changed_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/recyclerview/widget/SortedList$BatchedCallback", b"onChanged", b"(IILjava/lang/Object;)V", false)
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SortedList.BatchedCallback#onChanged(int,%20int,%20java.lang.Object)>
pub fn[T2, T : @JavaLang.IsObject] SortedList_BatchedCallback::on_changed_object(self : SortedList_BatchedCallback[T2], position : Int, count : Int, payload : T) -> Unit {
  let args = m_sorted_list_batched_callback__on_changed_object.borrow_args(3)
  args.set_i32(0, position)
  args.set_i32(1, count)
  let held2 = payload.as_object().as_jobject()
  args.set_obj(2, held2)
  m_sorted_list_batched_callback__on_changed_object.invoke_void(self.0, args)
  m_sorted_list_batched_callback__on_changed_object.release_args()
  @JniRuntime.keepalive(held2)
}

let m_sorted_list_batched_callback__on_inserted : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/recyclerview/widget/SortedList$BatchedCallback", b"onInserted", b"(II)V", false)
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SortedList.BatchedCallback#onInserted(int,%20int)>
pub fn[T2] SortedList_BatchedCallback::on_inserted(self : SortedList_BatchedCallback[T2], position : Int, count : Int) -> Unit {
  let args = m_sorted_list_batched_callback__on_inserted.borrow_args(2)
  args.set_i32(0, position)
  args.set_i32(1, count)
  m_sorted_list_batched_callback__on_inserted.invoke_void(self.0, args)
  m_sorted_list_batched_callback__on_inserted.release_args()
}

let m_sorted_list_batched_callback__on_moved : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/recyclerview/widget/SortedList$BatchedCallback", b"onMoved", b"(II)V", false)
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SortedList.BatchedCallback#onMoved(int,%20int)>
pub fn[T2] SortedList_BatchedCallback::on_moved(self : SortedList_BatchedCallback[T2], from_position : Int, to_position : Int) -> Unit {
  let args = m_sorted_list_batched_callback__on_moved.borrow_args(2)
  args.set_i32(0, from_position)
  args.set_i32(1, to_position)
  m_sorted_list_batched_callback__on_moved.invoke_void(self.0, args)
  m_sorted_list_batched_callback__on_moved.release_args()
}

let m_sorted_list_batched_callback__on_removed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/recyclerview/widget/SortedList$BatchedCallback", b"onRemoved", b"(II)V", false)
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/SortedList.BatchedCallback#onRemoved(int,%20int)>
pub fn[T2] SortedList_BatchedCallback::on_removed(self : SortedList_BatchedCallback[T2], position : Int, count : Int) -> Unit {
  let args = m_sorted_list_batched_callback__on_removed.borrow_args(2)
  args.set_i32(0, position)
  args.set_i32(1, count)
  m_sorted_list_batched_callback__on_removed.invoke_void(self.0, args)
  m_sorted_list_batched_callback__on_removed.release_args()
}

pub fn[T : @JniRuntime.JavaObject, T2] SortedList_BatchedCallback::cast(obj : T) -> SortedList_BatchedCallback[T2]? {
  @JniRuntime.cast(obj.as_jobject())
}

/// Indicates whether some other object is &quot;equal to&quot; this comparator.
/// Docs: <https://developer.android.com/reference/java/util/Comparator#equals(java.lang.Object)>
pub fn[T2, T : @JavaLang.IsObject] SortedList_BatchedCallback::equals(self : SortedList_BatchedCallback[T2], obj : T) -> Bool {
  let super_ : @JavaUtil.Comparator[T2] = @JavaUtil.Comparator::from_jobject(self.0)
  super_.equals(obj)
}

/// Returns a comparator that imposes the reverse ordering of this comparator.
/// signature: ()Ljava/util/Comparator<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Comparator#reversed()>
pub fn[T2] SortedList_BatchedCallback::reversed(self : SortedList_BatchedCallback[T2]) -> @JavaUtil.Comparator[T2]? {
  let super_ : @JavaUtil.Comparator[T2] = @JavaUtil.Comparator::from_jobject(self.0)
  super_.reversed()
}

/// Returns a lexicographic-order comparator with another comparator.
/// signature: (Ljava/util/Comparator<-TT;>;)Ljava/util/Comparator<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Comparator#thenComparing(java.util.Comparator)>
pub fn[T2, T : @JavaUtil.IsComparator] SortedList_BatchedCallback::then_comparing(self : SortedList_BatchedCallback[T2], other : T) -> @JavaUtil.Comparator[T2]? {
  let super_ : @JavaUtil.Comparator[T2] = @JavaUtil.Comparator::from_jobject(self.0)
  super_.then_comparing(other)
}

/// Returns a lexicographic-order comparator with a function that extracts a key to be compared with the given `Comparator`.
/// signature: <U:Ljava/lang/Object;>(Ljava/util/function/Function<-TT;+TU;>;Ljava/util/Comparator<-TU;>;)Ljava/util/Comparator<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Comparator#thenComparing(java.util.function.Function,%20java.util.Comparator)>
pub fn[T2, T0 : @JavaUtilFunction.IsFunction, T1 : @JavaUtil.IsComparator] SortedList_BatchedCallback::then_comparing_function_comparator(self : SortedList_BatchedCallback[T2], key_extractor : T0, key_comparator : T1) -> @JavaUtil.Comparator[T2]? {
  let super_ : @JavaUtil.Comparator[T2] = @JavaUtil.Comparator::from_jobject(self.0)
  super_.then_comparing_function_comparator(key_extractor, key_comparator)
}

/// Returns a lexicographic-order comparator with a function that extracts a `Comparable` sort key.
/// signature: <U::Ljava/lang/Comparable<-TU;>;>(Ljava/util/function/Function<-TT;+TU;>;)Ljava/util/Comparator<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Comparator#thenComparing(java.util.function.Function)>
pub fn[T2, T : @JavaUtilFunction.IsFunction] SortedList_BatchedCallback::then_comparing_function(self : SortedList_BatchedCallback[T2], key_extractor : T) -> @JavaUtil.Comparator[T2]? {
  let super_ : @JavaUtil.Comparator[T2] = @JavaUtil.Comparator::from_jobject(self.0)
  super_.then_comparing_function(key_extractor)
}

/// Returns a lexicographic-order comparator with a function that extracts an `int` sort key.
/// signature: (Ljava/util/function/ToIntFunction<-TT;>;)Ljava/util/Comparator<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Comparator#thenComparingInt(java.util.function.ToIntFunction)>
pub fn[T2, T : @JavaUtilFunction.IsToIntFunction] SortedList_BatchedCallback::then_comparing_int(self : SortedList_BatchedCallback[T2], key_extractor : T) -> @JavaUtil.Comparator[T2]? {
  let super_ : @JavaUtil.Comparator[T2] = @JavaUtil.Comparator::from_jobject(self.0)
  super_.then_comparing_int(key_extractor)
}

/// Returns a lexicographic-order comparator with a function that extracts a `long` sort key.
/// signature: (Ljava/util/function/ToLongFunction<-TT;>;)Ljava/util/Comparator<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Comparator#thenComparingLong(java.util.function.ToLongFunction)>
pub fn[T2, T : @JavaUtilFunction.IsToLongFunction] SortedList_BatchedCallback::then_comparing_long(self : SortedList_BatchedCallback[T2], key_extractor : T) -> @JavaUtil.Comparator[T2]? {
  let super_ : @JavaUtil.Comparator[T2] = @JavaUtil.Comparator::from_jobject(self.0)
  super_.then_comparing_long(key_extractor)
}

/// Returns a lexicographic-order comparator with a function that extracts a `double` sort key.
/// signature: (Ljava/util/function/ToDoubleFunction<-TT;>;)Ljava/util/Comparator<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Comparator#thenComparingDouble(java.util.function.ToDoubleFunction)>
pub fn[T2, T : @JavaUtilFunction.IsToDoubleFunction] SortedList_BatchedCallback::then_comparing_double(self : SortedList_BatchedCallback[T2], key_extractor : T) -> @JavaUtil.Comparator[T2]? {
  let super_ : @JavaUtil.Comparator[T2] = @JavaUtil.Comparator::from_jobject(self.0)
  super_.then_comparing_double(key_extractor)
}

