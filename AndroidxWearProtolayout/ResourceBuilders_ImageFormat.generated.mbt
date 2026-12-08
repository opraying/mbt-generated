///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ResourceBuilders.ImageFormat>
/// java: androidx.wear.protolayout.ResourceBuilders$ImageFormat
pub struct ResourceBuilders_ImageFormat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ResourceBuilders_ImageFormat with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ResourceBuilders_ImageFormat with fn from_jobject(
  obj,
) {
  ResourceBuilders_ImageFormat(obj)
}

///|
pub impl @JniRuntime.JavaObject for ResourceBuilders_ImageFormat with fn static_class_name() {
  Some(b"androidx/wear/protolayout/ResourceBuilders$ImageFormat")
}

///|
pub impl Eq for ResourceBuilders_ImageFormat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ResourceBuilders_ImageFormat with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ResourceBuilders_ImageFormat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ResourceBuilders_ImageFormat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ResourceBuilders_ImageFormat with Eq::{equal, not_equal}

///|
pub extend ResourceBuilders_ImageFormat with Hash::{hash_combine, hash}

///|
pub extend ResourceBuilders_ImageFormat with Show::{output, to_string}

///|
pub impl @debug.Debug for ResourceBuilders_ImageFormat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ResourceBuilders_ImageFormat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ResourceBuilders_ImageFormat with @debug.Debug::{to_repr}

///|
pub(open) trait IsResourceBuilders_ImageFormat {
  fn as_resource_builders_image_format(Self) -> ResourceBuilders_ImageFormat
}

///|
pub impl IsResourceBuilders_ImageFormat for ResourceBuilders_ImageFormat with fn as_resource_builders_image_format(
  self,
) {
  self
}

///|
pub extend ResourceBuilders_ImageFormat with IsResourceBuilders_ImageFormat::{
  as_resource_builders_image_format,
}

///|
pub impl @JavaLang.IsObject for ResourceBuilders_ImageFormat with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ResourceBuilders_ImageFormat with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLangAnnotation.IsAnnotation for ResourceBuilders_ImageFormat with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend ResourceBuilders_ImageFormat with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] ResourceBuilders_ImageFormat::cast(
  obj : T,
) -> ResourceBuilders_ImageFormat? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.wear.protolayout.ResourceBuilders$ImageFormat.annotationType`.
pub fn ResourceBuilders_ImageFormat::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> ResourceBuilders_ImageFormat raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/wear/protolayout/ResourceBuilders$ImageFormat"],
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
  ResourceBuilders_ImageFormat::from_jobject(__proxy)
}
