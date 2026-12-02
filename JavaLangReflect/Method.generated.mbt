/// java: java.lang.reflect.Method
/// shell: name only
pub struct Method(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for Method with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for Method with from_jobject(obj) {
  Method(obj)
}

pub impl @JniRuntime.JavaObject for Method with static_class_name() {
  Some(b"java/lang/reflect/Method")
}

pub impl Eq for Method with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for Method with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for Method with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend Method with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend Method with Eq::{equal, not_equal}

pub extend Method with Hash::{hash_combine, hash}

pub extend Method with Show::{output, to_string}

pub impl @debug.Debug for Method with to_repr(self) {
  @debug.Repr::opaque_("Method", @debug.Repr::literal(self.0.to_string()))
}

pub extend Method with @debug.Debug::{to_repr}

pub(open) trait IsMethod {
  as_method(Self) -> Method
}

pub impl IsMethod for Method with as_method(self) {
  self
}

pub extend Method with IsMethod::{as_method}

pub impl IsAccessibleObject for Method with as_accessible_object(self) {
  AccessibleObject::from_jobject(self.0)
}

pub extend Method with IsAccessibleObject::{as_accessible_object}

pub impl IsAnnotatedElement for Method with as_annotated_element(self) {
  AnnotatedElement::from_jobject(self.0)
}

pub extend Method with IsAnnotatedElement::{as_annotated_element}

pub impl IsExecutable for Method with as_executable(self) {
  Executable::from_jobject(self.0)
}

pub extend Method with IsExecutable::{as_executable}

pub impl IsGenericDeclaration for Method with as_generic_declaration(self) {
  GenericDeclaration::from_jobject(self.0)
}

pub extend Method with IsGenericDeclaration::{as_generic_declaration}

pub impl IsMember for Method with as_member(self) {
  Member::from_jobject(self.0)
}

pub extend Method with IsMember::{as_member}

