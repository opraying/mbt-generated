///|
/// A type for specifying layout constraints when using `StringProp` on a data bindable layout element.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/TypeBuilders.StringLayoutConstraint>
/// java: androidx.wear.protolayout.TypeBuilders$StringLayoutConstraint
pub struct TypeBuilders_StringLayoutConstraint(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TypeBuilders_StringLayoutConstraint with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TypeBuilders_StringLayoutConstraint with fn from_jobject(
  obj,
) {
  TypeBuilders_StringLayoutConstraint(obj)
}

///|
pub impl @JniRuntime.JavaObject for TypeBuilders_StringLayoutConstraint with fn static_class_name() {
  Some(b"androidx/wear/protolayout/TypeBuilders$StringLayoutConstraint")
}

///|
pub impl Eq for TypeBuilders_StringLayoutConstraint with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TypeBuilders_StringLayoutConstraint with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TypeBuilders_StringLayoutConstraint with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TypeBuilders_StringLayoutConstraint with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TypeBuilders_StringLayoutConstraint with Eq::{equal, not_equal}

///|
pub extend TypeBuilders_StringLayoutConstraint with Hash::{hash_combine, hash}

///|
pub extend TypeBuilders_StringLayoutConstraint with Show::{output, to_string}

///|
pub impl @debug.Debug for TypeBuilders_StringLayoutConstraint with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "TypeBuilders_StringLayoutConstraint",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TypeBuilders_StringLayoutConstraint with @debug.Debug::{to_repr}

///|
pub(open) trait IsTypeBuilders_StringLayoutConstraint {
  fn as_type_builders_string_layout_constraint(Self) -> TypeBuilders_StringLayoutConstraint
}

///|
pub impl IsTypeBuilders_StringLayoutConstraint for TypeBuilders_StringLayoutConstraint with fn as_type_builders_string_layout_constraint(
  self,
) {
  self
}

///|
pub extend TypeBuilders_StringLayoutConstraint with IsTypeBuilders_StringLayoutConstraint::{
  as_type_builders_string_layout_constraint,
}

///|
pub impl @JavaLang.IsObject for TypeBuilders_StringLayoutConstraint with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TypeBuilders_StringLayoutConstraint with @JavaLang.IsObject::{
  as_object,
}

///|
let m_type_builders_string_layout_constraint__alignment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/TypeBuilders$StringLayoutConstraint", b"getAlignment",
  b"()I", false,
)

///|
/// Gets angular alignment of the actual content within the space reserved by value.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/TypeBuilders.StringLayoutConstraint#getAlignment()>
pub fn TypeBuilders_StringLayoutConstraint::alignment(
  self : TypeBuilders_StringLayoutConstraint,
) -> Int32 {
  let value = m_type_builders_string_layout_constraint__alignment.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_type_builders_string_layout_constraint__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/TypeBuilders$StringLayoutConstraint", b"getFingerprint",
  b"()Landroidx/wear/protolayout/expression/Fingerprint;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/TypeBuilders.StringLayoutConstraint#getFingerprint()>
pub fn TypeBuilders_StringLayoutConstraint::fingerprint(
  self : TypeBuilders_StringLayoutConstraint,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_type_builders_string_layout_constraint__fingerprint.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_type_builders_string_layout_constraint__pattern_for_layout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/TypeBuilders$StringLayoutConstraint", b"getPatternForLayout",
  b"()Ljava/lang/String;", false,
)

///|
/// Gets the text string to use as the pattern for the largest text that can be laid out.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/TypeBuilders.StringLayoutConstraint#getPatternForLayout()>
pub fn TypeBuilders_StringLayoutConstraint::pattern_for_layout(
  self : TypeBuilders_StringLayoutConstraint,
) -> String {
  let value = m_type_builders_string_layout_constraint__pattern_for_layout.invoke_string_0(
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
let m_type_builders_string_layout_constraint__to_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/TypeBuilders$StringLayoutConstraint", b"toProto", b"()Landroidx/wear/protolayout/proto/TypesProto$StringProp;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/TypeBuilders.StringLayoutConstraint#toProto()>
pub fn TypeBuilders_StringLayoutConstraint::to_proto(
  self : TypeBuilders_StringLayoutConstraint,
) -> @AndroidxWearProtolayoutProto.TypesProto_StringProp {
  let value = m_type_builders_string_layout_constraint__to_proto.invoke_obj_0(
    self.0,
  )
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
pub fn[T : @JniRuntime.JavaObject] TypeBuilders_StringLayoutConstraint::cast(
  obj : T,
) -> TypeBuilders_StringLayoutConstraint? {
  @JniRuntime.cast(obj.as_jobject())
}
