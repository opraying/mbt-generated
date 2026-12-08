///|
/// A row of elements. Each child will be laid out horizontally, one after another (i.e.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders.Row>
/// java: androidx.wear.tiles.LayoutElementBuilders$Row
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
  Some(b"androidx/wear/tiles/LayoutElementBuilders$Row")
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
  b"androidx/wear/tiles/LayoutElementBuilders$Row", b"getContents", b"()Ljava/util/List;",
  false,
)

///|
/// Gets the list of child elements to place inside this `Row`.
/// signature: ()Ljava/util/List<Landroidx/wear/tiles/LayoutElementBuilders$LayoutElement;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders.Row#getContents()>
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
  b"androidx/wear/tiles/LayoutElementBuilders$Row", b"getFingerprint", b"()Landroidx/wear/protolayout/expression/Fingerprint;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders.Row#getFingerprint()>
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
let m_layout_element_builders_row__height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/LayoutElementBuilders$Row", b"getHeight", b"()Landroidx/wear/tiles/DimensionBuilders$ContainerDimension;",
  false,
)

///|
/// Gets the height of this row.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders.Row#getHeight()>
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
  b"androidx/wear/tiles/LayoutElementBuilders$Row", b"getModifiers", b"()Landroidx/wear/tiles/ModifiersBuilders$Modifiers;",
  false,
)

///|
/// Gets `androidx.wear.tiles.ModifiersBuilders.Modifiers` for this element.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders.Row#getModifiers()>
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
  b"androidx/wear/tiles/LayoutElementBuilders$Row", b"toLayoutElementProto", b"()Landroidx/wear/protolayout/proto/LayoutElementProto$LayoutElement;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders.Row#toLayoutElementProto()>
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
let m_layout_element_builders_row__vertical_alignment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/LayoutElementBuilders$Row", b"getVerticalAlignment", b"()Landroidx/wear/tiles/LayoutElementBuilders$VerticalAlignmentProp;",
  false,
)

///|
/// Gets the vertical alignment of elements inside this row, if they are narrower than the resulting height of the row.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders.Row#getVerticalAlignment()>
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
  b"androidx/wear/tiles/LayoutElementBuilders$Row", b"getWidth", b"()Landroidx/wear/tiles/DimensionBuilders$ContainerDimension;",
  false,
)

///|
/// Gets the width of this row.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders.Row#getWidth()>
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
