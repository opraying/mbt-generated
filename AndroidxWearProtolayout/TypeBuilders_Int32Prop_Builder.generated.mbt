///|
/// Builder for `Int32Prop`
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/TypeBuilders.Int32Prop.Builder>
/// java: androidx.wear.protolayout.TypeBuilders$Int32Prop$Builder
pub struct TypeBuilders_Int32Prop_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TypeBuilders_Int32Prop_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TypeBuilders_Int32Prop_Builder with fn from_jobject(
  obj,
) {
  TypeBuilders_Int32Prop_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for TypeBuilders_Int32Prop_Builder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/TypeBuilders$Int32Prop$Builder")
}

///|
pub impl Eq for TypeBuilders_Int32Prop_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TypeBuilders_Int32Prop_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TypeBuilders_Int32Prop_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TypeBuilders_Int32Prop_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TypeBuilders_Int32Prop_Builder with Eq::{equal, not_equal}

///|
pub extend TypeBuilders_Int32Prop_Builder with Hash::{hash_combine, hash}

///|
pub extend TypeBuilders_Int32Prop_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for TypeBuilders_Int32Prop_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TypeBuilders_Int32Prop_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TypeBuilders_Int32Prop_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsTypeBuilders_Int32Prop_Builder {
  fn as_type_builders_int32prop_builder(Self) -> TypeBuilders_Int32Prop_Builder
}

///|
pub impl IsTypeBuilders_Int32Prop_Builder for TypeBuilders_Int32Prop_Builder with fn as_type_builders_int32prop_builder(
  self,
) {
  self
}

///|
pub extend TypeBuilders_Int32Prop_Builder with IsTypeBuilders_Int32Prop_Builder::{
  as_type_builders_int32prop_builder,
}

///|
pub impl @JavaLang.IsObject for TypeBuilders_Int32Prop_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TypeBuilders_Int32Prop_Builder with @JavaLang.IsObject::{as_object}

///|
let m_type_builders_int32prop_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/TypeBuilders$Int32Prop$Builder", b"build", b"()Landroidx/wear/protolayout/TypeBuilders$Int32Prop;",
  false,
)

///|
/// Builds an instance from accumulated values.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/TypeBuilders.Int32Prop.Builder#build()>
pub fn TypeBuilders_Int32Prop_Builder::build(
  self : TypeBuilders_Int32Prop_Builder,
) -> TypeBuilders_Int32Prop {
  let value = m_type_builders_int32prop_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      TypeBuilders_Int32Prop::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TypeBuilders_Int32Prop::from_jobject(obj)
  }
}

///|
let m_type_builders_int32prop_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/TypeBuilders$Int32Prop$Builder", b"<init>", b"()V",
  false,
)

///|
/// Creates an instance of `Builder`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/TypeBuilders.Int32Prop.Builder#Builder()>
pub fn TypeBuilders_Int32Prop_Builder::new() -> TypeBuilders_Int32Prop_Builder {
  let made = m_type_builders_int32prop_builder__new.invoke_new_0()
  match made {
    Some(obj) => TypeBuilders_Int32Prop_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TypeBuilders_Int32Prop_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_type_builders_int32prop_builder__set_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/TypeBuilders$Int32Prop$Builder", b"setValue", b"(I)Landroidx/wear/protolayout/TypeBuilders$Int32Prop$Builder;",
  false,
)

///|
/// Sets the static value.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/TypeBuilders.Int32Prop.Builder#setValue(int)>
pub fn TypeBuilders_Int32Prop_Builder::set_value(
  self : TypeBuilders_Int32Prop_Builder,
  value : Int32,
) -> TypeBuilders_Int32Prop_Builder {
  let value = m_type_builders_int32prop_builder__set_value.invoke_obj_i32(
    self.0,
    value,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TypeBuilders_Int32Prop_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TypeBuilders_Int32Prop_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TypeBuilders_Int32Prop_Builder::cast(
  obj : T,
) -> TypeBuilders_Int32Prop_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
