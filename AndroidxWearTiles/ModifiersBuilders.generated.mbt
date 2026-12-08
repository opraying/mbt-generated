///|
/// Builders for modifiers for composable layout elements.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ModifiersBuilders>
/// java: androidx.wear.tiles.ModifiersBuilders
pub struct ModifiersBuilders(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders with fn from_jobject(obj) {
  ModifiersBuilders(obj)
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders with fn static_class_name() {
  Some(b"androidx/wear/tiles/ModifiersBuilders")
}

///|
pub impl Eq for ModifiersBuilders with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ModifiersBuilders with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ModifiersBuilders with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ModifiersBuilders with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ModifiersBuilders with Eq::{equal, not_equal}

///|
pub extend ModifiersBuilders with Hash::{hash_combine, hash}

///|
pub extend ModifiersBuilders with Show::{output, to_string}

///|
pub impl @debug.Debug for ModifiersBuilders with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ModifiersBuilders",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ModifiersBuilders with @debug.Debug::{to_repr}

///|
pub(open) trait IsModifiersBuilders {
  fn as_modifiers_builders(Self) -> ModifiersBuilders
}

///|
pub impl IsModifiersBuilders for ModifiersBuilders with fn as_modifiers_builders(
  self,
) {
  self
}

///|
pub extend ModifiersBuilders with IsModifiersBuilders::{as_modifiers_builders}

///|
pub impl @JavaLang.IsObject for ModifiersBuilders with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ModifiersBuilders with @JavaLang.IsObject::{as_object}

///|
pub fn[T : @JniRuntime.JavaObject] ModifiersBuilders::cast(
  obj : T,
) -> ModifiersBuilders? {
  @JniRuntime.cast(obj.as_jobject())
}
