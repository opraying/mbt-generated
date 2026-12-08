///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ResourceBuilders.AnimatedImageFormat>
/// java: androidx.wear.protolayout.ResourceBuilders$AnimatedImageFormat
pub struct ResourceBuilders_AnimatedImageFormat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ResourceBuilders_AnimatedImageFormat with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ResourceBuilders_AnimatedImageFormat with fn from_jobject(
  obj,
) {
  ResourceBuilders_AnimatedImageFormat(obj)
}

///|
pub impl @JniRuntime.JavaObject for ResourceBuilders_AnimatedImageFormat with fn static_class_name() {
  Some(b"androidx/wear/protolayout/ResourceBuilders$AnimatedImageFormat")
}

///|
pub impl Eq for ResourceBuilders_AnimatedImageFormat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ResourceBuilders_AnimatedImageFormat with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ResourceBuilders_AnimatedImageFormat with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ResourceBuilders_AnimatedImageFormat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ResourceBuilders_AnimatedImageFormat with Eq::{equal, not_equal}

///|
pub extend ResourceBuilders_AnimatedImageFormat with Hash::{hash_combine, hash}

///|
pub extend ResourceBuilders_AnimatedImageFormat with Show::{output, to_string}

///|
pub impl @debug.Debug for ResourceBuilders_AnimatedImageFormat with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ResourceBuilders_AnimatedImageFormat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ResourceBuilders_AnimatedImageFormat with @debug.Debug::{to_repr}

///|
pub(open) trait IsResourceBuilders_AnimatedImageFormat {
  fn as_resource_builders_animated_image_format(Self) -> ResourceBuilders_AnimatedImageFormat
}

///|
pub impl IsResourceBuilders_AnimatedImageFormat for ResourceBuilders_AnimatedImageFormat with fn as_resource_builders_animated_image_format(
  self,
) {
  self
}

///|
pub extend ResourceBuilders_AnimatedImageFormat with IsResourceBuilders_AnimatedImageFormat::{
  as_resource_builders_animated_image_format,
}

///|
pub impl @JavaLang.IsObject for ResourceBuilders_AnimatedImageFormat with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ResourceBuilders_AnimatedImageFormat with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLangAnnotation.IsAnnotation for ResourceBuilders_AnimatedImageFormat with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend ResourceBuilders_AnimatedImageFormat with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] ResourceBuilders_AnimatedImageFormat::cast(
  obj : T,
) -> ResourceBuilders_AnimatedImageFormat? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.wear.protolayout.ResourceBuilders$AnimatedImageFormat.annotationType`.
pub fn ResourceBuilders_AnimatedImageFormat::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> ResourceBuilders_AnimatedImageFormat raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/wear/protolayout/ResourceBuilders$AnimatedImageFormat"],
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
  ResourceBuilders_AnimatedImageFormat::from_jobject(__proxy)
}
