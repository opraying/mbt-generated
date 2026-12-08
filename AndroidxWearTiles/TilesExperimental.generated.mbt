///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TilesExperimental>
/// java: androidx.wear.tiles.TilesExperimental
pub struct TilesExperimental(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TilesExperimental with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TilesExperimental with fn from_jobject(obj) {
  TilesExperimental(obj)
}

///|
pub impl @JniRuntime.JavaObject for TilesExperimental with fn static_class_name() {
  Some(b"androidx/wear/tiles/TilesExperimental")
}

///|
pub impl Eq for TilesExperimental with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TilesExperimental with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TilesExperimental with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TilesExperimental with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TilesExperimental with Eq::{equal, not_equal}

///|
pub extend TilesExperimental with Hash::{hash_combine, hash}

///|
pub extend TilesExperimental with Show::{output, to_string}

///|
pub impl @debug.Debug for TilesExperimental with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TilesExperimental",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TilesExperimental with @debug.Debug::{to_repr}

///|
pub(open) trait IsTilesExperimental {
  fn as_tiles_experimental(Self) -> TilesExperimental
}

///|
pub impl IsTilesExperimental for TilesExperimental with fn as_tiles_experimental(
  self,
) {
  self
}

///|
pub extend TilesExperimental with IsTilesExperimental::{as_tiles_experimental}

///|
pub impl @JavaLang.IsObject for TilesExperimental with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TilesExperimental with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLangAnnotation.IsAnnotation for TilesExperimental with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend TilesExperimental with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] TilesExperimental::cast(
  obj : T,
) -> TilesExperimental? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.wear.tiles.TilesExperimental.annotationType`.
pub fn TilesExperimental::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> TilesExperimental raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/wear/tiles/TilesExperimental"],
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
  TilesExperimental::from_jobject(__proxy)
}
