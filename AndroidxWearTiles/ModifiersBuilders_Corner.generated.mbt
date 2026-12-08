///|
/// The corner of a `androidx.wear.tiles.LayoutElementBuilders.Box` element.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ModifiersBuilders.Corner>
/// java: androidx.wear.tiles.ModifiersBuilders$Corner
pub struct ModifiersBuilders_Corner(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_Corner with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_Corner with fn from_jobject(
  obj,
) {
  ModifiersBuilders_Corner(obj)
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_Corner with fn static_class_name() {
  Some(b"androidx/wear/tiles/ModifiersBuilders$Corner")
}

///|
pub impl Eq for ModifiersBuilders_Corner with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ModifiersBuilders_Corner with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ModifiersBuilders_Corner with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ModifiersBuilders_Corner with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ModifiersBuilders_Corner with Eq::{equal, not_equal}

///|
pub extend ModifiersBuilders_Corner with Hash::{hash_combine, hash}

///|
pub extend ModifiersBuilders_Corner with Show::{output, to_string}

///|
pub impl @debug.Debug for ModifiersBuilders_Corner with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ModifiersBuilders_Corner",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ModifiersBuilders_Corner with @debug.Debug::{to_repr}

///|
pub(open) trait IsModifiersBuilders_Corner {
  fn as_modifiers_builders_corner(Self) -> ModifiersBuilders_Corner
}

///|
pub impl IsModifiersBuilders_Corner for ModifiersBuilders_Corner with fn as_modifiers_builders_corner(
  self,
) {
  self
}

///|
pub extend ModifiersBuilders_Corner with IsModifiersBuilders_Corner::{
  as_modifiers_builders_corner,
}

///|
pub impl @JavaLang.IsObject for ModifiersBuilders_Corner with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ModifiersBuilders_Corner with @JavaLang.IsObject::{as_object}

///|
let m_modifiers_builders_corner__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/ModifiersBuilders$Corner", b"getFingerprint", b"()Landroidx/wear/protolayout/expression/Fingerprint;",
  false,
)

///|
/// Get the fingerprint for this object, or null if unknown.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ModifiersBuilders.Corner#getFingerprint()>
pub fn ModifiersBuilders_Corner::fingerprint(
  self : ModifiersBuilders_Corner,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_modifiers_builders_corner__fingerprint.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_modifiers_builders_corner__radius : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/ModifiersBuilders$Corner", b"getRadius", b"()Landroidx/wear/tiles/DimensionBuilders$DpProp;",
  false,
)

///|
/// Gets the radius of the corner in DP.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ModifiersBuilders.Corner#getRadius()>
pub fn ModifiersBuilders_Corner::radius(
  self : ModifiersBuilders_Corner,
) -> DimensionBuilders_DpProp? {
  let value = m_modifiers_builders_corner__radius.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(DimensionBuilders_DpProp::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ModifiersBuilders_Corner::cast(
  obj : T,
) -> ModifiersBuilders_Corner? {
  @JniRuntime.cast(obj.as_jobject())
}
