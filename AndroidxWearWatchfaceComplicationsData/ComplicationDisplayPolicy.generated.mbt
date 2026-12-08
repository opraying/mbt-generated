///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationDisplayPolicy>
/// java: androidx.wear.watchface.complications.data.ComplicationDisplayPolicy
pub struct ComplicationDisplayPolicy(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ComplicationDisplayPolicy with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ComplicationDisplayPolicy with fn from_jobject(
  obj,
) {
  ComplicationDisplayPolicy(obj)
}

///|
pub impl @JniRuntime.JavaObject for ComplicationDisplayPolicy with fn static_class_name() {
  Some(b"androidx/wear/watchface/complications/data/ComplicationDisplayPolicy")
}

///|
pub impl Eq for ComplicationDisplayPolicy with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ComplicationDisplayPolicy with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ComplicationDisplayPolicy with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ComplicationDisplayPolicy with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ComplicationDisplayPolicy with Eq::{equal, not_equal}

///|
pub extend ComplicationDisplayPolicy with Hash::{hash_combine, hash}

///|
pub extend ComplicationDisplayPolicy with Show::{output, to_string}

///|
pub impl @debug.Debug for ComplicationDisplayPolicy with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ComplicationDisplayPolicy",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ComplicationDisplayPolicy with @debug.Debug::{to_repr}

///|
pub(open) trait IsComplicationDisplayPolicy {
  fn as_complication_display_policy(Self) -> ComplicationDisplayPolicy
}

///|
pub impl IsComplicationDisplayPolicy for ComplicationDisplayPolicy with fn as_complication_display_policy(
  self,
) {
  self
}

///|
pub extend ComplicationDisplayPolicy with IsComplicationDisplayPolicy::{
  as_complication_display_policy,
}

///|
pub impl @JavaLang.IsObject for ComplicationDisplayPolicy with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ComplicationDisplayPolicy with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLangAnnotation.IsAnnotation for ComplicationDisplayPolicy with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend ComplicationDisplayPolicy with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] ComplicationDisplayPolicy::cast(
  obj : T,
) -> ComplicationDisplayPolicy? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.wear.watchface.complications.data.ComplicationDisplayPolicy.annotationType`.
pub fn ComplicationDisplayPolicy::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> ComplicationDisplayPolicy raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/wear/watchface/complications/data/ComplicationDisplayPolicy"],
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
  ComplicationDisplayPolicy::from_jobject(__proxy)
}
