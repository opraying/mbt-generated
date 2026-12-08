///|
/// A type for a dimension that fills all the space it can (i.e.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.ExpandedDimensionProp>
/// java: androidx.wear.protolayout.DimensionBuilders$ExpandedDimensionProp
pub struct DimensionBuilders_ExpandedDimensionProp(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DimensionBuilders_ExpandedDimensionProp with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DimensionBuilders_ExpandedDimensionProp with fn from_jobject(
  obj,
) {
  DimensionBuilders_ExpandedDimensionProp(obj)
}

///|
pub impl @JniRuntime.JavaObject for DimensionBuilders_ExpandedDimensionProp with fn static_class_name() {
  Some(b"androidx/wear/protolayout/DimensionBuilders$ExpandedDimensionProp")
}

///|
pub impl Eq for DimensionBuilders_ExpandedDimensionProp with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for DimensionBuilders_ExpandedDimensionProp with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DimensionBuilders_ExpandedDimensionProp with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DimensionBuilders_ExpandedDimensionProp with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DimensionBuilders_ExpandedDimensionProp with Eq::{equal, not_equal}

///|
pub extend DimensionBuilders_ExpandedDimensionProp with Hash::{
  hash_combine,
  hash,
}

///|
pub extend DimensionBuilders_ExpandedDimensionProp with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for DimensionBuilders_ExpandedDimensionProp with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DimensionBuilders_ExpandedDimensionProp",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DimensionBuilders_ExpandedDimensionProp with @debug.Debug::{to_repr}

///|
pub(open) trait IsDimensionBuilders_ExpandedDimensionProp {
  fn as_dimension_builders_expanded_dimension_prop(Self) -> DimensionBuilders_ExpandedDimensionProp
}

///|
pub impl IsDimensionBuilders_ExpandedDimensionProp for DimensionBuilders_ExpandedDimensionProp with fn as_dimension_builders_expanded_dimension_prop(
  self,
) {
  self
}

///|
pub extend DimensionBuilders_ExpandedDimensionProp with IsDimensionBuilders_ExpandedDimensionProp::{
  as_dimension_builders_expanded_dimension_prop,
}

///|
pub impl IsDimensionBuilders_ContainerDimension for DimensionBuilders_ExpandedDimensionProp with fn as_dimension_builders_container_dimension(
  self,
) {
  DimensionBuilders_ContainerDimension::from_jobject(self.0)
}

///|
pub extend DimensionBuilders_ExpandedDimensionProp with IsDimensionBuilders_ContainerDimension::{
  as_dimension_builders_container_dimension,
}

///|
pub impl IsDimensionBuilders_ImageDimension for DimensionBuilders_ExpandedDimensionProp with fn as_dimension_builders_image_dimension(
  self,
) {
  DimensionBuilders_ImageDimension::from_jobject(self.0)
}

///|
pub extend DimensionBuilders_ExpandedDimensionProp with IsDimensionBuilders_ImageDimension::{
  as_dimension_builders_image_dimension,
}

///|
pub impl IsDimensionBuilders_SpacerDimension for DimensionBuilders_ExpandedDimensionProp with fn as_dimension_builders_spacer_dimension(
  self,
) {
  DimensionBuilders_SpacerDimension::from_jobject(self.0)
}

///|
pub extend DimensionBuilders_ExpandedDimensionProp with IsDimensionBuilders_SpacerDimension::{
  as_dimension_builders_spacer_dimension,
}

///|
pub impl @JavaLang.IsObject for DimensionBuilders_ExpandedDimensionProp with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DimensionBuilders_ExpandedDimensionProp with @JavaLang.IsObject::{
  as_object,
}

///|
let m_dimension_builders_expanded_dimension_prop__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DimensionBuilders$ExpandedDimensionProp", b"getFingerprint",
  b"()Landroidx/wear/protolayout/expression/Fingerprint;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.ExpandedDimensionProp#getFingerprint()>
pub fn DimensionBuilders_ExpandedDimensionProp::fingerprint(
  self : DimensionBuilders_ExpandedDimensionProp,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_dimension_builders_expanded_dimension_prop__fingerprint.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_dimension_builders_expanded_dimension_prop__from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DimensionBuilders$ExpandedDimensionProp", b"fromProto",
  b"(Landroidx/wear/protolayout/proto/DimensionProto$ExpandedDimensionProp;Landroidx/wear/protolayout/expression/Fingerprint;)Landroidx/wear/protolayout/DimensionBuilders$ExpandedDimensionProp;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.ExpandedDimensionProp#fromProto(androidx.wear.protolayout.proto.DimensionProto.ExpandedDimensionProp,%20androidx.wear.protolayout.expression.Fingerprint)>
pub fn[
  T0 : @AndroidxWearProtolayoutProto.IsDimensionProto_ExpandedDimensionProp,
  T1 : @AndroidxWearProtolayoutExpression.IsFingerprint,
] DimensionBuilders_ExpandedDimensionProp::from_proto(
  proto : T0,
  fingerprint : T1?,
) -> DimensionBuilders_ExpandedDimensionProp {
  let args = m_dimension_builders_expanded_dimension_prop__from_proto.borrow_args(
    2,
  )
  let held0 = proto.as_dimension_proto_expanded_dimension_prop().as_jobject()
  args.set_obj(0, held0)
  let held1 = match fingerprint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_fingerprint().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_dimension_builders_expanded_dimension_prop__from_proto.invoke_static_obj(
    args,
  )
  m_dimension_builders_expanded_dimension_prop__from_proto.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      DimensionBuilders_ExpandedDimensionProp::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => DimensionBuilders_ExpandedDimensionProp::from_jobject(obj)
  }
}

///|
let m_dimension_builders_expanded_dimension_prop__layout_weight : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DimensionBuilders$ExpandedDimensionProp", b"getLayoutWeight",
  b"()Landroidx/wear/protolayout/TypeBuilders$FloatProp;", false,
)

///|
/// Gets the layout weight (a dimensionless scalar value) for this element.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.ExpandedDimensionProp#getLayoutWeight()>
pub fn DimensionBuilders_ExpandedDimensionProp::layout_weight(
  self : DimensionBuilders_ExpandedDimensionProp,
) -> TypeBuilders_FloatProp? {
  let value = m_dimension_builders_expanded_dimension_prop__layout_weight.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(TypeBuilders_FloatProp::from_jobject(obj))
  }
}

///|
let m_dimension_builders_expanded_dimension_prop__to_container_dimension_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DimensionBuilders$ExpandedDimensionProp", b"toContainerDimensionProto",
  b"()Landroidx/wear/protolayout/proto/DimensionProto$ContainerDimension;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.ExpandedDimensionProp#toContainerDimensionProto()>
pub fn DimensionBuilders_ExpandedDimensionProp::to_container_dimension_proto(
  self : DimensionBuilders_ExpandedDimensionProp,
) -> @AndroidxWearProtolayoutProto.DimensionProto_ContainerDimension {
  let value = m_dimension_builders_expanded_dimension_prop__to_container_dimension_proto.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutProto.DimensionProto_ContainerDimension::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutProto.DimensionProto_ContainerDimension::from_jobject(
        obj,
      )
  }
}

///|
let m_dimension_builders_expanded_dimension_prop__to_image_dimension_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DimensionBuilders$ExpandedDimensionProp", b"toImageDimensionProto",
  b"()Landroidx/wear/protolayout/proto/DimensionProto$ImageDimension;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.ExpandedDimensionProp#toImageDimensionProto()>
pub fn DimensionBuilders_ExpandedDimensionProp::to_image_dimension_proto(
  self : DimensionBuilders_ExpandedDimensionProp,
) -> @AndroidxWearProtolayoutProto.DimensionProto_ImageDimension {
  let value = m_dimension_builders_expanded_dimension_prop__to_image_dimension_proto.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutProto.DimensionProto_ImageDimension::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutProto.DimensionProto_ImageDimension::from_jobject(
        obj,
      )
  }
}

///|
let m_dimension_builders_expanded_dimension_prop__to_spacer_dimension_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DimensionBuilders$ExpandedDimensionProp", b"toSpacerDimensionProto",
  b"()Landroidx/wear/protolayout/proto/DimensionProto$SpacerDimension;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.ExpandedDimensionProp#toSpacerDimensionProto()>
pub fn DimensionBuilders_ExpandedDimensionProp::to_spacer_dimension_proto(
  self : DimensionBuilders_ExpandedDimensionProp,
) -> @AndroidxWearProtolayoutProto.DimensionProto_SpacerDimension {
  let value = m_dimension_builders_expanded_dimension_prop__to_spacer_dimension_proto.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutProto.DimensionProto_SpacerDimension::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutProto.DimensionProto_SpacerDimension::from_jobject(
        obj,
      )
  }
}

///|
let m_dimension_builders_expanded_dimension_prop__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DimensionBuilders$ExpandedDimensionProp", b"toString",
  b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.ExpandedDimensionProp#toString()>
pub fn DimensionBuilders_ExpandedDimensionProp::to_string_(
  self : DimensionBuilders_ExpandedDimensionProp,
) -> String {
  let value = m_dimension_builders_expanded_dimension_prop__to_string_.invoke_string_0(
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
pub fn[T : @JniRuntime.JavaObject] DimensionBuilders_ExpandedDimensionProp::cast(
  obj : T,
) -> DimensionBuilders_ExpandedDimensionProp? {
  @JniRuntime.cast(obj.as_jobject())
}
