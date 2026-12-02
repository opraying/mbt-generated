/// java: kotlin.jvm.functions.Function0
/// shell: name only
pub struct Function0[R](@JniRuntime.JObject)

pub impl[R] @JniRuntime.JavaObject for Function0[R] with as_jobject(self) {
  self.0
}

pub impl[R] @JniRuntime.JavaObject for Function0[R] with from_jobject(obj) {
  Function0(obj)
}

pub impl[R] @JniRuntime.JavaObject for Function0[R] with static_class_name() {
  Some(b"kotlin/jvm/functions/Function0")
}

pub impl[R] Eq for Function0[R] with equal(self, other) {
  self.0 == other.0
}

pub impl[R] Hash for Function0[R] with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl[R] Show for Function0[R] with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend Function0 with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend Function0 with Eq::{equal, not_equal}

pub extend Function0 with Hash::{hash_combine, hash}

pub extend Function0 with Show::{output, to_string}

pub impl[R] @debug.Debug for Function0[R] with to_repr(self) {
  @debug.Repr::opaque_("Function0", @debug.Repr::literal(self.0.to_string()))
}

pub extend Function0 with @debug.Debug::{to_repr}

pub(open) trait IsFunction0 {
  as_function0(Self) -> Function0[@JniRuntime.JObject]
}

pub impl[R] IsFunction0 for Function0[R] with as_function0(self) {
  Function0::from_jobject(self.0)
}

pub extend Function0 with IsFunction0::{as_function0}

