///|
/// java: java.util.regex.Matcher
/// shell: name only
pub struct Matcher(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Matcher with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Matcher with fn from_jobject(obj) {
  Matcher(obj)
}

///|
pub impl @JniRuntime.JavaObject for Matcher with fn static_class_name() {
  Some(b"java/util/regex/Matcher")
}

///|
pub impl Eq for Matcher with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Matcher with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Matcher with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Matcher with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Matcher with Eq::{equal, not_equal}

///|
pub extend Matcher with Hash::{hash_combine, hash}

///|
pub extend Matcher with Show::{output, to_string}

///|
pub impl @debug.Debug for Matcher with fn to_repr(self) {
  @debug.Repr::opaque_("Matcher", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Matcher with @debug.Debug::{to_repr}

///|
pub(open) trait IsMatcher {
  fn as_matcher(Self) -> Matcher
}

///|
pub impl IsMatcher for Matcher with fn as_matcher(self) {
  self
}

///|
pub extend Matcher with IsMatcher::{as_matcher}

///|
pub impl IsMatchResult for Matcher with fn as_match_result(self) {
  MatchResult::from_jobject(self.0)
}

///|
pub extend Matcher with IsMatchResult::{as_match_result}
