///|
/// java: android.view.inspector.InspectionCompanion
/// shell: name only
pub struct InspectionCompanion[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for InspectionCompanion[T] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for InspectionCompanion[T] with fn from_jobject(
  obj,
) {
  InspectionCompanion(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for InspectionCompanion[T] with fn static_class_name() {
  Some(b"android/view/inspector/InspectionCompanion")
}

///|
pub impl[T] Eq for InspectionCompanion[T] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T] Hash for InspectionCompanion[T] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for InspectionCompanion[T] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend InspectionCompanion with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend InspectionCompanion with Eq::{equal, not_equal}

///|
pub extend InspectionCompanion with Hash::{hash_combine, hash}

///|
pub extend InspectionCompanion with Show::{output, to_string}

///|
pub impl[T] @debug.Debug for InspectionCompanion[T] with fn to_repr(self) {
  @debug.Repr::opaque_(
    "InspectionCompanion",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend InspectionCompanion with @debug.Debug::{to_repr}

///|
pub(open) trait IsInspectionCompanion {
  fn as_inspection_companion(Self) -> InspectionCompanion[@JniRuntime.JObject]
}

///|
pub impl[T] IsInspectionCompanion for InspectionCompanion[T] with fn as_inspection_companion(
  self,
) {
  InspectionCompanion::from_jobject(self.0)
}

///|
pub extend InspectionCompanion with IsInspectionCompanion::{
  as_inspection_companion,
}
