///|
/// A modifier to apply a background to an element.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ModifiersBuilders.Background>
/// java: androidx.wear.tiles.ModifiersBuilders$Background
pub struct ModifiersBuilders_Background(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_Background with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_Background with fn from_jobject(
  obj,
) {
  ModifiersBuilders_Background(obj)
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_Background with fn static_class_name() {
  Some(b"androidx/wear/tiles/ModifiersBuilders$Background")
}

///|
pub impl Eq for ModifiersBuilders_Background with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ModifiersBuilders_Background with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ModifiersBuilders_Background with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ModifiersBuilders_Background with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ModifiersBuilders_Background with Eq::{equal, not_equal}

///|
pub extend ModifiersBuilders_Background with Hash::{hash_combine, hash}

///|
pub extend ModifiersBuilders_Background with Show::{output, to_string}

///|
pub impl @debug.Debug for ModifiersBuilders_Background with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ModifiersBuilders_Background",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ModifiersBuilders_Background with @debug.Debug::{to_repr}

///|
pub(open) trait IsModifiersBuilders_Background {
  fn as_modifiers_builders_background(Self) -> ModifiersBuilders_Background
}

///|
pub impl IsModifiersBuilders_Background for ModifiersBuilders_Background with fn as_modifiers_builders_background(
  self,
) {
  self
}

///|
pub extend ModifiersBuilders_Background with IsModifiersBuilders_Background::{
  as_modifiers_builders_background,
}

///|
pub impl @JavaLang.IsObject for ModifiersBuilders_Background with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ModifiersBuilders_Background with @JavaLang.IsObject::{as_object}

///|
let m_modifiers_builders_background__color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/ModifiersBuilders$Background", b"getColor", b"()Landroidx/wear/tiles/ColorBuilders$ColorProp;",
  false,
)

///|
/// Gets the background color for this element.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ModifiersBuilders.Background#getColor()>
pub fn ModifiersBuilders_Background::color(
  self : ModifiersBuilders_Background,
) -> ColorBuilders_ColorProp? {
  let value = m_modifiers_builders_background__color.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ColorBuilders_ColorProp::from_jobject(obj))
  }
}

///|
let m_modifiers_builders_background__corner : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/ModifiersBuilders$Background", b"getCorner", b"()Landroidx/wear/tiles/ModifiersBuilders$Corner;",
  false,
)

///|
/// Gets the corner properties of this element.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ModifiersBuilders.Background#getCorner()>
pub fn ModifiersBuilders_Background::corner(
  self : ModifiersBuilders_Background,
) -> ModifiersBuilders_Corner? {
  let value = m_modifiers_builders_background__corner.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ModifiersBuilders_Corner::from_jobject(obj))
  }
}

///|
let m_modifiers_builders_background__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/ModifiersBuilders$Background", b"getFingerprint", b"()Landroidx/wear/protolayout/expression/Fingerprint;",
  false,
)

///|
/// Get the fingerprint for this object, or null if unknown.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ModifiersBuilders.Background#getFingerprint()>
pub fn ModifiersBuilders_Background::fingerprint(
  self : ModifiersBuilders_Background,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_modifiers_builders_background__fingerprint.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ModifiersBuilders_Background::cast(
  obj : T,
) -> ModifiersBuilders_Background? {
  @JniRuntime.cast(obj.as_jobject())
}
