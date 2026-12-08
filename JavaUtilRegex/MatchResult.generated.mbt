///|
/// java: java.util.regex.MatchResult
/// shell: name only
pub struct MatchResult(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MatchResult with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MatchResult with fn from_jobject(obj) {
  MatchResult(obj)
}

///|
pub impl @JniRuntime.JavaObject for MatchResult with fn static_class_name() {
  Some(b"java/util/regex/MatchResult")
}

///|
pub impl Eq for MatchResult with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MatchResult with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MatchResult with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MatchResult with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MatchResult with Eq::{equal, not_equal}

///|
pub extend MatchResult with Hash::{hash_combine, hash}

///|
pub extend MatchResult with Show::{output, to_string}

///|
pub impl @debug.Debug for MatchResult with fn to_repr(self) {
  @debug.Repr::opaque_("MatchResult", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend MatchResult with @debug.Debug::{to_repr}

///|
pub(open) trait IsMatchResult {
  fn as_match_result(Self) -> MatchResult
}

///|
pub impl IsMatchResult for MatchResult with fn as_match_result(self) {
  self
}

///|
pub extend MatchResult with IsMatchResult::{as_match_result}
