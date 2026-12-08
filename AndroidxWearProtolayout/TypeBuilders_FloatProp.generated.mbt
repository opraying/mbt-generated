///|
/// A float type.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/TypeBuilders.FloatProp>
/// java: androidx.wear.protolayout.TypeBuilders$FloatProp
pub struct TypeBuilders_FloatProp(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TypeBuilders_FloatProp with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TypeBuilders_FloatProp with fn from_jobject(
  obj,
) {
  TypeBuilders_FloatProp(obj)
}

///|
pub impl @JniRuntime.JavaObject for TypeBuilders_FloatProp with fn static_class_name() {
  Some(b"androidx/wear/protolayout/TypeBuilders$FloatProp")
}

///|
pub impl Eq for TypeBuilders_FloatProp with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TypeBuilders_FloatProp with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TypeBuilders_FloatProp with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TypeBuilders_FloatProp with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TypeBuilders_FloatProp with Eq::{equal, not_equal}

///|
pub extend TypeBuilders_FloatProp with Hash::{hash_combine, hash}

///|
pub extend TypeBuilders_FloatProp with Show::{output, to_string}

///|
pub impl @debug.Debug for TypeBuilders_FloatProp with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TypeBuilders_FloatProp",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TypeBuilders_FloatProp with @debug.Debug::{to_repr}

///|
pub(open) trait IsTypeBuilders_FloatProp {
  fn as_type_builders_float_prop(Self) -> TypeBuilders_FloatProp
}

///|
pub impl IsTypeBuilders_FloatProp for TypeBuilders_FloatProp with fn as_type_builders_float_prop(
  self,
) {
  self
}

///|
pub extend TypeBuilders_FloatProp with IsTypeBuilders_FloatProp::{
  as_type_builders_float_prop,
}

///|
pub impl @JavaLang.IsObject for TypeBuilders_FloatProp with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TypeBuilders_FloatProp with @JavaLang.IsObject::{as_object}

///|
let m_type_builders_float_prop__dynamic_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/TypeBuilders$FloatProp", b"getDynamicValue", b"()Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat;",
  false,
)

///|
/// Gets the dynamic value.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/TypeBuilders.FloatProp#getDynamicValue()>
pub fn TypeBuilders_FloatProp::dynamic_value(
  self : TypeBuilders_FloatProp,
) -> @AndroidxWearProtolayoutExpression.DynamicBuilders_DynamicFloat? {
  let value = m_type_builders_float_prop__dynamic_value.invoke_obj_0(self.0)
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
let m_type_builders_float_prop__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/TypeBuilders$FloatProp", b"getFingerprint", b"()Landroidx/wear/protolayout/expression/Fingerprint;",
  false,
)

///|
/// Get the fingerprint for this object, or null if unknown.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/TypeBuilders.FloatProp#getFingerprint()>
pub fn TypeBuilders_FloatProp::fingerprint(
  self : TypeBuilders_FloatProp,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_type_builders_float_prop__fingerprint.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_type_builders_float_prop__from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/TypeBuilders$FloatProp", b"fromProto", b"(Landroidx/wear/protolayout/proto/TypesProto$FloatProp;Landroidx/wear/protolayout/expression/Fingerprint;)Landroidx/wear/protolayout/TypeBuilders$FloatProp;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/TypeBuilders.FloatProp#fromProto(androidx.wear.protolayout.proto.TypesProto.FloatProp,%20androidx.wear.protolayout.expression.Fingerprint)>
pub fn[
  T0 : @AndroidxWearProtolayoutProto.IsTypesProto_FloatProp,
  T1 : @AndroidxWearProtolayoutExpression.IsFingerprint,
] TypeBuilders_FloatProp::from_proto(
  proto : T0,
  fingerprint : T1?,
) -> TypeBuilders_FloatProp {
  let args = m_type_builders_float_prop__from_proto.borrow_args(2)
  let held0 = proto.as_types_proto_float_prop().as_jobject()
  args.set_obj(0, held0)
  let held1 = match fingerprint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_fingerprint().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_type_builders_float_prop__from_proto.invoke_static_obj(args)
  m_type_builders_float_prop__from_proto.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      TypeBuilders_FloatProp::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TypeBuilders_FloatProp::from_jobject(obj)
  }
}

///|
let m_type_builders_float_prop__to_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/TypeBuilders$FloatProp", b"toProto", b"()Landroidx/wear/protolayout/proto/TypesProto$FloatProp;",
  false,
)

///|
/// Returns the internal proto instance.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/TypeBuilders.FloatProp#toProto()>
pub fn TypeBuilders_FloatProp::to_proto(
  self : TypeBuilders_FloatProp,
) -> @AndroidxWearProtolayoutProto.TypesProto_FloatProp {
  let value = m_type_builders_float_prop__to_proto.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutProto.TypesProto_FloatProp::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutProto.TypesProto_FloatProp::from_jobject(obj)
  }
}

///|
let m_type_builders_float_prop__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/TypeBuilders$FloatProp", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/TypeBuilders.FloatProp#toString()>
pub fn TypeBuilders_FloatProp::to_string_(
  self : TypeBuilders_FloatProp,
) -> String {
  let value = m_type_builders_float_prop__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_type_builders_float_prop__value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/TypeBuilders$FloatProp", b"getValue", b"()F", false,
)

///|
/// Gets the static value.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/TypeBuilders.FloatProp#getValue()>
pub fn TypeBuilders_FloatProp::value(self : TypeBuilders_FloatProp) -> Float {
  let value = m_type_builders_float_prop__value.invoke_f32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] TypeBuilders_FloatProp::cast(
  obj : T,
) -> TypeBuilders_FloatProp? {
  @JniRuntime.cast(obj.as_jobject())
}
