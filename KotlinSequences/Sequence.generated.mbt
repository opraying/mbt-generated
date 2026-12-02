/// java: kotlin.sequences.Sequence
/// shell: name only
pub struct Sequence[T](@JniRuntime.JObject)

pub impl[T] @JniRuntime.JavaObject for Sequence[T] with as_jobject(self) {
  self.0
}

pub impl[T] @JniRuntime.JavaObject for Sequence[T] with from_jobject(obj) {
  Sequence(obj)
}

pub impl[T] @JniRuntime.JavaObject for Sequence[T] with static_class_name() {
  Some(b"kotlin/sequences/Sequence")
}

pub impl[T] Eq for Sequence[T] with equal(self, other) {
  self.0 == other.0
}

pub impl[T] Hash for Sequence[T] with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl[T] Show for Sequence[T] with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend Sequence with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend Sequence with Eq::{equal, not_equal}

pub extend Sequence with Hash::{hash_combine, hash}

pub extend Sequence with Show::{output, to_string}

pub impl[T] @debug.Debug for Sequence[T] with to_repr(self) {
  @debug.Repr::opaque_("Sequence", @debug.Repr::literal(self.0.to_string()))
}

pub extend Sequence with @debug.Debug::{to_repr}

pub(open) trait IsSequence {
  as_sequence(Self) -> Sequence[@JniRuntime.JObject]
}

pub impl[T] IsSequence for Sequence[T] with as_sequence(self) {
  Sequence::from_jobject(self.0)
}

pub extend Sequence with IsSequence::{as_sequence}

