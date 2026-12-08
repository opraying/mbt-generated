///|
/// signature: <T:Ljava/lang/Object;>Ljava/lang/Object;Ljava/util/Iterator<TT;>;Lkotlin/jvm/internal/markers/KMappedMarker;
/// Docs: <https://developer.android.com/reference/androidx/core/view/TreeIterator>
/// java: androidx.core.view.TreeIterator
pub struct TreeIterator[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for TreeIterator[T] with fn as_jobject(self) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for TreeIterator[T] with fn from_jobject(obj) {
  TreeIterator(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for TreeIterator[T] with fn static_class_name() {
  Some(b"androidx/core/view/TreeIterator")
}

///|
pub impl[T] Eq for TreeIterator[T] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T] Hash for TreeIterator[T] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for TreeIterator[T] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TreeIterator with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TreeIterator with Eq::{equal, not_equal}

///|
pub extend TreeIterator with Hash::{hash_combine, hash}

///|
pub extend TreeIterator with Show::{output, to_string}

///|
pub impl[T] @debug.Debug for TreeIterator[T] with fn to_repr(self) {
  @debug.Repr::opaque_("TreeIterator", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend TreeIterator with @debug.Debug::{to_repr}

///|
pub(open) trait IsTreeIterator {
  fn as_tree_iterator(Self) -> TreeIterator[@JniRuntime.JObject]
}

///|
pub impl[T] IsTreeIterator for TreeIterator[T] with fn as_tree_iterator(self) {
  TreeIterator::from_jobject(self.0)
}

///|
pub extend TreeIterator with IsTreeIterator::{as_tree_iterator}

///|
pub impl[T] @JavaLang.IsObject for TreeIterator[T] with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TreeIterator with @JavaLang.IsObject::{as_object}

///|
pub impl[T] @JavaUtil.IsIterator for TreeIterator[T] with fn as_iterator(self) {
  @JavaUtil.Iterator::from_jobject(self.0)
}

///|
pub extend TreeIterator with @JavaUtil.IsIterator::{as_iterator}

///|
pub impl[T] @KotlinJvmInternalMarkers.IsKMappedMarker for TreeIterator[T] with fn as_k_mapped_marker(
  self,
) {
  @KotlinJvmInternalMarkers.KMappedMarker::from_jobject(self.0)
}

///|
pub extend TreeIterator with @KotlinJvmInternalMarkers.IsKMappedMarker::{
  as_k_mapped_marker,
}

///|
let m_tree_iterator__has_next : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/TreeIterator", b"hasNext", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/TreeIterator#hasNext()>
pub fn[T] TreeIterator::has_next(self : TreeIterator[T]) -> Bool {
  let value = m_tree_iterator__has_next.invoke_bool_0(self.0)
  value
}

///|
let m_tree_iterator__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/TreeIterator", b"<init>", b"(Ljava/util/Iterator;Lkotlin/jvm/functions/Function1;)V",
  false,
)

///|
/// signature: (Ljava/util/Iterator<+TT;>;Lkotlin/jvm/functions/Function1<-TT;+Ljava/util/Iterator<+TT;>;>;)V
/// Docs: <https://developer.android.com/reference/androidx/core/view/TreeIterator#TreeIterator(java.util.Iterator,%20kotlin.jvm.functions.Function1)>
pub fn[T, T0 : @JavaUtil.IsIterator, T1 : @KotlinJvmFunctions.IsFunction1] TreeIterator::new(
  root_iterator : T0,
  get_child_iterator : T1,
) -> TreeIterator[T] {
  let args = m_tree_iterator__new.borrow_args(2)
  let held0 = root_iterator.as_iterator().as_jobject()
  args.set_obj(0, held0)
  let held1 = get_child_iterator.as_function1().as_jobject()
  args.set_obj(1, held1)
  let made = m_tree_iterator__new.invoke_new(args)
  m_tree_iterator__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => TreeIterator::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TreeIterator::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_tree_iterator__next : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/TreeIterator", b"next", b"()Ljava/lang/Object;", false,
)

///|
/// signature: ()TT;
/// Docs: <https://developer.android.com/reference/androidx/core/view/TreeIterator#next()>
pub fn[T : @JniRuntime.JavaObject] TreeIterator::next(
  self : TreeIterator[T],
) -> T? {
  let value = m_tree_iterator__next.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(T::from_jobject(obj))
  }
}

///|
let m_tree_iterator__remove : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/TreeIterator", b"remove", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/TreeIterator#remove()>
pub fn[T] TreeIterator::remove(self : TreeIterator[T]) -> Unit {
  m_tree_iterator__remove.invoke_void_0(self.0)
}

///|
pub fn[W : @JniRuntime.JavaObject, T] TreeIterator::cast(
  obj : W,
) -> TreeIterator[T]? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Performs the given action for each remaining element until all elements have been processed or the action throws an exception.
/// signature: (Ljava/util/function/Consumer<-TE;>;)V
/// Docs: <https://developer.android.com/reference/java/util/Iterator#forEachRemaining(java.util.function.Consumer)>
pub fn[T, W : @JavaUtilFunction.IsConsumer] TreeIterator::for_each_remaining(
  self : TreeIterator[T],
  action : W,
) -> Unit {
  let super_ : @JavaUtil.Iterator[T] = @JavaUtil.Iterator::from_jobject(self.0)
  super_.for_each_remaining(action)
}

///|
/// Iterate this `java.util.Iterator` with MoonBit `Iter`.
/// Consumes this iterator: one JNI call per `hasNext`/`next`. Elements are
/// `T?` (`None` for Java `null`).
pub fn[T : @JniRuntime.JavaObject] TreeIterator::iter(
  self : TreeIterator[T],
) -> Iter[T?] {
  @JniRuntime.java_iterator_iter(self.0).map(fn(o) {
    match o {
      None => None
      Some(x) => Some(T::from_jobject(x))
    }
  })
}
