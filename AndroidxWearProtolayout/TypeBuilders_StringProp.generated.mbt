///|
/// A string type.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/TypeBuilders.StringProp>
/// java: androidx.wear.protolayout.TypeBuilders$StringProp
pub struct TypeBuilders_StringProp(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TypeBuilders_StringProp with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TypeBuilders_StringProp with fn from_jobject(
  obj,
) {
  TypeBuilders_StringProp(obj)
}

///|
pub impl @JniRuntime.JavaObject for TypeBuilders_StringProp with fn static_class_name() {
  Some(b"androidx/wear/protolayout/TypeBuilders$StringProp")
}

///|
pub impl Eq for TypeBuilders_StringProp with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TypeBuilders_StringProp with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TypeBuilders_StringProp with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TypeBuilders_StringProp with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TypeBuilders_StringProp with Eq::{equal, not_equal}

///|
pub extend TypeBuilders_StringProp with Hash::{hash_combine, hash}

///|
pub extend TypeBuilders_StringProp with Show::{output, to_string}

///|
pub impl @debug.Debug for TypeBuilders_StringProp with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TypeBuilders_StringProp",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TypeBuilders_StringProp with @debug.Debug::{to_repr}

///|
pub(open) trait IsTypeBuilders_StringProp {
  fn as_type_builders_string_prop(Self) -> TypeBuilders_StringProp
}

///|
pub impl IsTypeBuilders_StringProp for TypeBuilders_StringProp with fn as_type_builders_string_prop(
  self,
) {
  self
}

///|
pub extend TypeBuilders_StringProp with IsTypeBuilders_StringProp::{
  as_type_builders_string_prop,
}

///|
pub impl @JavaLang.IsObject for TypeBuilders_StringProp with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TypeBuilders_StringProp with @JavaLang.IsObject::{as_object}

///|
let m_type_builders_string_prop__dynamic_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/TypeBuilders$StringProp", b"getDynamicValue", b"()Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicString;",
  false,
)

///|
/// Gets the dynamic value.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/TypeBuilders.StringProp#getDynamicValue()>
pub fn TypeBuilders_StringProp::dynamic_value(
  self : TypeBuilders_StringProp,
) -> @AndroidxWearProtolayoutExpression.DynamicBuilders_DynamicString? {
  let value = m_type_builders_string_prop__dynamic_value.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) =>
      Some(
        @AndroidxWearProtolayoutExpression.DynamicBuilders_DynamicString::from_jobject(
          obj,
        ),
      )
  }
}

///|
let m_type_builders_string_prop__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/TypeBuilders$StringProp", b"getFingerprint", b"()Landroidx/wear/protolayout/expression/Fingerprint;",
  false,
)

///|
/// Get the fingerprint for this object, or null if unknown.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/TypeBuilders.StringProp#getFingerprint()>
pub fn TypeBuilders_StringProp::fingerprint(
  self : TypeBuilders_StringProp,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_type_builders_string_prop__fingerprint.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_type_builders_string_prop__from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/TypeBuilders$StringProp", b"fromProto", b"(Landroidx/wear/protolayout/proto/TypesProto$StringProp;Landroidx/wear/protolayout/expression/Fingerprint;)Landroidx/wear/protolayout/TypeBuilders$StringProp;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/TypeBuilders.StringProp#fromProto(androidx.wear.protolayout.proto.TypesProto.StringProp,%20androidx.wear.protolayout.expression.Fingerprint)>
pub fn[
  T0 : @AndroidxWearProtolayoutProto.IsTypesProto_StringProp,
  T1 : @AndroidxWearProtolayoutExpression.IsFingerprint,
] TypeBuilders_StringProp::from_proto(
  proto : T0,
  fingerprint : T1?,
) -> TypeBuilders_StringProp {
  let args = m_type_builders_string_prop__from_proto.borrow_args(2)
  let held0 = proto.as_types_proto_string_prop().as_jobject()
  args.set_obj(0, held0)
  let held1 = match fingerprint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_fingerprint().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_type_builders_string_prop__from_proto.invoke_static_obj(args)
  m_type_builders_string_prop__from_proto.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      TypeBuilders_StringProp::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TypeBuilders_StringProp::from_jobject(obj)
  }
}

///|
let m_type_builders_string_prop__to_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/TypeBuilders$StringProp", b"toProto", b"()Landroidx/wear/protolayout/proto/TypesProto$StringProp;",
  false,
)

///|
/// Returns the internal proto instance.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/TypeBuilders.StringProp#toProto()>
pub fn TypeBuilders_StringProp::to_proto(
  self : TypeBuilders_StringProp,
) -> @AndroidxWearProtolayoutProto.TypesProto_StringProp {
  let value = m_type_builders_string_prop__to_proto.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutProto.TypesProto_StringProp::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutProto.TypesProto_StringProp::from_jobject(obj)
  }
}

///|
let m_type_builders_string_prop__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/TypeBuilders$StringProp", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/TypeBuilders.StringProp#toString()>
pub fn TypeBuilders_StringProp::to_string_(
  self : TypeBuilders_StringProp,
) -> String {
  let value = m_type_builders_string_prop__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_type_builders_string_prop__value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/TypeBuilders$StringProp", b"getValue", b"()Ljava/lang/String;",
  false,
)

///|
/// Gets the static value.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/TypeBuilders.StringProp#getValue()>
pub fn TypeBuilders_StringProp::value(self : TypeBuilders_StringProp) -> String {
  let value = m_type_builders_string_prop__value.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TypeBuilders_StringProp::cast(
  obj : T,
) -> TypeBuilders_StringProp? {
  @JniRuntime.cast(obj.as_jobject())
}
