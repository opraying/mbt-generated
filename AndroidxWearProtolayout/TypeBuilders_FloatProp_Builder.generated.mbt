///|
/// Builder for `FloatProp`
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/TypeBuilders.FloatProp.Builder>
/// java: androidx.wear.protolayout.TypeBuilders$FloatProp$Builder
pub struct TypeBuilders_FloatProp_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TypeBuilders_FloatProp_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TypeBuilders_FloatProp_Builder with fn from_jobject(
  obj,
) {
  TypeBuilders_FloatProp_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for TypeBuilders_FloatProp_Builder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/TypeBuilders$FloatProp$Builder")
}

///|
pub impl Eq for TypeBuilders_FloatProp_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TypeBuilders_FloatProp_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TypeBuilders_FloatProp_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TypeBuilders_FloatProp_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TypeBuilders_FloatProp_Builder with Eq::{equal, not_equal}

///|
pub extend TypeBuilders_FloatProp_Builder with Hash::{hash_combine, hash}

///|
pub extend TypeBuilders_FloatProp_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for TypeBuilders_FloatProp_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TypeBuilders_FloatProp_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TypeBuilders_FloatProp_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsTypeBuilders_FloatProp_Builder {
  fn as_type_builders_float_prop_builder(Self) -> TypeBuilders_FloatProp_Builder
}

///|
pub impl IsTypeBuilders_FloatProp_Builder for TypeBuilders_FloatProp_Builder with fn as_type_builders_float_prop_builder(
  self,
) {
  self
}

///|
pub extend TypeBuilders_FloatProp_Builder with IsTypeBuilders_FloatProp_Builder::{
  as_type_builders_float_prop_builder,
}

///|
pub impl @JavaLang.IsObject for TypeBuilders_FloatProp_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TypeBuilders_FloatProp_Builder with @JavaLang.IsObject::{as_object}

///|
let m_type_builders_float_prop_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/TypeBuilders$FloatProp$Builder", b"build", b"()Landroidx/wear/protolayout/TypeBuilders$FloatProp;",
  false,
)

///|
/// Builds an instance from accumulated values.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/TypeBuilders.FloatProp.Builder#build()>
pub fn TypeBuilders_FloatProp_Builder::build(
  self : TypeBuilders_FloatProp_Builder,
) -> TypeBuilders_FloatProp {
  let value = m_type_builders_float_prop_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      TypeBuilders_FloatProp::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TypeBuilders_FloatProp::from_jobject(obj)
  }
}

///|
let m_type_builders_float_prop_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/TypeBuilders$FloatProp$Builder", b"<init>", b"()V",
  false,
)

///|
/// Creates an instance of `Builder`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/TypeBuilders.FloatProp.Builder#Builder()>
pub fn TypeBuilders_FloatProp_Builder::new() -> TypeBuilders_FloatProp_Builder {
  let made = m_type_builders_float_prop_builder__new.invoke_new_0()
  match made {
    Some(obj) => TypeBuilders_FloatProp_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TypeBuilders_FloatProp_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_type_builders_float_prop_builder__new_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/TypeBuilders$FloatProp$Builder", b"<init>", b"(F)V",
  false,
)

///|
/// Creates an instance of `Builder` from the given static value.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/TypeBuilders.FloatProp.Builder#Builder(float)>
pub fn TypeBuilders_FloatProp_Builder::new_float(
  static_value : Float,
) -> TypeBuilders_FloatProp_Builder {
  let args = m_type_builders_float_prop_builder__new_float.borrow_args(1)
  args.set_f32(0, static_value)
  let made = m_type_builders_float_prop_builder__new_float.invoke_new(args)
  m_type_builders_float_prop_builder__new_float.release_args()
  match made {
    Some(obj) => TypeBuilders_FloatProp_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TypeBuilders_FloatProp_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_type_builders_float_prop_builder__set_dynamic_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/TypeBuilders$FloatProp$Builder", b"setDynamicValue",
  b"(Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat;)Landroidx/wear/protolayout/TypeBuilders$FloatProp$Builder;",
  false,
)

///|
/// Sets the dynamic value.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/TypeBuilders.FloatProp.Builder#setDynamicValue(androidx.wear.protolayout.expression.DynamicBuilders.DynamicFloat)>
pub fn[T : @AndroidxWearProtolayoutExpression.IsDynamicBuilders_DynamicFloat] TypeBuilders_FloatProp_Builder::set_dynamic_value(
  self : TypeBuilders_FloatProp_Builder,
  dynamic_value : T,
) -> TypeBuilders_FloatProp_Builder {
  let value = m_type_builders_float_prop_builder__set_dynamic_value.invoke_obj_obj(
    self.0,
    dynamic_value.as_dynamic_builders_dynamic_float().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TypeBuilders_FloatProp_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TypeBuilders_FloatProp_Builder::from_jobject(obj)
  }
}

///|
let m_type_builders_float_prop_builder__set_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/TypeBuilders$FloatProp$Builder", b"setValue", b"(F)Landroidx/wear/protolayout/TypeBuilders$FloatProp$Builder;",
  false,
)

///|
/// Sets the static value.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/TypeBuilders.FloatProp.Builder#setValue(float)>
pub fn TypeBuilders_FloatProp_Builder::set_value(
  self : TypeBuilders_FloatProp_Builder,
  value : Float,
) -> TypeBuilders_FloatProp_Builder {
  let args = m_type_builders_float_prop_builder__set_value.borrow_args(1)
  args.set_f32(0, value)
  let value = m_type_builders_float_prop_builder__set_value.invoke_obj(
    self.0,
    args,
  )
  m_type_builders_float_prop_builder__set_value.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      TypeBuilders_FloatProp_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TypeBuilders_FloatProp_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TypeBuilders_FloatProp_Builder::cast(
  obj : T,
) -> TypeBuilders_FloatProp_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
