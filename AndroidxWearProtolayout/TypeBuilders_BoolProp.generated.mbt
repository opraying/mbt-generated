///|
/// A boolean type.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/TypeBuilders.BoolProp>
/// java: androidx.wear.protolayout.TypeBuilders$BoolProp
pub struct TypeBuilders_BoolProp(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TypeBuilders_BoolProp with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TypeBuilders_BoolProp with fn from_jobject(
  obj,
) {
  TypeBuilders_BoolProp(obj)
}

///|
pub impl @JniRuntime.JavaObject for TypeBuilders_BoolProp with fn static_class_name() {
  Some(b"androidx/wear/protolayout/TypeBuilders$BoolProp")
}

///|
pub impl Eq for TypeBuilders_BoolProp with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TypeBuilders_BoolProp with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TypeBuilders_BoolProp with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TypeBuilders_BoolProp with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TypeBuilders_BoolProp with Eq::{equal, not_equal}

///|
pub extend TypeBuilders_BoolProp with Hash::{hash_combine, hash}

///|
pub extend TypeBuilders_BoolProp with Show::{output, to_string}

///|
pub impl @debug.Debug for TypeBuilders_BoolProp with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TypeBuilders_BoolProp",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TypeBuilders_BoolProp with @debug.Debug::{to_repr}

///|
pub(open) trait IsTypeBuilders_BoolProp {
  fn as_type_builders_bool_prop(Self) -> TypeBuilders_BoolProp
}

///|
pub impl IsTypeBuilders_BoolProp for TypeBuilders_BoolProp with fn as_type_builders_bool_prop(
  self,
) {
  self
}

///|
pub extend TypeBuilders_BoolProp with IsTypeBuilders_BoolProp::{
  as_type_builders_bool_prop,
}

///|
pub impl @JavaLang.IsObject for TypeBuilders_BoolProp with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TypeBuilders_BoolProp with @JavaLang.IsObject::{as_object}

///|
let m_type_builders_bool_prop__dynamic_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/TypeBuilders$BoolProp", b"getDynamicValue", b"()Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicBool;",
  false,
)

///|
/// Gets the dynamic value.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/TypeBuilders.BoolProp#getDynamicValue()>
pub fn TypeBuilders_BoolProp::dynamic_value(
  self : TypeBuilders_BoolProp,
) -> @AndroidxWearProtolayoutExpression.DynamicBuilders_DynamicBool? {
  let value = m_type_builders_bool_prop__dynamic_value.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) =>
      Some(
        @AndroidxWearProtolayoutExpression.DynamicBuilders_DynamicBool::from_jobject(
          obj,
        ),
      )
  }
}

///|
let m_type_builders_bool_prop__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/TypeBuilders$BoolProp", b"getFingerprint", b"()Landroidx/wear/protolayout/expression/Fingerprint;",
  false,
)

///|
/// Get the fingerprint for this object, or null if unknown.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/TypeBuilders.BoolProp#getFingerprint()>
pub fn TypeBuilders_BoolProp::fingerprint(
  self : TypeBuilders_BoolProp,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_type_builders_bool_prop__fingerprint.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_type_builders_bool_prop__from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/TypeBuilders$BoolProp", b"fromProto", b"(Landroidx/wear/protolayout/proto/TypesProto$BoolProp;Landroidx/wear/protolayout/expression/Fingerprint;)Landroidx/wear/protolayout/TypeBuilders$BoolProp;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/TypeBuilders.BoolProp#fromProto(androidx.wear.protolayout.proto.TypesProto.BoolProp,%20androidx.wear.protolayout.expression.Fingerprint)>
pub fn[
  T0 : @AndroidxWearProtolayoutProto.IsTypesProto_BoolProp,
  T1 : @AndroidxWearProtolayoutExpression.IsFingerprint,
] TypeBuilders_BoolProp::from_proto(
  proto : T0,
  fingerprint : T1?,
) -> TypeBuilders_BoolProp {
  let args = m_type_builders_bool_prop__from_proto.borrow_args(2)
  let held0 = proto.as_types_proto_bool_prop().as_jobject()
  args.set_obj(0, held0)
  let held1 = match fingerprint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_fingerprint().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_type_builders_bool_prop__from_proto.invoke_static_obj(args)
  m_type_builders_bool_prop__from_proto.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      TypeBuilders_BoolProp::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TypeBuilders_BoolProp::from_jobject(obj)
  }
}

///|
let m_type_builders_bool_prop__to_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/TypeBuilders$BoolProp", b"toProto", b"()Landroidx/wear/protolayout/proto/TypesProto$BoolProp;",
  false,
)

///|
/// Returns the internal proto instance.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/TypeBuilders.BoolProp#toProto()>
pub fn TypeBuilders_BoolProp::to_proto(
  self : TypeBuilders_BoolProp,
) -> @AndroidxWearProtolayoutProto.TypesProto_BoolProp {
  let value = m_type_builders_bool_prop__to_proto.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutProto.TypesProto_BoolProp::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutProto.TypesProto_BoolProp::from_jobject(obj)
  }
}

///|
let m_type_builders_bool_prop__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/TypeBuilders$BoolProp", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/TypeBuilders.BoolProp#toString()>
pub fn TypeBuilders_BoolProp::to_string_(
  self : TypeBuilders_BoolProp,
) -> String {
  let value = m_type_builders_bool_prop__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_type_builders_bool_prop__value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/TypeBuilders$BoolProp", b"getValue", b"()Z", false,
)

///|
/// Gets the static value.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/TypeBuilders.BoolProp#getValue()>
pub fn TypeBuilders_BoolProp::value(self : TypeBuilders_BoolProp) -> Bool {
  let value = m_type_builders_bool_prop__value.invoke_bool_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] TypeBuilders_BoolProp::cast(
  obj : T,
) -> TypeBuilders_BoolProp? {
  @JniRuntime.cast(obj.as_jobject())
}
