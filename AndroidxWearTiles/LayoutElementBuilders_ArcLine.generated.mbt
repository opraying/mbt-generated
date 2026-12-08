///|
/// A line that can be used in an `Arc` and renders as a round progress bar.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders.ArcLine>
/// java: androidx.wear.tiles.LayoutElementBuilders$ArcLine
pub struct LayoutElementBuilders_ArcLine(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_ArcLine with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_ArcLine with fn from_jobject(
  obj,
) {
  LayoutElementBuilders_ArcLine(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_ArcLine with fn static_class_name() {
  Some(b"androidx/wear/tiles/LayoutElementBuilders$ArcLine")
}

///|
pub impl Eq for LayoutElementBuilders_ArcLine with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementBuilders_ArcLine with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementBuilders_ArcLine with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementBuilders_ArcLine with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementBuilders_ArcLine with Eq::{equal, not_equal}

///|
pub extend LayoutElementBuilders_ArcLine with Hash::{hash_combine, hash}

///|
pub extend LayoutElementBuilders_ArcLine with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutElementBuilders_ArcLine with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LayoutElementBuilders_ArcLine",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementBuilders_ArcLine with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementBuilders_ArcLine {
  fn as_layout_element_builders_arc_line(Self) -> LayoutElementBuilders_ArcLine
}

///|
pub impl IsLayoutElementBuilders_ArcLine for LayoutElementBuilders_ArcLine with fn as_layout_element_builders_arc_line(
  self,
) {
  self
}

///|
pub extend LayoutElementBuilders_ArcLine with IsLayoutElementBuilders_ArcLine::{
  as_layout_element_builders_arc_line,
}

///|
pub impl IsLayoutElementBuilders_ArcLayoutElement for LayoutElementBuilders_ArcLine with fn as_layout_element_builders_arc_layout_element(
  self,
) {
  LayoutElementBuilders_ArcLayoutElement::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_ArcLine with IsLayoutElementBuilders_ArcLayoutElement::{
  as_layout_element_builders_arc_layout_element,
}

///|
pub impl @JavaLang.IsObject for LayoutElementBuilders_ArcLine with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_ArcLine with @JavaLang.IsObject::{as_object}

///|
let m_layout_element_builders_arc_line__color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/LayoutElementBuilders$ArcLine", b"getColor", b"()Landroidx/wear/tiles/ColorBuilders$ColorProp;",
  false,
)

///|
/// Gets the color of this line.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders.ArcLine#getColor()>
pub fn LayoutElementBuilders_ArcLine::color(
  self : LayoutElementBuilders_ArcLine,
) -> ColorBuilders_ColorProp? {
  let value = m_layout_element_builders_arc_line__color.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ColorBuilders_ColorProp::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_arc_line__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/LayoutElementBuilders$ArcLine", b"getFingerprint", b"()Landroidx/wear/protolayout/expression/Fingerprint;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders.ArcLine#getFingerprint()>
pub fn LayoutElementBuilders_ArcLine::fingerprint(
  self : LayoutElementBuilders_ArcLine,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_layout_element_builders_arc_line__fingerprint.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_arc_line__length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/LayoutElementBuilders$ArcLine", b"getLength", b"()Landroidx/wear/tiles/DimensionBuilders$DegreesProp;",
  false,
)

///|
/// Gets the length of this line, in degrees.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders.ArcLine#getLength()>
pub fn LayoutElementBuilders_ArcLine::length(
  self : LayoutElementBuilders_ArcLine,
) -> DimensionBuilders_DegreesProp? {
  let value = m_layout_element_builders_arc_line__length.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(DimensionBuilders_DegreesProp::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_arc_line__modifiers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/LayoutElementBuilders$ArcLine", b"getModifiers", b"()Landroidx/wear/tiles/ModifiersBuilders$ArcModifiers;",
  false,
)

///|
/// Gets `androidx.wear.tiles.ModifiersBuilders.Modifiers` for this element.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders.ArcLine#getModifiers()>
pub fn LayoutElementBuilders_ArcLine::modifiers(
  self : LayoutElementBuilders_ArcLine,
) -> ModifiersBuilders_ArcModifiers? {
  let value = m_layout_element_builders_arc_line__modifiers.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ModifiersBuilders_ArcModifiers::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_arc_line__thickness : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/LayoutElementBuilders$ArcLine", b"getThickness", b"()Landroidx/wear/tiles/DimensionBuilders$DpProp;",
  false,
)

///|
/// Gets the thickness of this line.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders.ArcLine#getThickness()>
pub fn LayoutElementBuilders_ArcLine::thickness(
  self : LayoutElementBuilders_ArcLine,
) -> DimensionBuilders_DpProp? {
  let value = m_layout_element_builders_arc_line__thickness.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(DimensionBuilders_DpProp::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_arc_line__to_arc_layout_element_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/LayoutElementBuilders$ArcLine", b"toArcLayoutElementProto",
  b"()Landroidx/wear/protolayout/proto/LayoutElementProto$ArcLayoutElement;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders.ArcLine#toArcLayoutElementProto()>
pub fn LayoutElementBuilders_ArcLine::to_arc_layout_element_proto(
  self : LayoutElementBuilders_ArcLine,
) -> @AndroidxWearProtolayoutProto.LayoutElementProto_ArcLayoutElement {
  let value = m_layout_element_builders_arc_line__to_arc_layout_element_proto.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutProto.LayoutElementProto_ArcLayoutElement::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutProto.LayoutElementProto_ArcLayoutElement::from_jobject(
        obj,
      )
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] LayoutElementBuilders_ArcLine::cast(
  obj : T,
) -> LayoutElementBuilders_ArcLine? {
  @JniRuntime.cast(obj.as_jobject())
}
