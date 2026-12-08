///|
/// java: java.util.function.BiPredicate
/// shell: name only
pub struct BiPredicate[T, U](@JniRuntime.JObject)

///|
pub impl[T, U] @JniRuntime.JavaObject for BiPredicate[T, U] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[T, U] @JniRuntime.JavaObject for BiPredicate[T, U] with fn from_jobject(
  obj,
) {
  BiPredicate(obj)
}

///|
pub impl[T, U] @JniRuntime.JavaObject for BiPredicate[T, U] with fn static_class_name() {
  Some(b"java/util/function/BiPredicate")
}

///|
pub impl[T, U] Eq for BiPredicate[T, U] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T, U] Hash for BiPredicate[T, U] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T, U] Show for BiPredicate[T, U] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BiPredicate with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BiPredicate with Eq::{equal, not_equal}

///|
pub extend BiPredicate with Hash::{hash_combine, hash}

///|
pub extend BiPredicate with Show::{output, to_string}

///|
pub impl[T, U] @debug.Debug for BiPredicate[T, U] with fn to_repr(self) {
  @debug.Repr::opaque_("BiPredicate", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend BiPredicate with @debug.Debug::{to_repr}

///|
pub(open) trait IsBiPredicate {
  fn as_bi_predicate(Self) -> BiPredicate[
    @JniRuntime.JObject,
    @JniRuntime.JObject,
  ]
}

///|
pub impl[T, U] IsBiPredicate for BiPredicate[T, U] with fn as_bi_predicate(self) {
  BiPredicate::from_jobject(self.0)
}

///|
pub extend BiPredicate with IsBiPredicate::{as_bi_predicate}
