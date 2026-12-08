///|
/// A simple spacer, typically used to provide padding between adjacent elements.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Spacer>
/// java: androidx.wear.protolayout.LayoutElementBuilders$Spacer
pub struct LayoutElementBuilders_Spacer(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_Spacer with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_Spacer with fn from_jobject(
  obj,
) {
  LayoutElementBuilders_Spacer(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_Spacer with fn static_class_name() {
  Some(b"androidx/wear/protolayout/LayoutElementBuilders$Spacer")
}

///|
pub impl Eq for LayoutElementBuilders_Spacer with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementBuilders_Spacer with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementBuilders_Spacer with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementBuilders_Spacer with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementBuilders_Spacer with Eq::{equal, not_equal}

///|
pub extend LayoutElementBuilders_Spacer with Hash::{hash_combine, hash}

///|
pub extend LayoutElementBuilders_Spacer with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutElementBuilders_Spacer with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LayoutElementBuilders_Spacer",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementBuilders_Spacer with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementBuilders_Spacer {
  fn as_layout_element_builders_spacer(Self) -> LayoutElementBuilders_Spacer
}

///|
pub impl IsLayoutElementBuilders_Spacer for LayoutElementBuilders_Spacer with fn as_layout_element_builders_spacer(
  self,
) {
  self
}

///|
pub extend LayoutElementBuilders_Spacer with IsLayoutElementBuilders_Spacer::{
  as_layout_element_builders_spacer,
}

///|
pub impl IsLayoutElementBuilders_LayoutElement for LayoutElementBuilders_Spacer with fn as_layout_element_builders_layout_element(
  self,
) {
  LayoutElementBuilders_LayoutElement::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_Spacer with IsLayoutElementBuilders_LayoutElement::{
  as_layout_element_builders_layout_element,
}

///|
pub impl @JavaLang.IsObject for LayoutElementBuilders_Spacer with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_Spacer with @JavaLang.IsObject::{as_object}

///|
let m_layout_element_builders_spacer__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Spacer", b"getFingerprint", b"()Landroidx/wear/protolayout/expression/Fingerprint;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Spacer#getFingerprint()>
pub fn LayoutElementBuilders_Spacer::fingerprint(
  self : LayoutElementBuilders_Spacer,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_layout_element_builders_spacer__fingerprint.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_spacer__from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Spacer", b"fromProto", b"(Landroidx/wear/protolayout/proto/LayoutElementProto$Spacer;Landroidx/wear/protolayout/expression/Fingerprint;)Landroidx/wear/protolayout/LayoutElementBuilders$Spacer;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Spacer#fromProto(androidx.wear.protolayout.proto.LayoutElementProto.Spacer,%20androidx.wear.protolayout.expression.Fingerprint)>
pub fn[
  T0 : @AndroidxWearProtolayoutProto.IsLayoutElementProto_Spacer,
  T1 : @AndroidxWearProtolayoutExpression.IsFingerprint,
] LayoutElementBuilders_Spacer::from_proto(
  proto : T0,
  fingerprint : T1?,
) -> LayoutElementBuilders_Spacer {
  let args = m_layout_element_builders_spacer__from_proto.borrow_args(2)
  let held0 = proto.as_layout_element_proto_spacer().as_jobject()
  args.set_obj(0, held0)
  let held1 = match fingerprint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_fingerprint().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_layout_element_builders_spacer__from_proto.invoke_static_obj(
    args,
  )
  m_layout_element_builders_spacer__from_proto.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_Spacer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LayoutElementBuilders_Spacer::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_spacer__height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Spacer", b"getHeight", b"()Landroidx/wear/protolayout/DimensionBuilders$SpacerDimension;",
  false,
)

///|
/// Gets the height of this spacer.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Spacer#getHeight()>
pub fn LayoutElementBuilders_Spacer::height(
  self : LayoutElementBuilders_Spacer,
) -> DimensionBuilders_SpacerDimension? {
  let value = m_layout_element_builders_spacer__height.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(DimensionBuilders_SpacerDimension::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_spacer__layout_constraints_for_dynamic_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Spacer", b"getLayoutConstraintsForDynamicHeight",
  b"()Landroidx/wear/protolayout/DimensionBuilders$VerticalLayoutConstraint;", false,
)

///|
/// Gets the bounding constraints for the layout affected by the dynamic value from #getHeight()}.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Spacer#getLayoutConstraintsForDynamicHeight()>
pub fn LayoutElementBuilders_Spacer::layout_constraints_for_dynamic_height(
  self : LayoutElementBuilders_Spacer,
) -> DimensionBuilders_VerticalLayoutConstraint? {
  let value = m_layout_element_builders_spacer__layout_constraints_for_dynamic_height.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(DimensionBuilders_VerticalLayoutConstraint::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_spacer__layout_constraints_for_dynamic_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Spacer", b"getLayoutConstraintsForDynamicWidth",
  b"()Landroidx/wear/protolayout/DimensionBuilders$HorizontalLayoutConstraint;",
  false,
)

///|
/// Gets the bounding constraints for the layout affected by the dynamic value from #getWidth()}.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Spacer#getLayoutConstraintsForDynamicWidth()>
pub fn LayoutElementBuilders_Spacer::layout_constraints_for_dynamic_width(
  self : LayoutElementBuilders_Spacer,
) -> DimensionBuilders_HorizontalLayoutConstraint? {
  let value = m_layout_element_builders_spacer__layout_constraints_for_dynamic_width.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(DimensionBuilders_HorizontalLayoutConstraint::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_spacer__modifiers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Spacer", b"getModifiers", b"()Landroidx/wear/protolayout/ModifiersBuilders$Modifiers;",
  false,
)

///|
/// Gets `androidx.wear.protolayout.ModifiersBuilders.Modifiers` for this element.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Spacer#getModifiers()>
pub fn LayoutElementBuilders_Spacer::modifiers(
  self : LayoutElementBuilders_Spacer,
) -> ModifiersBuilders_Modifiers? {
  let value = m_layout_element_builders_spacer__modifiers.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ModifiersBuilders_Modifiers::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_spacer__to_layout_element_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Spacer", b"toLayoutElementProto",
  b"()Landroidx/wear/protolayout/proto/LayoutElementProto$LayoutElement;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Spacer#toLayoutElementProto()>
pub fn LayoutElementBuilders_Spacer::to_layout_element_proto(
  self : LayoutElementBuilders_Spacer,
) -> @AndroidxWearProtolayoutProto.LayoutElementProto_LayoutElement {
  let value = m_layout_element_builders_spacer__to_layout_element_proto.invoke_obj_0(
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
let m_layout_element_builders_spacer__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Spacer", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Spacer#toString()>
pub fn LayoutElementBuilders_Spacer::to_string_(
  self : LayoutElementBuilders_Spacer,
) -> String {
  let value = m_layout_element_builders_spacer__to_string_.invoke_string_0(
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
let m_layout_element_builders_spacer__width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Spacer", b"getWidth", b"()Landroidx/wear/protolayout/DimensionBuilders$SpacerDimension;",
  false,
)

///|
/// Gets the width of this `Spacer`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Spacer#getWidth()>
pub fn LayoutElementBuilders_Spacer::width(
  self : LayoutElementBuilders_Spacer,
) -> DimensionBuilders_SpacerDimension? {
  let value = m_layout_element_builders_spacer__width.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(DimensionBuilders_SpacerDimension::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] LayoutElementBuilders_Spacer::cast(
  obj : T,
) -> LayoutElementBuilders_Spacer? {
  @JniRuntime.cast(obj.as_jobject())
}
