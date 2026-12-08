///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/RoundedCornerCompat.Position>
/// java: androidx.core.view.RoundedCornerCompat$Position
pub struct RoundedCornerCompat_Position(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RoundedCornerCompat_Position with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RoundedCornerCompat_Position with fn from_jobject(
  obj,
) {
  RoundedCornerCompat_Position(obj)
}

///|
pub impl @JniRuntime.JavaObject for RoundedCornerCompat_Position with fn static_class_name() {
  Some(b"androidx/core/view/RoundedCornerCompat$Position")
}

///|
pub impl Eq for RoundedCornerCompat_Position with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RoundedCornerCompat_Position with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RoundedCornerCompat_Position with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RoundedCornerCompat_Position with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RoundedCornerCompat_Position with Eq::{equal, not_equal}

///|
pub extend RoundedCornerCompat_Position with Hash::{hash_combine, hash}

///|
pub extend RoundedCornerCompat_Position with Show::{output, to_string}

///|
pub impl @debug.Debug for RoundedCornerCompat_Position with fn to_repr(self) {
  @debug.Repr::opaque_(
    "RoundedCornerCompat_Position",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RoundedCornerCompat_Position with @debug.Debug::{to_repr}

///|
pub(open) trait IsRoundedCornerCompat_Position {
  fn as_rounded_corner_compat_position(Self) -> RoundedCornerCompat_Position
}

///|
pub impl IsRoundedCornerCompat_Position for RoundedCornerCompat_Position with fn as_rounded_corner_compat_position(
  self,
) {
  self
}

///|
pub extend RoundedCornerCompat_Position with IsRoundedCornerCompat_Position::{
  as_rounded_corner_compat_position,
}

///|
pub impl @JavaLang.IsObject for RoundedCornerCompat_Position with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RoundedCornerCompat_Position with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLangAnnotation.IsAnnotation for RoundedCornerCompat_Position with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend RoundedCornerCompat_Position with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] RoundedCornerCompat_Position::cast(
  obj : T,
) -> RoundedCornerCompat_Position? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.core.view.RoundedCornerCompat$Position.annotationType`.
pub fn RoundedCornerCompat_Position::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> RoundedCornerCompat_Position raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/core/view/RoundedCornerCompat$Position"],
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
  RoundedCornerCompat_Position::from_jobject(__proxy)
}
