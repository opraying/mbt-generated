///|
/// An object for traversing and partitioning elements of a source.
/// signature: <T:Ljava/lang/Object;>Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/java/util/Spliterator>
/// java: java.util.Spliterator
pub struct Spliterator[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for Spliterator[T] with fn as_jobject(self) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for Spliterator[T] with fn from_jobject(obj) {
  Spliterator(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for Spliterator[T] with fn static_class_name() {
  Some(b"java/util/Spliterator")
}

///|
pub impl[T] Eq for Spliterator[T] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T] Hash for Spliterator[T] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for Spliterator[T] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Spliterator with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Spliterator with Eq::{equal, not_equal}

///|
pub extend Spliterator with Hash::{hash_combine, hash}

///|
pub extend Spliterator with Show::{output, to_string}

///|
pub impl[T] @debug.Debug for Spliterator[T] with fn to_repr(self) {
  @debug.Repr::opaque_("Spliterator", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Spliterator with @debug.Debug::{to_repr}

///|
pub(open) trait IsSpliterator {
  fn as_spliterator(Self) -> Spliterator[@JniRuntime.JObject]
}

///|
pub impl[T] IsSpliterator for Spliterator[T] with fn as_spliterator(self) {
  Spliterator::from_jobject(self.0)
}

///|
pub extend Spliterator with IsSpliterator::{as_spliterator}

///|
pub impl[T] @JavaLang.IsObject for Spliterator[T] with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Spliterator with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/java/util/Spliterator#CONCURRENT>
pub const Spliterator_CONCURRENT : Int32 = 4096

///|
/// Docs: <https://developer.android.com/reference/java/util/Spliterator#DISTINCT>
pub const Spliterator_DISTINCT : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/java/util/Spliterator#IMMUTABLE>
pub const Spliterator_IMMUTABLE : Int32 = 1024

///|
/// Docs: <https://developer.android.com/reference/java/util/Spliterator#NONNULL>
pub const Spliterator_NONNULL : Int32 = 256

///|
/// Docs: <https://developer.android.com/reference/java/util/Spliterator#ORDERED>
pub const Spliterator_ORDERED : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/java/util/Spliterator#SIZED>
pub const Spliterator_SIZED : Int32 = 64

///|
/// Docs: <https://developer.android.com/reference/java/util/Spliterator#SORTED>
pub const Spliterator_SORTED : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/java/util/Spliterator#SUBSIZED>
pub const Spliterator_SUBSIZED : Int32 = 16384

///|
let m_spliterator__characteristics : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Spliterator", b"characteristics", b"()I", false,
)

///|
/// Returns a set of characteristics of this Spliterator and its elements.
/// Docs: <https://developer.android.com/reference/java/util/Spliterator#characteristics()>
pub fn[T] Spliterator::characteristics(self : Spliterator[T]) -> Int32 {
  let value = m_spliterator__characteristics.invoke_i32_0(self.0)
  value
}

///|
let m_spliterator__comparator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Spliterator", b"getComparator", b"()Ljava/util/Comparator;", false,
)

///|
/// If this Spliterator's source is `#SORTED` by a `Comparator`, returns that `Comparator`.
/// signature: ()Ljava/util/Comparator<-TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Spliterator#getComparator()>
pub fn[T] Spliterator::comparator(
  self : Spliterator[T],
) -> Comparator[@JniRuntime.JObject]? {
  let value = m_spliterator__comparator.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Comparator::from_jobject(obj))
  }
}

///|
let m_spliterator__estimate_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Spliterator", b"estimateSize", b"()J", false,
)

///|
/// Returns an estimate of the number of elements that would be encountered by a `#forEachRemaining` traversal, or returns Long#MAX_VALUE} if infinite, unknown, or too expensive to compute.
/// Docs: <https://developer.android.com/reference/java/util/Spliterator#estimateSize()>
pub fn[T] Spliterator::estimate_size(self : Spliterator[T]) -> Int64 {
  let value = m_spliterator__estimate_size.invoke_i64_0(self.0)
  value
}

///|
let m_spliterator__exact_size_if_known : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Spliterator", b"getExactSizeIfKnown", b"()J", false,
)

///|
/// Convenience method that returns `#estimateSize()` if this Spliterator is `#SIZED`, else `-1`.
/// Docs: <https://developer.android.com/reference/java/util/Spliterator#getExactSizeIfKnown()>
pub fn[T] Spliterator::exact_size_if_known(self : Spliterator[T]) -> Int64 {
  let value = m_spliterator__exact_size_if_known.invoke_i64_0(self.0)
  value
}

///|
let m_spliterator__for_each_remaining : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Spliterator", b"forEachRemaining", b"(Ljava/util/function/Consumer;)V",
  false,
)

///|
/// Performs the given action for each remaining element, sequentially in the current thread, until all elements have been processed or the action throws an exception.
/// signature: (Ljava/util/function/Consumer<-TT;>;)V
/// Docs: <https://developer.android.com/reference/java/util/Spliterator#forEachRemaining(java.util.function.Consumer)>
pub fn[T, W : @JavaUtilFunction.IsConsumer] Spliterator::for_each_remaining(
  self : Spliterator[T],
  action : W,
) -> Unit {
  m_spliterator__for_each_remaining.invoke_void_obj(
    self.0,
    action.as_consumer().as_jobject(),
  )
}

///|
let m_spliterator__has_characteristics : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Spliterator", b"hasCharacteristics", b"(I)Z", false,
)

///|
/// Returns `true` if this Spliterator's #characteristics} contain all of the given characteristics.
/// Docs: <https://developer.android.com/reference/java/util/Spliterator#hasCharacteristics(int)>
pub fn[T] Spliterator::has_characteristics(
  self : Spliterator[T],
  characteristics : Int32,
) -> Bool {
  let value = m_spliterator__has_characteristics.invoke_bool_i32(
    self.0,
    characteristics,
  )
  value
}

///|
let m_spliterator__try_advance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Spliterator", b"tryAdvance", b"(Ljava/util/function/Consumer;)Z", false,
)

///|
/// If a remaining element exists, performs the given action on it, returning `true`; else returns `false`.
/// signature: (Ljava/util/function/Consumer<-TT;>;)Z
/// Docs: <https://developer.android.com/reference/java/util/Spliterator#tryAdvance(java.util.function.Consumer)>
pub fn[T, W : @JavaUtilFunction.IsConsumer] Spliterator::try_advance(
  self : Spliterator[T],
  action : W,
) -> Bool {
  let value = m_spliterator__try_advance.invoke_bool_obj(
    self.0,
    action.as_consumer().as_jobject(),
  )
  value
}

///|
let m_spliterator__try_split : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Spliterator", b"trySplit", b"()Ljava/util/Spliterator;", false,
)

///|
/// If this spliterator can be partitioned, returns a Spliterator covering elements, that will, upon return from this method, not be covered by this Spliterator.
/// signature: ()Ljava/util/Spliterator<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Spliterator#trySplit()>
pub fn[T] Spliterator::try_split(self : Spliterator[T]) -> Spliterator[T]? {
  let value = m_spliterator__try_split.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Spliterator::from_jobject(obj))
  }
}

///|
pub fn[W : @JniRuntime.JavaObject, T] Spliterator::cast(
  obj : W,
) -> Spliterator[T]? {
  @JniRuntime.cast(obj.as_jobject())
}
