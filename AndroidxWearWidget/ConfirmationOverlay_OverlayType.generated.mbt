///|
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/ConfirmationOverlay.OverlayType>
/// java: androidx.wear.widget.ConfirmationOverlay$OverlayType
pub struct ConfirmationOverlay_OverlayType(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ConfirmationOverlay_OverlayType with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ConfirmationOverlay_OverlayType with fn from_jobject(
  obj,
) {
  ConfirmationOverlay_OverlayType(obj)
}

///|
pub impl @JniRuntime.JavaObject for ConfirmationOverlay_OverlayType with fn static_class_name() {
  Some(b"androidx/wear/widget/ConfirmationOverlay$OverlayType")
}

///|
pub impl Eq for ConfirmationOverlay_OverlayType with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ConfirmationOverlay_OverlayType with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ConfirmationOverlay_OverlayType with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ConfirmationOverlay_OverlayType with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ConfirmationOverlay_OverlayType with Eq::{equal, not_equal}

///|
pub extend ConfirmationOverlay_OverlayType with Hash::{hash_combine, hash}

///|
pub extend ConfirmationOverlay_OverlayType with Show::{output, to_string}

///|
pub impl @debug.Debug for ConfirmationOverlay_OverlayType with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ConfirmationOverlay_OverlayType",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ConfirmationOverlay_OverlayType with @debug.Debug::{to_repr}

///|
pub(open) trait IsConfirmationOverlay_OverlayType {
  fn as_confirmation_overlay_overlay_type(Self) -> ConfirmationOverlay_OverlayType
}

///|
pub impl IsConfirmationOverlay_OverlayType for ConfirmationOverlay_OverlayType with fn as_confirmation_overlay_overlay_type(
  self,
) {
  self
}

///|
pub extend ConfirmationOverlay_OverlayType with IsConfirmationOverlay_OverlayType::{
  as_confirmation_overlay_overlay_type,
}

///|
pub impl @JavaLang.IsObject for ConfirmationOverlay_OverlayType with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ConfirmationOverlay_OverlayType with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLangAnnotation.IsAnnotation for ConfirmationOverlay_OverlayType with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend ConfirmationOverlay_OverlayType with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] ConfirmationOverlay_OverlayType::cast(
  obj : T,
) -> ConfirmationOverlay_OverlayType? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.wear.widget.ConfirmationOverlay$OverlayType.annotationType`.
pub fn ConfirmationOverlay_OverlayType::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> ConfirmationOverlay_OverlayType raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/wear/widget/ConfirmationOverlay$OverlayType"],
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
  ConfirmationOverlay_OverlayType::from_jobject(__proxy)
}
