///|
/// java: java.lang.invoke.TypeDescriptor$OfField
/// shell: name only
pub struct TypeDescriptor_OfField[F](@JniRuntime.JObject)

///|
pub impl[F] @JniRuntime.JavaObject for TypeDescriptor_OfField[F] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[F] @JniRuntime.JavaObject for TypeDescriptor_OfField[F] with fn from_jobject(
  obj,
) {
  TypeDescriptor_OfField(obj)
}

///|
pub impl[F] @JniRuntime.JavaObject for TypeDescriptor_OfField[F] with fn static_class_name() {
  Some(b"java/lang/invoke/TypeDescriptor$OfField")
}

///|
pub impl[F] Eq for TypeDescriptor_OfField[F] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[F] Hash for TypeDescriptor_OfField[F] with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[F] Show for TypeDescriptor_OfField[F] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TypeDescriptor_OfField with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TypeDescriptor_OfField with Eq::{equal, not_equal}

///|
pub extend TypeDescriptor_OfField with Hash::{hash_combine, hash}

///|
pub extend TypeDescriptor_OfField with Show::{output, to_string}

///|
pub impl[F] @debug.Debug for TypeDescriptor_OfField[F] with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TypeDescriptor_OfField",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TypeDescriptor_OfField with @debug.Debug::{to_repr}

///|
pub(open) trait IsTypeDescriptor_OfField {
  fn as_type_descriptor_of_field(Self) -> TypeDescriptor_OfField[
    @JniRuntime.JObject,
  ]
}

///|
pub impl[F] IsTypeDescriptor_OfField for TypeDescriptor_OfField[F] with fn as_type_descriptor_of_field(
  self,
) {
  TypeDescriptor_OfField::from_jobject(self.0)
}

///|
pub extend TypeDescriptor_OfField with IsTypeDescriptor_OfField::{
  as_type_descriptor_of_field,
}

///|
pub impl[F] IsTypeDescriptor for TypeDescriptor_OfField[F] with fn as_type_descriptor(
  self,
) {
  TypeDescriptor::from_jobject(self.0)
}

///|
pub extend TypeDescriptor_OfField with IsTypeDescriptor::{as_type_descriptor}
