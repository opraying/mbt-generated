///|
/// An image.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Image>
/// java: androidx.wear.protolayout.LayoutElementBuilders$Image
pub struct LayoutElementBuilders_Image(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_Image with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_Image with fn from_jobject(
  obj,
) {
  LayoutElementBuilders_Image(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_Image with fn static_class_name() {
  Some(b"androidx/wear/protolayout/LayoutElementBuilders$Image")
}

///|
pub impl Eq for LayoutElementBuilders_Image with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementBuilders_Image with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementBuilders_Image with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementBuilders_Image with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementBuilders_Image with Eq::{equal, not_equal}

///|
pub extend LayoutElementBuilders_Image with Hash::{hash_combine, hash}

///|
pub extend LayoutElementBuilders_Image with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutElementBuilders_Image with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LayoutElementBuilders_Image",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementBuilders_Image with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementBuilders_Image {
  fn as_layout_element_builders_image(Self) -> LayoutElementBuilders_Image
}

///|
pub impl IsLayoutElementBuilders_Image for LayoutElementBuilders_Image with fn as_layout_element_builders_image(
  self,
) {
  self
}

///|
pub extend LayoutElementBuilders_Image with IsLayoutElementBuilders_Image::{
  as_layout_element_builders_image,
}

///|
pub impl IsLayoutElementBuilders_LayoutElement for LayoutElementBuilders_Image with fn as_layout_element_builders_layout_element(
  self,
) {
  LayoutElementBuilders_LayoutElement::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_Image with IsLayoutElementBuilders_LayoutElement::{
  as_layout_element_builders_layout_element,
}

///|
pub impl @JavaLang.IsObject for LayoutElementBuilders_Image with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_Image with @JavaLang.IsObject::{as_object}

///|
let m_layout_element_builders_image__color_filter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Image", b"getColorFilter", b"()Landroidx/wear/protolayout/LayoutElementBuilders$ColorFilter;",
  false,
)

///|
/// Gets filtering parameters for this image.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Image#getColorFilter()>
pub fn LayoutElementBuilders_Image::color_filter(
  self : LayoutElementBuilders_Image,
) -> LayoutElementBuilders_ColorFilter? {
  let value = m_layout_element_builders_image__color_filter.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(LayoutElementBuilders_ColorFilter::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_image__content_scale_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Image", b"getContentScaleMode",
  b"()Landroidx/wear/protolayout/LayoutElementBuilders$ContentScaleModeProp;", false,
)

///|
/// Gets how to scale the image resource inside the bounds specified by width/height if its size does not match those bounds.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Image#getContentScaleMode()>
pub fn LayoutElementBuilders_Image::content_scale_mode(
  self : LayoutElementBuilders_Image,
) -> LayoutElementBuilders_ContentScaleModeProp? {
  let value = m_layout_element_builders_image__content_scale_mode.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(LayoutElementBuilders_ContentScaleModeProp::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_image__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Image", b"getFingerprint", b"()Landroidx/wear/protolayout/expression/Fingerprint;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Image#getFingerprint()>
pub fn LayoutElementBuilders_Image::fingerprint(
  self : LayoutElementBuilders_Image,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_layout_element_builders_image__fingerprint.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_image__from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Image", b"fromProto", b"(Landroidx/wear/protolayout/proto/LayoutElementProto$Image;Landroidx/wear/protolayout/expression/Fingerprint;)Landroidx/wear/protolayout/LayoutElementBuilders$Image;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Image#fromProto(androidx.wear.protolayout.proto.LayoutElementProto.Image,%20androidx.wear.protolayout.expression.Fingerprint)>
pub fn[
  T0 : @AndroidxWearProtolayoutProto.IsLayoutElementProto_Image,
  T1 : @AndroidxWearProtolayoutExpression.IsFingerprint,
] LayoutElementBuilders_Image::from_proto(
  proto : T0,
  fingerprint : T1?,
) -> LayoutElementBuilders_Image {
  let args = m_layout_element_builders_image__from_proto.borrow_args(2)
  let held0 = proto.as_layout_element_proto_image().as_jobject()
  args.set_obj(0, held0)
  let held1 = match fingerprint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_fingerprint().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_layout_element_builders_image__from_proto.invoke_static_obj(
    args,
  )
  m_layout_element_builders_image__from_proto.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_Image::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LayoutElementBuilders_Image::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_image__height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Image", b"getHeight", b"()Landroidx/wear/protolayout/DimensionBuilders$ImageDimension;",
  false,
)

///|
/// Gets the height of this image.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Image#getHeight()>
pub fn LayoutElementBuilders_Image::height(
  self : LayoutElementBuilders_Image,
) -> DimensionBuilders_ImageDimension? {
  let value = m_layout_element_builders_image__height.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(DimensionBuilders_ImageDimension::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_image__modifiers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Image", b"getModifiers", b"()Landroidx/wear/protolayout/ModifiersBuilders$Modifiers;",
  false,
)

///|
/// Gets `androidx.wear.protolayout.ModifiersBuilders.Modifiers` for this element.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Image#getModifiers()>
pub fn LayoutElementBuilders_Image::modifiers(
  self : LayoutElementBuilders_Image,
) -> ModifiersBuilders_Modifiers? {
  let value = m_layout_element_builders_image__modifiers.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ModifiersBuilders_Modifiers::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_image__resource_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Image", b"getResourceId", b"()Landroidx/wear/protolayout/TypeBuilders$StringProp;",
  false,
)

///|
/// Gets the resource_id of the image to render.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Image#getResourceId()>
pub fn LayoutElementBuilders_Image::resource_id(
  self : LayoutElementBuilders_Image,
) -> TypeBuilders_StringProp? {
  let value = m_layout_element_builders_image__resource_id.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(TypeBuilders_StringProp::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_image__to_layout_element_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Image", b"toLayoutElementProto",
  b"()Landroidx/wear/protolayout/proto/LayoutElementProto$LayoutElement;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Image#toLayoutElementProto()>
pub fn LayoutElementBuilders_Image::to_layout_element_proto(
  self : LayoutElementBuilders_Image,
) -> @AndroidxWearProtolayoutProto.LayoutElementProto_LayoutElement {
  let value = m_layout_element_builders_image__to_layout_element_proto.invoke_obj_0(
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
let m_layout_element_builders_image__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Image", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Image#toString()>
pub fn LayoutElementBuilders_Image::to_string_(
  self : LayoutElementBuilders_Image,
) -> String {
  let value = m_layout_element_builders_image__to_string_.invoke_string_0(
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
let m_layout_element_builders_image__width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Image", b"getWidth", b"()Landroidx/wear/protolayout/DimensionBuilders$ImageDimension;",
  false,
)

///|
/// Gets the width of this image.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Image#getWidth()>
pub fn LayoutElementBuilders_Image::width(
  self : LayoutElementBuilders_Image,
) -> DimensionBuilders_ImageDimension? {
  let value = m_layout_element_builders_image__width.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(DimensionBuilders_ImageDimension::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] LayoutElementBuilders_Image::cast(
  obj : T,
) -> LayoutElementBuilders_Image? {
  @JniRuntime.cast(obj.as_jobject())
}
