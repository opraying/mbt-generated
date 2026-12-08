///|
/// Docs: <https://developer.android.com/reference/androidx/work/DataKt>
/// java: androidx.work.DataKt
pub struct DataKt(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DataKt with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DataKt with fn from_jobject(obj) {
  DataKt(obj)
}

///|
pub impl @JniRuntime.JavaObject for DataKt with fn static_class_name() {
  Some(b"androidx/work/DataKt")
}

///|
pub impl Eq for DataKt with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DataKt with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DataKt with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DataKt with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DataKt with Eq::{equal, not_equal}

///|
pub extend DataKt with Hash::{hash_combine, hash}

///|
pub extend DataKt with Show::{output, to_string}

///|
pub impl @debug.Debug for DataKt with fn to_repr(self) {
  @debug.Repr::opaque_("DataKt", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend DataKt with @debug.Debug::{to_repr}

///|
pub(open) trait IsDataKt {
  fn as_data_kt(Self) -> DataKt
}

///|
pub impl IsDataKt for DataKt with fn as_data_kt(self) {
  self
}

///|
pub extend DataKt with IsDataKt::{as_data_kt}

///|
pub impl @JavaLang.IsObject for DataKt with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DataKt with @JavaLang.IsObject::{as_object}

///|
let m_data_kt__work_data_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/DataKt", b"workDataOf", b"([Lkotlin/Pair;)Landroidx/work/Data;",
  true,
)

///|
/// signature: ([Lkotlin/Pair<Ljava/lang/String;+Ljava/lang/Object;>;)Landroidx/work/Data;
/// Docs: <https://developer.android.com/reference/androidx/work/DataKt#workDataOf(kotlin.Pair[])>
pub fn DataKt::work_data_of(
  pairs : @JniRuntime.JObjectArray[
    @Kotlin.Pair[@JniRuntime.JObject, @JniRuntime.JObject],
  ],
) -> Data {
  let value = m_data_kt__work_data_of.invoke_static_obj_obj(pairs.as_jobject())
  match value {
    None => {
      @JniRuntime.abort_null()
      Data::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Data::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DataKt::cast(obj : T) -> DataKt? {
  @JniRuntime.cast(obj.as_jobject())
}
