///|
/// java: java.lang.reflect.Constructor
/// shell: name only
pub struct Constructor[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for Constructor[T] with fn as_jobject(self) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for Constructor[T] with fn from_jobject(obj) {
  Constructor(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for Constructor[T] with fn static_class_name() {
  Some(b"java/lang/reflect/Constructor")
}

///|
pub impl[T] Eq for Constructor[T] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T] Hash for Constructor[T] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for Constructor[T] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Constructor with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Constructor with Eq::{equal, not_equal}

///|
pub extend Constructor with Hash::{hash_combine, hash}

///|
pub extend Constructor with Show::{output, to_string}

///|
pub impl[T] @debug.Debug for Constructor[T] with fn to_repr(self) {
  @debug.Repr::opaque_("Constructor", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Constructor with @debug.Debug::{to_repr}

///|
pub(open) trait IsConstructor {
  fn as_constructor(Self) -> Constructor[@JniRuntime.JObject]
}

///|
pub impl[T] IsConstructor for Constructor[T] with fn as_constructor(self) {
  Constructor::from_jobject(self.0)
}

///|
pub extend Constructor with IsConstructor::{as_constructor}

///|
pub impl[T] IsAccessibleObject for Constructor[T] with fn as_accessible_object(
  self,
) {
  AccessibleObject::from_jobject(self.0)
}

///|
pub extend Constructor with IsAccessibleObject::{as_accessible_object}

///|
pub impl[T] IsAnnotatedElement for Constructor[T] with fn as_annotated_element(
  self,
) {
  AnnotatedElement::from_jobject(self.0)
}

///|
pub extend Constructor with IsAnnotatedElement::{as_annotated_element}

///|
pub impl[T] IsExecutable for Constructor[T] with fn as_executable(self) {
  Executable::from_jobject(self.0)
}

///|
pub extend Constructor with IsExecutable::{as_executable}

///|
pub impl[T] IsGenericDeclaration for Constructor[T] with fn as_generic_declaration(
  self,
) {
  GenericDeclaration::from_jobject(self.0)
}

///|
pub extend Constructor with IsGenericDeclaration::{as_generic_declaration}

///|
pub impl[T] IsMember for Constructor[T] with fn as_member(self) {
  Member::from_jobject(self.0)
}

///|
pub extend Constructor with IsMember::{as_member}
