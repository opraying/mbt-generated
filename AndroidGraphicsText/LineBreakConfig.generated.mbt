///|
/// java: android.graphics.text.LineBreakConfig
/// shell: name only
pub struct LineBreakConfig(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LineBreakConfig with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LineBreakConfig with fn from_jobject(obj) {
  LineBreakConfig(obj)
}

///|
pub impl @JniRuntime.JavaObject for LineBreakConfig with fn static_class_name() {
  Some(b"android/graphics/text/LineBreakConfig")
}

///|
pub impl Eq for LineBreakConfig with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LineBreakConfig with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LineBreakConfig with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LineBreakConfig with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LineBreakConfig with Eq::{equal, not_equal}

///|
pub extend LineBreakConfig with Hash::{hash_combine, hash}

///|
pub extend LineBreakConfig with Show::{output, to_string}

///|
pub impl @debug.Debug for LineBreakConfig with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LineBreakConfig",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LineBreakConfig with @debug.Debug::{to_repr}

///|
pub(open) trait IsLineBreakConfig {
  fn as_line_break_config(Self) -> LineBreakConfig
}

///|
pub impl IsLineBreakConfig for LineBreakConfig with fn as_line_break_config(
  self,
) {
  self
}

///|
pub extend LineBreakConfig with IsLineBreakConfig::{as_line_break_config}
