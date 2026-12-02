/// java: java.lang.reflect.TypeVariable
/// shell: name only
pub struct TypeVariable[D](@JniRuntime.JObject)

pub impl[D] @JniRuntime.JavaObject for TypeVariable[D] with as_jobject(self) {
  self.0
}

pub impl[D] @JniRuntime.JavaObject for TypeVariable[D] with from_jobject(obj) {
  TypeVariable(obj)
}

pub impl[D] @JniRuntime.JavaObject for TypeVariable[D] with static_class_name() {
  Some(b"java/lang/reflect/TypeVariable")
}

pub impl[D] Eq for TypeVariable[D] with equal(self, other) {
  self.0 == other.0
}

pub impl[D] Hash for TypeVariable[D] with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl[D] Show for TypeVariable[D] with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend TypeVariable with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend TypeVariable with Eq::{equal, not_equal}

pub extend TypeVariable with Hash::{hash_combine, hash}

pub extend TypeVariable with Show::{output, to_string}

pub impl[D] @debug.Debug for TypeVariable[D] with to_repr(self) {
  @debug.Repr::opaque_("TypeVariable", @debug.Repr::literal(self.0.to_string()))
}

pub extend TypeVariable with @debug.Debug::{to_repr}

pub(open) trait IsTypeVariable {
  as_type_variable(Self) -> TypeVariable[@JniRuntime.JObject]
}

pub impl[D] IsTypeVariable for TypeVariable[D] with as_type_variable(self) {
  TypeVariable::from_jobject(self.0)
}

pub extend TypeVariable with IsTypeVariable::{as_type_variable}

pub impl[D] IsType for TypeVariable[D] with as_type(self) {
  Type::from_jobject(self.0)
}

pub extend TypeVariable with IsType::{as_type}

