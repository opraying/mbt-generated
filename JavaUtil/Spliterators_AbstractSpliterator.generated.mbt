///|
/// An abstract `Spliterator` that implements `trySplit` to permit limited parallelism.
/// signature: <T:Ljava/lang/Object;>Ljava/lang/Object;Ljava/util/Spliterator<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Spliterators.AbstractSpliterator>
/// java: java.util.Spliterators$AbstractSpliterator
pub struct Spliterators_AbstractSpliterator[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for Spliterators_AbstractSpliterator[T] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for Spliterators_AbstractSpliterator[T] with fn from_jobject(
  obj,
) {
  Spliterators_AbstractSpliterator(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for Spliterators_AbstractSpliterator[T] with fn static_class_name() {
  Some(b"java/util/Spliterators$AbstractSpliterator")
}

///|
pub impl[T] Eq for Spliterators_AbstractSpliterator[T] with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl[T] Hash for Spliterators_AbstractSpliterator[T] with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for Spliterators_AbstractSpliterator[T] with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Spliterators_AbstractSpliterator with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Spliterators_AbstractSpliterator with Eq::{equal, not_equal}

///|
pub extend Spliterators_AbstractSpliterator with Hash::{hash_combine, hash}

///|
pub extend Spliterators_AbstractSpliterator with Show::{output, to_string}

///|
pub impl[T] @debug.Debug for Spliterators_AbstractSpliterator[T] with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "Spliterators_AbstractSpliterator",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Spliterators_AbstractSpliterator with @debug.Debug::{to_repr}

///|
pub(open) trait IsSpliterators_AbstractSpliterator {
  fn as_spliterators_abstract_spliterator(Self) -> Spliterators_AbstractSpliterator[
    @JniRuntime.JObject,
  ]
}

///|
pub impl[T] IsSpliterators_AbstractSpliterator for Spliterators_AbstractSpliterator[
  T,
] with fn as_spliterators_abstract_spliterator(self) {
  Spliterators_AbstractSpliterator::from_jobject(self.0)
}

///|
pub extend Spliterators_AbstractSpliterator with IsSpliterators_AbstractSpliterator::{
  as_spliterators_abstract_spliterator,
}

///|
pub impl[T] @JavaLang.IsObject for Spliterators_AbstractSpliterator[T] with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Spliterators_AbstractSpliterator with @JavaLang.IsObject::{as_object}

///|
pub impl[T] IsSpliterator for Spliterators_AbstractSpliterator[T] with fn as_spliterator(
  self,
) {
  Spliterator::from_jobject(self.0)
}

///|
pub extend Spliterators_AbstractSpliterator with IsSpliterator::{as_spliterator}

///|
let m_spliterators_abstract_spliterator__characteristics : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Spliterators$AbstractSpliterator", b"characteristics", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/Spliterators.AbstractSpliterator#characteristics()>
pub fn[T] Spliterators_AbstractSpliterator::characteristics(
  self : Spliterators_AbstractSpliterator[T],
) -> Int32 {
  let value = m_spliterators_abstract_spliterator__characteristics.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_spliterators_abstract_spliterator__estimate_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Spliterators$AbstractSpliterator", b"estimateSize", b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/Spliterators.AbstractSpliterator#estimateSize()>
pub fn[T] Spliterators_AbstractSpliterator::estimate_size(
  self : Spliterators_AbstractSpliterator[T],
) -> Int64 {
  let value = m_spliterators_abstract_spliterator__estimate_size.invoke_i64_0(
    self.0,
  )
  value
}

///|
let m_spliterators_abstract_spliterator__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Spliterators$AbstractSpliterator", b"<init>", b"(JI)V", false,
)

///|
/// Creates a spliterator reporting the given estimated size and additionalCharacteristics.
/// Docs: <https://developer.android.com/reference/java/util/Spliterators.AbstractSpliterator#AbstractSpliterator(long,%20int)>
pub fn[T] Spliterators_AbstractSpliterator::new(
  est : Int64,
  additional_characteristics : Int32,
) -> Spliterators_AbstractSpliterator[T] {
  let args = m_spliterators_abstract_spliterator__new.borrow_args(2)
  args.set_i64(0, est)
  args.set_i32(1, additional_characteristics)
  let made = m_spliterators_abstract_spliterator__new.invoke_new(args)
  m_spliterators_abstract_spliterator__new.release_args()
  match made {
    Some(obj) => Spliterators_AbstractSpliterator::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Spliterators_AbstractSpliterator::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_spliterators_abstract_spliterator__try_split : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Spliterators$AbstractSpliterator", b"trySplit", b"()Ljava/util/Spliterator;",
  false,
)

///|
/// This implementation permits limited parallelism.
/// signature: ()Ljava/util/Spliterator<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Spliterators.AbstractSpliterator#trySplit()>
pub fn[T] Spliterators_AbstractSpliterator::try_split(
  self : Spliterators_AbstractSpliterator[T],
) -> Spliterator[T]? {
  let value = m_spliterators_abstract_spliterator__try_split.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(Spliterator::from_jobject(obj))
  }
}

///|
pub fn[W : @JniRuntime.JavaObject, T] Spliterators_AbstractSpliterator::cast(
  obj : W,
) -> Spliterators_AbstractSpliterator[T]? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// If a remaining element exists, performs the given action on it, returning `true`; else returns `false`.
/// signature: (Ljava/util/function/Consumer<-TT;>;)Z
/// Docs: <https://developer.android.com/reference/java/util/Spliterator#tryAdvance(java.util.function.Consumer)>
pub fn[T, W : @JavaUtilFunction.IsConsumer] Spliterators_AbstractSpliterator::try_advance(
  self : Spliterators_AbstractSpliterator[T],
  action : W,
) -> Bool {
  let super_ : Spliterator[T] = Spliterator::from_jobject(self.0)
  super_.try_advance(action)
}

///|
/// Performs the given action for each remaining element, sequentially in the current thread, until all elements have been processed or the action throws an exception.
/// signature: (Ljava/util/function/Consumer<-TT;>;)V
/// Docs: <https://developer.android.com/reference/java/util/Spliterator#forEachRemaining(java.util.function.Consumer)>
pub fn[T, W : @JavaUtilFunction.IsConsumer] Spliterators_AbstractSpliterator::for_each_remaining(
  self : Spliterators_AbstractSpliterator[T],
  action : W,
) -> Unit {
  let super_ : Spliterator[T] = Spliterator::from_jobject(self.0)
  super_.for_each_remaining(action)
}

///|
/// Convenience method that returns `#estimateSize()` if this Spliterator is `#SIZED`, else `-1`.
/// Docs: <https://developer.android.com/reference/java/util/Spliterator#getExactSizeIfKnown()>
pub fn[T] Spliterators_AbstractSpliterator::exact_size_if_known(
  self : Spliterators_AbstractSpliterator[T],
) -> Int64 {
  let super_ : Spliterator[T] = Spliterator::from_jobject(self.0)
  super_.exact_size_if_known()
}

///|
/// Returns `true` if this Spliterator's #characteristics} contain all of the given characteristics.
/// Docs: <https://developer.android.com/reference/java/util/Spliterator#hasCharacteristics(int)>
pub fn[T] Spliterators_AbstractSpliterator::has_characteristics(
  self : Spliterators_AbstractSpliterator[T],
  characteristics : Int32,
) -> Bool {
  let super_ : Spliterator[T] = Spliterator::from_jobject(self.0)
  super_.has_characteristics(characteristics)
}

///|
/// If this Spliterator's source is `#SORTED` by a `Comparator`, returns that `Comparator`.
/// signature: ()Ljava/util/Comparator<-TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Spliterator#getComparator()>
pub fn[T] Spliterators_AbstractSpliterator::comparator(
  self : Spliterators_AbstractSpliterator[T],
) -> Comparator[@JniRuntime.JObject]? {
  let super_ : Spliterator[T] = Spliterator::from_jobject(self.0)
  super_.comparator()
}
