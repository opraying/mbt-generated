///|
/// A line that can be used in an `Arc` and renders as a round progress bar.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ArcLine>
/// java: androidx.wear.protolayout.LayoutElementBuilders$ArcLine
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
  Some(b"androidx/wear/protolayout/LayoutElementBuilders$ArcLine")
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
let m_layout_element_builders_arc_line__arc_direction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ArcLine", b"getArcDirection",
  b"()Landroidx/wear/protolayout/LayoutElementBuilders$ArcDirectionProp;", false,
)

///|
/// Gets defines the direction in which line drawn.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ArcLine#getArcDirection()>
pub fn LayoutElementBuilders_ArcLine::arc_direction(
  self : LayoutElementBuilders_ArcLine,
) -> LayoutElementBuilders_ArcDirectionProp? {
  let value = m_layout_element_builders_arc_line__arc_direction.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(LayoutElementBuilders_ArcDirectionProp::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_arc_line__brush : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ArcLine", b"getBrush", b"()Landroidx/wear/protolayout/ColorBuilders$Brush;",
  false,
)

///|
/// Gets a brush used to draw this line.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ArcLine#getBrush()>
pub fn LayoutElementBuilders_ArcLine::brush(
  self : LayoutElementBuilders_ArcLine,
) -> ColorBuilders_Brush? {
  let value = m_layout_element_builders_arc_line__brush.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ColorBuilders_Brush::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_arc_line__color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ArcLine", b"getColor", b"()Landroidx/wear/protolayout/ColorBuilders$ColorProp;",
  false,
)

///|
/// Gets the color of this line.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ArcLine#getColor()>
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
  b"androidx/wear/protolayout/LayoutElementBuilders$ArcLine", b"getFingerprint",
  b"()Landroidx/wear/protolayout/expression/Fingerprint;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ArcLine#getFingerprint()>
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
let m_layout_element_builders_arc_line__from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ArcLine", b"fromProto", b"(Landroidx/wear/protolayout/proto/LayoutElementProto$ArcLine;Landroidx/wear/protolayout/expression/Fingerprint;)Landroidx/wear/protolayout/LayoutElementBuilders$ArcLine;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ArcLine#fromProto(androidx.wear.protolayout.proto.LayoutElementProto.ArcLine,%20androidx.wear.protolayout.expression.Fingerprint)>
pub fn[
  T0 : @AndroidxWearProtolayoutProto.IsLayoutElementProto_ArcLine,
  T1 : @AndroidxWearProtolayoutExpression.IsFingerprint,
] LayoutElementBuilders_ArcLine::from_proto(
  proto : T0,
  fingerprint : T1?,
) -> LayoutElementBuilders_ArcLine {
  let args = m_layout_element_builders_arc_line__from_proto.borrow_args(2)
  let held0 = proto.as_layout_element_proto_arc_line().as_jobject()
  args.set_obj(0, held0)
  let held1 = match fingerprint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_fingerprint().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_layout_element_builders_arc_line__from_proto.invoke_static_obj(
    args,
  )
  m_layout_element_builders_arc_line__from_proto.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_ArcLine::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LayoutElementBuilders_ArcLine::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_arc_line__layout_constraints_for_dynamic_length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ArcLine", b"getLayoutConstraintsForDynamicLength",
  b"()Landroidx/wear/protolayout/DimensionBuilders$AngularLayoutConstraint;", false,
)

///|
/// Gets the bounding constraints for the layout affected by the dynamic value from #getLength()}.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ArcLine#getLayoutConstraintsForDynamicLength()>
pub fn LayoutElementBuilders_ArcLine::layout_constraints_for_dynamic_length(
  self : LayoutElementBuilders_ArcLine,
) -> DimensionBuilders_AngularLayoutConstraint? {
  let value = m_layout_element_builders_arc_line__layout_constraints_for_dynamic_length.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(DimensionBuilders_AngularLayoutConstraint::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_arc_line__length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ArcLine", b"getLength", b"()Landroidx/wear/protolayout/DimensionBuilders$DegreesProp;",
  false,
)

///|
/// Gets the length of this line, in degrees.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ArcLine#getLength()>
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
  b"androidx/wear/protolayout/LayoutElementBuilders$ArcLine", b"getModifiers", b"()Landroidx/wear/protolayout/ModifiersBuilders$ArcModifiers;",
  false,
)

///|
/// Gets `androidx.wear.protolayout.ModifiersBuilders.Modifiers` for this element.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ArcLine#getModifiers()>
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
let m_layout_element_builders_arc_line__stroke_cap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ArcLine", b"getStrokeCap", b"()Landroidx/wear/protolayout/LayoutElementBuilders$StrokeCapProp;",
  false,
)

///|
/// Gets the line stroke cap.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ArcLine#getStrokeCap()>
pub fn LayoutElementBuilders_ArcLine::stroke_cap(
  self : LayoutElementBuilders_ArcLine,
) -> LayoutElementBuilders_StrokeCapProp? {
  let value = m_layout_element_builders_arc_line__stroke_cap.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(LayoutElementBuilders_StrokeCapProp::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_arc_line__thickness : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ArcLine", b"getThickness", b"()Landroidx/wear/protolayout/DimensionBuilders$DpProp;",
  false,
)

///|
/// Gets the thickness of this line.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ArcLine#getThickness()>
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
  b"androidx/wear/protolayout/LayoutElementBuilders$ArcLine", b"toArcLayoutElementProto",
  b"()Landroidx/wear/protolayout/proto/LayoutElementProto$ArcLayoutElement;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ArcLine#toArcLayoutElementProto()>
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
let m_layout_element_builders_arc_line__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ArcLine", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ArcLine#toString()>
pub fn LayoutElementBuilders_ArcLine::to_string_(
  self : LayoutElementBuilders_ArcLine,
) -> String {
  let value = m_layout_element_builders_arc_line__to_string_.invoke_string_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] LayoutElementBuilders_ArcLine::cast(
  obj : T,
) -> LayoutElementBuilders_ArcLine? {
  @JniRuntime.cast(obj.as_jobject())
}
