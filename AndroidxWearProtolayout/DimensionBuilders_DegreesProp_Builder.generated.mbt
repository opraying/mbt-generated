///|
/// Builder for `DegreesProp`
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.DegreesProp.Builder>
/// java: androidx.wear.protolayout.DimensionBuilders$DegreesProp$Builder
pub struct DimensionBuilders_DegreesProp_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DimensionBuilders_DegreesProp_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DimensionBuilders_DegreesProp_Builder with fn from_jobject(
  obj,
) {
  DimensionBuilders_DegreesProp_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for DimensionBuilders_DegreesProp_Builder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/DimensionBuilders$DegreesProp$Builder")
}

///|
pub impl Eq for DimensionBuilders_DegreesProp_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DimensionBuilders_DegreesProp_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DimensionBuilders_DegreesProp_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DimensionBuilders_DegreesProp_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DimensionBuilders_DegreesProp_Builder with Eq::{equal, not_equal}

///|
pub extend DimensionBuilders_DegreesProp_Builder with Hash::{hash_combine, hash}

///|
pub extend DimensionBuilders_DegreesProp_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for DimensionBuilders_DegreesProp_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DimensionBuilders_DegreesProp_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DimensionBuilders_DegreesProp_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsDimensionBuilders_DegreesProp_Builder {
  fn as_dimension_builders_degrees_prop_builder(Self) -> DimensionBuilders_DegreesProp_Builder
}

///|
pub impl IsDimensionBuilders_DegreesProp_Builder for DimensionBuilders_DegreesProp_Builder with fn as_dimension_builders_degrees_prop_builder(
  self,
) {
  self
}

///|
pub extend DimensionBuilders_DegreesProp_Builder with IsDimensionBuilders_DegreesProp_Builder::{
  as_dimension_builders_degrees_prop_builder,
}

///|
pub impl @JavaLang.IsObject for DimensionBuilders_DegreesProp_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DimensionBuilders_DegreesProp_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_dimension_builders_degrees_prop_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DimensionBuilders$DegreesProp$Builder", b"build", b"()Landroidx/wear/protolayout/DimensionBuilders$DegreesProp;",
  false,
)

///|
/// Builds an instance from accumulated values.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.DegreesProp.Builder#build()>
pub fn DimensionBuilders_DegreesProp_Builder::build(
  self : DimensionBuilders_DegreesProp_Builder,
) -> DimensionBuilders_DegreesProp {
  let value = m_dimension_builders_degrees_prop_builder__build.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DimensionBuilders_DegreesProp::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DimensionBuilders_DegreesProp::from_jobject(obj)
  }
}

///|
let m_dimension_builders_degrees_prop_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DimensionBuilders$DegreesProp$Builder", b"<init>",
  b"()V", false,
)

///|
/// Creates an instance of `Builder`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.DegreesProp.Builder#Builder()>
pub fn DimensionBuilders_DegreesProp_Builder::new() -> DimensionBuilders_DegreesProp_Builder {
  let made = m_dimension_builders_degrees_prop_builder__new.invoke_new_0()
  match made {
    Some(obj) => DimensionBuilders_DegreesProp_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DimensionBuilders_DegreesProp_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_dimension_builders_degrees_prop_builder__new_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DimensionBuilders$DegreesProp$Builder", b"<init>",
  b"(F)V", false,
)

///|
/// Creates an instance of `Builder` from the given static value.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.DegreesProp.Builder#Builder(float)>
pub fn DimensionBuilders_DegreesProp_Builder::new_float(
  static_value : Float,
) -> DimensionBuilders_DegreesProp_Builder {
  let args = m_dimension_builders_degrees_prop_builder__new_float.borrow_args(1)
  args.set_f32(0, static_value)
  let made = m_dimension_builders_degrees_prop_builder__new_float.invoke_new(
    args,
  )
  m_dimension_builders_degrees_prop_builder__new_float.release_args()
  match made {
    Some(obj) => DimensionBuilders_DegreesProp_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DimensionBuilders_DegreesProp_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_dimension_builders_degrees_prop_builder__set_dynamic_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DimensionBuilders$DegreesProp$Builder", b"setDynamicValue",
  b"(Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat;)Landroidx/wear/protolayout/DimensionBuilders$DegreesProp$Builder;",
  false,
)

///|
/// Sets the dynamic value, in degrees.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.DegreesProp.Builder#setDynamicValue(androidx.wear.protolayout.expression.DynamicBuilders.DynamicFloat)>
pub fn[T : @AndroidxWearProtolayoutExpression.IsDynamicBuilders_DynamicFloat] DimensionBuilders_DegreesProp_Builder::set_dynamic_value(
  self : DimensionBuilders_DegreesProp_Builder,
  dynamic_value : T,
) -> DimensionBuilders_DegreesProp_Builder {
  let value = m_dimension_builders_degrees_prop_builder__set_dynamic_value.invoke_obj_obj(
    self.0,
    dynamic_value.as_dynamic_builders_dynamic_float().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DimensionBuilders_DegreesProp_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => DimensionBuilders_DegreesProp_Builder::from_jobject(obj)
  }
}

///|
let m_dimension_builders_degrees_prop_builder__set_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DimensionBuilders$DegreesProp$Builder", b"setValue",
  b"(F)Landroidx/wear/protolayout/DimensionBuilders$DegreesProp$Builder;", false,
)

///|
/// Sets the static value, in degrees.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DimensionBuilders.DegreesProp.Builder#setValue(float)>
pub fn DimensionBuilders_DegreesProp_Builder::set_value(
  self : DimensionBuilders_DegreesProp_Builder,
  value : Float,
) -> DimensionBuilders_DegreesProp_Builder {
  let args = m_dimension_builders_degrees_prop_builder__set_value.borrow_args(1)
  args.set_f32(0, value)
  let value = m_dimension_builders_degrees_prop_builder__set_value.invoke_obj(
    self.0,
    args,
  )
  m_dimension_builders_degrees_prop_builder__set_value.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      DimensionBuilders_DegreesProp_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => DimensionBuilders_DegreesProp_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DimensionBuilders_DegreesProp_Builder::cast(
  obj : T,
) -> DimensionBuilders_DegreesProp_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
