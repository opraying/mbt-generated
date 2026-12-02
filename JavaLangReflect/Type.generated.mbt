/// java: java.lang.reflect.Type
/// shell: name only
pub struct Type(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for Type with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for Type with from_jobject(obj) {
  Type(obj)
}

pub impl @JniRuntime.JavaObject for Type with static_class_name() {
  Some(b"java/lang/reflect/Type")
}

pub impl Eq for Type with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for Type with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for Type with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend Type with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend Type with Eq::{equal, not_equal}

pub extend Type with Hash::{hash_combine, hash}

pub extend Type with Show::{output, to_string}

pub impl @debug.Debug for Type with to_repr(self) {
  @debug.Repr::opaque_("Type", @debug.Repr::literal(self.0.to_string()))
}

pub extend Type with @debug.Debug::{to_repr}

pub(open) trait IsType {
  as_type(Self) -> Type
}

pub impl IsType for Type with as_type(self) {
  self
}

pub extend Type with IsType::{as_type}

