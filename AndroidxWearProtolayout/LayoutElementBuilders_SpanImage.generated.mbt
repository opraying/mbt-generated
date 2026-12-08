///|
/// An image which can be added to a `Span`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.SpanImage>
/// java: androidx.wear.protolayout.LayoutElementBuilders$SpanImage
pub struct LayoutElementBuilders_SpanImage(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_SpanImage with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_SpanImage with fn from_jobject(
  obj,
) {
  LayoutElementBuilders_SpanImage(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_SpanImage with fn static_class_name() {
  Some(b"androidx/wear/protolayout/LayoutElementBuilders$SpanImage")
}

///|
pub impl Eq for LayoutElementBuilders_SpanImage with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementBuilders_SpanImage with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementBuilders_SpanImage with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementBuilders_SpanImage with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementBuilders_SpanImage with Eq::{equal, not_equal}

///|
pub extend LayoutElementBuilders_SpanImage with Hash::{hash_combine, hash}

///|
pub extend LayoutElementBuilders_SpanImage with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutElementBuilders_SpanImage with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LayoutElementBuilders_SpanImage",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementBuilders_SpanImage with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementBuilders_SpanImage {
  fn as_layout_element_builders_span_image(Self) -> LayoutElementBuilders_SpanImage
}

///|
pub impl IsLayoutElementBuilders_SpanImage for LayoutElementBuilders_SpanImage with fn as_layout_element_builders_span_image(
  self,
) {
  self
}

///|
pub extend LayoutElementBuilders_SpanImage with IsLayoutElementBuilders_SpanImage::{
  as_layout_element_builders_span_image,
}

///|
pub impl IsLayoutElementBuilders_Span for LayoutElementBuilders_SpanImage with fn as_layout_element_builders_span(
  self,
) {
  LayoutElementBuilders_Span::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_SpanImage with IsLayoutElementBuilders_Span::{
  as_layout_element_builders_span,
}

///|
pub impl @JavaLang.IsObject for LayoutElementBuilders_SpanImage with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_SpanImage with @JavaLang.IsObject::{as_object}

///|
let m_layout_element_builders_span_image__alignment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$SpanImage", b"getAlignment",
  b"()Landroidx/wear/protolayout/LayoutElementBuilders$SpanVerticalAlignmentProp;",
  false,
)

///|
/// Gets alignment of this image within the line height of the surrounding `Spannable`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.SpanImage#getAlignment()>
pub fn LayoutElementBuilders_SpanImage::alignment(
  self : LayoutElementBuilders_SpanImage,
) -> LayoutElementBuilders_SpanVerticalAlignmentProp? {
  let value = m_layout_element_builders_span_image__alignment.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(LayoutElementBuilders_SpanVerticalAlignmentProp::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_span_image__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$SpanImage", b"getFingerprint",
  b"()Landroidx/wear/protolayout/expression/Fingerprint;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.SpanImage#getFingerprint()>
pub fn LayoutElementBuilders_SpanImage::fingerprint(
  self : LayoutElementBuilders_SpanImage,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_layout_element_builders_span_image__fingerprint.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_span_image__from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$SpanImage", b"fromProto", b"(Landroidx/wear/protolayout/proto/LayoutElementProto$SpanImage;Landroidx/wear/protolayout/expression/Fingerprint;)Landroidx/wear/protolayout/LayoutElementBuilders$SpanImage;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.SpanImage#fromProto(androidx.wear.protolayout.proto.LayoutElementProto.SpanImage,%20androidx.wear.protolayout.expression.Fingerprint)>
pub fn[
  T0 : @AndroidxWearProtolayoutProto.IsLayoutElementProto_SpanImage,
  T1 : @AndroidxWearProtolayoutExpression.IsFingerprint,
] LayoutElementBuilders_SpanImage::from_proto(
  proto : T0,
  fingerprint : T1?,
) -> LayoutElementBuilders_SpanImage {
  let args = m_layout_element_builders_span_image__from_proto.borrow_args(2)
  let held0 = proto.as_layout_element_proto_span_image().as_jobject()
  args.set_obj(0, held0)
  let held1 = match fingerprint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_fingerprint().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_layout_element_builders_span_image__from_proto.invoke_static_obj(
    args,
  )
  m_layout_element_builders_span_image__from_proto.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_SpanImage::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LayoutElementBuilders_SpanImage::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_span_image__height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$SpanImage", b"getHeight", b"()Landroidx/wear/protolayout/DimensionBuilders$DpProp;",
  false,
)

///|
/// Gets the height of this image.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.SpanImage#getHeight()>
pub fn LayoutElementBuilders_SpanImage::height(
  self : LayoutElementBuilders_SpanImage,
) -> DimensionBuilders_DpProp? {
  let value = m_layout_element_builders_span_image__height.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(DimensionBuilders_DpProp::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_span_image__modifiers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$SpanImage", b"getModifiers",
  b"()Landroidx/wear/protolayout/ModifiersBuilders$SpanModifiers;", false,
)

///|
/// Gets `androidx.wear.protolayout.ModifiersBuilders.Modifiers` for this element.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.SpanImage#getModifiers()>
pub fn LayoutElementBuilders_SpanImage::modifiers(
  self : LayoutElementBuilders_SpanImage,
) -> ModifiersBuilders_SpanModifiers? {
  let value = m_layout_element_builders_span_image__modifiers.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(ModifiersBuilders_SpanModifiers::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_span_image__resource_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$SpanImage", b"getResourceId",
  b"()Landroidx/wear/protolayout/TypeBuilders$StringProp;", false,
)

///|
/// Gets the resource_id of the image to render.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.SpanImage#getResourceId()>
pub fn LayoutElementBuilders_SpanImage::resource_id(
  self : LayoutElementBuilders_SpanImage,
) -> TypeBuilders_StringProp? {
  let value = m_layout_element_builders_span_image__resource_id.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(TypeBuilders_StringProp::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_span_image__to_span_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$SpanImage", b"toSpanProto", b"()Landroidx/wear/protolayout/proto/LayoutElementProto$Span;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.SpanImage#toSpanProto()>
pub fn LayoutElementBuilders_SpanImage::to_span_proto(
  self : LayoutElementBuilders_SpanImage,
) -> @AndroidxWearProtolayoutProto.LayoutElementProto_Span {
  let value = m_layout_element_builders_span_image__to_span_proto.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutProto.LayoutElementProto_Span::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutProto.LayoutElementProto_Span::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_span_image__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$SpanImage", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.SpanImage#toString()>
pub fn LayoutElementBuilders_SpanImage::to_string_(
  self : LayoutElementBuilders_SpanImage,
) -> String {
  let value = m_layout_element_builders_span_image__to_string_.invoke_string_0(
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
let m_layout_element_builders_span_image__width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$SpanImage", b"getWidth", b"()Landroidx/wear/protolayout/DimensionBuilders$DpProp;",
  false,
)

///|
/// Gets the width of this image.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.SpanImage#getWidth()>
pub fn LayoutElementBuilders_SpanImage::width(
  self : LayoutElementBuilders_SpanImage,
) -> DimensionBuilders_DpProp? {
  let value = m_layout_element_builders_span_image__width.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(DimensionBuilders_DpProp::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] LayoutElementBuilders_SpanImage::cast(
  obj : T,
) -> LayoutElementBuilders_SpanImage? {
  @JniRuntime.cast(obj.as_jobject())
}
