///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceExperimental>
/// java: androidx.wear.watchface.WatchFaceExperimental
pub struct WatchFaceExperimental(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WatchFaceExperimental with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WatchFaceExperimental with fn from_jobject(
  obj,
) {
  WatchFaceExperimental(obj)
}

///|
pub impl @JniRuntime.JavaObject for WatchFaceExperimental with fn static_class_name() {
  Some(b"androidx/wear/watchface/WatchFaceExperimental")
}

///|
pub impl Eq for WatchFaceExperimental with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WatchFaceExperimental with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WatchFaceExperimental with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WatchFaceExperimental with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WatchFaceExperimental with Eq::{equal, not_equal}

///|
pub extend WatchFaceExperimental with Hash::{hash_combine, hash}

///|
pub extend WatchFaceExperimental with Show::{output, to_string}

///|
pub impl @debug.Debug for WatchFaceExperimental with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WatchFaceExperimental",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WatchFaceExperimental with @debug.Debug::{to_repr}

///|
pub(open) trait IsWatchFaceExperimental {
  fn as_watch_face_experimental(Self) -> WatchFaceExperimental
}

///|
pub impl IsWatchFaceExperimental for WatchFaceExperimental with fn as_watch_face_experimental(
  self,
) {
  self
}

///|
pub extend WatchFaceExperimental with IsWatchFaceExperimental::{
  as_watch_face_experimental,
}

///|
pub impl @JavaLang.IsObject for WatchFaceExperimental with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WatchFaceExperimental with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLangAnnotation.IsAnnotation for WatchFaceExperimental with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend WatchFaceExperimental with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] WatchFaceExperimental::cast(
  obj : T,
) -> WatchFaceExperimental? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.wear.watchface.WatchFaceExperimental.annotationType`.
pub fn WatchFaceExperimental::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> WatchFaceExperimental raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/wear/watchface/WatchFaceExperimental"],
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
  WatchFaceExperimental::from_jobject(__proxy)
}
