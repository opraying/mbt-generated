///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationExperimental>
/// java: androidx.wear.watchface.complications.data.ComplicationExperimental
pub struct ComplicationExperimental(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ComplicationExperimental with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ComplicationExperimental with fn from_jobject(
  obj,
) {
  ComplicationExperimental(obj)
}

///|
pub impl @JniRuntime.JavaObject for ComplicationExperimental with fn static_class_name() {
  Some(b"androidx/wear/watchface/complications/data/ComplicationExperimental")
}

///|
pub impl Eq for ComplicationExperimental with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ComplicationExperimental with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ComplicationExperimental with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ComplicationExperimental with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ComplicationExperimental with Eq::{equal, not_equal}

///|
pub extend ComplicationExperimental with Hash::{hash_combine, hash}

///|
pub extend ComplicationExperimental with Show::{output, to_string}

///|
pub impl @debug.Debug for ComplicationExperimental with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ComplicationExperimental",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ComplicationExperimental with @debug.Debug::{to_repr}

///|
pub(open) trait IsComplicationExperimental {
  fn as_complication_experimental(Self) -> ComplicationExperimental
}

///|
pub impl IsComplicationExperimental for ComplicationExperimental with fn as_complication_experimental(
  self,
) {
  self
}

///|
pub extend ComplicationExperimental with IsComplicationExperimental::{
  as_complication_experimental,
}

///|
pub impl @JavaLang.IsObject for ComplicationExperimental with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ComplicationExperimental with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLangAnnotation.IsAnnotation for ComplicationExperimental with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend ComplicationExperimental with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] ComplicationExperimental::cast(
  obj : T,
) -> ComplicationExperimental? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.wear.watchface.complications.data.ComplicationExperimental.annotationType`.
pub fn ComplicationExperimental::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> ComplicationExperimental raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/wear/watchface/complications/data/ComplicationExperimental"],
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
  ComplicationExperimental::from_jobject(__proxy)
}
