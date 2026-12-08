///|
/// signature: <V:Ljava/lang/Object;>Ljava/lang/Object;Ljava/lang/Iterable<Landroid/icu/text/AlphabeticIndex$Record<TV;>;>;
/// Docs: <https://developer.android.com/reference/android/icu/text/AlphabeticIndex.Bucket>
/// java: android.icu.text.AlphabeticIndex$Bucket
pub struct AlphabeticIndex_Bucket[V](@JniRuntime.JObject)

///|
pub impl[V] @JniRuntime.JavaObject for AlphabeticIndex_Bucket[V] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[V] @JniRuntime.JavaObject for AlphabeticIndex_Bucket[V] with fn from_jobject(
  obj,
) {
  AlphabeticIndex_Bucket(obj)
}

///|
pub impl[V] @JniRuntime.JavaObject for AlphabeticIndex_Bucket[V] with fn static_class_name() {
  Some(b"android/icu/text/AlphabeticIndex$Bucket")
}

///|
pub impl[V] Eq for AlphabeticIndex_Bucket[V] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[V] Hash for AlphabeticIndex_Bucket[V] with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[V] Show for AlphabeticIndex_Bucket[V] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AlphabeticIndex_Bucket with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AlphabeticIndex_Bucket with Eq::{equal, not_equal}

///|
pub extend AlphabeticIndex_Bucket with Hash::{hash_combine, hash}

///|
pub extend AlphabeticIndex_Bucket with Show::{output, to_string}

///|
pub impl[V] @debug.Debug for AlphabeticIndex_Bucket[V] with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AlphabeticIndex_Bucket",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AlphabeticIndex_Bucket with @debug.Debug::{to_repr}

///|
pub(open) trait IsAlphabeticIndex_Bucket {
  fn as_alphabetic_index_bucket(Self) -> AlphabeticIndex_Bucket[
    @JniRuntime.JObject,
  ]
}

///|
pub impl[V] IsAlphabeticIndex_Bucket for AlphabeticIndex_Bucket[V] with fn as_alphabetic_index_bucket(
  self,
) {
  AlphabeticIndex_Bucket::from_jobject(self.0)
}

///|
pub extend AlphabeticIndex_Bucket with IsAlphabeticIndex_Bucket::{
  as_alphabetic_index_bucket,
}

///|
pub impl[V] @JavaLang.IsIterable for AlphabeticIndex_Bucket[V] with fn as_iterable(
  self,
) {
  @JavaLang.Iterable::from_jobject(self.0)
}

///|
pub extend AlphabeticIndex_Bucket with @JavaLang.IsIterable::{as_iterable}

///|
pub impl[V] @JavaLang.IsObject for AlphabeticIndex_Bucket[V] with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AlphabeticIndex_Bucket with @JavaLang.IsObject::{as_object}

///|
let m_alphabetic_index_bucket__iterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/AlphabeticIndex$Bucket", b"iterator", b"()Ljava/util/Iterator;",
  false,
)

///|
/// signature: ()Ljava/util/Iterator<Landroid/icu/text/AlphabeticIndex$Record<TV;>;>;
/// Docs: <https://developer.android.com/reference/android/icu/text/AlphabeticIndex.Bucket#iterator()>
pub fn[V] AlphabeticIndex_Bucket::iterator(
  self : AlphabeticIndex_Bucket[V],
) -> @JavaUtil.Iterator[AlphabeticIndex_Record[V]]? {
  let value = m_alphabetic_index_bucket__iterator.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Iterator::from_jobject(obj))
  }
}

///|
let m_alphabetic_index_bucket__label : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/AlphabeticIndex$Bucket", b"getLabel", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/AlphabeticIndex.Bucket#getLabel()>
pub fn[V] AlphabeticIndex_Bucket::label(
  self : AlphabeticIndex_Bucket[V],
) -> String? {
  let value = m_alphabetic_index_bucket__label.invoke_string_0(self.0)
  value
}

///|
let m_alphabetic_index_bucket__label_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/AlphabeticIndex$Bucket", b"getLabelType", b"()Landroid/icu/text/AlphabeticIndex$Bucket$LabelType;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/AlphabeticIndex.Bucket#getLabelType()>
pub fn[V] AlphabeticIndex_Bucket::label_type(
  self : AlphabeticIndex_Bucket[V],
) -> AlphabeticIndex_Bucket_LabelType? {
  let value = m_alphabetic_index_bucket__label_type.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(AlphabeticIndex_Bucket_LabelType::from_jobject(obj))
  }
}

///|
let m_alphabetic_index_bucket__size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/AlphabeticIndex$Bucket", b"size", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/AlphabeticIndex.Bucket#size()>
pub fn[V] AlphabeticIndex_Bucket::size(
  self : AlphabeticIndex_Bucket[V],
) -> Int32 {
  let value = m_alphabetic_index_bucket__size.invoke_i32_0(self.0)
  value
}

///|
let m_alphabetic_index_bucket__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/AlphabeticIndex$Bucket", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/AlphabeticIndex.Bucket#toString()>
pub fn[V] AlphabeticIndex_Bucket::to_string_(
  self : AlphabeticIndex_Bucket[V],
) -> String? {
  let value = m_alphabetic_index_bucket__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject, V] AlphabeticIndex_Bucket::cast(
  obj : T,
) -> AlphabeticIndex_Bucket[V]? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Performs the given action for each element of the `Iterable` until all elements have been processed or the action throws an exception.
/// signature: (Ljava/util/function/Consumer<-TT;>;)V
/// Docs: <https://developer.android.com/reference/java/lang/Iterable#forEach(java.util.function.Consumer)>
pub fn[V, T : @JavaUtilFunction.IsConsumer] AlphabeticIndex_Bucket::for_each(
  self : AlphabeticIndex_Bucket[V],
  action : T,
) -> Unit {
  let super_ : @JavaLang.Iterable[AlphabeticIndex_Record[V]] = @JavaLang.Iterable::from_jobject(
    self.0,
  )
  super_.for_each(action)
}

///|
/// Iterate this `java.lang.Iterable` with MoonBit `Iter`.
/// Calls `iterator()` once, then one JNI call per `hasNext`/`next`. Elements are
/// `AlphabeticIndex_Record[V]?` (`None` for Java `null`).
pub fn[V] AlphabeticIndex_Bucket::iter(
  self : AlphabeticIndex_Bucket[V],
) -> Iter[AlphabeticIndex_Record[V]?] {
  @JniRuntime.java_iterable_iter(self.0).map(fn(o) {
    match o {
      None => None
      Some(x) => Some(AlphabeticIndex_Record::from_jobject(x))
    }
  })
}
