///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/GrammaticalInflectionManagerCompat.GrammaticalGender>
/// java: androidx.core.app.GrammaticalInflectionManagerCompat$GrammaticalGender
pub struct GrammaticalInflectionManagerCompat_GrammaticalGender(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for GrammaticalInflectionManagerCompat_GrammaticalGender with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for GrammaticalInflectionManagerCompat_GrammaticalGender with fn from_jobject(
  obj,
) {
  GrammaticalInflectionManagerCompat_GrammaticalGender(obj)
}

///|
pub impl @JniRuntime.JavaObject for GrammaticalInflectionManagerCompat_GrammaticalGender with fn static_class_name() {
  Some(
    b"androidx/core/app/GrammaticalInflectionManagerCompat$GrammaticalGender",
  )
}

///|
pub impl Eq for GrammaticalInflectionManagerCompat_GrammaticalGender with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for GrammaticalInflectionManagerCompat_GrammaticalGender with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for GrammaticalInflectionManagerCompat_GrammaticalGender with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend GrammaticalInflectionManagerCompat_GrammaticalGender with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend GrammaticalInflectionManagerCompat_GrammaticalGender with Eq::{
  equal,
  not_equal,
}

///|
pub extend GrammaticalInflectionManagerCompat_GrammaticalGender with Hash::{
  hash_combine,
  hash,
}

///|
pub extend GrammaticalInflectionManagerCompat_GrammaticalGender with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for GrammaticalInflectionManagerCompat_GrammaticalGender with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "GrammaticalInflectionManagerCompat_GrammaticalGender",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend GrammaticalInflectionManagerCompat_GrammaticalGender with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsGrammaticalInflectionManagerCompat_GrammaticalGender {
  fn as_grammatical_inflection_manager_compat_grammatical_gender(Self) -> GrammaticalInflectionManagerCompat_GrammaticalGender
}

///|
pub impl IsGrammaticalInflectionManagerCompat_GrammaticalGender for GrammaticalInflectionManagerCompat_GrammaticalGender with fn as_grammatical_inflection_manager_compat_grammatical_gender(
  self,
) {
  self
}

///|
pub extend GrammaticalInflectionManagerCompat_GrammaticalGender with IsGrammaticalInflectionManagerCompat_GrammaticalGender::{
  as_grammatical_inflection_manager_compat_grammatical_gender,
}

///|
pub impl @JavaLang.IsObject for GrammaticalInflectionManagerCompat_GrammaticalGender with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend GrammaticalInflectionManagerCompat_GrammaticalGender with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLangAnnotation.IsAnnotation for GrammaticalInflectionManagerCompat_GrammaticalGender with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend GrammaticalInflectionManagerCompat_GrammaticalGender with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] GrammaticalInflectionManagerCompat_GrammaticalGender::cast(
  obj : T,
) -> GrammaticalInflectionManagerCompat_GrammaticalGender? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.core.app.GrammaticalInflectionManagerCompat$GrammaticalGender.annotationType`.
pub fn GrammaticalInflectionManagerCompat_GrammaticalGender::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> GrammaticalInflectionManagerCompat_GrammaticalGender raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/core/app/GrammaticalInflectionManagerCompat$GrammaticalGender"],
    (__sig, _args) => {
      if __sig == "annotationType()Ljava/lang/Class;" {
        match annotation_type() {
          None => None
          Some(__v) => Some(__v.as_jobject())
        }
      } else {
        None
      }
    },
  )
  GrammaticalInflectionManagerCompat_GrammaticalGender::from_jobject(__proxy)
}
