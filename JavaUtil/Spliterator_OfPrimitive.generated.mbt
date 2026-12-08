///|
/// A Spliterator specialized for primitive values.
/// signature: <T:Ljava/lang/Object;T_CONS:Ljava/lang/Object;T_SPLITR::Ljava/util/Spliterator$OfPrimitive<TT;TT_CONS;TT_SPLITR;>;>Ljava/lang/Object;Ljava/util/Spliterator<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Spliterator.OfPrimitive>
/// java: java.util.Spliterator$OfPrimitive
pub struct Spliterator_OfPrimitive[T, TCons, TSplitr](@JniRuntime.JObject)

///|
pub impl[T, TCons, TSplitr] @JniRuntime.JavaObject for Spliterator_OfPrimitive[
  T,
  TCons,
  TSplitr,
] with fn as_jobject(self) {
  self.0
}

///|
pub impl[T, TCons, TSplitr] @JniRuntime.JavaObject for Spliterator_OfPrimitive[
  T,
  TCons,
  TSplitr,
] with fn from_jobject(obj) {
  Spliterator_OfPrimitive(obj)
}

///|
pub impl[T, TCons, TSplitr] @JniRuntime.JavaObject for Spliterator_OfPrimitive[
  T,
  TCons,
  TSplitr,
] with fn static_class_name() {
  Some(b"java/util/Spliterator$OfPrimitive")
}

///|
pub impl[T, TCons, TSplitr] Eq for Spliterator_OfPrimitive[T, TCons, TSplitr] with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl[T, TCons, TSplitr] Hash for Spliterator_OfPrimitive[T, TCons, TSplitr] with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T, TCons, TSplitr] Show for Spliterator_OfPrimitive[T, TCons, TSplitr] with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Spliterator_OfPrimitive with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Spliterator_OfPrimitive with Eq::{equal, not_equal}

///|
pub extend Spliterator_OfPrimitive with Hash::{hash_combine, hash}

///|
pub extend Spliterator_OfPrimitive with Show::{output, to_string}

///|
pub impl[T, TCons, TSplitr] @debug.Debug for Spliterator_OfPrimitive[
  T,
  TCons,
  TSplitr,
] with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Spliterator_OfPrimitive",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Spliterator_OfPrimitive with @debug.Debug::{to_repr}

///|
pub(open) trait IsSpliterator_OfPrimitive {
  fn as_spliterator_of_primitive(Self) -> Spliterator_OfPrimitive[
    @JniRuntime.JObject,
    @JniRuntime.JObject,
    @JniRuntime.JObject,
  ]
}

///|
pub impl[T, TCons, TSplitr] IsSpliterator_OfPrimitive for Spliterator_OfPrimitive[
  T,
  TCons,
  TSplitr,
] with fn as_spliterator_of_primitive(self) {
  Spliterator_OfPrimitive::from_jobject(self.0)
}

///|
pub extend Spliterator_OfPrimitive with IsSpliterator_OfPrimitive::{
  as_spliterator_of_primitive,
}

///|
pub impl[T, TCons, TSplitr] @JavaLang.IsObject for Spliterator_OfPrimitive[
  T,
  TCons,
  TSplitr,
] with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Spliterator_OfPrimitive with @JavaLang.IsObject::{as_object}

///|
pub impl[T, TCons, TSplitr] IsSpliterator for Spliterator_OfPrimitive[
  T,
  TCons,
  TSplitr,
] with fn as_spliterator(self) {
  Spliterator::from_jobject(self.0)
}

///|
pub extend Spliterator_OfPrimitive with IsSpliterator::{as_spliterator}

///|
let m_spliterator_of_primitive__for_each_remaining : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Spliterator$OfPrimitive", b"forEachRemaining", b"(Ljava/lang/Object;)V",
  false,
)

///|
/// Performs the given action for each remaining element, sequentially in the current thread, until all elements have been processed or the action throws an exception.
/// signature: (TT_CONS;)V
/// Docs: <https://developer.android.com/reference/java/util/Spliterator.OfPrimitive#forEachRemaining(java.lang.Object)>
pub fn[T, TCons : @JniRuntime.JavaObject, TSplitr] Spliterator_OfPrimitive::for_each_remaining(
  self : Spliterator_OfPrimitive[T, TCons, TSplitr],
  action : TCons,
) -> Unit {
  m_spliterator_of_primitive__for_each_remaining.invoke_void_obj(
    self.0,
    action.as_jobject(),
  )
}

///|
let m_spliterator_of_primitive__try_advance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Spliterator$OfPrimitive", b"tryAdvance", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// If a remaining element exists, performs the given action on it, returning `true`; else returns `false`.
/// signature: (TT_CONS;)Z
/// Docs: <https://developer.android.com/reference/java/util/Spliterator.OfPrimitive#tryAdvance(java.lang.Object)>
pub fn[T, TCons : @JniRuntime.JavaObject, TSplitr] Spliterator_OfPrimitive::try_advance(
  self : Spliterator_OfPrimitive[T, TCons, TSplitr],
  action : TCons,
) -> Bool {
  let value = m_spliterator_of_primitive__try_advance.invoke_bool_obj(
    self.0,
    action.as_jobject(),
  )
  value
}

///|
let m_spliterator_of_primitive__try_split : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Spliterator$OfPrimitive", b"trySplit", b"()Ljava/util/Spliterator$OfPrimitive;",
  false,
)

///|
/// signature: ()TT_SPLITR;
/// Docs: <https://developer.android.com/reference/java/util/Spliterator.OfPrimitive#trySplit()>
pub fn[T, TCons, TSplitr : @JniRuntime.JavaObject] Spliterator_OfPrimitive::try_split(
  self : Spliterator_OfPrimitive[T, TCons, TSplitr],
) -> TSplitr? {
  let value = m_spliterator_of_primitive__try_split.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(TSplitr::from_jobject(obj))
  }
}

///|
pub fn[W : @JniRuntime.JavaObject, T, TCons, TSplitr] Spliterator_OfPrimitive::cast(
  obj : W,
) -> Spliterator_OfPrimitive[T, TCons, TSplitr]? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns an estimate of the number of elements that would be encountered by a `#forEachRemaining` traversal, or returns Long#MAX_VALUE} if infinite, unknown, or too expensive to compute.
/// Docs: <https://developer.android.com/reference/java/util/Spliterator#estimateSize()>
pub fn[T, TCons, TSplitr] Spliterator_OfPrimitive::estimate_size(
  self : Spliterator_OfPrimitive[T, TCons, TSplitr],
) -> Int64 {
  let super_ : Spliterator[T] = Spliterator::from_jobject(self.0)
  super_.estimate_size()
}

///|
/// Convenience method that returns `#estimateSize()` if this Spliterator is `#SIZED`, else `-1`.
/// Docs: <https://developer.android.com/reference/java/util/Spliterator#getExactSizeIfKnown()>
pub fn[T, TCons, TSplitr] Spliterator_OfPrimitive::exact_size_if_known(
  self : Spliterator_OfPrimitive[T, TCons, TSplitr],
) -> Int64 {
  let super_ : Spliterator[T] = Spliterator::from_jobject(self.0)
  super_.exact_size_if_known()
}

///|
/// Returns a set of characteristics of this Spliterator and its elements.
/// Docs: <https://developer.android.com/reference/java/util/Spliterator#characteristics()>
pub fn[T, TCons, TSplitr] Spliterator_OfPrimitive::characteristics(
  self : Spliterator_OfPrimitive[T, TCons, TSplitr],
) -> Int32 {
  let super_ : Spliterator[T] = Spliterator::from_jobject(self.0)
  super_.characteristics()
}

///|
/// Returns `true` if this Spliterator's #characteristics} contain all of the given characteristics.
/// Docs: <https://developer.android.com/reference/java/util/Spliterator#hasCharacteristics(int)>
pub fn[T, TCons, TSplitr] Spliterator_OfPrimitive::has_characteristics(
  self : Spliterator_OfPrimitive[T, TCons, TSplitr],
  characteristics : Int32,
) -> Bool {
  let super_ : Spliterator[T] = Spliterator::from_jobject(self.0)
  super_.has_characteristics(characteristics)
}

///|
/// If this Spliterator's source is `#SORTED` by a `Comparator`, returns that `Comparator`.
/// signature: ()Ljava/util/Comparator<-TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Spliterator#getComparator()>
pub fn[T, TCons, TSplitr] Spliterator_OfPrimitive::comparator(
  self : Spliterator_OfPrimitive[T, TCons, TSplitr],
) -> Comparator[@JniRuntime.JObject]? {
  let super_ : Spliterator[T] = Spliterator::from_jobject(self.0)
  super_.comparator()
}
