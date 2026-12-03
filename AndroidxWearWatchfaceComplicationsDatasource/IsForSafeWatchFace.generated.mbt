/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/datasource/IsForSafeWatchFace>
/// java: androidx.wear.watchface.complications.datasource.IsForSafeWatchFace
pub struct IsForSafeWatchFace(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for IsForSafeWatchFace with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for IsForSafeWatchFace with from_jobject(obj) {
  IsForSafeWatchFace(obj)
}

pub impl @JniRuntime.JavaObject for IsForSafeWatchFace with static_class_name() {
  Some(b"androidx/wear/watchface/complications/datasource/IsForSafeWatchFace")
}

pub impl Eq for IsForSafeWatchFace with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for IsForSafeWatchFace with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for IsForSafeWatchFace with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend IsForSafeWatchFace with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend IsForSafeWatchFace with Eq::{equal, not_equal}

pub extend IsForSafeWatchFace with Hash::{hash_combine, hash}

pub extend IsForSafeWatchFace with Show::{output, to_string}

pub impl @debug.Debug for IsForSafeWatchFace with to_repr(self) {
  @debug.Repr::opaque_("IsForSafeWatchFace", @debug.Repr::literal(self.0.to_string()))
}

pub extend IsForSafeWatchFace with @debug.Debug::{to_repr}

pub(open) trait IsIsForSafeWatchFace {
  as_is_for_safe_watch_face(Self) -> IsForSafeWatchFace
}

pub impl IsIsForSafeWatchFace for IsForSafeWatchFace with as_is_for_safe_watch_face(self) {
  self
}

pub extend IsForSafeWatchFace with IsIsForSafeWatchFace::{as_is_for_safe_watch_face}

pub impl @JavaLang.IsObject for IsForSafeWatchFace with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend IsForSafeWatchFace with @JavaLang.IsObject::{as_object}

pub impl @JavaLangAnnotation.IsAnnotation for IsForSafeWatchFace with as_annotation(self) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

pub extend IsForSafeWatchFace with @JavaLangAnnotation.IsAnnotation::{as_annotation}

pub fn[T : @JniRuntime.JavaObject] IsForSafeWatchFace::cast(obj : T) -> IsForSafeWatchFace? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.wear.watchface.complications.datasource.IsForSafeWatchFace.annotationType`.
pub fn IsForSafeWatchFace::implement(annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?) -> IsForSafeWatchFace raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"androidx/wear/watchface/complications/datasource/IsForSafeWatchFace"], (__sig, _args) => {
    if __sig == "annotationType()Ljava/lang/Class;" {
      match annotation_type() {
        None => None
        Some(__v) => Some(__v.as_jobject())
      }
    } else {
      None
    }
  })
  IsForSafeWatchFace::from_jobject(__proxy)
}

