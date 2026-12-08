///|
/// java: java.lang.invoke.MethodType
/// shell: name only
pub struct MethodType(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MethodType with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MethodType with fn from_jobject(obj) {
  MethodType(obj)
}

///|
pub impl @JniRuntime.JavaObject for MethodType with fn static_class_name() {
  Some(b"java/lang/invoke/MethodType")
}

///|
pub impl Eq for MethodType with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MethodType with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MethodType with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MethodType with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MethodType with Eq::{equal, not_equal}

///|
pub extend MethodType with Hash::{hash_combine, hash}

///|
pub extend MethodType with Show::{output, to_string}

///|
pub impl @debug.Debug for MethodType with fn to_repr(self) {
  @debug.Repr::opaque_("MethodType", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend MethodType with @debug.Debug::{to_repr}

///|
pub(open) trait IsMethodType {
  fn as_method_type(Self) -> MethodType
}

///|
pub impl IsMethodType for MethodType with fn as_method_type(self) {
  self
}

///|
pub extend MethodType with IsMethodType::{as_method_type}

///|
pub impl IsTypeDescriptor for MethodType with fn as_type_descriptor(self) {
  TypeDescriptor::from_jobject(self.0)
}

///|
pub extend MethodType with IsTypeDescriptor::{as_type_descriptor}

///|
pub impl IsTypeDescriptor_OfMethod for MethodType with fn as_type_descriptor_of_method(
  self,
) {
  TypeDescriptor_OfMethod::from_jobject(self.0)
}

///|
pub extend MethodType with IsTypeDescriptor_OfMethod::{
  as_type_descriptor_of_method,
}
