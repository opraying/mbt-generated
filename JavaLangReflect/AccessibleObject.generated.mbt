///|
/// java: java.lang.reflect.AccessibleObject
/// shell: name only
pub struct AccessibleObject(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AccessibleObject with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AccessibleObject with fn from_jobject(obj) {
  AccessibleObject(obj)
}

///|
pub impl @JniRuntime.JavaObject for AccessibleObject with fn static_class_name() {
  Some(b"java/lang/reflect/AccessibleObject")
}

///|
pub impl Eq for AccessibleObject with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AccessibleObject with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AccessibleObject with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AccessibleObject with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AccessibleObject with Eq::{equal, not_equal}

///|
pub extend AccessibleObject with Hash::{hash_combine, hash}

///|
pub extend AccessibleObject with Show::{output, to_string}

///|
pub impl @debug.Debug for AccessibleObject with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AccessibleObject",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AccessibleObject with @debug.Debug::{to_repr}

///|
pub(open) trait IsAccessibleObject {
  fn as_accessible_object(Self) -> AccessibleObject
}

///|
pub impl IsAccessibleObject for AccessibleObject with fn as_accessible_object(
  self,
) {
  self
}

///|
pub extend AccessibleObject with IsAccessibleObject::{as_accessible_object}

///|
pub impl IsAnnotatedElement for AccessibleObject with fn as_annotated_element(
  self,
) {
  AnnotatedElement::from_jobject(self.0)
}

///|
pub extend AccessibleObject with IsAnnotatedElement::{as_annotated_element}
