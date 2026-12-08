///|
/// A type for a dimension that scales itself proportionally to another dimension such that the aspect ratio defined by the given width and height values is preserved.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.ProportionalDimensionProp>
/// java: androidx.wear.protolayout.DimensionBuilders$ProportionalDimensionProp
pub struct DimensionBuilders_ProportionalDimensionProp(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DimensionBuilders_ProportionalDimensionProp with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DimensionBuilders_ProportionalDimensionProp with fn from_jobject(
  obj,
) {
  DimensionBuilders_ProportionalDimensionProp(obj)
}

///|
pub impl @JniRuntime.JavaObject for DimensionBuilders_ProportionalDimensionProp with fn static_class_name() {
  Some(b"androidx/wear/protolayout/DimensionBuilders$ProportionalDimensionProp")
}

///|
pub impl Eq for DimensionBuilders_ProportionalDimensionProp with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for DimensionBuilders_ProportionalDimensionProp with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DimensionBuilders_ProportionalDimensionProp with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DimensionBuilders_ProportionalDimensionProp with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DimensionBuilders_ProportionalDimensionProp with Eq::{
  equal,
  not_equal,
}

///|
pub extend DimensionBuilders_ProportionalDimensionProp with Hash::{
  hash_combine,
  hash,
}

///|
pub extend DimensionBuilders_ProportionalDimensionProp with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for DimensionBuilders_ProportionalDimensionProp with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DimensionBuilders_ProportionalDimensionProp",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DimensionBuilders_ProportionalDimensionProp with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsDimensionBuilders_ProportionalDimensionProp {
  fn as_dimension_builders_proportional_dimension_prop(Self) -> DimensionBuilders_ProportionalDimensionProp
}

///|
pub impl IsDimensionBuilders_ProportionalDimensionProp for DimensionBuilders_ProportionalDimensionProp with fn as_dimension_builders_proportional_dimension_prop(
  self,
) {
  self
}

///|
pub extend DimensionBuilders_ProportionalDimensionProp with IsDimensionBuilders_ProportionalDimensionProp::{
  as_dimension_builders_proportional_dimension_prop,
}

///|
pub impl IsDimensionBuilders_ImageDimension for DimensionBuilders_ProportionalDimensionProp with fn as_dimension_builders_image_dimension(
  self,
) {
  DimensionBuilders_ImageDimension::from_jobject(self.0)
}

///|
pub extend DimensionBuilders_ProportionalDimensionProp with IsDimensionBuilders_ImageDimension::{
  as_dimension_builders_image_dimension,
}

///|
pub impl @JavaLang.IsObject for DimensionBuilders_ProportionalDimensionProp with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DimensionBuilders_ProportionalDimensionProp with @JavaLang.IsObject::{
  as_object,
}

///|
let m_dimension_builders_proportional_dimension_prop__aspect_ratio_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DimensionBuilders$ProportionalDimensionProp", b"getAspectRatioHeight",
  b"()I", false,
)

///|
/// Gets the height to be used when calculating the aspect ratio ratio to preserve.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.ProportionalDimensionProp#getAspectRatioHeight()>
pub fn DimensionBuilders_ProportionalDimensionProp::aspect_ratio_height(
  self : DimensionBuilders_ProportionalDimensionProp,
) -> Int32 {
  let value = m_dimension_builders_proportional_dimension_prop__aspect_ratio_height.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_dimension_builders_proportional_dimension_prop__aspect_ratio_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DimensionBuilders$ProportionalDimensionProp", b"getAspectRatioWidth",
  b"()I", false,
)

///|
/// Gets the width to be used when calculating the aspect ratio to preserve.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.ProportionalDimensionProp#getAspectRatioWidth()>
pub fn DimensionBuilders_ProportionalDimensionProp::aspect_ratio_width(
  self : DimensionBuilders_ProportionalDimensionProp,
) -> Int32 {
  let value = m_dimension_builders_proportional_dimension_prop__aspect_ratio_width.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_dimension_builders_proportional_dimension_prop__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DimensionBuilders$ProportionalDimensionProp", b"getFingerprint",
  b"()Landroidx/wear/protolayout/expression/Fingerprint;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.ProportionalDimensionProp#getFingerprint()>
pub fn DimensionBuilders_ProportionalDimensionProp::fingerprint(
  self : DimensionBuilders_ProportionalDimensionProp,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_dimension_builders_proportional_dimension_prop__fingerprint.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_dimension_builders_proportional_dimension_prop__from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DimensionBuilders$ProportionalDimensionProp", b"fromProto",
  b"(Landroidx/wear/protolayout/proto/DimensionProto$ProportionalDimensionProp;Landroidx/wear/protolayout/expression/Fingerprint;)Landroidx/wear/protolayout/DimensionBuilders$ProportionalDimensionProp;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.ProportionalDimensionProp#fromProto(androidx.wear.protolayout.proto.DimensionProto.ProportionalDimensionProp,%20androidx.wear.protolayout.expression.Fingerprint)>
pub fn[
  T0 : @AndroidxWearProtolayoutProto.IsDimensionProto_ProportionalDimensionProp,
  T1 : @AndroidxWearProtolayoutExpression.IsFingerprint,
] DimensionBuilders_ProportionalDimensionProp::from_proto(
  proto : T0,
  fingerprint : T1?,
) -> DimensionBuilders_ProportionalDimensionProp {
  let args = m_dimension_builders_proportional_dimension_prop__from_proto.borrow_args(
    2,
  )
  let held0 = proto
    .as_dimension_proto_proportional_dimension_prop()
    .as_jobject()
  args.set_obj(0, held0)
  let held1 = match fingerprint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_fingerprint().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_dimension_builders_proportional_dimension_prop__from_proto.invoke_static_obj(
    args,
  )
  m_dimension_builders_proportional_dimension_prop__from_proto.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      DimensionBuilders_ProportionalDimensionProp::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => DimensionBuilders_ProportionalDimensionProp::from_jobject(obj)
  }
}

///|
let m_dimension_builders_proportional_dimension_prop__to_image_dimension_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DimensionBuilders$ProportionalDimensionProp", b"toImageDimensionProto",
  b"()Landroidx/wear/protolayout/proto/DimensionProto$ImageDimension;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.ProportionalDimensionProp#toImageDimensionProto()>
pub fn DimensionBuilders_ProportionalDimensionProp::to_image_dimension_proto(
  self : DimensionBuilders_ProportionalDimensionProp,
) -> @AndroidxWearProtolayoutProto.DimensionProto_ImageDimension {
  let value = m_dimension_builders_proportional_dimension_prop__to_image_dimension_proto.invoke_obj_0(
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
let m_dimension_builders_proportional_dimension_prop__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DimensionBuilders$ProportionalDimensionProp", b"toString",
  b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.ProportionalDimensionProp#toString()>
pub fn DimensionBuilders_ProportionalDimensionProp::to_string_(
  self : DimensionBuilders_ProportionalDimensionProp,
) -> String {
  let value = m_dimension_builders_proportional_dimension_prop__to_string_.invoke_string_0(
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
pub fn[T : @JniRuntime.JavaObject] DimensionBuilders_ProportionalDimensionProp::cast(
  obj : T,
) -> DimensionBuilders_ProportionalDimensionProp? {
  @JniRuntime.cast(obj.as_jobject())
}
