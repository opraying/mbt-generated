///|
/// A row of elements. Each child will be laid out horizontally, one after another (i.e.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Row>
/// java: androidx.wear.protolayout.LayoutElementBuilders$Row
pub struct LayoutElementBuilders_Row(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_Row with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_Row with fn from_jobject(
  obj,
) {
  LayoutElementBuilders_Row(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_Row with fn static_class_name() {
  Some(b"androidx/wear/protolayout/LayoutElementBuilders$Row")
}

///|
pub impl Eq for LayoutElementBuilders_Row with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementBuilders_Row with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementBuilders_Row with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementBuilders_Row with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementBuilders_Row with Eq::{equal, not_equal}

///|
pub extend LayoutElementBuilders_Row with Hash::{hash_combine, hash}

///|
pub extend LayoutElementBuilders_Row with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutElementBuilders_Row with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LayoutElementBuilders_Row",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementBuilders_Row with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementBuilders_Row {
  fn as_layout_element_builders_row(Self) -> LayoutElementBuilders_Row
}

///|
pub impl IsLayoutElementBuilders_Row for LayoutElementBuilders_Row with fn as_layout_element_builders_row(
  self,
) {
  self
}

///|
pub extend LayoutElementBuilders_Row with IsLayoutElementBuilders_Row::{
  as_layout_element_builders_row,
}

///|
pub impl IsLayoutElementBuilders_LayoutElement for LayoutElementBuilders_Row with fn as_layout_element_builders_layout_element(
  self,
) {
  LayoutElementBuilders_LayoutElement::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_Row with IsLayoutElementBuilders_LayoutElement::{
  as_layout_element_builders_layout_element,
}

///|
pub impl @JavaLang.IsObject for LayoutElementBuilders_Row with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_Row with @JavaLang.IsObject::{as_object}

///|
let m_layout_element_builders_row__contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Row", b"getContents", b"()Ljava/util/List;",
  false,
)

///|
/// Gets the list of child elements to place inside this `Row`.
/// signature: ()Ljava/util/List<Landroidx/wear/protolayout/LayoutElementBuilders$LayoutElement;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Row#getContents()>
pub fn LayoutElementBuilders_Row::contents(
  self : LayoutElementBuilders_Row,
) -> @JavaUtil.List[LayoutElementBuilders_LayoutElement] {
  let value = m_layout_element_builders_row__contents.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_row__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Row", b"getFingerprint", b"()Landroidx/wear/protolayout/expression/Fingerprint;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Row#getFingerprint()>
pub fn LayoutElementBuilders_Row::fingerprint(
  self : LayoutElementBuilders_Row,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_layout_element_builders_row__fingerprint.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_row__from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Row", b"fromProto", b"(Landroidx/wear/protolayout/proto/LayoutElementProto$Row;Landroidx/wear/protolayout/expression/Fingerprint;)Landroidx/wear/protolayout/LayoutElementBuilders$Row;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Row#fromProto(androidx.wear.protolayout.proto.LayoutElementProto.Row,%20androidx.wear.protolayout.expression.Fingerprint)>
pub fn[
  T0 : @AndroidxWearProtolayoutProto.IsLayoutElementProto_Row,
  T1 : @AndroidxWearProtolayoutExpression.IsFingerprint,
] LayoutElementBuilders_Row::from_proto(
  proto : T0,
  fingerprint : T1?,
) -> LayoutElementBuilders_Row {
  let args = m_layout_element_builders_row__from_proto.borrow_args(2)
  let held0 = proto.as_layout_element_proto_row().as_jobject()
  args.set_obj(0, held0)
  let held1 = match fingerprint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_fingerprint().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_layout_element_builders_row__from_proto.invoke_static_obj(args)
  m_layout_element_builders_row__from_proto.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_Row::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LayoutElementBuilders_Row::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_row__height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Row", b"getHeight", b"()Landroidx/wear/protolayout/DimensionBuilders$ContainerDimension;",
  false,
)

///|
/// Gets the height of this row.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Row#getHeight()>
pub fn LayoutElementBuilders_Row::height(
  self : LayoutElementBuilders_Row,
) -> DimensionBuilders_ContainerDimension? {
  let value = m_layout_element_builders_row__height.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(DimensionBuilders_ContainerDimension::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_row__modifiers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Row", b"getModifiers", b"()Landroidx/wear/protolayout/ModifiersBuilders$Modifiers;",
  false,
)

///|
/// Gets `androidx.wear.protolayout.ModifiersBuilders.Modifiers` for this element.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Row#getModifiers()>
pub fn LayoutElementBuilders_Row::modifiers(
  self : LayoutElementBuilders_Row,
) -> ModifiersBuilders_Modifiers? {
  let value = m_layout_element_builders_row__modifiers.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ModifiersBuilders_Modifiers::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_row__to_layout_element_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Row", b"toLayoutElementProto",
  b"()Landroidx/wear/protolayout/proto/LayoutElementProto$LayoutElement;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Row#toLayoutElementProto()>
pub fn LayoutElementBuilders_Row::to_layout_element_proto(
  self : LayoutElementBuilders_Row,
) -> @AndroidxWearProtolayoutProto.LayoutElementProto_LayoutElement {
  let value = m_layout_element_builders_row__to_layout_element_proto.invoke_obj_0(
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
let m_layout_element_builders_row__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Row", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Row#toString()>
pub fn LayoutElementBuilders_Row::to_string_(
  self : LayoutElementBuilders_Row,
) -> String {
  let value = m_layout_element_builders_row__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_layout_element_builders_row__vertical_alignment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Row", b"getVerticalAlignment",
  b"()Landroidx/wear/protolayout/LayoutElementBuilders$VerticalAlignmentProp;", false,
)

///|
/// Gets the vertical alignment of elements inside this row, if they are narrower than the resulting height of the row.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Row#getVerticalAlignment()>
pub fn LayoutElementBuilders_Row::vertical_alignment(
  self : LayoutElementBuilders_Row,
) -> LayoutElementBuilders_VerticalAlignmentProp? {
  let value = m_layout_element_builders_row__vertical_alignment.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(LayoutElementBuilders_VerticalAlignmentProp::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_row__width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Row", b"getWidth", b"()Landroidx/wear/protolayout/DimensionBuilders$ContainerDimension;",
  false,
)

///|
/// Gets the width of this row.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Row#getWidth()>
pub fn LayoutElementBuilders_Row::width(
  self : LayoutElementBuilders_Row,
) -> DimensionBuilders_ContainerDimension? {
  let value = m_layout_element_builders_row__width.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(DimensionBuilders_ContainerDimension::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] LayoutElementBuilders_Row::cast(
  obj : T,
) -> LayoutElementBuilders_Row? {
  @JniRuntime.cast(obj.as_jobject())
}
