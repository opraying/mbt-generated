///|
/// Docs: <https://developer.android.com/reference/androidx/core/content/ContentValuesKt>
/// java: androidx.core.content.ContentValuesKt
pub struct ContentValuesKt(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContentValuesKt with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContentValuesKt with fn from_jobject(obj) {
  ContentValuesKt(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContentValuesKt with fn static_class_name() {
  Some(b"androidx/core/content/ContentValuesKt")
}

///|
pub impl Eq for ContentValuesKt with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ContentValuesKt with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContentValuesKt with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContentValuesKt with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContentValuesKt with Eq::{equal, not_equal}

///|
pub extend ContentValuesKt with Hash::{hash_combine, hash}

///|
pub extend ContentValuesKt with Show::{output, to_string}

///|
pub impl @debug.Debug for ContentValuesKt with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ContentValuesKt",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ContentValuesKt with @debug.Debug::{to_repr}

///|
pub(open) trait IsContentValuesKt {
  fn as_content_values_kt(Self) -> ContentValuesKt
}

///|
pub impl IsContentValuesKt for ContentValuesKt with fn as_content_values_kt(
  self,
) {
  self
}

///|
pub extend ContentValuesKt with IsContentValuesKt::{as_content_values_kt}

///|
pub impl @JavaLang.IsObject for ContentValuesKt with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContentValuesKt with @JavaLang.IsObject::{as_object}

///|
let m_content_values_kt__content_values_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/ContentValuesKt", b"contentValuesOf", b"([Lkotlin/Pair;)Landroid/content/ContentValues;",
  true,
)

///|
/// signature: ([Lkotlin/Pair<Ljava/lang/String;+Ljava/lang/Object;>;)Landroid/content/ContentValues;
/// Docs: <https://developer.android.com/reference/androidx/core/content/ContentValuesKt#contentValuesOf(kotlin.Pair[])>
pub fn ContentValuesKt::content_values_of(
  pairs : @JniRuntime.JObjectArray[
    @Kotlin.Pair[@JniRuntime.JObject, @JniRuntime.JObject],
  ],
) -> @AndroidContent.ContentValues {
  let value = m_content_values_kt__content_values_of.invoke_static_obj_obj(
    pairs.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidContent.ContentValues::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidContent.ContentValues::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ContentValuesKt::cast(
  obj : T,
) -> ContentValuesKt? {
  @JniRuntime.cast(obj.as_jobject())
}
