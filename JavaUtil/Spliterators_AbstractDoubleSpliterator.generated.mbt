///|
/// An abstract `Spliterator.OfDouble` that implements `trySplit` to permit limited parallelism.
/// Docs: <https://developer.android.com/reference/java/util/Spliterators.AbstractDoubleSpliterator>
/// java: java.util.Spliterators$AbstractDoubleSpliterator
pub struct Spliterators_AbstractDoubleSpliterator(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Spliterators_AbstractDoubleSpliterator with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Spliterators_AbstractDoubleSpliterator with fn from_jobject(
  obj,
) {
  Spliterators_AbstractDoubleSpliterator(obj)
}

///|
pub impl @JniRuntime.JavaObject for Spliterators_AbstractDoubleSpliterator with fn static_class_name() {
  Some(b"java/util/Spliterators$AbstractDoubleSpliterator")
}

///|
pub impl Eq for Spliterators_AbstractDoubleSpliterator with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for Spliterators_AbstractDoubleSpliterator with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Spliterators_AbstractDoubleSpliterator with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Spliterators_AbstractDoubleSpliterator with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Spliterators_AbstractDoubleSpliterator with Eq::{equal, not_equal}

///|
pub extend Spliterators_AbstractDoubleSpliterator with Hash::{
  hash_combine,
  hash,
}

///|
pub extend Spliterators_AbstractDoubleSpliterator with Show::{output, to_string}

///|
pub impl @debug.Debug for Spliterators_AbstractDoubleSpliterator with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "Spliterators_AbstractDoubleSpliterator",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Spliterators_AbstractDoubleSpliterator with @debug.Debug::{to_repr}

///|
pub(open) trait IsSpliterators_AbstractDoubleSpliterator {
  fn as_spliterators_abstract_double_spliterator(Self) -> Spliterators_AbstractDoubleSpliterator
}

///|
pub impl IsSpliterators_AbstractDoubleSpliterator for Spliterators_AbstractDoubleSpliterator with fn as_spliterators_abstract_double_spliterator(
  self,
) {
  self
}

///|
pub extend Spliterators_AbstractDoubleSpliterator with IsSpliterators_AbstractDoubleSpliterator::{
  as_spliterators_abstract_double_spliterator,
}

///|
pub impl @JavaLang.IsObject for Spliterators_AbstractDoubleSpliterator with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Spliterators_AbstractDoubleSpliterator with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl IsSpliterator for Spliterators_AbstractDoubleSpliterator with fn as_spliterator(
  self,
) {
  Spliterator::from_jobject(self.0)
}

///|
pub extend Spliterators_AbstractDoubleSpliterator with IsSpliterator::{
  as_spliterator,
}

///|
pub impl IsSpliterator_OfDouble for Spliterators_AbstractDoubleSpliterator with fn as_spliterator_of_double(
  self,
) {
  Spliterator_OfDouble::from_jobject(self.0)
}

///|
pub extend Spliterators_AbstractDoubleSpliterator with IsSpliterator_OfDouble::{
  as_spliterator_of_double,
}

///|
pub impl IsSpliterator_OfPrimitive for Spliterators_AbstractDoubleSpliterator with fn as_spliterator_of_primitive(
  self,
) {
  Spliterator_OfPrimitive::from_jobject(self.0)
}

///|
pub extend Spliterators_AbstractDoubleSpliterator with IsSpliterator_OfPrimitive::{
  as_spliterator_of_primitive,
}

///|
let m_spliterators_abstract_double_spliterator__characteristics : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Spliterators$AbstractDoubleSpliterator", b"characteristics", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/Spliterators.AbstractDoubleSpliterator#characteristics()>
pub fn Spliterators_AbstractDoubleSpliterator::characteristics(
  self : Spliterators_AbstractDoubleSpliterator,
) -> Int32 {
  let value = m_spliterators_abstract_double_spliterator__characteristics.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_spliterators_abstract_double_spliterator__estimate_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Spliterators$AbstractDoubleSpliterator", b"estimateSize", b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/Spliterators.AbstractDoubleSpliterator#estimateSize()>
pub fn Spliterators_AbstractDoubleSpliterator::estimate_size(
  self : Spliterators_AbstractDoubleSpliterator,
) -> Int64 {
  let value = m_spliterators_abstract_double_spliterator__estimate_size.invoke_i64_0(
    self.0,
  )
  value
}

///|
let m_spliterators_abstract_double_spliterator__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Spliterators$AbstractDoubleSpliterator", b"<init>", b"(JI)V", false,
)

///|
/// Creates a spliterator reporting the given estimated size and characteristics.
/// Docs: <https://developer.android.com/reference/java/util/Spliterators.AbstractDoubleSpliterator#AbstractDoubleSpliterator(long,%20int)>
pub fn Spliterators_AbstractDoubleSpliterator::new(
  est : Int64,
  additional_characteristics : Int32,
) -> Spliterators_AbstractDoubleSpliterator {
  let args = m_spliterators_abstract_double_spliterator__new.borrow_args(2)
  args.set_i64(0, est)
  args.set_i32(1, additional_characteristics)
  let made = m_spliterators_abstract_double_spliterator__new.invoke_new(args)
  m_spliterators_abstract_double_spliterator__new.release_args()
  match made {
    Some(obj) => Spliterators_AbstractDoubleSpliterator::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Spliterators_AbstractDoubleSpliterator::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_spliterators_abstract_double_spliterator__try_split : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Spliterators$AbstractDoubleSpliterator", b"trySplit", b"()Ljava/util/Spliterator$OfDouble;",
  false,
)

///|
/// This implementation permits limited parallelism.
/// Docs: <https://developer.android.com/reference/java/util/Spliterators.AbstractDoubleSpliterator#trySplit()>
pub fn Spliterators_AbstractDoubleSpliterator::try_split(
  self : Spliterators_AbstractDoubleSpliterator,
) -> Spliterator_OfDouble? {
  let value = m_spliterators_abstract_double_spliterator__try_split.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(Spliterator_OfDouble::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Spliterators_AbstractDoubleSpliterator::cast(
  obj : T,
) -> Spliterators_AbstractDoubleSpliterator? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/java/util/Spliterator.OfDouble#tryAdvance(java.util.function.DoubleConsumer)>
pub fn[T : @JavaUtilFunction.IsDoubleConsumer] Spliterators_AbstractDoubleSpliterator::try_advance_double_consumer(
  self : Spliterators_AbstractDoubleSpliterator,
  action : T,
) -> Bool {
  self.as_spliterator_of_double().try_advance_double_consumer(action)
}

///|
/// Docs: <https://developer.android.com/reference/java/util/Spliterator.OfDouble#forEachRemaining(java.util.function.DoubleConsumer)>
pub fn[T : @JavaUtilFunction.IsDoubleConsumer] Spliterators_AbstractDoubleSpliterator::for_each_remaining_double_consumer(
  self : Spliterators_AbstractDoubleSpliterator,
  action : T,
) -> Unit {
  self.as_spliterator_of_double().for_each_remaining_double_consumer(action)
}

///|
/// signature: (Ljava/util/function/Consumer<-Ljava/lang/Double;>;)Z
/// Docs: <https://developer.android.com/reference/java/util/Spliterator.OfDouble#tryAdvance(java.util.function.Consumer)>
pub fn[T : @JavaUtilFunction.IsConsumer] Spliterators_AbstractDoubleSpliterator::try_advance(
  self : Spliterators_AbstractDoubleSpliterator,
  action : T,
) -> Bool {
  self.as_spliterator_of_double().try_advance(action)
}

///|
/// signature: (Ljava/util/function/Consumer<-Ljava/lang/Double;>;)V
/// Docs: <https://developer.android.com/reference/java/util/Spliterator.OfDouble#forEachRemaining(java.util.function.Consumer)>
pub fn[T : @JavaUtilFunction.IsConsumer] Spliterators_AbstractDoubleSpliterator::for_each_remaining(
  self : Spliterators_AbstractDoubleSpliterator,
  action : T,
) -> Unit {
  self.as_spliterator_of_double().for_each_remaining(action)
}

///|
/// Convenience method that returns `#estimateSize()` if this Spliterator is `#SIZED`, else `-1`.
/// Docs: <https://developer.android.com/reference/java/util/Spliterator#getExactSizeIfKnown()>
pub fn Spliterators_AbstractDoubleSpliterator::exact_size_if_known(
  self : Spliterators_AbstractDoubleSpliterator,
) -> Int64 {
  let super_ : Spliterator[@JniRuntime.JObject] = Spliterator::from_jobject(
    self.0,
  )
  super_.exact_size_if_known()
}

///|
/// Returns `true` if this Spliterator's #characteristics} contain all of the given characteristics.
/// Docs: <https://developer.android.com/reference/java/util/Spliterator#hasCharacteristics(int)>
pub fn Spliterators_AbstractDoubleSpliterator::has_characteristics(
  self : Spliterators_AbstractDoubleSpliterator,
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
pub fn Spliterators_AbstractDoubleSpliterator::comparator(
  self : Spliterators_AbstractDoubleSpliterator,
) -> Comparator[@JniRuntime.JObject]? {
  let super_ : Spliterator[@JniRuntime.JObject] = Spliterator::from_jobject(
    self.0,
  )
  super_.comparator()
}
