///|
/// An arc container. This container will fill itself to a circle, which fits inside its parent container, and all of its children will be placed on that circle.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Arc>
/// java: androidx.wear.protolayout.LayoutElementBuilders$Arc
pub struct LayoutElementBuilders_Arc(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_Arc with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_Arc with fn from_jobject(
  obj,
) {
  LayoutElementBuilders_Arc(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_Arc with fn static_class_name() {
  Some(b"androidx/wear/protolayout/LayoutElementBuilders$Arc")
}

///|
pub impl Eq for LayoutElementBuilders_Arc with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementBuilders_Arc with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementBuilders_Arc with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementBuilders_Arc with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementBuilders_Arc with Eq::{equal, not_equal}

///|
pub extend LayoutElementBuilders_Arc with Hash::{hash_combine, hash}

///|
pub extend LayoutElementBuilders_Arc with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutElementBuilders_Arc with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LayoutElementBuilders_Arc",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementBuilders_Arc with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementBuilders_Arc {
  fn as_layout_element_builders_arc(Self) -> LayoutElementBuilders_Arc
}

///|
pub impl IsLayoutElementBuilders_Arc for LayoutElementBuilders_Arc with fn as_layout_element_builders_arc(
  self,
) {
  self
}

///|
pub extend LayoutElementBuilders_Arc with IsLayoutElementBuilders_Arc::{
  as_layout_element_builders_arc,
}

///|
pub impl IsLayoutElementBuilders_LayoutElement for LayoutElementBuilders_Arc with fn as_layout_element_builders_layout_element(
  self,
) {
  LayoutElementBuilders_LayoutElement::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_Arc with IsLayoutElementBuilders_LayoutElement::{
  as_layout_element_builders_layout_element,
}

///|
pub impl @JavaLang.IsObject for LayoutElementBuilders_Arc with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_Arc with @JavaLang.IsObject::{as_object}

///|
let m_layout_element_builders_arc__anchor_angle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Arc", b"getAnchorAngle", b"()Landroidx/wear/protolayout/DimensionBuilders$DegreesProp;",
  false,
)

///|
/// Gets the angle for the anchor, used with anchor_type to determine where to draw children.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Arc#getAnchorAngle()>
pub fn LayoutElementBuilders_Arc::anchor_angle(
  self : LayoutElementBuilders_Arc,
) -> DimensionBuilders_DegreesProp? {
  let value = m_layout_element_builders_arc__anchor_angle.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(DimensionBuilders_DegreesProp::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_arc__anchor_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Arc", b"getAnchorType", b"()Landroidx/wear/protolayout/LayoutElementBuilders$ArcAnchorTypeProp;",
  false,
)

///|
/// Gets how to align the contents of this container relative to anchor_angle.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Arc#getAnchorType()>
pub fn LayoutElementBuilders_Arc::anchor_type(
  self : LayoutElementBuilders_Arc,
) -> LayoutElementBuilders_ArcAnchorTypeProp? {
  let value = m_layout_element_builders_arc__anchor_type.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) =>
      Some(LayoutElementBuilders_ArcAnchorTypeProp::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_arc__arc_direction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Arc", b"getArcDirection", b"()Landroidx/wear/protolayout/LayoutElementBuilders$ArcDirectionProp;",
  false,
)

///|
/// Gets defines the direction in which child elements are laid out.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Arc#getArcDirection()>
pub fn LayoutElementBuilders_Arc::arc_direction(
  self : LayoutElementBuilders_Arc,
) -> LayoutElementBuilders_ArcDirectionProp? {
  let value = m_layout_element_builders_arc__arc_direction.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(LayoutElementBuilders_ArcDirectionProp::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_arc__contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Arc", b"getContents", b"()Ljava/util/List;",
  false,
)

///|
/// Gets contents of this container.
/// signature: ()Ljava/util/List<Landroidx/wear/protolayout/LayoutElementBuilders$ArcLayoutElement;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Arc#getContents()>
pub fn LayoutElementBuilders_Arc::contents(
  self : LayoutElementBuilders_Arc,
) -> @JavaUtil.List[LayoutElementBuilders_ArcLayoutElement] {
  let value = m_layout_element_builders_arc__contents.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_arc__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Arc", b"getFingerprint", b"()Landroidx/wear/protolayout/expression/Fingerprint;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Arc#getFingerprint()>
pub fn LayoutElementBuilders_Arc::fingerprint(
  self : LayoutElementBuilders_Arc,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_layout_element_builders_arc__fingerprint.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_arc__from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Arc", b"fromProto", b"(Landroidx/wear/protolayout/proto/LayoutElementProto$Arc;Landroidx/wear/protolayout/expression/Fingerprint;)Landroidx/wear/protolayout/LayoutElementBuilders$Arc;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Arc#fromProto(androidx.wear.protolayout.proto.LayoutElementProto.Arc,%20androidx.wear.protolayout.expression.Fingerprint)>
pub fn[
  T0 : @AndroidxWearProtolayoutProto.IsLayoutElementProto_Arc,
  T1 : @AndroidxWearProtolayoutExpression.IsFingerprint,
] LayoutElementBuilders_Arc::from_proto(
  proto : T0,
  fingerprint : T1?,
) -> LayoutElementBuilders_Arc {
  let args = m_layout_element_builders_arc__from_proto.borrow_args(2)
  let held0 = proto.as_layout_element_proto_arc().as_jobject()
  args.set_obj(0, held0)
  let held1 = match fingerprint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_fingerprint().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_layout_element_builders_arc__from_proto.invoke_static_obj(args)
  m_layout_element_builders_arc__from_proto.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_Arc::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LayoutElementBuilders_Arc::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_arc__modifiers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Arc", b"getModifiers", b"()Landroidx/wear/protolayout/ModifiersBuilders$Modifiers;",
  false,
)

///|
/// Gets `androidx.wear.protolayout.ModifiersBuilders.Modifiers` for this element.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Arc#getModifiers()>
pub fn LayoutElementBuilders_Arc::modifiers(
  self : LayoutElementBuilders_Arc,
) -> ModifiersBuilders_Modifiers? {
  let value = m_layout_element_builders_arc__modifiers.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ModifiersBuilders_Modifiers::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_arc__to_layout_element_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Arc", b"toLayoutElementProto",
  b"()Landroidx/wear/protolayout/proto/LayoutElementProto$LayoutElement;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Arc#toLayoutElementProto()>
pub fn LayoutElementBuilders_Arc::to_layout_element_proto(
  self : LayoutElementBuilders_Arc,
) -> @AndroidxWearProtolayoutProto.LayoutElementProto_LayoutElement {
  let value = m_layout_element_builders_arc__to_layout_element_proto.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutProto.LayoutElementProto_LayoutElement::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutProto.LayoutElementProto_LayoutElement::from_jobject(
        obj,
      )
  }
}

///|
let m_layout_element_builders_arc__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Arc", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Arc#toString()>
pub fn LayoutElementBuilders_Arc::to_string_(
  self : LayoutElementBuilders_Arc,
) -> String {
  let value = m_layout_element_builders_arc__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_layout_element_builders_arc__vertical_align : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Arc", b"getVerticalAlign", b"()Landroidx/wear/protolayout/LayoutElementBuilders$VerticalAlignmentProp;",
  false,
)

///|
/// Gets vertical alignment of elements within the arc.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Arc#getVerticalAlign()>
pub fn LayoutElementBuilders_Arc::vertical_align(
  self : LayoutElementBuilders_Arc,
) -> LayoutElementBuilders_VerticalAlignmentProp? {
  let value = m_layout_element_builders_arc__vertical_align.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) =>
      Some(LayoutElementBuilders_VerticalAlignmentProp::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] LayoutElementBuilders_Arc::cast(
  obj : T,
) -> LayoutElementBuilders_Arc? {
  @JniRuntime.cast(obj.as_jobject())
}
