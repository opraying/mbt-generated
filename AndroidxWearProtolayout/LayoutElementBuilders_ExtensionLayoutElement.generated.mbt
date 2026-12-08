///|
/// A layout element which can be defined by a renderer extension.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ExtensionLayoutElement>
/// java: androidx.wear.protolayout.LayoutElementBuilders$ExtensionLayoutElement
pub struct LayoutElementBuilders_ExtensionLayoutElement(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_ExtensionLayoutElement with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_ExtensionLayoutElement with fn from_jobject(
  obj,
) {
  LayoutElementBuilders_ExtensionLayoutElement(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_ExtensionLayoutElement with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/LayoutElementBuilders$ExtensionLayoutElement",
  )
}

///|
pub impl Eq for LayoutElementBuilders_ExtensionLayoutElement with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementBuilders_ExtensionLayoutElement with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementBuilders_ExtensionLayoutElement with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementBuilders_ExtensionLayoutElement with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementBuilders_ExtensionLayoutElement with Eq::{
  equal,
  not_equal,
}

///|
pub extend LayoutElementBuilders_ExtensionLayoutElement with Hash::{
  hash_combine,
  hash,
}

///|
pub extend LayoutElementBuilders_ExtensionLayoutElement with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for LayoutElementBuilders_ExtensionLayoutElement with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LayoutElementBuilders_ExtensionLayoutElement",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementBuilders_ExtensionLayoutElement with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsLayoutElementBuilders_ExtensionLayoutElement {
  fn as_layout_element_builders_extension_layout_element(Self) -> LayoutElementBuilders_ExtensionLayoutElement
}

///|
pub impl IsLayoutElementBuilders_ExtensionLayoutElement for LayoutElementBuilders_ExtensionLayoutElement with fn as_layout_element_builders_extension_layout_element(
  self,
) {
  self
}

///|
pub extend LayoutElementBuilders_ExtensionLayoutElement with IsLayoutElementBuilders_ExtensionLayoutElement::{
  as_layout_element_builders_extension_layout_element,
}

///|
pub impl IsLayoutElementBuilders_LayoutElement for LayoutElementBuilders_ExtensionLayoutElement with fn as_layout_element_builders_layout_element(
  self,
) {
  LayoutElementBuilders_LayoutElement::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_ExtensionLayoutElement with IsLayoutElementBuilders_LayoutElement::{
  as_layout_element_builders_layout_element,
}

///|
pub impl @JavaLang.IsObject for LayoutElementBuilders_ExtensionLayoutElement with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_ExtensionLayoutElement with @JavaLang.IsObject::{
  as_object,
}

///|
let m_layout_element_builders_extension_layout_element__extension_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ExtensionLayoutElement", b"getExtensionId",
  b"()Ljava/lang/String;", false,
)

///|
/// Gets the ID of the renderer extension that should be used for rendering this layout element.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ExtensionLayoutElement#getExtensionId()>
pub fn LayoutElementBuilders_ExtensionLayoutElement::extension_id(
  self : LayoutElementBuilders_ExtensionLayoutElement,
) -> String {
  let value = m_layout_element_builders_extension_layout_element__extension_id.invoke_string_0(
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
let m_layout_element_builders_extension_layout_element__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ExtensionLayoutElement", b"getFingerprint",
  b"()Landroidx/wear/protolayout/expression/Fingerprint;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ExtensionLayoutElement#getFingerprint()>
pub fn LayoutElementBuilders_ExtensionLayoutElement::fingerprint(
  self : LayoutElementBuilders_ExtensionLayoutElement,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_layout_element_builders_extension_layout_element__fingerprint.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_extension_layout_element__from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ExtensionLayoutElement", b"fromProto",
  b"(Landroidx/wear/protolayout/proto/LayoutElementProto$ExtensionLayoutElement;Landroidx/wear/protolayout/expression/Fingerprint;)Landroidx/wear/protolayout/LayoutElementBuilders$ExtensionLayoutElement;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ExtensionLayoutElement#fromProto(androidx.wear.protolayout.proto.LayoutElementProto.ExtensionLayoutElement,%20androidx.wear.protolayout.expression.Fingerprint)>
pub fn[
  T0 : @AndroidxWearProtolayoutProto.IsLayoutElementProto_ExtensionLayoutElement,
  T1 : @AndroidxWearProtolayoutExpression.IsFingerprint,
] LayoutElementBuilders_ExtensionLayoutElement::from_proto(
  proto : T0,
  fingerprint : T1?,
) -> LayoutElementBuilders_ExtensionLayoutElement {
  let args = m_layout_element_builders_extension_layout_element__from_proto.borrow_args(
    2,
  )
  let held0 = proto
    .as_layout_element_proto_extension_layout_element()
    .as_jobject()
  args.set_obj(0, held0)
  let held1 = match fingerprint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_fingerprint().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_layout_element_builders_extension_layout_element__from_proto.invoke_static_obj(
    args,
  )
  m_layout_element_builders_extension_layout_element__from_proto.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_ExtensionLayoutElement::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_ExtensionLayoutElement::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_extension_layout_element__height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ExtensionLayoutElement", b"getHeight",
  b"()Landroidx/wear/protolayout/DimensionBuilders$ExtensionDimension;", false,
)

///|
/// Gets the height of this element.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ExtensionLayoutElement#getHeight()>
pub fn LayoutElementBuilders_ExtensionLayoutElement::height(
  self : LayoutElementBuilders_ExtensionLayoutElement,
) -> DimensionBuilders_ExtensionDimension? {
  let value = m_layout_element_builders_extension_layout_element__height.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(DimensionBuilders_ExtensionDimension::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_extension_layout_element__payload : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ExtensionLayoutElement", b"getPayload",
  b"()[B", false,
)

///|
/// Gets the content of the renderer extension element.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ExtensionLayoutElement#getPayload()>
pub fn LayoutElementBuilders_ExtensionLayoutElement::payload(
  self : LayoutElementBuilders_ExtensionLayoutElement,
) -> @JniRuntime.JByteArray {
  let value = m_layout_element_builders_extension_layout_element__payload.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JByteArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JByteArray::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_extension_layout_element__to_layout_element_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ExtensionLayoutElement", b"toLayoutElementProto",
  b"()Landroidx/wear/protolayout/proto/LayoutElementProto$LayoutElement;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ExtensionLayoutElement#toLayoutElementProto()>
pub fn LayoutElementBuilders_ExtensionLayoutElement::to_layout_element_proto(
  self : LayoutElementBuilders_ExtensionLayoutElement,
) -> @AndroidxWearProtolayoutProto.LayoutElementProto_LayoutElement {
  let value = m_layout_element_builders_extension_layout_element__to_layout_element_proto.invoke_obj_0(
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
let m_layout_element_builders_extension_layout_element__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ExtensionLayoutElement", b"toString",
  b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ExtensionLayoutElement#toString()>
pub fn LayoutElementBuilders_ExtensionLayoutElement::to_string_(
  self : LayoutElementBuilders_ExtensionLayoutElement,
) -> String {
  let value = m_layout_element_builders_extension_layout_element__to_string_.invoke_string_0(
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
let m_layout_element_builders_extension_layout_element__width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ExtensionLayoutElement", b"getWidth",
  b"()Landroidx/wear/protolayout/DimensionBuilders$ExtensionDimension;", false,
)

///|
/// Gets the width of this element.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ExtensionLayoutElement#getWidth()>
pub fn LayoutElementBuilders_ExtensionLayoutElement::width(
  self : LayoutElementBuilders_ExtensionLayoutElement,
) -> DimensionBuilders_ExtensionDimension? {
  let value = m_layout_element_builders_extension_layout_element__width.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(DimensionBuilders_ExtensionDimension::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] LayoutElementBuilders_ExtensionLayoutElement::cast(
  obj : T,
) -> LayoutElementBuilders_ExtensionLayoutElement? {
  @JniRuntime.cast(obj.as_jobject())
}
