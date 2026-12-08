///|
/// An int32 type.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/TypeBuilders.Int32Prop>
/// java: androidx.wear.protolayout.TypeBuilders$Int32Prop
pub struct TypeBuilders_Int32Prop(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TypeBuilders_Int32Prop with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TypeBuilders_Int32Prop with fn from_jobject(
  obj,
) {
  TypeBuilders_Int32Prop(obj)
}

///|
pub impl @JniRuntime.JavaObject for TypeBuilders_Int32Prop with fn static_class_name() {
  Some(b"androidx/wear/protolayout/TypeBuilders$Int32Prop")
}

///|
pub impl Eq for TypeBuilders_Int32Prop with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TypeBuilders_Int32Prop with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TypeBuilders_Int32Prop with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TypeBuilders_Int32Prop with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TypeBuilders_Int32Prop with Eq::{equal, not_equal}

///|
pub extend TypeBuilders_Int32Prop with Hash::{hash_combine, hash}

///|
pub extend TypeBuilders_Int32Prop with Show::{output, to_string}

///|
pub impl @debug.Debug for TypeBuilders_Int32Prop with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TypeBuilders_Int32Prop",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TypeBuilders_Int32Prop with @debug.Debug::{to_repr}

///|
pub(open) trait IsTypeBuilders_Int32Prop {
  fn as_type_builders_int32prop(Self) -> TypeBuilders_Int32Prop
}

///|
pub impl IsTypeBuilders_Int32Prop for TypeBuilders_Int32Prop with fn as_type_builders_int32prop(
  self,
) {
  self
}

///|
pub extend TypeBuilders_Int32Prop with IsTypeBuilders_Int32Prop::{
  as_type_builders_int32prop,
}

///|
pub impl @JavaLang.IsObject for TypeBuilders_Int32Prop with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TypeBuilders_Int32Prop with @JavaLang.IsObject::{as_object}

///|
let m_type_builders_int32prop__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/TypeBuilders$Int32Prop", b"getFingerprint", b"()Landroidx/wear/protolayout/expression/Fingerprint;",
  false,
)

///|
/// Get the fingerprint for this object, or null if unknown.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/TypeBuilders.Int32Prop#getFingerprint()>
pub fn TypeBuilders_Int32Prop::fingerprint(
  self : TypeBuilders_Int32Prop,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_type_builders_int32prop__fingerprint.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_type_builders_int32prop__from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/TypeBuilders$Int32Prop", b"fromProto", b"(Landroidx/wear/protolayout/proto/TypesProto$Int32Prop;Landroidx/wear/protolayout/expression/Fingerprint;)Landroidx/wear/protolayout/TypeBuilders$Int32Prop;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/TypeBuilders.Int32Prop#fromProto(androidx.wear.protolayout.proto.TypesProto.Int32Prop,%20androidx.wear.protolayout.expression.Fingerprint)>
pub fn[
  T0 : @AndroidxWearProtolayoutProto.IsTypesProto_Int32Prop,
  T1 : @AndroidxWearProtolayoutExpression.IsFingerprint,
] TypeBuilders_Int32Prop::from_proto(
  proto : T0,
  fingerprint : T1?,
) -> TypeBuilders_Int32Prop {
  let args = m_type_builders_int32prop__from_proto.borrow_args(2)
  let held0 = proto.as_types_proto_int32prop().as_jobject()
  args.set_obj(0, held0)
  let held1 = match fingerprint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_fingerprint().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_type_builders_int32prop__from_proto.invoke_static_obj(args)
  m_type_builders_int32prop__from_proto.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      TypeBuilders_Int32Prop::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TypeBuilders_Int32Prop::from_jobject(obj)
  }
}

///|
let m_type_builders_int32prop__to_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/TypeBuilders$Int32Prop", b"toProto", b"()Landroidx/wear/protolayout/proto/TypesProto$Int32Prop;",
  false,
)

///|
/// Returns the internal proto instance.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/TypeBuilders.Int32Prop#toProto()>
pub fn TypeBuilders_Int32Prop::to_proto(
  self : TypeBuilders_Int32Prop,
) -> @AndroidxWearProtolayoutProto.TypesProto_Int32Prop {
  let value = m_type_builders_int32prop__to_proto.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutProto.TypesProto_Int32Prop::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutProto.TypesProto_Int32Prop::from_jobject(obj)
  }
}

///|
let m_type_builders_int32prop__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/TypeBuilders$Int32Prop", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/TypeBuilders.Int32Prop#toString()>
pub fn TypeBuilders_Int32Prop::to_string_(
  self : TypeBuilders_Int32Prop,
) -> String {
  let value = m_type_builders_int32prop__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_type_builders_int32prop__value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/TypeBuilders$Int32Prop", b"getValue", b"()I", false,
)

///|
/// Gets the static value.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/TypeBuilders.Int32Prop#getValue()>
pub fn TypeBuilders_Int32Prop::value(self : TypeBuilders_Int32Prop) -> Int32 {
  let value = m_type_builders_int32prop__value.invoke_i32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] TypeBuilders_Int32Prop::cast(
  obj : T,
) -> TypeBuilders_Int32Prop? {
  @JniRuntime.cast(obj.as_jobject())
}
