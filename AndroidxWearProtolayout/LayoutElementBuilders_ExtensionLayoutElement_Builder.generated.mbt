///|
/// Builder for `ExtensionLayoutElement`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ExtensionLayoutElement.Builder>
/// java: androidx.wear.protolayout.LayoutElementBuilders$ExtensionLayoutElement$Builder
pub struct LayoutElementBuilders_ExtensionLayoutElement_Builder(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_ExtensionLayoutElement_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_ExtensionLayoutElement_Builder with fn from_jobject(
  obj,
) {
  LayoutElementBuilders_ExtensionLayoutElement_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_ExtensionLayoutElement_Builder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/LayoutElementBuilders$ExtensionLayoutElement$Builder",
  )
}

///|
pub impl Eq for LayoutElementBuilders_ExtensionLayoutElement_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementBuilders_ExtensionLayoutElement_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementBuilders_ExtensionLayoutElement_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementBuilders_ExtensionLayoutElement_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementBuilders_ExtensionLayoutElement_Builder with Eq::{
  equal,
  not_equal,
}

///|
pub extend LayoutElementBuilders_ExtensionLayoutElement_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend LayoutElementBuilders_ExtensionLayoutElement_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for LayoutElementBuilders_ExtensionLayoutElement_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LayoutElementBuilders_ExtensionLayoutElement_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementBuilders_ExtensionLayoutElement_Builder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsLayoutElementBuilders_ExtensionLayoutElement_Builder {
  fn as_layout_element_builders_extension_layout_element_builder(Self) -> LayoutElementBuilders_ExtensionLayoutElement_Builder
}

///|
pub impl IsLayoutElementBuilders_ExtensionLayoutElement_Builder for LayoutElementBuilders_ExtensionLayoutElement_Builder with fn as_layout_element_builders_extension_layout_element_builder(
  self,
) {
  self
}

///|
pub extend LayoutElementBuilders_ExtensionLayoutElement_Builder with IsLayoutElementBuilders_ExtensionLayoutElement_Builder::{
  as_layout_element_builders_extension_layout_element_builder,
}

///|
pub impl IsLayoutElementBuilders_LayoutElement_Builder for LayoutElementBuilders_ExtensionLayoutElement_Builder with fn as_layout_element_builders_layout_element_builder(
  self,
) {
  LayoutElementBuilders_LayoutElement_Builder::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_ExtensionLayoutElement_Builder with IsLayoutElementBuilders_LayoutElement_Builder::{
  as_layout_element_builders_layout_element_builder,
}

///|
pub impl @JavaLang.IsObject for LayoutElementBuilders_ExtensionLayoutElement_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_ExtensionLayoutElement_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_layout_element_builders_extension_layout_element_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ExtensionLayoutElement$Builder",
  b"build", b"()Landroidx/wear/protolayout/LayoutElementBuilders$ExtensionLayoutElement;",
  false,
)

///|
/// Builds an instance from accumulated values.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ExtensionLayoutElement.Builder#build()>
pub fn LayoutElementBuilders_ExtensionLayoutElement_Builder::build(
  self : LayoutElementBuilders_ExtensionLayoutElement_Builder,
) -> LayoutElementBuilders_ExtensionLayoutElement {
  let value = m_layout_element_builders_extension_layout_element_builder__build.invoke_obj_0(
    self.0,
  )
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
let m_layout_element_builders_extension_layout_element_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ExtensionLayoutElement$Builder",
  b"<init>", b"()V", false,
)

///|
/// Creates an instance of `Builder`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ExtensionLayoutElement.Builder#Builder()>
pub fn LayoutElementBuilders_ExtensionLayoutElement_Builder::new() -> LayoutElementBuilders_ExtensionLayoutElement_Builder {
  let made = m_layout_element_builders_extension_layout_element_builder__new.invoke_new_0()
  match made {
    Some(obj) =>
      LayoutElementBuilders_ExtensionLayoutElement_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_ExtensionLayoutElement_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_layout_element_builders_extension_layout_element_builder__set_extension_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ExtensionLayoutElement$Builder",
  b"setExtensionId", b"(Ljava/lang/String;)Landroidx/wear/protolayout/LayoutElementBuilders$ExtensionLayoutElement$Builder;",
  false,
)

///|
/// Sets the ID of the renderer extension that should be used for rendering this layout element.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ExtensionLayoutElement.Builder#setExtensionId(java.lang.String)>
pub fn LayoutElementBuilders_ExtensionLayoutElement_Builder::set_extension_id(
  self : LayoutElementBuilders_ExtensionLayoutElement_Builder,
  extension_id : String,
) -> LayoutElementBuilders_ExtensionLayoutElement_Builder {
  let args = m_layout_element_builders_extension_layout_element_builder__set_extension_id.borrow_args(
    1,
  )
  args.set_string(0, extension_id)
  let value = m_layout_element_builders_extension_layout_element_builder__set_extension_id.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_layout_element_builders_extension_layout_element_builder__set_extension_id.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_ExtensionLayoutElement_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      LayoutElementBuilders_ExtensionLayoutElement_Builder::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_extension_layout_element_builder__set_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ExtensionLayoutElement$Builder",
  b"setHeight", b"(Landroidx/wear/protolayout/DimensionBuilders$ExtensionDimension;)Landroidx/wear/protolayout/LayoutElementBuilders$ExtensionLayoutElement$Builder;",
  false,
)

///|
/// Sets the height of this element.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ExtensionLayoutElement.Builder#setHeight(androidx.wear.protolayout.DimensionBuilders.ExtensionDimension)>
pub fn[T : IsDimensionBuilders_ExtensionDimension] LayoutElementBuilders_ExtensionLayoutElement_Builder::set_height(
  self : LayoutElementBuilders_ExtensionLayoutElement_Builder,
  height : T,
) -> LayoutElementBuilders_ExtensionLayoutElement_Builder {
  let value = m_layout_element_builders_extension_layout_element_builder__set_height.invoke_obj_obj(
    self.0,
    height.as_dimension_builders_extension_dimension().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_ExtensionLayoutElement_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      LayoutElementBuilders_ExtensionLayoutElement_Builder::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_extension_layout_element_builder__set_payload : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ExtensionLayoutElement$Builder",
  b"setPayload", b"([B)Landroidx/wear/protolayout/LayoutElementBuilders$ExtensionLayoutElement$Builder;",
  false,
)

///|
/// Sets the content of the renderer extension element.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ExtensionLayoutElement.Builder#setPayload(byte[])>
pub fn LayoutElementBuilders_ExtensionLayoutElement_Builder::set_payload(
  self : LayoutElementBuilders_ExtensionLayoutElement_Builder,
  payload : @JniRuntime.JByteArray,
) -> LayoutElementBuilders_ExtensionLayoutElement_Builder {
  let value = m_layout_element_builders_extension_layout_element_builder__set_payload.invoke_obj_obj(
    self.0,
    payload.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_ExtensionLayoutElement_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      LayoutElementBuilders_ExtensionLayoutElement_Builder::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_extension_layout_element_builder__set_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ExtensionLayoutElement$Builder",
  b"setWidth", b"(Landroidx/wear/protolayout/DimensionBuilders$ExtensionDimension;)Landroidx/wear/protolayout/LayoutElementBuilders$ExtensionLayoutElement$Builder;",
  false,
)

///|
/// Sets the width of this element.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ExtensionLayoutElement.Builder#setWidth(androidx.wear.protolayout.DimensionBuilders.ExtensionDimension)>
pub fn[T : IsDimensionBuilders_ExtensionDimension] LayoutElementBuilders_ExtensionLayoutElement_Builder::set_width(
  self : LayoutElementBuilders_ExtensionLayoutElement_Builder,
  width : T,
) -> LayoutElementBuilders_ExtensionLayoutElement_Builder {
  let value = m_layout_element_builders_extension_layout_element_builder__set_width.invoke_obj_obj(
    self.0,
    width.as_dimension_builders_extension_dimension().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_ExtensionLayoutElement_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      LayoutElementBuilders_ExtensionLayoutElement_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] LayoutElementBuilders_ExtensionLayoutElement_Builder::cast(
  obj : T,
) -> LayoutElementBuilders_ExtensionLayoutElement_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
