///|
/// A modifier to apply a border around an element.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ModifiersBuilders.Border>
/// java: androidx.wear.tiles.ModifiersBuilders$Border
pub struct ModifiersBuilders_Border(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_Border with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_Border with fn from_jobject(
  obj,
) {
  ModifiersBuilders_Border(obj)
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_Border with fn static_class_name() {
  Some(b"androidx/wear/tiles/ModifiersBuilders$Border")
}

///|
pub impl Eq for ModifiersBuilders_Border with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ModifiersBuilders_Border with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ModifiersBuilders_Border with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ModifiersBuilders_Border with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ModifiersBuilders_Border with Eq::{equal, not_equal}

///|
pub extend ModifiersBuilders_Border with Hash::{hash_combine, hash}

///|
pub extend ModifiersBuilders_Border with Show::{output, to_string}

///|
pub impl @debug.Debug for ModifiersBuilders_Border with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ModifiersBuilders_Border",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ModifiersBuilders_Border with @debug.Debug::{to_repr}

///|
pub(open) trait IsModifiersBuilders_Border {
  fn as_modifiers_builders_border(Self) -> ModifiersBuilders_Border
}

///|
pub impl IsModifiersBuilders_Border for ModifiersBuilders_Border with fn as_modifiers_builders_border(
  self,
) {
  self
}

///|
pub extend ModifiersBuilders_Border with IsModifiersBuilders_Border::{
  as_modifiers_builders_border,
}

///|
pub impl @JavaLang.IsObject for ModifiersBuilders_Border with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ModifiersBuilders_Border with @JavaLang.IsObject::{as_object}

///|
let m_modifiers_builders_border__color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/ModifiersBuilders$Border", b"getColor", b"()Landroidx/wear/tiles/ColorBuilders$ColorProp;",
  false,
)

///|
/// Gets the color of the border.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ModifiersBuilders.Border#getColor()>
pub fn ModifiersBuilders_Border::color(
  self : ModifiersBuilders_Border,
) -> ColorBuilders_ColorProp? {
  let value = m_modifiers_builders_border__color.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ColorBuilders_ColorProp::from_jobject(obj))
  }
}

///|
let m_modifiers_builders_border__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/ModifiersBuilders$Border", b"getFingerprint", b"()Landroidx/wear/protolayout/expression/Fingerprint;",
  false,
)

///|
/// Get the fingerprint for this object, or null if unknown.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ModifiersBuilders.Border#getFingerprint()>
pub fn ModifiersBuilders_Border::fingerprint(
  self : ModifiersBuilders_Border,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_modifiers_builders_border__fingerprint.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_modifiers_builders_border__width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/ModifiersBuilders$Border", b"getWidth", b"()Landroidx/wear/tiles/DimensionBuilders$DpProp;",
  false,
)

///|
/// Gets the width of the border, in DP.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ModifiersBuilders.Border#getWidth()>
pub fn ModifiersBuilders_Border::width(
  self : ModifiersBuilders_Border,
) -> DimensionBuilders_DpProp? {
  let value = m_modifiers_builders_border__width.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(DimensionBuilders_DpProp::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ModifiersBuilders_Border::cast(
  obj : T,
) -> ModifiersBuilders_Border? {
  @JniRuntime.cast(obj.as_jobject())
}
