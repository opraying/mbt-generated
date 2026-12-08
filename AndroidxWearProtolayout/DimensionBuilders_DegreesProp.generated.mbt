///|
/// A type for angular dimensions, measured in degrees.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.DegreesProp>
/// java: androidx.wear.protolayout.DimensionBuilders$DegreesProp
pub struct DimensionBuilders_DegreesProp(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DimensionBuilders_DegreesProp with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DimensionBuilders_DegreesProp with fn from_jobject(
  obj,
) {
  DimensionBuilders_DegreesProp(obj)
}

///|
pub impl @JniRuntime.JavaObject for DimensionBuilders_DegreesProp with fn static_class_name() {
  Some(b"androidx/wear/protolayout/DimensionBuilders$DegreesProp")
}

///|
pub impl Eq for DimensionBuilders_DegreesProp with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DimensionBuilders_DegreesProp with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DimensionBuilders_DegreesProp with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DimensionBuilders_DegreesProp with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DimensionBuilders_DegreesProp with Eq::{equal, not_equal}

///|
pub extend DimensionBuilders_DegreesProp with Hash::{hash_combine, hash}

///|
pub extend DimensionBuilders_DegreesProp with Show::{output, to_string}

///|
pub impl @debug.Debug for DimensionBuilders_DegreesProp with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DimensionBuilders_DegreesProp",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DimensionBuilders_DegreesProp with @debug.Debug::{to_repr}

///|
pub(open) trait IsDimensionBuilders_DegreesProp {
  fn as_dimension_builders_degrees_prop(Self) -> DimensionBuilders_DegreesProp
}

///|
pub impl IsDimensionBuilders_DegreesProp for DimensionBuilders_DegreesProp with fn as_dimension_builders_degrees_prop(
  self,
) {
  self
}

///|
pub extend DimensionBuilders_DegreesProp with IsDimensionBuilders_DegreesProp::{
  as_dimension_builders_degrees_prop,
}

///|
pub impl @JavaLang.IsObject for DimensionBuilders_DegreesProp with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DimensionBuilders_DegreesProp with @JavaLang.IsObject::{as_object}

///|
let m_dimension_builders_degrees_prop__dynamic_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DimensionBuilders$DegreesProp", b"getDynamicValue",
  b"()Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat;", false,
)

///|
/// Gets the dynamic value, in degrees.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.DegreesProp#getDynamicValue()>
pub fn DimensionBuilders_DegreesProp::dynamic_value(
  self : DimensionBuilders_DegreesProp,
) -> @AndroidxWearProtolayoutExpression.DynamicBuilders_DynamicFloat? {
  let value = m_dimension_builders_degrees_prop__dynamic_value.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(
        @AndroidxWearProtolayoutExpression.DynamicBuilders_DynamicFloat::from_jobject(
          obj,
        ),
      )
  }
}

///|
let m_dimension_builders_degrees_prop__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DimensionBuilders$DegreesProp", b"getFingerprint",
  b"()Landroidx/wear/protolayout/expression/Fingerprint;", false,
)

///|
/// Get the fingerprint for this object, or null if unknown.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.DegreesProp#getFingerprint()>
pub fn DimensionBuilders_DegreesProp::fingerprint(
  self : DimensionBuilders_DegreesProp,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_dimension_builders_degrees_prop__fingerprint.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_dimension_builders_degrees_prop__from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DimensionBuilders$DegreesProp", b"fromProto", b"(Landroidx/wear/protolayout/proto/DimensionProto$DegreesProp;Landroidx/wear/protolayout/expression/Fingerprint;)Landroidx/wear/protolayout/DimensionBuilders$DegreesProp;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.DegreesProp#fromProto(androidx.wear.protolayout.proto.DimensionProto.DegreesProp,%20androidx.wear.protolayout.expression.Fingerprint)>
pub fn[
  T0 : @AndroidxWearProtolayoutProto.IsDimensionProto_DegreesProp,
  T1 : @AndroidxWearProtolayoutExpression.IsFingerprint,
] DimensionBuilders_DegreesProp::from_proto(
  proto : T0,
  fingerprint : T1?,
) -> DimensionBuilders_DegreesProp {
  let args = m_dimension_builders_degrees_prop__from_proto.borrow_args(2)
  let held0 = proto.as_dimension_proto_degrees_prop().as_jobject()
  args.set_obj(0, held0)
  let held1 = match fingerprint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_fingerprint().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_dimension_builders_degrees_prop__from_proto.invoke_static_obj(
    args,
  )
  m_dimension_builders_degrees_prop__from_proto.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      DimensionBuilders_DegreesProp::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DimensionBuilders_DegreesProp::from_jobject(obj)
  }
}

///|
let m_dimension_builders_degrees_prop__to_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DimensionBuilders$DegreesProp", b"toProto", b"()Landroidx/wear/protolayout/proto/DimensionProto$DegreesProp;",
  false,
)

///|
/// Returns the internal proto instance.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.DegreesProp#toProto()>
pub fn DimensionBuilders_DegreesProp::to_proto(
  self : DimensionBuilders_DegreesProp,
) -> @AndroidxWearProtolayoutProto.DimensionProto_DegreesProp {
  let value = m_dimension_builders_degrees_prop__to_proto.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutProto.DimensionProto_DegreesProp::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutProto.DimensionProto_DegreesProp::from_jobject(
        obj,
      )
  }
}

///|
let m_dimension_builders_degrees_prop__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DimensionBuilders$DegreesProp", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.DegreesProp#toString()>
pub fn DimensionBuilders_DegreesProp::to_string_(
  self : DimensionBuilders_DegreesProp,
) -> String {
  let value = m_dimension_builders_degrees_prop__to_string_.invoke_string_0(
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
let m_dimension_builders_degrees_prop__value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DimensionBuilders$DegreesProp", b"getValue", b"()F",
  false,
)

///|
/// Gets the static value, in degrees.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.DegreesProp#getValue()>
pub fn DimensionBuilders_DegreesProp::value(
  self : DimensionBuilders_DegreesProp,
) -> Float {
  let value = m_dimension_builders_degrees_prop__value.invoke_f32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] DimensionBuilders_DegreesProp::cast(
  obj : T,
) -> DimensionBuilders_DegreesProp? {
  @JniRuntime.cast(obj.as_jobject())
}
