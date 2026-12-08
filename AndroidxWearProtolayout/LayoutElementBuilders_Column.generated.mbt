///|
/// A column of elements.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Column>
/// java: androidx.wear.protolayout.LayoutElementBuilders$Column
pub struct LayoutElementBuilders_Column(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_Column with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_Column with fn from_jobject(
  obj,
) {
  LayoutElementBuilders_Column(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_Column with fn static_class_name() {
  Some(b"androidx/wear/protolayout/LayoutElementBuilders$Column")
}

///|
pub impl Eq for LayoutElementBuilders_Column with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementBuilders_Column with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementBuilders_Column with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementBuilders_Column with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementBuilders_Column with Eq::{equal, not_equal}

///|
pub extend LayoutElementBuilders_Column with Hash::{hash_combine, hash}

///|
pub extend LayoutElementBuilders_Column with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutElementBuilders_Column with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LayoutElementBuilders_Column",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementBuilders_Column with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementBuilders_Column {
  fn as_layout_element_builders_column(Self) -> LayoutElementBuilders_Column
}

///|
pub impl IsLayoutElementBuilders_Column for LayoutElementBuilders_Column with fn as_layout_element_builders_column(
  self,
) {
  self
}

///|
pub extend LayoutElementBuilders_Column with IsLayoutElementBuilders_Column::{
  as_layout_element_builders_column,
}

///|
pub impl IsLayoutElementBuilders_LayoutElement for LayoutElementBuilders_Column with fn as_layout_element_builders_layout_element(
  self,
) {
  LayoutElementBuilders_LayoutElement::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_Column with IsLayoutElementBuilders_LayoutElement::{
  as_layout_element_builders_layout_element,
}

///|
pub impl @JavaLang.IsObject for LayoutElementBuilders_Column with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_Column with @JavaLang.IsObject::{as_object}

///|
let m_layout_element_builders_column__contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Column", b"getContents", b"()Ljava/util/List;",
  false,
)

///|
/// Gets the list of child elements to place inside this `Column`.
/// signature: ()Ljava/util/List<Landroidx/wear/protolayout/LayoutElementBuilders$LayoutElement;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Column#getContents()>
pub fn LayoutElementBuilders_Column::contents(
  self : LayoutElementBuilders_Column,
) -> @JavaUtil.List[LayoutElementBuilders_LayoutElement] {
  let value = m_layout_element_builders_column__contents.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_column__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Column", b"getFingerprint", b"()Landroidx/wear/protolayout/expression/Fingerprint;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Column#getFingerprint()>
pub fn LayoutElementBuilders_Column::fingerprint(
  self : LayoutElementBuilders_Column,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_layout_element_builders_column__fingerprint.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_column__from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Column", b"fromProto", b"(Landroidx/wear/protolayout/proto/LayoutElementProto$Column;Landroidx/wear/protolayout/expression/Fingerprint;)Landroidx/wear/protolayout/LayoutElementBuilders$Column;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Column#fromProto(androidx.wear.protolayout.proto.LayoutElementProto.Column,%20androidx.wear.protolayout.expression.Fingerprint)>
pub fn[
  T0 : @AndroidxWearProtolayoutProto.IsLayoutElementProto_Column,
  T1 : @AndroidxWearProtolayoutExpression.IsFingerprint,
] LayoutElementBuilders_Column::from_proto(
  proto : T0,
  fingerprint : T1?,
) -> LayoutElementBuilders_Column {
  let args = m_layout_element_builders_column__from_proto.borrow_args(2)
  let held0 = proto.as_layout_element_proto_column().as_jobject()
  args.set_obj(0, held0)
  let held1 = match fingerprint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_fingerprint().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_layout_element_builders_column__from_proto.invoke_static_obj(
    args,
  )
  m_layout_element_builders_column__from_proto.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_Column::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LayoutElementBuilders_Column::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_column__height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Column", b"getHeight", b"()Landroidx/wear/protolayout/DimensionBuilders$ContainerDimension;",
  false,
)

///|
/// Gets the height of this column.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Column#getHeight()>
pub fn LayoutElementBuilders_Column::height(
  self : LayoutElementBuilders_Column,
) -> DimensionBuilders_ContainerDimension? {
  let value = m_layout_element_builders_column__height.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(DimensionBuilders_ContainerDimension::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_column__horizontal_alignment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Column", b"getHorizontalAlignment",
  b"()Landroidx/wear/protolayout/LayoutElementBuilders$HorizontalAlignmentProp;",
  false,
)

///|
/// Gets the horizontal alignment of elements inside this column, if they are narrower than the resulting width of the column.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Column#getHorizontalAlignment()>
pub fn LayoutElementBuilders_Column::horizontal_alignment(
  self : LayoutElementBuilders_Column,
) -> LayoutElementBuilders_HorizontalAlignmentProp? {
  let value = m_layout_element_builders_column__horizontal_alignment.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(LayoutElementBuilders_HorizontalAlignmentProp::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_column__modifiers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Column", b"getModifiers", b"()Landroidx/wear/protolayout/ModifiersBuilders$Modifiers;",
  false,
)

///|
/// Gets `androidx.wear.protolayout.ModifiersBuilders.Modifiers` for this element.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Column#getModifiers()>
pub fn LayoutElementBuilders_Column::modifiers(
  self : LayoutElementBuilders_Column,
) -> ModifiersBuilders_Modifiers? {
  let value = m_layout_element_builders_column__modifiers.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ModifiersBuilders_Modifiers::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_column__to_layout_element_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Column", b"toLayoutElementProto",
  b"()Landroidx/wear/protolayout/proto/LayoutElementProto$LayoutElement;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Column#toLayoutElementProto()>
pub fn LayoutElementBuilders_Column::to_layout_element_proto(
  self : LayoutElementBuilders_Column,
) -> @AndroidxWearProtolayoutProto.LayoutElementProto_LayoutElement {
  let value = m_layout_element_builders_column__to_layout_element_proto.invoke_obj_0(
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
let m_layout_element_builders_column__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Column", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Column#toString()>
pub fn LayoutElementBuilders_Column::to_string_(
  self : LayoutElementBuilders_Column,
) -> String {
  let value = m_layout_element_builders_column__to_string_.invoke_string_0(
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
let m_layout_element_builders_column__width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Column", b"getWidth", b"()Landroidx/wear/protolayout/DimensionBuilders$ContainerDimension;",
  false,
)

///|
/// Gets the width of this column.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Column#getWidth()>
pub fn LayoutElementBuilders_Column::width(
  self : LayoutElementBuilders_Column,
) -> DimensionBuilders_ContainerDimension? {
  let value = m_layout_element_builders_column__width.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(DimensionBuilders_ContainerDimension::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] LayoutElementBuilders_Column::cast(
  obj : T,
) -> LayoutElementBuilders_Column? {
  @JniRuntime.cast(obj.as_jobject())
}
