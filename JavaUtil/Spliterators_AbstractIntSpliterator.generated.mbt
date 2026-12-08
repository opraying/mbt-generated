///|
/// An abstract `Spliterator.OfInt` that implements `trySplit` to permit limited parallelism.
/// Docs: <https://developer.android.com/reference/java/util/Spliterators.AbstractIntSpliterator>
/// java: java.util.Spliterators$AbstractIntSpliterator
pub struct Spliterators_AbstractIntSpliterator(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Spliterators_AbstractIntSpliterator with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Spliterators_AbstractIntSpliterator with fn from_jobject(
  obj,
) {
  Spliterators_AbstractIntSpliterator(obj)
}

///|
pub impl @JniRuntime.JavaObject for Spliterators_AbstractIntSpliterator with fn static_class_name() {
  Some(b"java/util/Spliterators$AbstractIntSpliterator")
}

///|
pub impl Eq for Spliterators_AbstractIntSpliterator with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Spliterators_AbstractIntSpliterator with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Spliterators_AbstractIntSpliterator with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Spliterators_AbstractIntSpliterator with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Spliterators_AbstractIntSpliterator with Eq::{equal, not_equal}

///|
pub extend Spliterators_AbstractIntSpliterator with Hash::{hash_combine, hash}

///|
pub extend Spliterators_AbstractIntSpliterator with Show::{output, to_string}

///|
pub impl @debug.Debug for Spliterators_AbstractIntSpliterator with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "Spliterators_AbstractIntSpliterator",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Spliterators_AbstractIntSpliterator with @debug.Debug::{to_repr}

///|
pub(open) trait IsSpliterators_AbstractIntSpliterator {
  fn as_spliterators_abstract_int_spliterator(Self) -> Spliterators_AbstractIntSpliterator
}

///|
pub impl IsSpliterators_AbstractIntSpliterator for Spliterators_AbstractIntSpliterator with fn as_spliterators_abstract_int_spliterator(
  self,
) {
  self
}

///|
pub extend Spliterators_AbstractIntSpliterator with IsSpliterators_AbstractIntSpliterator::{
  as_spliterators_abstract_int_spliterator,
}

///|
pub impl @JavaLang.IsObject for Spliterators_AbstractIntSpliterator with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Spliterators_AbstractIntSpliterator with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl IsSpliterator for Spliterators_AbstractIntSpliterator with fn as_spliterator(
  self,
) {
  Spliterator::from_jobject(self.0)
}

///|
pub extend Spliterators_AbstractIntSpliterator with IsSpliterator::{
  as_spliterator,
}

///|
pub impl IsSpliterator_OfInt for Spliterators_AbstractIntSpliterator with fn as_spliterator_of_int(
  self,
) {
  Spliterator_OfInt::from_jobject(self.0)
}

///|
pub extend Spliterators_AbstractIntSpliterator with IsSpliterator_OfInt::{
  as_spliterator_of_int,
}

///|
pub impl IsSpliterator_OfPrimitive for Spliterators_AbstractIntSpliterator with fn as_spliterator_of_primitive(
  self,
) {
  Spliterator_OfPrimitive::from_jobject(self.0)
}

///|
pub extend Spliterators_AbstractIntSpliterator with IsSpliterator_OfPrimitive::{
  as_spliterator_of_primitive,
}

///|
let m_spliterators_abstract_int_spliterator__characteristics : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Spliterators$AbstractIntSpliterator", b"characteristics", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/Spliterators.AbstractIntSpliterator#characteristics()>
pub fn Spliterators_AbstractIntSpliterator::characteristics(
  self : Spliterators_AbstractIntSpliterator,
) -> Int32 {
  let value = m_spliterators_abstract_int_spliterator__characteristics.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_spliterators_abstract_int_spliterator__estimate_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Spliterators$AbstractIntSpliterator", b"estimateSize", b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/Spliterators.AbstractIntSpliterator#estimateSize()>
pub fn Spliterators_AbstractIntSpliterator::estimate_size(
  self : Spliterators_AbstractIntSpliterator,
) -> Int64 {
  let value = m_spliterators_abstract_int_spliterator__estimate_size.invoke_i64_0(
    self.0,
  )
  value
}

///|
let m_spliterators_abstract_int_spliterator__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Spliterators$AbstractIntSpliterator", b"<init>", b"(JI)V", false,
)

///|
/// Creates a spliterator reporting the given estimated size and characteristics.
/// Docs: <https://developer.android.com/reference/java/util/Spliterators.AbstractIntSpliterator#AbstractIntSpliterator(long,%20int)>
pub fn Spliterators_AbstractIntSpliterator::new(
  est : Int64,
  additional_characteristics : Int32,
) -> Spliterators_AbstractIntSpliterator {
  let args = m_spliterators_abstract_int_spliterator__new.borrow_args(2)
  args.set_i64(0, est)
  args.set_i32(1, additional_characteristics)
  let made = m_spliterators_abstract_int_spliterator__new.invoke_new(args)
  m_spliterators_abstract_int_spliterator__new.release_args()
  match made {
    Some(obj) => Spliterators_AbstractIntSpliterator::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Spliterators_AbstractIntSpliterator::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_spliterators_abstract_int_spliterator__try_split : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Spliterators$AbstractIntSpliterator", b"trySplit", b"()Ljava/util/Spliterator$OfInt;",
  false,
)

///|
/// This implementation permits limited parallelism.
/// Docs: <https://developer.android.com/reference/java/util/Spliterators.AbstractIntSpliterator#trySplit()>
pub fn Spliterators_AbstractIntSpliterator::try_split(
  self : Spliterators_AbstractIntSpliterator,
) -> Spliterator_OfInt? {
  let value = m_spliterators_abstract_int_spliterator__try_split.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(Spliterator_OfInt::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Spliterators_AbstractIntSpliterator::cast(
  obj : T,
) -> Spliterators_AbstractIntSpliterator? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/java/util/Spliterator.OfInt#tryAdvance(java.util.function.IntConsumer)>
pub fn[T : @JavaUtilFunction.IsIntConsumer] Spliterators_AbstractIntSpliterator::try_advance_int_consumer(
  self : Spliterators_AbstractIntSpliterator,
  action : T,
) -> Bool {
  self.as_spliterator_of_int().try_advance_int_consumer(action)
}

///|
/// Docs: <https://developer.android.com/reference/java/util/Spliterator.OfInt#forEachRemaining(java.util.function.IntConsumer)>
pub fn[T : @JavaUtilFunction.IsIntConsumer] Spliterators_AbstractIntSpliterator::for_each_remaining_int_consumer(
  self : Spliterators_AbstractIntSpliterator,
  action : T,
) -> Unit {
  self.as_spliterator_of_int().for_each_remaining_int_consumer(action)
}

///|
/// signature: (Ljava/util/function/Consumer<-Ljava/lang/Integer;>;)Z
/// Docs: <https://developer.android.com/reference/java/util/Spliterator.OfInt#tryAdvance(java.util.function.Consumer)>
pub fn[T : @JavaUtilFunction.IsConsumer] Spliterators_AbstractIntSpliterator::try_advance(
  self : Spliterators_AbstractIntSpliterator,
  action : T,
) -> Bool {
  self.as_spliterator_of_int().try_advance(action)
}

///|
/// signature: (Ljava/util/function/Consumer<-Ljava/lang/Integer;>;)V
/// Docs: <https://developer.android.com/reference/java/util/Spliterator.OfInt#forEachRemaining(java.util.function.Consumer)>
pub fn[T : @JavaUtilFunction.IsConsumer] Spliterators_AbstractIntSpliterator::for_each_remaining(
  self : Spliterators_AbstractIntSpliterator,
  action : T,
) -> Unit {
  self.as_spliterator_of_int().for_each_remaining(action)
}

///|
/// Convenience method that returns `#estimateSize()` if this Spliterator is `#SIZED`, else `-1`.
/// Docs: <https://developer.android.com/reference/java/util/Spliterator#getExactSizeIfKnown()>
pub fn Spliterators_AbstractIntSpliterator::exact_size_if_known(
  self : Spliterators_AbstractIntSpliterator,
) -> Int64 {
  let super_ : Spliterator[@JniRuntime.JObject] = Spliterator::from_jobject(
    self.0,
  )
  super_.exact_size_if_known()
}

///|
/// Returns `true` if this Spliterator's #characteristics} contain all of the given characteristics.
/// Docs: <https://developer.android.com/reference/java/util/Spliterator#hasCharacteristics(int)>
pub fn Spliterators_AbstractIntSpliterator::has_characteristics(
  self : Spliterators_AbstractIntSpliterator,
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
pub fn Spliterators_AbstractIntSpliterator::comparator(
  self : Spliterators_AbstractIntSpliterator,
) -> Comparator[@JniRuntime.JObject]? {
  let super_ : Spliterator[@JniRuntime.JObject] = Spliterator::from_jobject(
    self.0,
  )
  super_.comparator()
}
