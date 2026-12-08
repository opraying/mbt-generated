///|
/// java: java.lang.invoke.TypeDescriptor
/// shell: name only
pub struct TypeDescriptor(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TypeDescriptor with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TypeDescriptor with fn from_jobject(obj) {
  TypeDescriptor(obj)
}

///|
pub impl @JniRuntime.JavaObject for TypeDescriptor with fn static_class_name() {
  Some(b"java/lang/invoke/TypeDescriptor")
}

///|
pub impl Eq for TypeDescriptor with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TypeDescriptor with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TypeDescriptor with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TypeDescriptor with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TypeDescriptor with Eq::{equal, not_equal}

///|
pub extend TypeDescriptor with Hash::{hash_combine, hash}

///|
pub extend TypeDescriptor with Show::{output, to_string}

///|
pub impl @debug.Debug for TypeDescriptor with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TypeDescriptor",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TypeDescriptor with @debug.Debug::{to_repr}

///|
pub(open) trait IsTypeDescriptor {
  fn as_type_descriptor(Self) -> TypeDescriptor
}

///|
pub impl IsTypeDescriptor for TypeDescriptor with fn as_type_descriptor(self) {
  self
}

///|
pub extend TypeDescriptor with IsTypeDescriptor::{as_type_descriptor}
