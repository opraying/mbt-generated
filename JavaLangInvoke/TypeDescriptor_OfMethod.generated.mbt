///|
/// java: java.lang.invoke.TypeDescriptor$OfMethod
/// shell: name only
pub struct TypeDescriptor_OfMethod[F, M](@JniRuntime.JObject)

///|
pub impl[F, M] @JniRuntime.JavaObject for TypeDescriptor_OfMethod[F, M] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[F, M] @JniRuntime.JavaObject for TypeDescriptor_OfMethod[F, M] with fn from_jobject(
  obj,
) {
  TypeDescriptor_OfMethod(obj)
}

///|
pub impl[F, M] @JniRuntime.JavaObject for TypeDescriptor_OfMethod[F, M] with fn static_class_name() {
  Some(b"java/lang/invoke/TypeDescriptor$OfMethod")
}

///|
pub impl[F, M] Eq for TypeDescriptor_OfMethod[F, M] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[F, M] Hash for TypeDescriptor_OfMethod[F, M] with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[F, M] Show for TypeDescriptor_OfMethod[F, M] with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TypeDescriptor_OfMethod with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TypeDescriptor_OfMethod with Eq::{equal, not_equal}

///|
pub extend TypeDescriptor_OfMethod with Hash::{hash_combine, hash}

///|
pub extend TypeDescriptor_OfMethod with Show::{output, to_string}

///|
pub impl[F, M] @debug.Debug for TypeDescriptor_OfMethod[F, M] with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "TypeDescriptor_OfMethod",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TypeDescriptor_OfMethod with @debug.Debug::{to_repr}

///|
pub(open) trait IsTypeDescriptor_OfMethod {
  fn as_type_descriptor_of_method(Self) -> TypeDescriptor_OfMethod[
    @JniRuntime.JObject,
    @JniRuntime.JObject,
  ]
}

///|
pub impl[F, M] IsTypeDescriptor_OfMethod for TypeDescriptor_OfMethod[F, M] with fn as_type_descriptor_of_method(
  self,
) {
  TypeDescriptor_OfMethod::from_jobject(self.0)
}

///|
pub extend TypeDescriptor_OfMethod with IsTypeDescriptor_OfMethod::{
  as_type_descriptor_of_method,
}

///|
pub impl[F, M] IsTypeDescriptor for TypeDescriptor_OfMethod[F, M] with fn as_type_descriptor(
  self,
) {
  TypeDescriptor::from_jobject(self.0)
}

///|
pub extend TypeDescriptor_OfMethod with IsTypeDescriptor::{as_type_descriptor}
