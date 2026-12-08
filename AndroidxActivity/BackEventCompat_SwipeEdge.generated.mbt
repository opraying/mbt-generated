///|
/// Docs: <https://developer.android.com/reference/androidx/activity/BackEventCompat.SwipeEdge>
/// java: androidx.activity.BackEventCompat$SwipeEdge
pub struct BackEventCompat_SwipeEdge(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BackEventCompat_SwipeEdge with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BackEventCompat_SwipeEdge with fn from_jobject(
  obj,
) {
  BackEventCompat_SwipeEdge(obj)
}

///|
pub impl @JniRuntime.JavaObject for BackEventCompat_SwipeEdge with fn static_class_name() {
  Some(b"androidx/activity/BackEventCompat$SwipeEdge")
}

///|
pub impl Eq for BackEventCompat_SwipeEdge with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BackEventCompat_SwipeEdge with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BackEventCompat_SwipeEdge with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BackEventCompat_SwipeEdge with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BackEventCompat_SwipeEdge with Eq::{equal, not_equal}

///|
pub extend BackEventCompat_SwipeEdge with Hash::{hash_combine, hash}

///|
pub extend BackEventCompat_SwipeEdge with Show::{output, to_string}

///|
pub impl @debug.Debug for BackEventCompat_SwipeEdge with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BackEventCompat_SwipeEdge",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BackEventCompat_SwipeEdge with @debug.Debug::{to_repr}

///|
pub(open) trait IsBackEventCompat_SwipeEdge {
  fn as_back_event_compat_swipe_edge(Self) -> BackEventCompat_SwipeEdge
}

///|
pub impl IsBackEventCompat_SwipeEdge for BackEventCompat_SwipeEdge with fn as_back_event_compat_swipe_edge(
  self,
) {
  self
}

///|
pub extend BackEventCompat_SwipeEdge with IsBackEventCompat_SwipeEdge::{
  as_back_event_compat_swipe_edge,
}

///|
pub impl @JavaLang.IsObject for BackEventCompat_SwipeEdge with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BackEventCompat_SwipeEdge with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLangAnnotation.IsAnnotation for BackEventCompat_SwipeEdge with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend BackEventCompat_SwipeEdge with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] BackEventCompat_SwipeEdge::cast(
  obj : T,
) -> BackEventCompat_SwipeEdge? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.activity.BackEventCompat$SwipeEdge.annotationType`.
pub fn BackEventCompat_SwipeEdge::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> BackEventCompat_SwipeEdge raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/activity/BackEventCompat$SwipeEdge"],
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
  BackEventCompat_SwipeEdge::from_jobject(__proxy)
}
