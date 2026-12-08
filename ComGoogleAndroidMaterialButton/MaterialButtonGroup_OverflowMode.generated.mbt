///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/button/MaterialButtonGroup.OverflowMode>
/// java: com.google.android.material.button.MaterialButtonGroup$OverflowMode
pub struct MaterialButtonGroup_OverflowMode(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MaterialButtonGroup_OverflowMode with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MaterialButtonGroup_OverflowMode with fn from_jobject(
  obj,
) {
  MaterialButtonGroup_OverflowMode(obj)
}

///|
pub impl @JniRuntime.JavaObject for MaterialButtonGroup_OverflowMode with fn static_class_name() {
  Some(b"com/google/android/material/button/MaterialButtonGroup$OverflowMode")
}

///|
pub impl Eq for MaterialButtonGroup_OverflowMode with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MaterialButtonGroup_OverflowMode with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MaterialButtonGroup_OverflowMode with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MaterialButtonGroup_OverflowMode with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MaterialButtonGroup_OverflowMode with Eq::{equal, not_equal}

///|
pub extend MaterialButtonGroup_OverflowMode with Hash::{hash_combine, hash}

///|
pub extend MaterialButtonGroup_OverflowMode with Show::{output, to_string}

///|
pub impl @debug.Debug for MaterialButtonGroup_OverflowMode with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MaterialButtonGroup_OverflowMode",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MaterialButtonGroup_OverflowMode with @debug.Debug::{to_repr}

///|
pub(open) trait IsMaterialButtonGroup_OverflowMode {
  fn as_material_button_group_overflow_mode(Self) -> MaterialButtonGroup_OverflowMode
}

///|
pub impl IsMaterialButtonGroup_OverflowMode for MaterialButtonGroup_OverflowMode with fn as_material_button_group_overflow_mode(
  self,
) {
  self
}

///|
pub extend MaterialButtonGroup_OverflowMode with IsMaterialButtonGroup_OverflowMode::{
  as_material_button_group_overflow_mode,
}

///|
pub impl @JavaLang.IsObject for MaterialButtonGroup_OverflowMode with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MaterialButtonGroup_OverflowMode with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLangAnnotation.IsAnnotation for MaterialButtonGroup_OverflowMode with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend MaterialButtonGroup_OverflowMode with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] MaterialButtonGroup_OverflowMode::cast(
  obj : T,
) -> MaterialButtonGroup_OverflowMode? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `com.google.android.material.button.MaterialButtonGroup$OverflowMode.annotationType`.
pub fn MaterialButtonGroup_OverflowMode::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> MaterialButtonGroup_OverflowMode raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"com/google/android/material/button/MaterialButtonGroup$OverflowMode"],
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
  MaterialButtonGroup_OverflowMode::from_jobject(__proxy)
}
