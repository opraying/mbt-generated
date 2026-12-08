///|
/// signature: <V:Ljava/lang/Object;>Ljava/lang/Object;Ljava/lang/Iterable<Landroid/icu/text/AlphabeticIndex$Bucket<TV;>;>;
/// Docs: <https://developer.android.com/reference/android/icu/text/AlphabeticIndex.ImmutableIndex>
/// java: android.icu.text.AlphabeticIndex$ImmutableIndex
pub struct AlphabeticIndex_ImmutableIndex[V](@JniRuntime.JObject)

///|
pub impl[V] @JniRuntime.JavaObject for AlphabeticIndex_ImmutableIndex[V] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[V] @JniRuntime.JavaObject for AlphabeticIndex_ImmutableIndex[V] with fn from_jobject(
  obj,
) {
  AlphabeticIndex_ImmutableIndex(obj)
}

///|
pub impl[V] @JniRuntime.JavaObject for AlphabeticIndex_ImmutableIndex[V] with fn static_class_name() {
  Some(b"android/icu/text/AlphabeticIndex$ImmutableIndex")
}

///|
pub impl[V] Eq for AlphabeticIndex_ImmutableIndex[V] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[V] Hash for AlphabeticIndex_ImmutableIndex[V] with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[V] Show for AlphabeticIndex_ImmutableIndex[V] with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AlphabeticIndex_ImmutableIndex with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AlphabeticIndex_ImmutableIndex with Eq::{equal, not_equal}

///|
pub extend AlphabeticIndex_ImmutableIndex with Hash::{hash_combine, hash}

///|
pub extend AlphabeticIndex_ImmutableIndex with Show::{output, to_string}

///|
pub impl[V] @debug.Debug for AlphabeticIndex_ImmutableIndex[V] with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "AlphabeticIndex_ImmutableIndex",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AlphabeticIndex_ImmutableIndex with @debug.Debug::{to_repr}

///|
pub(open) trait IsAlphabeticIndex_ImmutableIndex {
  fn as_alphabetic_index_immutable_index(Self) -> AlphabeticIndex_ImmutableIndex[
    @JniRuntime.JObject,
  ]
}

///|
pub impl[V] IsAlphabeticIndex_ImmutableIndex for AlphabeticIndex_ImmutableIndex[
  V,
] with fn as_alphabetic_index_immutable_index(self) {
  AlphabeticIndex_ImmutableIndex::from_jobject(self.0)
}

///|
pub extend AlphabeticIndex_ImmutableIndex with IsAlphabeticIndex_ImmutableIndex::{
  as_alphabetic_index_immutable_index,
}

///|
pub impl[V] @JavaLang.IsIterable for AlphabeticIndex_ImmutableIndex[V] with fn as_iterable(
  self,
) {
  @JavaLang.Iterable::from_jobject(self.0)
}

///|
pub extend AlphabeticIndex_ImmutableIndex with @JavaLang.IsIterable::{
  as_iterable,
}

///|
pub impl[V] @JavaLang.IsObject for AlphabeticIndex_ImmutableIndex[V] with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AlphabeticIndex_ImmutableIndex with @JavaLang.IsObject::{as_object}

///|
let m_alphabetic_index_immutable_index__bucket_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/AlphabeticIndex$ImmutableIndex", b"getBucketCount", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/AlphabeticIndex.ImmutableIndex#getBucketCount()>
pub fn[V] AlphabeticIndex_ImmutableIndex::bucket_count(
  self : AlphabeticIndex_ImmutableIndex[V],
) -> Int32 {
  let value = m_alphabetic_index_immutable_index__bucket_count.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_alphabetic_index_immutable_index__get_bucket : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/AlphabeticIndex$ImmutableIndex", b"getBucket", b"(I)Landroid/icu/text/AlphabeticIndex$Bucket;",
  false,
)

///|
/// signature: (I)Landroid/icu/text/AlphabeticIndex$Bucket<TV;>;
/// Docs: <https://developer.android.com/reference/android/icu/text/AlphabeticIndex.ImmutableIndex#getBucket(int)>
pub fn[V] AlphabeticIndex_ImmutableIndex::get_bucket(
  self : AlphabeticIndex_ImmutableIndex[V],
  index : Int32,
) -> AlphabeticIndex_Bucket[V]? {
  let value = m_alphabetic_index_immutable_index__get_bucket.invoke_obj_i32(
    self.0,
    index,
  )
  match value {
    None => None
    Some(obj) => Some(AlphabeticIndex_Bucket::from_jobject(obj))
  }
}

///|
let m_alphabetic_index_immutable_index__get_bucket_index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/AlphabeticIndex$ImmutableIndex", b"getBucketIndex", b"(Ljava/lang/CharSequence;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/AlphabeticIndex.ImmutableIndex#getBucketIndex(java.lang.CharSequence)>
pub fn[V, T : @JavaLang.ToCharSequence] AlphabeticIndex_ImmutableIndex::get_bucket_index(
  self : AlphabeticIndex_ImmutableIndex[V],
  name : T,
) -> Int32 {
  let value = m_alphabetic_index_immutable_index__get_bucket_index.invoke_i32_obj(
    self.0,
    name.to_char_sequence(),
  )
  value
}

///|
let m_alphabetic_index_immutable_index__iterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/AlphabeticIndex$ImmutableIndex", b"iterator", b"()Ljava/util/Iterator;",
  false,
)

///|
/// signature: ()Ljava/util/Iterator<Landroid/icu/text/AlphabeticIndex$Bucket<TV;>;>;
/// Docs: <https://developer.android.com/reference/android/icu/text/AlphabeticIndex.ImmutableIndex#iterator()>
pub fn[V] AlphabeticIndex_ImmutableIndex::iterator(
  self : AlphabeticIndex_ImmutableIndex[V],
) -> @JavaUtil.Iterator[AlphabeticIndex_Bucket[V]]? {
  let value = m_alphabetic_index_immutable_index__iterator.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Iterator::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject, V] AlphabeticIndex_ImmutableIndex::cast(
  obj : T,
) -> AlphabeticIndex_ImmutableIndex[V]? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Performs the given action for each element of the `Iterable` until all elements have been processed or the action throws an exception.
/// signature: (Ljava/util/function/Consumer<-TT;>;)V
/// Docs: <https://developer.android.com/reference/java/lang/Iterable#forEach(java.util.function.Consumer)>
pub fn[V, T : @JavaUtilFunction.IsConsumer] AlphabeticIndex_ImmutableIndex::for_each(
  self : AlphabeticIndex_ImmutableIndex[V],
  action : T,
) -> Unit {
  let super_ : @JavaLang.Iterable[AlphabeticIndex_Bucket[V]] = @JavaLang.Iterable::from_jobject(
    self.0,
  )
  super_.for_each(action)
}

///|
/// Iterate this `java.lang.Iterable` with MoonBit `Iter`.
/// Calls `iterator()` once, then one JNI call per `hasNext`/`next`. Elements are
/// `AlphabeticIndex_Bucket[V]?` (`None` for Java `null`).
pub fn[V] AlphabeticIndex_ImmutableIndex::iter(
  self : AlphabeticIndex_ImmutableIndex[V],
) -> Iter[AlphabeticIndex_Bucket[V]?] {
  @JniRuntime.java_iterable_iter(self.0).map(fn(o) {
    match o {
      None => None
      Some(x) => Some(AlphabeticIndex_Bucket::from_jobject(x))
    }
  })
}
