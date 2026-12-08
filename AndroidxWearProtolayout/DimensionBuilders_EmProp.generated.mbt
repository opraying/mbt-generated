///|
/// A type for font spacing, measured in em.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.EmProp>
/// java: androidx.wear.protolayout.DimensionBuilders$EmProp
pub struct DimensionBuilders_EmProp(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DimensionBuilders_EmProp with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DimensionBuilders_EmProp with fn from_jobject(
  obj,
) {
  DimensionBuilders_EmProp(obj)
}

///|
pub impl @JniRuntime.JavaObject for DimensionBuilders_EmProp with fn static_class_name() {
  Some(b"androidx/wear/protolayout/DimensionBuilders$EmProp")
}

///|
pub impl Eq for DimensionBuilders_EmProp with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DimensionBuilders_EmProp with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DimensionBuilders_EmProp with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DimensionBuilders_EmProp with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DimensionBuilders_EmProp with Eq::{equal, not_equal}

///|
pub extend DimensionBuilders_EmProp with Hash::{hash_combine, hash}

///|
pub extend DimensionBuilders_EmProp with Show::{output, to_string}

///|
pub impl @debug.Debug for DimensionBuilders_EmProp with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DimensionBuilders_EmProp",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DimensionBuilders_EmProp with @debug.Debug::{to_repr}

///|
pub(open) trait IsDimensionBuilders_EmProp {
  fn as_dimension_builders_em_prop(Self) -> DimensionBuilders_EmProp
}

///|
pub impl IsDimensionBuilders_EmProp for DimensionBuilders_EmProp with fn as_dimension_builders_em_prop(
  self,
) {
  self
}

///|
pub extend DimensionBuilders_EmProp with IsDimensionBuilders_EmProp::{
  as_dimension_builders_em_prop,
}

///|
pub impl @JavaLang.IsObject for DimensionBuilders_EmProp with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DimensionBuilders_EmProp with @JavaLang.IsObject::{as_object}

///|
let m_dimension_builders_em_prop__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DimensionBuilders$EmProp", b"getFingerprint", b"()Landroidx/wear/protolayout/expression/Fingerprint;",
  false,
)

///|
/// Get the fingerprint for this object, or null if unknown.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.EmProp#getFingerprint()>
pub fn DimensionBuilders_EmProp::fingerprint(
  self : DimensionBuilders_EmProp,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_dimension_builders_em_prop__fingerprint.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_dimension_builders_em_prop__from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DimensionBuilders$EmProp", b"fromProto", b"(Landroidx/wear/protolayout/proto/DimensionProto$EmProp;Landroidx/wear/protolayout/expression/Fingerprint;)Landroidx/wear/protolayout/DimensionBuilders$EmProp;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.EmProp#fromProto(androidx.wear.protolayout.proto.DimensionProto.EmProp,%20androidx.wear.protolayout.expression.Fingerprint)>
pub fn[
  T0 : @AndroidxWearProtolayoutProto.IsDimensionProto_EmProp,
  T1 : @AndroidxWearProtolayoutExpression.IsFingerprint,
] DimensionBuilders_EmProp::from_proto(
  proto : T0,
  fingerprint : T1?,
) -> DimensionBuilders_EmProp {
  let args = m_dimension_builders_em_prop__from_proto.borrow_args(2)
  let held0 = proto.as_dimension_proto_em_prop().as_jobject()
  args.set_obj(0, held0)
  let held1 = match fingerprint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_fingerprint().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_dimension_builders_em_prop__from_proto.invoke_static_obj(args)
  m_dimension_builders_em_prop__from_proto.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      DimensionBuilders_EmProp::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DimensionBuilders_EmProp::from_jobject(obj)
  }
}

///|
let m_dimension_builders_em_prop__to_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DimensionBuilders$EmProp", b"toProto", b"()Landroidx/wear/protolayout/proto/DimensionProto$EmProp;",
  false,
)

///|
/// Returns the internal proto instance.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.EmProp#toProto()>
pub fn DimensionBuilders_EmProp::to_proto(
  self : DimensionBuilders_EmProp,
) -> @AndroidxWearProtolayoutProto.DimensionProto_EmProp {
  let value = m_dimension_builders_em_prop__to_proto.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutProto.DimensionProto_EmProp::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutProto.DimensionProto_EmProp::from_jobject(obj)
  }
}

///|
let m_dimension_builders_em_prop__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DimensionBuilders$EmProp", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.EmProp#toString()>
pub fn DimensionBuilders_EmProp::to_string_(
  self : DimensionBuilders_EmProp,
) -> String {
  let value = m_dimension_builders_em_prop__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_dimension_builders_em_prop__value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DimensionBuilders$EmProp", b"getValue", b"()F", false,
)

///|
/// Gets the value, in em.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.EmProp#getValue()>
pub fn DimensionBuilders_EmProp::value(
  self : DimensionBuilders_EmProp,
) -> Float {
  let value = m_dimension_builders_em_prop__value.invoke_f32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] DimensionBuilders_EmProp::cast(
  obj : T,
) -> DimensionBuilders_EmProp? {
  @JniRuntime.cast(obj.as_jobject())
}
