///|
/// A type for a dimension that sizes itself to the size of its children (i.e.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.WrappedDimensionProp>
/// java: androidx.wear.protolayout.DimensionBuilders$WrappedDimensionProp
pub struct DimensionBuilders_WrappedDimensionProp(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DimensionBuilders_WrappedDimensionProp with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DimensionBuilders_WrappedDimensionProp with fn from_jobject(
  obj,
) {
  DimensionBuilders_WrappedDimensionProp(obj)
}

///|
pub impl @JniRuntime.JavaObject for DimensionBuilders_WrappedDimensionProp with fn static_class_name() {
  Some(b"androidx/wear/protolayout/DimensionBuilders$WrappedDimensionProp")
}

///|
pub impl Eq for DimensionBuilders_WrappedDimensionProp with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for DimensionBuilders_WrappedDimensionProp with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DimensionBuilders_WrappedDimensionProp with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DimensionBuilders_WrappedDimensionProp with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DimensionBuilders_WrappedDimensionProp with Eq::{equal, not_equal}

///|
pub extend DimensionBuilders_WrappedDimensionProp with Hash::{
  hash_combine,
  hash,
}

///|
pub extend DimensionBuilders_WrappedDimensionProp with Show::{output, to_string}

///|
pub impl @debug.Debug for DimensionBuilders_WrappedDimensionProp with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DimensionBuilders_WrappedDimensionProp",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DimensionBuilders_WrappedDimensionProp with @debug.Debug::{to_repr}

///|
pub(open) trait IsDimensionBuilders_WrappedDimensionProp {
  fn as_dimension_builders_wrapped_dimension_prop(Self) -> DimensionBuilders_WrappedDimensionProp
}

///|
pub impl IsDimensionBuilders_WrappedDimensionProp for DimensionBuilders_WrappedDimensionProp with fn as_dimension_builders_wrapped_dimension_prop(
  self,
) {
  self
}

///|
pub extend DimensionBuilders_WrappedDimensionProp with IsDimensionBuilders_WrappedDimensionProp::{
  as_dimension_builders_wrapped_dimension_prop,
}

///|
pub impl IsDimensionBuilders_ContainerDimension for DimensionBuilders_WrappedDimensionProp with fn as_dimension_builders_container_dimension(
  self,
) {
  DimensionBuilders_ContainerDimension::from_jobject(self.0)
}

///|
pub extend DimensionBuilders_WrappedDimensionProp with IsDimensionBuilders_ContainerDimension::{
  as_dimension_builders_container_dimension,
}

///|
pub impl @JavaLang.IsObject for DimensionBuilders_WrappedDimensionProp with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DimensionBuilders_WrappedDimensionProp with @JavaLang.IsObject::{
  as_object,
}

///|
let m_dimension_builders_wrapped_dimension_prop__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DimensionBuilders$WrappedDimensionProp", b"getFingerprint",
  b"()Landroidx/wear/protolayout/expression/Fingerprint;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.WrappedDimensionProp#getFingerprint()>
pub fn DimensionBuilders_WrappedDimensionProp::fingerprint(
  self : DimensionBuilders_WrappedDimensionProp,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_dimension_builders_wrapped_dimension_prop__fingerprint.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_dimension_builders_wrapped_dimension_prop__from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DimensionBuilders$WrappedDimensionProp", b"fromProto",
  b"(Landroidx/wear/protolayout/proto/DimensionProto$WrappedDimensionProp;Landroidx/wear/protolayout/expression/Fingerprint;)Landroidx/wear/protolayout/DimensionBuilders$WrappedDimensionProp;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.WrappedDimensionProp#fromProto(androidx.wear.protolayout.proto.DimensionProto.WrappedDimensionProp,%20androidx.wear.protolayout.expression.Fingerprint)>
pub fn[
  T0 : @AndroidxWearProtolayoutProto.IsDimensionProto_WrappedDimensionProp,
  T1 : @AndroidxWearProtolayoutExpression.IsFingerprint,
] DimensionBuilders_WrappedDimensionProp::from_proto(
  proto : T0,
  fingerprint : T1?,
) -> DimensionBuilders_WrappedDimensionProp {
  let args = m_dimension_builders_wrapped_dimension_prop__from_proto.borrow_args(
    2,
  )
  let held0 = proto.as_dimension_proto_wrapped_dimension_prop().as_jobject()
  args.set_obj(0, held0)
  let held1 = match fingerprint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_fingerprint().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_dimension_builders_wrapped_dimension_prop__from_proto.invoke_static_obj(
    args,
  )
  m_dimension_builders_wrapped_dimension_prop__from_proto.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      DimensionBuilders_WrappedDimensionProp::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => DimensionBuilders_WrappedDimensionProp::from_jobject(obj)
  }
}

///|
let m_dimension_builders_wrapped_dimension_prop__minimum_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DimensionBuilders$WrappedDimensionProp", b"getMinimumSize",
  b"()Landroidx/wear/protolayout/DimensionBuilders$DpProp;", false,
)

///|
/// Gets the minimum size of this dimension.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.WrappedDimensionProp#getMinimumSize()>
pub fn DimensionBuilders_WrappedDimensionProp::minimum_size(
  self : DimensionBuilders_WrappedDimensionProp,
) -> DimensionBuilders_DpProp? {
  let value = m_dimension_builders_wrapped_dimension_prop__minimum_size.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(DimensionBuilders_DpProp::from_jobject(obj))
  }
}

///|
let m_dimension_builders_wrapped_dimension_prop__to_container_dimension_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DimensionBuilders$WrappedDimensionProp", b"toContainerDimensionProto",
  b"()Landroidx/wear/protolayout/proto/DimensionProto$ContainerDimension;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.WrappedDimensionProp#toContainerDimensionProto()>
pub fn DimensionBuilders_WrappedDimensionProp::to_container_dimension_proto(
  self : DimensionBuilders_WrappedDimensionProp,
) -> @AndroidxWearProtolayoutProto.DimensionProto_ContainerDimension {
  let value = m_dimension_builders_wrapped_dimension_prop__to_container_dimension_proto.invoke_obj_0(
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
let m_dimension_builders_wrapped_dimension_prop__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DimensionBuilders$WrappedDimensionProp", b"toString",
  b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.WrappedDimensionProp#toString()>
pub fn DimensionBuilders_WrappedDimensionProp::to_string_(
  self : DimensionBuilders_WrappedDimensionProp,
) -> String {
  let value = m_dimension_builders_wrapped_dimension_prop__to_string_.invoke_string_0(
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
pub fn[T : @JniRuntime.JavaObject] DimensionBuilders_WrappedDimensionProp::cast(
  obj : T,
) -> DimensionBuilders_WrappedDimensionProp? {
  @JniRuntime.cast(obj.as_jobject())
}
