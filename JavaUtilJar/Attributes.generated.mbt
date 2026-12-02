/// java: java.util.jar.Attributes
/// shell: name only
pub struct Attributes(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for Attributes with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for Attributes with from_jobject(obj) {
  Attributes(obj)
}

pub impl @JniRuntime.JavaObject for Attributes with static_class_name() {
  Some(b"java/util/jar/Attributes")
}

pub impl Eq for Attributes with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for Attributes with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for Attributes with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend Attributes with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend Attributes with Eq::{equal, not_equal}

pub extend Attributes with Hash::{hash_combine, hash}

pub extend Attributes with Show::{output, to_string}

pub impl @debug.Debug for Attributes with to_repr(self) {
  @debug.Repr::opaque_("Attributes", @debug.Repr::literal(self.0.to_string()))
}

pub extend Attributes with @debug.Debug::{to_repr}

pub(open) trait IsAttributes {
  as_attributes(Self) -> Attributes
}

pub impl IsAttributes for Attributes with as_attributes(self) {
  self
}

pub extend Attributes with IsAttributes::{as_attributes}

