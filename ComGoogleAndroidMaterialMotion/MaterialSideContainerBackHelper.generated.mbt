///|
/// java: com.google.android.material.motion.MaterialSideContainerBackHelper
/// shell: name only
pub struct MaterialSideContainerBackHelper(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MaterialSideContainerBackHelper with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MaterialSideContainerBackHelper with fn from_jobject(
  obj,
) {
  MaterialSideContainerBackHelper(obj)
}

///|
pub impl @JniRuntime.JavaObject for MaterialSideContainerBackHelper with fn static_class_name() {
  Some(b"com/google/android/material/motion/MaterialSideContainerBackHelper")
}

///|
pub impl Eq for MaterialSideContainerBackHelper with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MaterialSideContainerBackHelper with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MaterialSideContainerBackHelper with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MaterialSideContainerBackHelper with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MaterialSideContainerBackHelper with Eq::{equal, not_equal}

///|
pub extend MaterialSideContainerBackHelper with Hash::{hash_combine, hash}

///|
pub extend MaterialSideContainerBackHelper with Show::{output, to_string}

///|
pub impl @debug.Debug for MaterialSideContainerBackHelper with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MaterialSideContainerBackHelper",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MaterialSideContainerBackHelper with @debug.Debug::{to_repr}

///|
pub(open) trait IsMaterialSideContainerBackHelper {
  fn as_material_side_container_back_helper(Self) -> MaterialSideContainerBackHelper
}

///|
pub impl IsMaterialSideContainerBackHelper for MaterialSideContainerBackHelper with fn as_material_side_container_back_helper(
  self,
) {
  self
}

///|
pub extend MaterialSideContainerBackHelper with IsMaterialSideContainerBackHelper::{
  as_material_side_container_back_helper,
}

///|
pub impl IsMaterialBackAnimationHelper for MaterialSideContainerBackHelper with fn as_material_back_animation_helper(
  self,
) {
  MaterialBackAnimationHelper::from_jobject(self.0)
}

///|
pub extend MaterialSideContainerBackHelper with IsMaterialBackAnimationHelper::{
  as_material_back_animation_helper,
}
