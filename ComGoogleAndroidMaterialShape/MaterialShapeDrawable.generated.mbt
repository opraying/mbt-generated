/// java: com.google.android.material.shape.MaterialShapeDrawable
/// shell: name only
pub struct MaterialShapeDrawable(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for MaterialShapeDrawable with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for MaterialShapeDrawable with from_jobject(obj) {
  MaterialShapeDrawable(obj)
}

pub impl @JniRuntime.JavaObject for MaterialShapeDrawable with static_class_name() {
  Some(b"com/google/android/material/shape/MaterialShapeDrawable")
}

pub impl Eq for MaterialShapeDrawable with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for MaterialShapeDrawable with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for MaterialShapeDrawable with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend MaterialShapeDrawable with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend MaterialShapeDrawable with Eq::{equal, not_equal}

pub extend MaterialShapeDrawable with Hash::{hash_combine, hash}

pub extend MaterialShapeDrawable with Show::{output, to_string}

pub impl @debug.Debug for MaterialShapeDrawable with to_repr(self) {
  @debug.Repr::opaque_("MaterialShapeDrawable", @debug.Repr::literal(self.0.to_string()))
}

pub extend MaterialShapeDrawable with @debug.Debug::{to_repr}

pub(open) trait IsMaterialShapeDrawable {
  as_material_shape_drawable(Self) -> MaterialShapeDrawable
}

pub impl IsMaterialShapeDrawable for MaterialShapeDrawable with as_material_shape_drawable(self) {
  self
}

pub extend MaterialShapeDrawable with IsMaterialShapeDrawable::{as_material_shape_drawable}

pub impl IsShapeable for MaterialShapeDrawable with as_shapeable(self) {
  Shapeable::from_jobject(self.0)
}

pub extend MaterialShapeDrawable with IsShapeable::{as_shapeable}

