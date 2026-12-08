///|
/// A modifier to apply padding around an element.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ModifiersBuilders.Padding>
/// java: androidx.wear.tiles.ModifiersBuilders$Padding
pub struct ModifiersBuilders_Padding(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_Padding with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_Padding with fn from_jobject(
  obj,
) {
  ModifiersBuilders_Padding(obj)
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_Padding with fn static_class_name() {
  Some(b"androidx/wear/tiles/ModifiersBuilders$Padding")
}

///|
pub impl Eq for ModifiersBuilders_Padding with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ModifiersBuilders_Padding with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ModifiersBuilders_Padding with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ModifiersBuilders_Padding with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ModifiersBuilders_Padding with Eq::{equal, not_equal}

///|
pub extend ModifiersBuilders_Padding with Hash::{hash_combine, hash}

///|
pub extend ModifiersBuilders_Padding with Show::{output, to_string}

///|
pub impl @debug.Debug for ModifiersBuilders_Padding with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ModifiersBuilders_Padding",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ModifiersBuilders_Padding with @debug.Debug::{to_repr}

///|
pub(open) trait IsModifiersBuilders_Padding {
  fn as_modifiers_builders_padding(Self) -> ModifiersBuilders_Padding
}

///|
pub impl IsModifiersBuilders_Padding for ModifiersBuilders_Padding with fn as_modifiers_builders_padding(
  self,
) {
  self
}

///|
pub extend ModifiersBuilders_Padding with IsModifiersBuilders_Padding::{
  as_modifiers_builders_padding,
}

///|
pub impl @JavaLang.IsObject for ModifiersBuilders_Padding with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ModifiersBuilders_Padding with @JavaLang.IsObject::{as_object}

///|
let m_modifiers_builders_padding__bottom : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/ModifiersBuilders$Padding", b"getBottom", b"()Landroidx/wear/tiles/DimensionBuilders$DpProp;",
  false,
)

///|
/// Gets the padding at the bottom, in DP.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ModifiersBuilders.Padding#getBottom()>
pub fn ModifiersBuilders_Padding::bottom(
  self : ModifiersBuilders_Padding,
) -> DimensionBuilders_DpProp? {
  let value = m_modifiers_builders_padding__bottom.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(DimensionBuilders_DpProp::from_jobject(obj))
  }
}

///|
let m_modifiers_builders_padding__end : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/ModifiersBuilders$Padding", b"getEnd", b"()Landroidx/wear/tiles/DimensionBuilders$DpProp;",
  false,
)

///|
/// Gets the padding on the end of the content, depending on the layout direction, in DP and the value of "rtl_aware".
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ModifiersBuilders.Padding#getEnd()>
pub fn ModifiersBuilders_Padding::end(
  self : ModifiersBuilders_Padding,
) -> DimensionBuilders_DpProp? {
  let value = m_modifiers_builders_padding__end.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(DimensionBuilders_DpProp::from_jobject(obj))
  }
}

///|
let m_modifiers_builders_padding__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/ModifiersBuilders$Padding", b"getFingerprint", b"()Landroidx/wear/protolayout/expression/Fingerprint;",
  false,
)

///|
/// Get the fingerprint for this object, or null if unknown.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ModifiersBuilders.Padding#getFingerprint()>
pub fn ModifiersBuilders_Padding::fingerprint(
  self : ModifiersBuilders_Padding,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_modifiers_builders_padding__fingerprint.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_modifiers_builders_padding__rtl_aware : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/ModifiersBuilders$Padding", b"getRtlAware", b"()Landroidx/wear/tiles/TypeBuilders$BoolProp;",
  false,
)

///|
/// Gets whether the start/end padding is aware of RTL support.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ModifiersBuilders.Padding#getRtlAware()>
pub fn ModifiersBuilders_Padding::rtl_aware(
  self : ModifiersBuilders_Padding,
) -> TypeBuilders_BoolProp? {
  let value = m_modifiers_builders_padding__rtl_aware.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(TypeBuilders_BoolProp::from_jobject(obj))
  }
}

///|
let m_modifiers_builders_padding__start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/ModifiersBuilders$Padding", b"getStart", b"()Landroidx/wear/tiles/DimensionBuilders$DpProp;",
  false,
)

///|
/// Gets the padding on the start of the content, depending on the layout direction, in DP and the value of "rtl_aware".
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ModifiersBuilders.Padding#getStart()>
pub fn ModifiersBuilders_Padding::start(
  self : ModifiersBuilders_Padding,
) -> DimensionBuilders_DpProp? {
  let value = m_modifiers_builders_padding__start.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(DimensionBuilders_DpProp::from_jobject(obj))
  }
}

///|
let m_modifiers_builders_padding__top : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/ModifiersBuilders$Padding", b"getTop", b"()Landroidx/wear/tiles/DimensionBuilders$DpProp;",
  false,
)

///|
/// Gets the padding at the top, in DP.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ModifiersBuilders.Padding#getTop()>
pub fn ModifiersBuilders_Padding::top(
  self : ModifiersBuilders_Padding,
) -> DimensionBuilders_DpProp? {
  let value = m_modifiers_builders_padding__top.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(DimensionBuilders_DpProp::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ModifiersBuilders_Padding::cast(
  obj : T,
) -> ModifiersBuilders_Padding? {
  @JniRuntime.cast(obj.as_jobject())
}
