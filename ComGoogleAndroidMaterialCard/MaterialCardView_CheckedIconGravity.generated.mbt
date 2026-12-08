///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/card/MaterialCardView.CheckedIconGravity>
/// java: com.google.android.material.card.MaterialCardView$CheckedIconGravity
pub struct MaterialCardView_CheckedIconGravity(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MaterialCardView_CheckedIconGravity with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MaterialCardView_CheckedIconGravity with fn from_jobject(
  obj,
) {
  MaterialCardView_CheckedIconGravity(obj)
}

///|
pub impl @JniRuntime.JavaObject for MaterialCardView_CheckedIconGravity with fn static_class_name() {
  Some(b"com/google/android/material/card/MaterialCardView$CheckedIconGravity")
}

///|
pub impl Eq for MaterialCardView_CheckedIconGravity with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MaterialCardView_CheckedIconGravity with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MaterialCardView_CheckedIconGravity with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MaterialCardView_CheckedIconGravity with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MaterialCardView_CheckedIconGravity with Eq::{equal, not_equal}

///|
pub extend MaterialCardView_CheckedIconGravity with Hash::{hash_combine, hash}

///|
pub extend MaterialCardView_CheckedIconGravity with Show::{output, to_string}

///|
pub impl @debug.Debug for MaterialCardView_CheckedIconGravity with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "MaterialCardView_CheckedIconGravity",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MaterialCardView_CheckedIconGravity with @debug.Debug::{to_repr}

///|
pub(open) trait IsMaterialCardView_CheckedIconGravity {
  fn as_material_card_view_checked_icon_gravity(Self) -> MaterialCardView_CheckedIconGravity
}

///|
pub impl IsMaterialCardView_CheckedIconGravity for MaterialCardView_CheckedIconGravity with fn as_material_card_view_checked_icon_gravity(
  self,
) {
  self
}

///|
pub extend MaterialCardView_CheckedIconGravity with IsMaterialCardView_CheckedIconGravity::{
  as_material_card_view_checked_icon_gravity,
}

///|
pub impl @JavaLang.IsObject for MaterialCardView_CheckedIconGravity with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MaterialCardView_CheckedIconGravity with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLangAnnotation.IsAnnotation for MaterialCardView_CheckedIconGravity with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend MaterialCardView_CheckedIconGravity with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] MaterialCardView_CheckedIconGravity::cast(
  obj : T,
) -> MaterialCardView_CheckedIconGravity? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `com.google.android.material.card.MaterialCardView$CheckedIconGravity.annotationType`.
pub fn MaterialCardView_CheckedIconGravity::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> MaterialCardView_CheckedIconGravity raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"com/google/android/material/card/MaterialCardView$CheckedIconGravity"],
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
  MaterialCardView_CheckedIconGravity::from_jobject(__proxy)
}
