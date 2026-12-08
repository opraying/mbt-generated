///|
/// java: java.lang.reflect.GenericDeclaration
/// shell: name only
pub struct GenericDeclaration(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for GenericDeclaration with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for GenericDeclaration with fn from_jobject(obj) {
  GenericDeclaration(obj)
}

///|
pub impl @JniRuntime.JavaObject for GenericDeclaration with fn static_class_name() {
  Some(b"java/lang/reflect/GenericDeclaration")
}

///|
pub impl Eq for GenericDeclaration with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for GenericDeclaration with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for GenericDeclaration with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend GenericDeclaration with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend GenericDeclaration with Eq::{equal, not_equal}

///|
pub extend GenericDeclaration with Hash::{hash_combine, hash}

///|
pub extend GenericDeclaration with Show::{output, to_string}

///|
pub impl @debug.Debug for GenericDeclaration with fn to_repr(self) {
  @debug.Repr::opaque_(
    "GenericDeclaration",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend GenericDeclaration with @debug.Debug::{to_repr}

///|
pub(open) trait IsGenericDeclaration {
  fn as_generic_declaration(Self) -> GenericDeclaration
}

///|
pub impl IsGenericDeclaration for GenericDeclaration with fn as_generic_declaration(
  self,
) {
  self
}

///|
pub extend GenericDeclaration with IsGenericDeclaration::{
  as_generic_declaration,
}

///|
pub impl IsAnnotatedElement for GenericDeclaration with fn as_annotated_element(
  self,
) {
  AnnotatedElement::from_jobject(self.0)
}

///|
pub extend GenericDeclaration with IsAnnotatedElement::{as_annotated_element}
