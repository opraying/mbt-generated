///|
/// java: java.text.ParseException
/// shell: name only
pub struct ParseException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ParseException with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ParseException with fn from_jobject(obj) {
  ParseException(obj)
}

///|
pub impl @JniRuntime.JavaObject for ParseException with fn static_class_name() {
  Some(b"java/text/ParseException")
}

///|
pub impl Eq for ParseException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ParseException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ParseException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ParseException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ParseException with Eq::{equal, not_equal}

///|
pub extend ParseException with Hash::{hash_combine, hash}

///|
pub extend ParseException with Show::{output, to_string}

///|
pub impl @debug.Debug for ParseException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ParseException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ParseException with @debug.Debug::{to_repr}

///|
pub(open) trait IsParseException {
  fn as_parse_exception(Self) -> ParseException
}

///|
pub impl IsParseException for ParseException with fn as_parse_exception(self) {
  self
}

///|
pub extend ParseException with IsParseException::{as_parse_exception}
