///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceTypeIntDef>
/// java: androidx.wear.watchface.WatchFaceTypeIntDef
pub struct WatchFaceTypeIntDef(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WatchFaceTypeIntDef with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WatchFaceTypeIntDef with fn from_jobject(
  obj,
) {
  WatchFaceTypeIntDef(obj)
}

///|
pub impl @JniRuntime.JavaObject for WatchFaceTypeIntDef with fn static_class_name() {
  Some(b"androidx/wear/watchface/WatchFaceTypeIntDef")
}

///|
pub impl Eq for WatchFaceTypeIntDef with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WatchFaceTypeIntDef with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WatchFaceTypeIntDef with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WatchFaceTypeIntDef with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WatchFaceTypeIntDef with Eq::{equal, not_equal}

///|
pub extend WatchFaceTypeIntDef with Hash::{hash_combine, hash}

///|
pub extend WatchFaceTypeIntDef with Show::{output, to_string}

///|
pub impl @debug.Debug for WatchFaceTypeIntDef with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WatchFaceTypeIntDef",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WatchFaceTypeIntDef with @debug.Debug::{to_repr}

///|
pub(open) trait IsWatchFaceTypeIntDef {
  fn as_watch_face_type_int_def(Self) -> WatchFaceTypeIntDef
}

///|
pub impl IsWatchFaceTypeIntDef for WatchFaceTypeIntDef with fn as_watch_face_type_int_def(
  self,
) {
  self
}

///|
pub extend WatchFaceTypeIntDef with IsWatchFaceTypeIntDef::{
  as_watch_face_type_int_def,
}

///|
pub impl @JavaLang.IsObject for WatchFaceTypeIntDef with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WatchFaceTypeIntDef with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLangAnnotation.IsAnnotation for WatchFaceTypeIntDef with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend WatchFaceTypeIntDef with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] WatchFaceTypeIntDef::cast(
  obj : T,
) -> WatchFaceTypeIntDef? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.wear.watchface.WatchFaceTypeIntDef.annotationType`.
pub fn WatchFaceTypeIntDef::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> WatchFaceTypeIntDef raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/wear/watchface/WatchFaceTypeIntDef"],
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
  WatchFaceTypeIntDef::from_jobject(__proxy)
}
