///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/button/MaterialButton.IconGravity>
/// java: com.google.android.material.button.MaterialButton$IconGravity
pub struct MaterialButton_IconGravity(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MaterialButton_IconGravity with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MaterialButton_IconGravity with fn from_jobject(
  obj,
) {
  MaterialButton_IconGravity(obj)
}

///|
pub impl @JniRuntime.JavaObject for MaterialButton_IconGravity with fn static_class_name() {
  Some(b"com/google/android/material/button/MaterialButton$IconGravity")
}

///|
pub impl Eq for MaterialButton_IconGravity with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MaterialButton_IconGravity with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MaterialButton_IconGravity with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MaterialButton_IconGravity with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MaterialButton_IconGravity with Eq::{equal, not_equal}

///|
pub extend MaterialButton_IconGravity with Hash::{hash_combine, hash}

///|
pub extend MaterialButton_IconGravity with Show::{output, to_string}

///|
pub impl @debug.Debug for MaterialButton_IconGravity with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MaterialButton_IconGravity",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MaterialButton_IconGravity with @debug.Debug::{to_repr}

///|
pub(open) trait IsMaterialButton_IconGravity {
  fn as_material_button_icon_gravity(Self) -> MaterialButton_IconGravity
}

///|
pub impl IsMaterialButton_IconGravity for MaterialButton_IconGravity with fn as_material_button_icon_gravity(
  self,
) {
  self
}

///|
pub extend MaterialButton_IconGravity with IsMaterialButton_IconGravity::{
  as_material_button_icon_gravity,
}

///|
pub impl @JavaLang.IsObject for MaterialButton_IconGravity with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MaterialButton_IconGravity with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLangAnnotation.IsAnnotation for MaterialButton_IconGravity with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend MaterialButton_IconGravity with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] MaterialButton_IconGravity::cast(
  obj : T,
) -> MaterialButton_IconGravity? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `com.google.android.material.button.MaterialButton$IconGravity.annotationType`.
pub fn MaterialButton_IconGravity::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> MaterialButton_IconGravity raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"com/google/android/material/button/MaterialButton$IconGravity"],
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
  MaterialButton_IconGravity::from_jobject(__proxy)
}
