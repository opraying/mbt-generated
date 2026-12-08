///|
/// Builder for `Transformation`
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Transformation.Builder>
/// java: androidx.wear.protolayout.ModifiersBuilders$Transformation$Builder
pub struct ModifiersBuilders_Transformation_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_Transformation_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_Transformation_Builder with fn from_jobject(
  obj,
) {
  ModifiersBuilders_Transformation_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_Transformation_Builder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/ModifiersBuilders$Transformation$Builder")
}

///|
pub impl Eq for ModifiersBuilders_Transformation_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ModifiersBuilders_Transformation_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ModifiersBuilders_Transformation_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ModifiersBuilders_Transformation_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ModifiersBuilders_Transformation_Builder with Eq::{equal, not_equal}

///|
pub extend ModifiersBuilders_Transformation_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ModifiersBuilders_Transformation_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ModifiersBuilders_Transformation_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ModifiersBuilders_Transformation_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ModifiersBuilders_Transformation_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsModifiersBuilders_Transformation_Builder {
  fn as_modifiers_builders_transformation_builder(Self) -> ModifiersBuilders_Transformation_Builder
}

///|
pub impl IsModifiersBuilders_Transformation_Builder for ModifiersBuilders_Transformation_Builder with fn as_modifiers_builders_transformation_builder(
  self,
) {
  self
}

///|
pub extend ModifiersBuilders_Transformation_Builder with IsModifiersBuilders_Transformation_Builder::{
  as_modifiers_builders_transformation_builder,
}

///|
pub impl @JavaLang.IsObject for ModifiersBuilders_Transformation_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ModifiersBuilders_Transformation_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_modifiers_builders_transformation_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Transformation$Builder", b"build",
  b"()Landroidx/wear/protolayout/ModifiersBuilders$Transformation;", false,
)

///|
/// Builds an instance from accumulated values.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Transformation.Builder#build()>
pub fn ModifiersBuilders_Transformation_Builder::build(
  self : ModifiersBuilders_Transformation_Builder,
) -> ModifiersBuilders_Transformation {
  let value = m_modifiers_builders_transformation_builder__build.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_Transformation::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ModifiersBuilders_Transformation::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_transformation_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Transformation$Builder", b"<init>",
  b"()V", false,
)

///|
/// Creates an instance of `Builder`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Transformation.Builder#Builder()>
pub fn ModifiersBuilders_Transformation_Builder::new() -> ModifiersBuilders_Transformation_Builder {
  let made = m_modifiers_builders_transformation_builder__new.invoke_new_0()
  match made {
    Some(obj) => ModifiersBuilders_Transformation_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_Transformation_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_modifiers_builders_transformation_builder__set_pivot_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Transformation$Builder", b"setPivotX",
  b"(Landroidx/wear/protolayout/DimensionBuilders$PivotDimension;)Landroidx/wear/protolayout/ModifiersBuilders$Transformation$Builder;",
  false,
)

///|
/// Sets the horizontal location of the point around which the element is rotated and scaled.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Transformation.Builder#setPivotX(androidx.wear.protolayout.DimensionBuilders.PivotDimension)>
pub fn[T : IsDimensionBuilders_PivotDimension] ModifiersBuilders_Transformation_Builder::set_pivot_x(
  self : ModifiersBuilders_Transformation_Builder,
  pivot_x : T,
) -> ModifiersBuilders_Transformation_Builder {
  let value = m_modifiers_builders_transformation_builder__set_pivot_x.invoke_obj_obj(
    self.0,
    pivot_x.as_dimension_builders_pivot_dimension().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_Transformation_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ModifiersBuilders_Transformation_Builder::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_transformation_builder__set_pivot_y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Transformation$Builder", b"setPivotY",
  b"(Landroidx/wear/protolayout/DimensionBuilders$PivotDimension;)Landroidx/wear/protolayout/ModifiersBuilders$Transformation$Builder;",
  false,
)

///|
/// Sets the vertical location of the point around which the element is rotated and scaled.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Transformation.Builder#setPivotY(androidx.wear.protolayout.DimensionBuilders.PivotDimension)>
pub fn[T : IsDimensionBuilders_PivotDimension] ModifiersBuilders_Transformation_Builder::set_pivot_y(
  self : ModifiersBuilders_Transformation_Builder,
  pivot_y : T,
) -> ModifiersBuilders_Transformation_Builder {
  let value = m_modifiers_builders_transformation_builder__set_pivot_y.invoke_obj_obj(
    self.0,
    pivot_y.as_dimension_builders_pivot_dimension().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_Transformation_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ModifiersBuilders_Transformation_Builder::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_transformation_builder__set_rotation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Transformation$Builder", b"setRotation",
  b"(Landroidx/wear/protolayout/DimensionBuilders$DegreesProp;)Landroidx/wear/protolayout/ModifiersBuilders$Transformation$Builder;",
  false,
)

///|
/// Sets the clockwise degrees that the element is rotated around the pivot point.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Transformation.Builder#setRotation(androidx.wear.protolayout.DimensionBuilders.DegreesProp)>
pub fn[T : IsDimensionBuilders_DegreesProp] ModifiersBuilders_Transformation_Builder::set_rotation(
  self : ModifiersBuilders_Transformation_Builder,
  rotation : T,
) -> ModifiersBuilders_Transformation_Builder {
  let value = m_modifiers_builders_transformation_builder__set_rotation.invoke_obj_obj(
    self.0,
    rotation.as_dimension_builders_degrees_prop().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_Transformation_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ModifiersBuilders_Transformation_Builder::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_transformation_builder__set_scale_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Transformation$Builder", b"setScaleX",
  b"(Landroidx/wear/protolayout/TypeBuilders$FloatProp;)Landroidx/wear/protolayout/ModifiersBuilders$Transformation$Builder;",
  false,
)

///|
/// Sets the scale of this element in the x direction around the pivot point, as a proportion of the element's unscaled width.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Transformation.Builder#setScaleX(androidx.wear.protolayout.TypeBuilders.FloatProp)>
pub fn[T : IsTypeBuilders_FloatProp] ModifiersBuilders_Transformation_Builder::set_scale_x(
  self : ModifiersBuilders_Transformation_Builder,
  scale_x : T,
) -> ModifiersBuilders_Transformation_Builder {
  let value = m_modifiers_builders_transformation_builder__set_scale_x.invoke_obj_obj(
    self.0,
    scale_x.as_type_builders_float_prop().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_Transformation_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ModifiersBuilders_Transformation_Builder::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_transformation_builder__set_scale_y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Transformation$Builder", b"setScaleY",
  b"(Landroidx/wear/protolayout/TypeBuilders$FloatProp;)Landroidx/wear/protolayout/ModifiersBuilders$Transformation$Builder;",
  false,
)

///|
/// Sets the scale of this element in the y direction around the pivot point, as a proportion of the element's unscaled height.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Transformation.Builder#setScaleY(androidx.wear.protolayout.TypeBuilders.FloatProp)>
pub fn[T : IsTypeBuilders_FloatProp] ModifiersBuilders_Transformation_Builder::set_scale_y(
  self : ModifiersBuilders_Transformation_Builder,
  scale_y : T,
) -> ModifiersBuilders_Transformation_Builder {
  let value = m_modifiers_builders_transformation_builder__set_scale_y.invoke_obj_obj(
    self.0,
    scale_y.as_type_builders_float_prop().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_Transformation_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ModifiersBuilders_Transformation_Builder::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_transformation_builder__set_translation_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Transformation$Builder", b"setTranslationX",
  b"(Landroidx/wear/protolayout/DimensionBuilders$DpProp;)Landroidx/wear/protolayout/ModifiersBuilders$Transformation$Builder;",
  false,
)

///|
/// Sets the horizontal offset of this element relative to the location where the element's layout placed it.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Transformation.Builder#setTranslationX(androidx.wear.protolayout.DimensionBuilders.DpProp)>
pub fn[T : IsDimensionBuilders_DpProp] ModifiersBuilders_Transformation_Builder::set_translation_x(
  self : ModifiersBuilders_Transformation_Builder,
  translation_x : T,
) -> ModifiersBuilders_Transformation_Builder {
  let value = m_modifiers_builders_transformation_builder__set_translation_x.invoke_obj_obj(
    self.0,
    translation_x.as_dimension_builders_dp_prop().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_Transformation_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ModifiersBuilders_Transformation_Builder::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_transformation_builder__set_translation_y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Transformation$Builder", b"setTranslationY",
  b"(Landroidx/wear/protolayout/DimensionBuilders$DpProp;)Landroidx/wear/protolayout/ModifiersBuilders$Transformation$Builder;",
  false,
)

///|
/// Sets the vertical offset of this element in addition to the location where the element's layout placed it.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Transformation.Builder#setTranslationY(androidx.wear.protolayout.DimensionBuilders.DpProp)>
pub fn[T : IsDimensionBuilders_DpProp] ModifiersBuilders_Transformation_Builder::set_translation_y(
  self : ModifiersBuilders_Transformation_Builder,
  translation_y : T,
) -> ModifiersBuilders_Transformation_Builder {
  let value = m_modifiers_builders_transformation_builder__set_translation_y.invoke_obj_obj(
    self.0,
    translation_y.as_dimension_builders_dp_prop().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_Transformation_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ModifiersBuilders_Transformation_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ModifiersBuilders_Transformation_Builder::cast(
  obj : T,
) -> ModifiersBuilders_Transformation_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
