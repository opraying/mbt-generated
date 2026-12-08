///|
/// java: java.lang.reflect.Executable
/// shell: name only
pub struct Executable(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Executable with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Executable with fn from_jobject(obj) {
  Executable(obj)
}

///|
pub impl @JniRuntime.JavaObject for Executable with fn static_class_name() {
  Some(b"java/lang/reflect/Executable")
}

///|
pub impl Eq for Executable with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Executable with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Executable with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Executable with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Executable with Eq::{equal, not_equal}

///|
pub extend Executable with Hash::{hash_combine, hash}

///|
pub extend Executable with Show::{output, to_string}

///|
pub impl @debug.Debug for Executable with fn to_repr(self) {
  @debug.Repr::opaque_("Executable", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Executable with @debug.Debug::{to_repr}

///|
pub(open) trait IsExecutable {
  fn as_executable(Self) -> Executable
}

///|
pub impl IsExecutable for Executable with fn as_executable(self) {
  self
}

///|
pub extend Executable with IsExecutable::{as_executable}

///|
pub impl IsAccessibleObject for Executable with fn as_accessible_object(self) {
  AccessibleObject::from_jobject(self.0)
}

///|
pub extend Executable with IsAccessibleObject::{as_accessible_object}

///|
pub impl IsAnnotatedElement for Executable with fn as_annotated_element(self) {
  AnnotatedElement::from_jobject(self.0)
}

///|
pub extend Executable with IsAnnotatedElement::{as_annotated_element}

///|
pub impl IsGenericDeclaration for Executable with fn as_generic_declaration(
  self,
) {
  GenericDeclaration::from_jobject(self.0)
}

///|
pub extend Executable with IsGenericDeclaration::{as_generic_declaration}

///|
pub impl IsMember for Executable with fn as_member(self) {
  Member::from_jobject(self.0)
}

///|
pub extend Executable with IsMember::{as_member}
