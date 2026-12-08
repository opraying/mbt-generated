///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationPersistencePolicy>
/// java: androidx.wear.watchface.complications.data.ComplicationPersistencePolicy
pub struct ComplicationPersistencePolicy(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ComplicationPersistencePolicy with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ComplicationPersistencePolicy with fn from_jobject(
  obj,
) {
  ComplicationPersistencePolicy(obj)
}

///|
pub impl @JniRuntime.JavaObject for ComplicationPersistencePolicy with fn static_class_name() {
  Some(
    b"androidx/wear/watchface/complications/data/ComplicationPersistencePolicy",
  )
}

///|
pub impl Eq for ComplicationPersistencePolicy with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ComplicationPersistencePolicy with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ComplicationPersistencePolicy with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ComplicationPersistencePolicy with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ComplicationPersistencePolicy with Eq::{equal, not_equal}

///|
pub extend ComplicationPersistencePolicy with Hash::{hash_combine, hash}

///|
pub extend ComplicationPersistencePolicy with Show::{output, to_string}

///|
pub impl @debug.Debug for ComplicationPersistencePolicy with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ComplicationPersistencePolicy",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ComplicationPersistencePolicy with @debug.Debug::{to_repr}

///|
pub(open) trait IsComplicationPersistencePolicy {
  fn as_complication_persistence_policy(Self) -> ComplicationPersistencePolicy
}

///|
pub impl IsComplicationPersistencePolicy for ComplicationPersistencePolicy with fn as_complication_persistence_policy(
  self,
) {
  self
}

///|
pub extend ComplicationPersistencePolicy with IsComplicationPersistencePolicy::{
  as_complication_persistence_policy,
}

///|
pub impl @JavaLang.IsObject for ComplicationPersistencePolicy with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ComplicationPersistencePolicy with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLangAnnotation.IsAnnotation for ComplicationPersistencePolicy with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend ComplicationPersistencePolicy with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] ComplicationPersistencePolicy::cast(
  obj : T,
) -> ComplicationPersistencePolicy? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.wear.watchface.complications.data.ComplicationPersistencePolicy.annotationType`.
pub fn ComplicationPersistencePolicy::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> ComplicationPersistencePolicy raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [
      b"androidx/wear/watchface/complications/data/ComplicationPersistencePolicy",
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
  ComplicationPersistencePolicy::from_jobject(__proxy)
}
