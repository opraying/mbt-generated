///|
/// java: java.text.ParsePosition
/// shell: name only
pub struct ParsePosition(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ParsePosition with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ParsePosition with fn from_jobject(obj) {
  ParsePosition(obj)
}

///|
pub impl @JniRuntime.JavaObject for ParsePosition with fn static_class_name() {
  Some(b"java/text/ParsePosition")
}

///|
pub impl Eq for ParsePosition with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ParsePosition with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ParsePosition with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ParsePosition with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ParsePosition with Eq::{equal, not_equal}

///|
pub extend ParsePosition with Hash::{hash_combine, hash}

///|
pub extend ParsePosition with Show::{output, to_string}

///|
pub impl @debug.Debug for ParsePosition with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ParsePosition",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ParsePosition with @debug.Debug::{to_repr}

///|
pub(open) trait IsParsePosition {
  fn as_parse_position(Self) -> ParsePosition
}

///|
pub impl IsParsePosition for ParsePosition with fn as_parse_position(self) {
  self
}

///|
pub extend ParsePosition with IsParsePosition::{as_parse_position}
