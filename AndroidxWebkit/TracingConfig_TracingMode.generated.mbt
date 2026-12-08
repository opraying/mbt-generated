///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/TracingConfig.TracingMode>
/// java: androidx.webkit.TracingConfig$TracingMode
pub struct TracingConfig_TracingMode(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TracingConfig_TracingMode with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TracingConfig_TracingMode with fn from_jobject(
  obj,
) {
  TracingConfig_TracingMode(obj)
}

///|
pub impl @JniRuntime.JavaObject for TracingConfig_TracingMode with fn static_class_name() {
  Some(b"androidx/webkit/TracingConfig$TracingMode")
}

///|
pub impl Eq for TracingConfig_TracingMode with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TracingConfig_TracingMode with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TracingConfig_TracingMode with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TracingConfig_TracingMode with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TracingConfig_TracingMode with Eq::{equal, not_equal}

///|
pub extend TracingConfig_TracingMode with Hash::{hash_combine, hash}

///|
pub extend TracingConfig_TracingMode with Show::{output, to_string}

///|
pub impl @debug.Debug for TracingConfig_TracingMode with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TracingConfig_TracingMode",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TracingConfig_TracingMode with @debug.Debug::{to_repr}

///|
pub(open) trait IsTracingConfig_TracingMode {
  fn as_tracing_config_tracing_mode(Self) -> TracingConfig_TracingMode
}

///|
pub impl IsTracingConfig_TracingMode for TracingConfig_TracingMode with fn as_tracing_config_tracing_mode(
  self,
) {
  self
}

///|
pub extend TracingConfig_TracingMode with IsTracingConfig_TracingMode::{
  as_tracing_config_tracing_mode,
}

///|
pub impl @JavaLang.IsObject for TracingConfig_TracingMode with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TracingConfig_TracingMode with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLangAnnotation.IsAnnotation for TracingConfig_TracingMode with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend TracingConfig_TracingMode with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] TracingConfig_TracingMode::cast(
  obj : T,
) -> TracingConfig_TracingMode? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.webkit.TracingConfig$TracingMode.annotationType`.
pub fn TracingConfig_TracingMode::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> TracingConfig_TracingMode raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/webkit/TracingConfig$TracingMode"],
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
  TracingConfig_TracingMode::from_jobject(__proxy)
}
