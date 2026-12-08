///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/PlatformHealthSources.HeartRateAccuracy>
/// java: androidx.wear.protolayout.expression.PlatformHealthSources$HeartRateAccuracy
pub struct PlatformHealthSources_HeartRateAccuracy(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PlatformHealthSources_HeartRateAccuracy with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PlatformHealthSources_HeartRateAccuracy with fn from_jobject(
  obj,
) {
  PlatformHealthSources_HeartRateAccuracy(obj)
}

///|
pub impl @JniRuntime.JavaObject for PlatformHealthSources_HeartRateAccuracy with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/PlatformHealthSources$HeartRateAccuracy",
  )
}

///|
pub impl Eq for PlatformHealthSources_HeartRateAccuracy with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for PlatformHealthSources_HeartRateAccuracy with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PlatformHealthSources_HeartRateAccuracy with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PlatformHealthSources_HeartRateAccuracy with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PlatformHealthSources_HeartRateAccuracy with Eq::{equal, not_equal}

///|
pub extend PlatformHealthSources_HeartRateAccuracy with Hash::{
  hash_combine,
  hash,
}

///|
pub extend PlatformHealthSources_HeartRateAccuracy with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for PlatformHealthSources_HeartRateAccuracy with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "PlatformHealthSources_HeartRateAccuracy",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PlatformHealthSources_HeartRateAccuracy with @debug.Debug::{to_repr}

///|
pub(open) trait IsPlatformHealthSources_HeartRateAccuracy {
  fn as_platform_health_sources_heart_rate_accuracy(Self) -> PlatformHealthSources_HeartRateAccuracy
}

///|
pub impl IsPlatformHealthSources_HeartRateAccuracy for PlatformHealthSources_HeartRateAccuracy with fn as_platform_health_sources_heart_rate_accuracy(
  self,
) {
  self
}

///|
pub extend PlatformHealthSources_HeartRateAccuracy with IsPlatformHealthSources_HeartRateAccuracy::{
  as_platform_health_sources_heart_rate_accuracy,
}

///|
pub impl @JavaLang.IsObject for PlatformHealthSources_HeartRateAccuracy with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PlatformHealthSources_HeartRateAccuracy with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLangAnnotation.IsAnnotation for PlatformHealthSources_HeartRateAccuracy with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend PlatformHealthSources_HeartRateAccuracy with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] PlatformHealthSources_HeartRateAccuracy::cast(
  obj : T,
) -> PlatformHealthSources_HeartRateAccuracy? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.wear.protolayout.expression.PlatformHealthSources$HeartRateAccuracy.annotationType`.
pub fn PlatformHealthSources_HeartRateAccuracy::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> PlatformHealthSources_HeartRateAccuracy raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [
      b"androidx/wear/protolayout/expression/PlatformHealthSources$HeartRateAccuracy",
    ],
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
  PlatformHealthSources_HeartRateAccuracy::from_jobject(__proxy)
}
