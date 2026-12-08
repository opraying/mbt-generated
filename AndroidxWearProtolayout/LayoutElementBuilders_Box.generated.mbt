///|
/// A container which stacks all of its children on top of one another.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Box>
/// java: androidx.wear.protolayout.LayoutElementBuilders$Box
pub struct LayoutElementBuilders_Box(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_Box with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_Box with fn from_jobject(
  obj,
) {
  LayoutElementBuilders_Box(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_Box with fn static_class_name() {
  Some(b"androidx/wear/protolayout/LayoutElementBuilders$Box")
}

///|
pub impl Eq for LayoutElementBuilders_Box with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementBuilders_Box with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementBuilders_Box with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementBuilders_Box with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementBuilders_Box with Eq::{equal, not_equal}

///|
pub extend LayoutElementBuilders_Box with Hash::{hash_combine, hash}

///|
pub extend LayoutElementBuilders_Box with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutElementBuilders_Box with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LayoutElementBuilders_Box",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementBuilders_Box with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementBuilders_Box {
  fn as_layout_element_builders_box(Self) -> LayoutElementBuilders_Box
}

///|
pub impl IsLayoutElementBuilders_Box for LayoutElementBuilders_Box with fn as_layout_element_builders_box(
  self,
) {
  self
}

///|
pub extend LayoutElementBuilders_Box with IsLayoutElementBuilders_Box::{
  as_layout_element_builders_box,
}

///|
pub impl IsLayoutElementBuilders_LayoutElement for LayoutElementBuilders_Box with fn as_layout_element_builders_layout_element(
  self,
) {
  LayoutElementBuilders_LayoutElement::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_Box with IsLayoutElementBuilders_LayoutElement::{
  as_layout_element_builders_layout_element,
}

///|
pub impl @JavaLang.IsObject for LayoutElementBuilders_Box with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_Box with @JavaLang.IsObject::{as_object}

///|
let m_layout_element_builders_box__contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Box", b"getContents", b"()Ljava/util/List;",
  false,
)

///|
/// Gets the child element(s) to wrap.
/// signature: ()Ljava/util/List<Landroidx/wear/protolayout/LayoutElementBuilders$LayoutElement;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Box#getContents()>
pub fn LayoutElementBuilders_Box::contents(
  self : LayoutElementBuilders_Box,
) -> @JavaUtil.List[LayoutElementBuilders_LayoutElement] {
  let value = m_layout_element_builders_box__contents.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_box__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Box", b"getFingerprint", b"()Landroidx/wear/protolayout/expression/Fingerprint;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Box#getFingerprint()>
pub fn LayoutElementBuilders_Box::fingerprint(
  self : LayoutElementBuilders_Box,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_layout_element_builders_box__fingerprint.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_box__from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Box", b"fromProto", b"(Landroidx/wear/protolayout/proto/LayoutElementProto$Box;Landroidx/wear/protolayout/expression/Fingerprint;)Landroidx/wear/protolayout/LayoutElementBuilders$Box;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Box#fromProto(androidx.wear.protolayout.proto.LayoutElementProto.Box,%20androidx.wear.protolayout.expression.Fingerprint)>
pub fn[
  T0 : @AndroidxWearProtolayoutProto.IsLayoutElementProto_Box,
  T1 : @AndroidxWearProtolayoutExpression.IsFingerprint,
] LayoutElementBuilders_Box::from_proto(
  proto : T0,
  fingerprint : T1?,
) -> LayoutElementBuilders_Box {
  let args = m_layout_element_builders_box__from_proto.borrow_args(2)
  let held0 = proto.as_layout_element_proto_box().as_jobject()
  args.set_obj(0, held0)
  let held1 = match fingerprint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_fingerprint().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_layout_element_builders_box__from_proto.invoke_static_obj(args)
  m_layout_element_builders_box__from_proto.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_Box::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LayoutElementBuilders_Box::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_box__height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Box", b"getHeight", b"()Landroidx/wear/protolayout/DimensionBuilders$ContainerDimension;",
  false,
)

///|
/// Gets the height of this `Box`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Box#getHeight()>
pub fn LayoutElementBuilders_Box::height(
  self : LayoutElementBuilders_Box,
) -> DimensionBuilders_ContainerDimension? {
  let value = m_layout_element_builders_box__height.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(DimensionBuilders_ContainerDimension::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_box__horizontal_alignment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Box", b"getHorizontalAlignment",
  b"()Landroidx/wear/protolayout/LayoutElementBuilders$HorizontalAlignmentProp;",
  false,
)

///|
/// Gets the horizontal alignment of the element inside this `Box`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Box#getHorizontalAlignment()>
pub fn LayoutElementBuilders_Box::horizontal_alignment(
  self : LayoutElementBuilders_Box,
) -> LayoutElementBuilders_HorizontalAlignmentProp? {
  let value = m_layout_element_builders_box__horizontal_alignment.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(LayoutElementBuilders_HorizontalAlignmentProp::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_box__modifiers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Box", b"getModifiers", b"()Landroidx/wear/protolayout/ModifiersBuilders$Modifiers;",
  false,
)

///|
/// Gets `androidx.wear.protolayout.ModifiersBuilders.Modifiers` for this element.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Box#getModifiers()>
pub fn LayoutElementBuilders_Box::modifiers(
  self : LayoutElementBuilders_Box,
) -> ModifiersBuilders_Modifiers? {
  let value = m_layout_element_builders_box__modifiers.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ModifiersBuilders_Modifiers::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_box__to_layout_element_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Box", b"toLayoutElementProto",
  b"()Landroidx/wear/protolayout/proto/LayoutElementProto$LayoutElement;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Box#toLayoutElementProto()>
pub fn LayoutElementBuilders_Box::to_layout_element_proto(
  self : LayoutElementBuilders_Box,
) -> @AndroidxWearProtolayoutProto.LayoutElementProto_LayoutElement {
  let value = m_layout_element_builders_box__to_layout_element_proto.invoke_obj_0(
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
let m_layout_element_builders_box__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Box", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Box#toString()>
pub fn LayoutElementBuilders_Box::to_string_(
  self : LayoutElementBuilders_Box,
) -> String {
  let value = m_layout_element_builders_box__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_layout_element_builders_box__vertical_alignment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Box", b"getVerticalAlignment",
  b"()Landroidx/wear/protolayout/LayoutElementBuilders$VerticalAlignmentProp;", false,
)

///|
/// Gets the vertical alignment of the element inside this `Box`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Box#getVerticalAlignment()>
pub fn LayoutElementBuilders_Box::vertical_alignment(
  self : LayoutElementBuilders_Box,
) -> LayoutElementBuilders_VerticalAlignmentProp? {
  let value = m_layout_element_builders_box__vertical_alignment.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(LayoutElementBuilders_VerticalAlignmentProp::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_box__width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Box", b"getWidth", b"()Landroidx/wear/protolayout/DimensionBuilders$ContainerDimension;",
  false,
)

///|
/// Gets the width of this `Box`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Box#getWidth()>
pub fn LayoutElementBuilders_Box::width(
  self : LayoutElementBuilders_Box,
) -> DimensionBuilders_ContainerDimension? {
  let value = m_layout_element_builders_box__width.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(DimensionBuilders_ContainerDimension::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] LayoutElementBuilders_Box::cast(
  obj : T,
) -> LayoutElementBuilders_Box? {
  @JniRuntime.cast(obj.as_jobject())
}
