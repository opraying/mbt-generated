///|
/// Provide a position representation proportional to the bounding box width/height.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.BoundingBoxRatio>
/// java: androidx.wear.protolayout.DimensionBuilders$BoundingBoxRatio
pub struct DimensionBuilders_BoundingBoxRatio(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DimensionBuilders_BoundingBoxRatio with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DimensionBuilders_BoundingBoxRatio with fn from_jobject(
  obj,
) {
  DimensionBuilders_BoundingBoxRatio(obj)
}

///|
pub impl @JniRuntime.JavaObject for DimensionBuilders_BoundingBoxRatio with fn static_class_name() {
  Some(b"androidx/wear/protolayout/DimensionBuilders$BoundingBoxRatio")
}

///|
pub impl Eq for DimensionBuilders_BoundingBoxRatio with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DimensionBuilders_BoundingBoxRatio with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DimensionBuilders_BoundingBoxRatio with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DimensionBuilders_BoundingBoxRatio with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DimensionBuilders_BoundingBoxRatio with Eq::{equal, not_equal}

///|
pub extend DimensionBuilders_BoundingBoxRatio with Hash::{hash_combine, hash}

///|
pub extend DimensionBuilders_BoundingBoxRatio with Show::{output, to_string}

///|
pub impl @debug.Debug for DimensionBuilders_BoundingBoxRatio with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DimensionBuilders_BoundingBoxRatio",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DimensionBuilders_BoundingBoxRatio with @debug.Debug::{to_repr}

///|
pub(open) trait IsDimensionBuilders_BoundingBoxRatio {
  fn as_dimension_builders_bounding_box_ratio(Self) -> DimensionBuilders_BoundingBoxRatio
}

///|
pub impl IsDimensionBuilders_BoundingBoxRatio for DimensionBuilders_BoundingBoxRatio with fn as_dimension_builders_bounding_box_ratio(
  self,
) {
  self
}

///|
pub extend DimensionBuilders_BoundingBoxRatio with IsDimensionBuilders_BoundingBoxRatio::{
  as_dimension_builders_bounding_box_ratio,
}

///|
pub impl IsDimensionBuilders_PivotDimension for DimensionBuilders_BoundingBoxRatio with fn as_dimension_builders_pivot_dimension(
  self,
) {
  DimensionBuilders_PivotDimension::from_jobject(self.0)
}

///|
pub extend DimensionBuilders_BoundingBoxRatio with IsDimensionBuilders_PivotDimension::{
  as_dimension_builders_pivot_dimension,
}

///|
pub impl @JavaLang.IsObject for DimensionBuilders_BoundingBoxRatio with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DimensionBuilders_BoundingBoxRatio with @JavaLang.IsObject::{
  as_object,
}

///|
let m_dimension_builders_bounding_box_ratio__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DimensionBuilders$BoundingBoxRatio", b"getFingerprint",
  b"()Landroidx/wear/protolayout/expression/Fingerprint;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.BoundingBoxRatio#getFingerprint()>
pub fn DimensionBuilders_BoundingBoxRatio::fingerprint(
  self : DimensionBuilders_BoundingBoxRatio,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_dimension_builders_bounding_box_ratio__fingerprint.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_dimension_builders_bounding_box_ratio__from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DimensionBuilders$BoundingBoxRatio", b"fromProto",
  b"(Landroidx/wear/protolayout/proto/DimensionProto$BoundingBoxRatio;Landroidx/wear/protolayout/expression/Fingerprint;)Landroidx/wear/protolayout/DimensionBuilders$BoundingBoxRatio;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.BoundingBoxRatio#fromProto(androidx.wear.protolayout.proto.DimensionProto.BoundingBoxRatio,%20androidx.wear.protolayout.expression.Fingerprint)>
pub fn[
  T0 : @AndroidxWearProtolayoutProto.IsDimensionProto_BoundingBoxRatio,
  T1 : @AndroidxWearProtolayoutExpression.IsFingerprint,
] DimensionBuilders_BoundingBoxRatio::from_proto(
  proto : T0,
  fingerprint : T1?,
) -> DimensionBuilders_BoundingBoxRatio {
  let args = m_dimension_builders_bounding_box_ratio__from_proto.borrow_args(2)
  let held0 = proto.as_dimension_proto_bounding_box_ratio().as_jobject()
  args.set_obj(0, held0)
  let held1 = match fingerprint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_fingerprint().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_dimension_builders_bounding_box_ratio__from_proto.invoke_static_obj(
    args,
  )
  m_dimension_builders_bounding_box_ratio__from_proto.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      DimensionBuilders_BoundingBoxRatio::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => DimensionBuilders_BoundingBoxRatio::from_jobject(obj)
  }
}

///|
let m_dimension_builders_bounding_box_ratio__ratio : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DimensionBuilders$BoundingBoxRatio", b"getRatio", b"()Landroidx/wear/protolayout/TypeBuilders$FloatProp;",
  false,
)

///|
/// Gets the ratio proportional to the bounding box width/height.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.BoundingBoxRatio#getRatio()>
pub fn DimensionBuilders_BoundingBoxRatio::ratio(
  self : DimensionBuilders_BoundingBoxRatio,
) -> TypeBuilders_FloatProp {
  let value = m_dimension_builders_bounding_box_ratio__ratio.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TypeBuilders_FloatProp::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TypeBuilders_FloatProp::from_jobject(obj)
  }
}

///|
let m_dimension_builders_bounding_box_ratio__to_pivot_dimension_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DimensionBuilders$BoundingBoxRatio", b"toPivotDimensionProto",
  b"()Landroidx/wear/protolayout/proto/DimensionProto$PivotDimension;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.BoundingBoxRatio#toPivotDimensionProto()>
pub fn DimensionBuilders_BoundingBoxRatio::to_pivot_dimension_proto(
  self : DimensionBuilders_BoundingBoxRatio,
) -> @AndroidxWearProtolayoutProto.DimensionProto_PivotDimension {
  let value = m_dimension_builders_bounding_box_ratio__to_pivot_dimension_proto.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutProto.DimensionProto_PivotDimension::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutProto.DimensionProto_PivotDimension::from_jobject(
        obj,
      )
  }
}

///|
let m_dimension_builders_bounding_box_ratio__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DimensionBuilders$BoundingBoxRatio", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.BoundingBoxRatio#toString()>
pub fn DimensionBuilders_BoundingBoxRatio::to_string_(
  self : DimensionBuilders_BoundingBoxRatio,
) -> String {
  let value = m_dimension_builders_bounding_box_ratio__to_string_.invoke_string_0(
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
pub fn[T : @JniRuntime.JavaObject] DimensionBuilders_BoundingBoxRatio::cast(
  obj : T,
) -> DimensionBuilders_BoundingBoxRatio? {
  @JniRuntime.cast(obj.as_jobject())
}
