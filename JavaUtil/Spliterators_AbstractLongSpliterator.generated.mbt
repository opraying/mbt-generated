///|
/// An abstract `Spliterator.OfLong` that implements `trySplit` to permit limited parallelism.
/// Docs: <https://developer.android.com/reference/java/util/Spliterators.AbstractLongSpliterator>
/// java: java.util.Spliterators$AbstractLongSpliterator
pub struct Spliterators_AbstractLongSpliterator(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Spliterators_AbstractLongSpliterator with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Spliterators_AbstractLongSpliterator with fn from_jobject(
  obj,
) {
  Spliterators_AbstractLongSpliterator(obj)
}

///|
pub impl @JniRuntime.JavaObject for Spliterators_AbstractLongSpliterator with fn static_class_name() {
  Some(b"java/util/Spliterators$AbstractLongSpliterator")
}

///|
pub impl Eq for Spliterators_AbstractLongSpliterator with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Spliterators_AbstractLongSpliterator with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Spliterators_AbstractLongSpliterator with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Spliterators_AbstractLongSpliterator with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Spliterators_AbstractLongSpliterator with Eq::{equal, not_equal}

///|
pub extend Spliterators_AbstractLongSpliterator with Hash::{hash_combine, hash}

///|
pub extend Spliterators_AbstractLongSpliterator with Show::{output, to_string}

///|
pub impl @debug.Debug for Spliterators_AbstractLongSpliterator with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "Spliterators_AbstractLongSpliterator",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Spliterators_AbstractLongSpliterator with @debug.Debug::{to_repr}

///|
pub(open) trait IsSpliterators_AbstractLongSpliterator {
  fn as_spliterators_abstract_long_spliterator(Self) -> Spliterators_AbstractLongSpliterator
}

///|
pub impl IsSpliterators_AbstractLongSpliterator for Spliterators_AbstractLongSpliterator with fn as_spliterators_abstract_long_spliterator(
  self,
) {
  self
}

///|
pub extend Spliterators_AbstractLongSpliterator with IsSpliterators_AbstractLongSpliterator::{
  as_spliterators_abstract_long_spliterator,
}

///|
pub impl @JavaLang.IsObject for Spliterators_AbstractLongSpliterator with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Spliterators_AbstractLongSpliterator with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl IsSpliterator for Spliterators_AbstractLongSpliterator with fn as_spliterator(
  self,
) {
  Spliterator::from_jobject(self.0)
}

///|
pub extend Spliterators_AbstractLongSpliterator with IsSpliterator::{
  as_spliterator,
}

///|
pub impl IsSpliterator_OfLong for Spliterators_AbstractLongSpliterator with fn as_spliterator_of_long(
  self,
) {
  Spliterator_OfLong::from_jobject(self.0)
}

///|
pub extend Spliterators_AbstractLongSpliterator with IsSpliterator_OfLong::{
  as_spliterator_of_long,
}

///|
pub impl IsSpliterator_OfPrimitive for Spliterators_AbstractLongSpliterator with fn as_spliterator_of_primitive(
  self,
) {
  Spliterator_OfPrimitive::from_jobject(self.0)
}

///|
pub extend Spliterators_AbstractLongSpliterator with IsSpliterator_OfPrimitive::{
  as_spliterator_of_primitive,
}

///|
let m_spliterators_abstract_long_spliterator__characteristics : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Spliterators$AbstractLongSpliterator", b"characteristics", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/Spliterators.AbstractLongSpliterator#characteristics()>
pub fn Spliterators_AbstractLongSpliterator::characteristics(
  self : Spliterators_AbstractLongSpliterator,
) -> Int32 {
  let value = m_spliterators_abstract_long_spliterator__characteristics.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_spliterators_abstract_long_spliterator__estimate_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Spliterators$AbstractLongSpliterator", b"estimateSize", b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/Spliterators.AbstractLongSpliterator#estimateSize()>
pub fn Spliterators_AbstractLongSpliterator::estimate_size(
  self : Spliterators_AbstractLongSpliterator,
) -> Int64 {
  let value = m_spliterators_abstract_long_spliterator__estimate_size.invoke_i64_0(
    self.0,
  )
  value
}

///|
let m_spliterators_abstract_long_spliterator__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Spliterators$AbstractLongSpliterator", b"<init>", b"(JI)V", false,
)

///|
/// Creates a spliterator reporting the given estimated size and characteristics.
/// Docs: <https://developer.android.com/reference/java/util/Spliterators.AbstractLongSpliterator#AbstractLongSpliterator(long,%20int)>
pub fn Spliterators_AbstractLongSpliterator::new(
  est : Int64,
  additional_characteristics : Int32,
) -> Spliterators_AbstractLongSpliterator {
  let args = m_spliterators_abstract_long_spliterator__new.borrow_args(2)
  args.set_i64(0, est)
  args.set_i32(1, additional_characteristics)
  let made = m_spliterators_abstract_long_spliterator__new.invoke_new(args)
  m_spliterators_abstract_long_spliterator__new.release_args()
  match made {
    Some(obj) => Spliterators_AbstractLongSpliterator::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Spliterators_AbstractLongSpliterator::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_spliterators_abstract_long_spliterator__try_split : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Spliterators$AbstractLongSpliterator", b"trySplit", b"()Ljava/util/Spliterator$OfLong;",
  false,
)

///|
/// This implementation permits limited parallelism.
/// Docs: <https://developer.android.com/reference/java/util/Spliterators.AbstractLongSpliterator#trySplit()>
pub fn Spliterators_AbstractLongSpliterator::try_split(
  self : Spliterators_AbstractLongSpliterator,
) -> Spliterator_OfLong? {
  let value = m_spliterators_abstract_long_spliterator__try_split.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(Spliterator_OfLong::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Spliterators_AbstractLongSpliterator::cast(
  obj : T,
) -> Spliterators_AbstractLongSpliterator? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/java/util/Spliterator.OfLong#tryAdvance(java.util.function.LongConsumer)>
pub fn[T : @JavaUtilFunction.IsLongConsumer] Spliterators_AbstractLongSpliterator::try_advance_long_consumer(
  self : Spliterators_AbstractLongSpliterator,
  action : T,
) -> Bool {
  self.as_spliterator_of_long().try_advance_long_consumer(action)
}

///|
/// Docs: <https://developer.android.com/reference/java/util/Spliterator.OfLong#forEachRemaining(java.util.function.LongConsumer)>
pub fn[T : @JavaUtilFunction.IsLongConsumer] Spliterators_AbstractLongSpliterator::for_each_remaining_long_consumer(
  self : Spliterators_AbstractLongSpliterator,
  action : T,
) -> Unit {
  self.as_spliterator_of_long().for_each_remaining_long_consumer(action)
}

///|
/// signature: (Ljava/util/function/Consumer<-Ljava/lang/Long;>;)Z
/// Docs: <https://developer.android.com/reference/java/util/Spliterator.OfLong#tryAdvance(java.util.function.Consumer)>
pub fn[T : @JavaUtilFunction.IsConsumer] Spliterators_AbstractLongSpliterator::try_advance(
  self : Spliterators_AbstractLongSpliterator,
  action : T,
) -> Bool {
  self.as_spliterator_of_long().try_advance(action)
}

///|
/// signature: (Ljava/util/function/Consumer<-Ljava/lang/Long;>;)V
/// Docs: <https://developer.android.com/reference/java/util/Spliterator.OfLong#forEachRemaining(java.util.function.Consumer)>
pub fn[T : @JavaUtilFunction.IsConsumer] Spliterators_AbstractLongSpliterator::for_each_remaining(
  self : Spliterators_AbstractLongSpliterator,
  action : T,
) -> Unit {
  self.as_spliterator_of_long().for_each_remaining(action)
}

///|
/// Convenience method that returns `#estimateSize()` if this Spliterator is `#SIZED`, else `-1`.
/// Docs: <https://developer.android.com/reference/java/util/Spliterator#getExactSizeIfKnown()>
pub fn Spliterators_AbstractLongSpliterator::exact_size_if_known(
  self : Spliterators_AbstractLongSpliterator,
) -> Int64 {
  let super_ : Spliterator[@JniRuntime.JObject] = Spliterator::from_jobject(
    self.0,
  )
  super_.exact_size_if_known()
}

///|
/// Returns `true` if this Spliterator's #characteristics} contain all of the given characteristics.
/// Docs: <https://developer.android.com/reference/java/util/Spliterator#hasCharacteristics(int)>
pub fn Spliterators_AbstractLongSpliterator::has_characteristics(
  self : Spliterators_AbstractLongSpliterator,
  characteristics : Int32,
) -> Bool {
  let super_ : Spliterator[@JniRuntime.JObject] = Spliterator::from_jobject(
    self.0,
  )
  super_.has_characteristics(characteristics)
}

///|
/// If this Spliterator's source is `#SORTED` by a `Comparator`, returns that `Comparator`.
/// signature: ()Ljava/util/Comparator<-TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Spliterator#getComparator()>
pub fn Spliterators_AbstractLongSpliterator::comparator(
  self : Spliterators_AbstractLongSpliterator,
) -> Comparator[@JniRuntime.JObject]? {
  let super_ : Spliterator[@JniRuntime.JObject] = Spliterator::from_jobject(
    self.0,
  )
  super_.comparator()
}
