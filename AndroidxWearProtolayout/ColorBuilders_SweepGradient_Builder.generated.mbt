///|
/// Builder for `SweepGradient`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ColorBuilders.SweepGradient.Builder>
/// java: androidx.wear.protolayout.ColorBuilders$SweepGradient$Builder
pub struct ColorBuilders_SweepGradient_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ColorBuilders_SweepGradient_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ColorBuilders_SweepGradient_Builder with fn from_jobject(
  obj,
) {
  ColorBuilders_SweepGradient_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ColorBuilders_SweepGradient_Builder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/ColorBuilders$SweepGradient$Builder")
}

///|
pub impl Eq for ColorBuilders_SweepGradient_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ColorBuilders_SweepGradient_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ColorBuilders_SweepGradient_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ColorBuilders_SweepGradient_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ColorBuilders_SweepGradient_Builder with Eq::{equal, not_equal}

///|
pub extend ColorBuilders_SweepGradient_Builder with Hash::{hash_combine, hash}

///|
pub extend ColorBuilders_SweepGradient_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for ColorBuilders_SweepGradient_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ColorBuilders_SweepGradient_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ColorBuilders_SweepGradient_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsColorBuilders_SweepGradient_Builder {
  fn as_color_builders_sweep_gradient_builder(Self) -> ColorBuilders_SweepGradient_Builder
}

///|
pub impl IsColorBuilders_SweepGradient_Builder for ColorBuilders_SweepGradient_Builder with fn as_color_builders_sweep_gradient_builder(
  self,
) {
  self
}

///|
pub extend ColorBuilders_SweepGradient_Builder with IsColorBuilders_SweepGradient_Builder::{
  as_color_builders_sweep_gradient_builder,
}

///|
pub impl IsColorBuilders_Brush_Builder for ColorBuilders_SweepGradient_Builder with fn as_color_builders_brush_builder(
  self,
) {
  ColorBuilders_Brush_Builder::from_jobject(self.0)
}

///|
pub extend ColorBuilders_SweepGradient_Builder with IsColorBuilders_Brush_Builder::{
  as_color_builders_brush_builder,
}

///|
pub impl @JavaLang.IsObject for ColorBuilders_SweepGradient_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ColorBuilders_SweepGradient_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_color_builders_sweep_gradient_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ColorBuilders$SweepGradient$Builder", b"build", b"()Landroidx/wear/protolayout/ColorBuilders$SweepGradient;",
  false,
)

///|
/// Builds an instance from accumulated values.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ColorBuilders.SweepGradient.Builder#build()>
pub fn ColorBuilders_SweepGradient_Builder::build(
  self : ColorBuilders_SweepGradient_Builder,
) -> ColorBuilders_SweepGradient {
  let value = m_color_builders_sweep_gradient_builder__build.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ColorBuilders_SweepGradient::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ColorBuilders_SweepGradient::from_jobject(obj)
  }
}

///|
let m_color_builders_sweep_gradient_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ColorBuilders$SweepGradient$Builder", b"<init>", b"([Landroidx/wear/protolayout/ColorBuilders$ColorProp;)V",
  false,
)

///|
/// Creates an instance of `Builder`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ColorBuilders.SweepGradient.Builder#Builder(androidx.wear.protolayout.ColorBuilders.ColorProp[])>
pub fn ColorBuilders_SweepGradient_Builder::new(
  colors : @JniRuntime.JObjectArray[ColorBuilders_ColorProp],
) -> ColorBuilders_SweepGradient_Builder {
  let made = m_color_builders_sweep_gradient_builder__new.invoke_new_obj(
    colors.as_jobject(),
  )
  match made {
    Some(obj) => ColorBuilders_SweepGradient_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ColorBuilders_SweepGradient_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_color_builders_sweep_gradient_builder__new_array_color_stop : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ColorBuilders$SweepGradient$Builder", b"<init>", b"([Landroidx/wear/protolayout/ColorBuilders$ColorStop;)V",
  false,
)

///|
/// Creates an instance of `Builder`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ColorBuilders.SweepGradient.Builder#Builder(androidx.wear.protolayout.ColorBuilders.ColorStop[])>
pub fn ColorBuilders_SweepGradient_Builder::new_array_color_stop(
  color_stops : @JniRuntime.JObjectArray[ColorBuilders_ColorStop],
) -> ColorBuilders_SweepGradient_Builder {
  let made = m_color_builders_sweep_gradient_builder__new_array_color_stop.invoke_new_obj(
    color_stops.as_jobject(),
  )
  match made {
    Some(obj) => ColorBuilders_SweepGradient_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ColorBuilders_SweepGradient_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_color_builders_sweep_gradient_builder__set_end_angle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ColorBuilders$SweepGradient$Builder", b"setEndAngle",
  b"(Landroidx/wear/protolayout/DimensionBuilders$DegreesProp;)Landroidx/wear/protolayout/ColorBuilders$SweepGradient$Builder;",
  false,
)

///|
/// Sets the end angle of the gradient, relative to the element's base angle.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ColorBuilders.SweepGradient.Builder#setEndAngle(androidx.wear.protolayout.DimensionBuilders.DegreesProp)>
pub fn[T : IsDimensionBuilders_DegreesProp] ColorBuilders_SweepGradient_Builder::set_end_angle(
  self : ColorBuilders_SweepGradient_Builder,
  end_angle : T,
) -> ColorBuilders_SweepGradient_Builder {
  let value = m_color_builders_sweep_gradient_builder__set_end_angle.invoke_obj_obj(
    self.0,
    end_angle.as_dimension_builders_degrees_prop().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ColorBuilders_SweepGradient_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ColorBuilders_SweepGradient_Builder::from_jobject(obj)
  }
}

///|
let m_color_builders_sweep_gradient_builder__set_start_angle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ColorBuilders$SweepGradient$Builder", b"setStartAngle",
  b"(Landroidx/wear/protolayout/DimensionBuilders$DegreesProp;)Landroidx/wear/protolayout/ColorBuilders$SweepGradient$Builder;",
  false,
)

///|
/// Sets the start angle of the gradient relative to the element's base angle.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ColorBuilders.SweepGradient.Builder#setStartAngle(androidx.wear.protolayout.DimensionBuilders.DegreesProp)>
pub fn[T : IsDimensionBuilders_DegreesProp] ColorBuilders_SweepGradient_Builder::set_start_angle(
  self : ColorBuilders_SweepGradient_Builder,
  start_angle : T,
) -> ColorBuilders_SweepGradient_Builder {
  let value = m_color_builders_sweep_gradient_builder__set_start_angle.invoke_obj_obj(
    self.0,
    start_angle.as_dimension_builders_degrees_prop().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ColorBuilders_SweepGradient_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ColorBuilders_SweepGradient_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ColorBuilders_SweepGradient_Builder::cast(
  obj : T,
) -> ColorBuilders_SweepGradient_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
