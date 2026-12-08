///|
/// java: android.graphics.text.PositionedGlyphs
/// shell: name only
pub struct PositionedGlyphs(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PositionedGlyphs with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PositionedGlyphs with fn from_jobject(obj) {
  PositionedGlyphs(obj)
}

///|
pub impl @JniRuntime.JavaObject for PositionedGlyphs with fn static_class_name() {
  Some(b"android/graphics/text/PositionedGlyphs")
}

///|
pub impl Eq for PositionedGlyphs with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PositionedGlyphs with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PositionedGlyphs with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PositionedGlyphs with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PositionedGlyphs with Eq::{equal, not_equal}

///|
pub extend PositionedGlyphs with Hash::{hash_combine, hash}

///|
pub extend PositionedGlyphs with Show::{output, to_string}

///|
pub impl @debug.Debug for PositionedGlyphs with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PositionedGlyphs",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PositionedGlyphs with @debug.Debug::{to_repr}

///|
pub(open) trait IsPositionedGlyphs {
  fn as_positioned_glyphs(Self) -> PositionedGlyphs
}

///|
pub impl IsPositionedGlyphs for PositionedGlyphs with fn as_positioned_glyphs(
  self,
) {
  self
}

///|
pub extend PositionedGlyphs with IsPositionedGlyphs::{as_positioned_glyphs}
