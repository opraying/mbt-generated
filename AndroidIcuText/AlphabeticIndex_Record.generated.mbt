///|
/// signature: <V:Ljava/lang/Object;>Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/android/icu/text/AlphabeticIndex.Record>
/// java: android.icu.text.AlphabeticIndex$Record
pub struct AlphabeticIndex_Record[V](@JniRuntime.JObject)

///|
pub impl[V] @JniRuntime.JavaObject for AlphabeticIndex_Record[V] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[V] @JniRuntime.JavaObject for AlphabeticIndex_Record[V] with fn from_jobject(
  obj,
) {
  AlphabeticIndex_Record(obj)
}

///|
pub impl[V] @JniRuntime.JavaObject for AlphabeticIndex_Record[V] with fn static_class_name() {
  Some(b"android/icu/text/AlphabeticIndex$Record")
}

///|
pub impl[V] Eq for AlphabeticIndex_Record[V] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[V] Hash for AlphabeticIndex_Record[V] with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[V] Show for AlphabeticIndex_Record[V] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AlphabeticIndex_Record with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AlphabeticIndex_Record with Eq::{equal, not_equal}

///|
pub extend AlphabeticIndex_Record with Hash::{hash_combine, hash}

///|
pub extend AlphabeticIndex_Record with Show::{output, to_string}

///|
pub impl[V] @debug.Debug for AlphabeticIndex_Record[V] with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AlphabeticIndex_Record",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AlphabeticIndex_Record with @debug.Debug::{to_repr}

///|
pub(open) trait IsAlphabeticIndex_Record {
  fn as_alphabetic_index_record(Self) -> AlphabeticIndex_Record[
    @JniRuntime.JObject,
  ]
}

///|
pub impl[V] IsAlphabeticIndex_Record for AlphabeticIndex_Record[V] with fn as_alphabetic_index_record(
  self,
) {
  AlphabeticIndex_Record::from_jobject(self.0)
}

///|
pub extend AlphabeticIndex_Record with IsAlphabeticIndex_Record::{
  as_alphabetic_index_record,
}

///|
pub impl[V] @JavaLang.IsObject for AlphabeticIndex_Record[V] with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AlphabeticIndex_Record with @JavaLang.IsObject::{as_object}

///|
let m_alphabetic_index_record__data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/AlphabeticIndex$Record", b"getData", b"()Ljava/lang/Object;",
  false,
)

///|
/// signature: ()TV;
/// Docs: <https://developer.android.com/reference/android/icu/text/AlphabeticIndex.Record#getData()>
pub fn[V : @JniRuntime.JavaObject] AlphabeticIndex_Record::data(
  self : AlphabeticIndex_Record[V],
) -> V? {
  let value = m_alphabetic_index_record__data.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(V::from_jobject(obj))
  }
}

///|
let m_alphabetic_index_record__name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/AlphabeticIndex$Record", b"getName", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/AlphabeticIndex.Record#getName()>
pub fn[V] AlphabeticIndex_Record::name(
  self : AlphabeticIndex_Record[V],
) -> @JavaLang.CharSequence? {
  let value = m_alphabetic_index_record__name.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_alphabetic_index_record__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/AlphabeticIndex$Record", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/AlphabeticIndex.Record#toString()>
pub fn[V] AlphabeticIndex_Record::to_string_(
  self : AlphabeticIndex_Record[V],
) -> String? {
  let value = m_alphabetic_index_record__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject, V] AlphabeticIndex_Record::cast(
  obj : T,
) -> AlphabeticIndex_Record[V]? {
  @JniRuntime.cast(obj.as_jobject())
}
