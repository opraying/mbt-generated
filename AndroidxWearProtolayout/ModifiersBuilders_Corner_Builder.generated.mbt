///|
/// Builder for `Corner`
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Corner.Builder>
/// java: androidx.wear.protolayout.ModifiersBuilders$Corner$Builder
pub struct ModifiersBuilders_Corner_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_Corner_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_Corner_Builder with fn from_jobject(
  obj,
) {
  ModifiersBuilders_Corner_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_Corner_Builder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/ModifiersBuilders$Corner$Builder")
}

///|
pub impl Eq for ModifiersBuilders_Corner_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ModifiersBuilders_Corner_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ModifiersBuilders_Corner_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ModifiersBuilders_Corner_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ModifiersBuilders_Corner_Builder with Eq::{equal, not_equal}

///|
pub extend ModifiersBuilders_Corner_Builder with Hash::{hash_combine, hash}

///|
pub extend ModifiersBuilders_Corner_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for ModifiersBuilders_Corner_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ModifiersBuilders_Corner_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ModifiersBuilders_Corner_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsModifiersBuilders_Corner_Builder {
  fn as_modifiers_builders_corner_builder(Self) -> ModifiersBuilders_Corner_Builder
}

///|
pub impl IsModifiersBuilders_Corner_Builder for ModifiersBuilders_Corner_Builder with fn as_modifiers_builders_corner_builder(
  self,
) {
  self
}

///|
pub extend ModifiersBuilders_Corner_Builder with IsModifiersBuilders_Corner_Builder::{
  as_modifiers_builders_corner_builder,
}

///|
pub impl @JavaLang.IsObject for ModifiersBuilders_Corner_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ModifiersBuilders_Corner_Builder with @JavaLang.IsObject::{as_object}

///|
let m_modifiers_builders_corner_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Corner$Builder", b"build", b"()Landroidx/wear/protolayout/ModifiersBuilders$Corner;",
  false,
)

///|
/// Builds an instance from accumulated values.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Corner.Builder#build()>
pub fn ModifiersBuilders_Corner_Builder::build(
  self : ModifiersBuilders_Corner_Builder,
) -> ModifiersBuilders_Corner {
  let value = m_modifiers_builders_corner_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_Corner::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ModifiersBuilders_Corner::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_corner_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Corner$Builder", b"<init>", b"()V",
  false,
)

///|
/// Creates an instance of `Builder`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Corner.Builder#Builder()>
pub fn ModifiersBuilders_Corner_Builder::new() -> ModifiersBuilders_Corner_Builder {
  let made = m_modifiers_builders_corner_builder__new.invoke_new_0()
  match made {
    Some(obj) => ModifiersBuilders_Corner_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_Corner_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_modifiers_builders_corner_builder__set_bottom_left_radius : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Corner$Builder", b"setBottomLeftRadius",
  b"(Landroidx/wear/protolayout/ModifiersBuilders$CornerRadius;)Landroidx/wear/protolayout/ModifiersBuilders$Corner$Builder;",
  false,
)

///|
/// Sets the radius for the bottom-left corner of either circular or elliptical shapes.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Corner.Builder#setBottomLeftRadius(androidx.wear.protolayout.ModifiersBuilders.CornerRadius)>
pub fn[T : IsModifiersBuilders_CornerRadius] ModifiersBuilders_Corner_Builder::set_bottom_left_radius(
  self : ModifiersBuilders_Corner_Builder,
  bottom_left_radius : T,
) -> ModifiersBuilders_Corner_Builder {
  let value = m_modifiers_builders_corner_builder__set_bottom_left_radius.invoke_obj_obj(
    self.0,
    bottom_left_radius.as_modifiers_builders_corner_radius().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_Corner_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ModifiersBuilders_Corner_Builder::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_corner_builder__set_bottom_left_radius_dp_prop_dp_prop : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Corner$Builder", b"setBottomLeftRadius",
  b"(Landroidx/wear/protolayout/DimensionBuilders$DpProp;Landroidx/wear/protolayout/DimensionBuilders$DpProp;)Landroidx/wear/protolayout/ModifiersBuilders$Corner$Builder;",
  false,
)

///|
/// Sets the radius for the bottom-left corner of either circular or elliptical shapes.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Corner.Builder#setBottomLeftRadius(androidx.wear.protolayout.DimensionBuilders.DpProp,%20androidx.wear.protolayout.DimensionBuilders.DpProp)>
pub fn[T0 : IsDimensionBuilders_DpProp, T1 : IsDimensionBuilders_DpProp] ModifiersBuilders_Corner_Builder::set_bottom_left_radius_dp_prop_dp_prop(
  self : ModifiersBuilders_Corner_Builder,
  x_radius : T0,
  y_radius : T1,
) -> ModifiersBuilders_Corner_Builder {
  let value = m_modifiers_builders_corner_builder__set_bottom_left_radius_dp_prop_dp_prop.invoke_obj_obj_obj(
    self.0,
    x_radius.as_dimension_builders_dp_prop().as_jobject(),
    y_radius.as_dimension_builders_dp_prop().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_Corner_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ModifiersBuilders_Corner_Builder::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_corner_builder__set_bottom_right_radius : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Corner$Builder", b"setBottomRightRadius",
  b"(Landroidx/wear/protolayout/ModifiersBuilders$CornerRadius;)Landroidx/wear/protolayout/ModifiersBuilders$Corner$Builder;",
  false,
)

///|
/// Sets the radius for the bottom-right corner of either circular or elliptical shapes.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Corner.Builder#setBottomRightRadius(androidx.wear.protolayout.ModifiersBuilders.CornerRadius)>
pub fn[T : IsModifiersBuilders_CornerRadius] ModifiersBuilders_Corner_Builder::set_bottom_right_radius(
  self : ModifiersBuilders_Corner_Builder,
  bottom_right_radius : T,
) -> ModifiersBuilders_Corner_Builder {
  let value = m_modifiers_builders_corner_builder__set_bottom_right_radius.invoke_obj_obj(
    self.0,
    bottom_right_radius.as_modifiers_builders_corner_radius().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_Corner_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ModifiersBuilders_Corner_Builder::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_corner_builder__set_bottom_right_radius_dp_prop_dp_prop : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Corner$Builder", b"setBottomRightRadius",
  b"(Landroidx/wear/protolayout/DimensionBuilders$DpProp;Landroidx/wear/protolayout/DimensionBuilders$DpProp;)Landroidx/wear/protolayout/ModifiersBuilders$Corner$Builder;",
  false,
)

///|
/// Sets the radius for the bottom-right corner of either circular or elliptical shapes.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Corner.Builder#setBottomRightRadius(androidx.wear.protolayout.DimensionBuilders.DpProp,%20androidx.wear.protolayout.DimensionBuilders.DpProp)>
pub fn[T0 : IsDimensionBuilders_DpProp, T1 : IsDimensionBuilders_DpProp] ModifiersBuilders_Corner_Builder::set_bottom_right_radius_dp_prop_dp_prop(
  self : ModifiersBuilders_Corner_Builder,
  x_radius : T0,
  y_radius : T1,
) -> ModifiersBuilders_Corner_Builder {
  let value = m_modifiers_builders_corner_builder__set_bottom_right_radius_dp_prop_dp_prop.invoke_obj_obj_obj(
    self.0,
    x_radius.as_dimension_builders_dp_prop().as_jobject(),
    y_radius.as_dimension_builders_dp_prop().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_Corner_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ModifiersBuilders_Corner_Builder::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_corner_builder__set_radius : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Corner$Builder", b"setRadius", b"(Landroidx/wear/protolayout/DimensionBuilders$DpProp;)Landroidx/wear/protolayout/ModifiersBuilders$Corner$Builder;",
  false,
)

///|
/// Sets the radius of the corner in DP.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Corner.Builder#setRadius(androidx.wear.protolayout.DimensionBuilders.DpProp)>
pub fn[T : IsDimensionBuilders_DpProp] ModifiersBuilders_Corner_Builder::set_radius(
  self : ModifiersBuilders_Corner_Builder,
  radius : T,
) -> ModifiersBuilders_Corner_Builder {
  let value = m_modifiers_builders_corner_builder__set_radius.invoke_obj_obj(
    self.0,
    radius.as_dimension_builders_dp_prop().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_Corner_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ModifiersBuilders_Corner_Builder::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_corner_builder__set_top_left_radius : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Corner$Builder", b"setTopLeftRadius",
  b"(Landroidx/wear/protolayout/ModifiersBuilders$CornerRadius;)Landroidx/wear/protolayout/ModifiersBuilders$Corner$Builder;",
  false,
)

///|
/// Sets the radius for the top-left corner of either circular or elliptical shapes.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Corner.Builder#setTopLeftRadius(androidx.wear.protolayout.ModifiersBuilders.CornerRadius)>
pub fn[T : IsModifiersBuilders_CornerRadius] ModifiersBuilders_Corner_Builder::set_top_left_radius(
  self : ModifiersBuilders_Corner_Builder,
  top_left_radius : T,
) -> ModifiersBuilders_Corner_Builder {
  let value = m_modifiers_builders_corner_builder__set_top_left_radius.invoke_obj_obj(
    self.0,
    top_left_radius.as_modifiers_builders_corner_radius().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_Corner_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ModifiersBuilders_Corner_Builder::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_corner_builder__set_top_left_radius_dp_prop_dp_prop : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Corner$Builder", b"setTopLeftRadius",
  b"(Landroidx/wear/protolayout/DimensionBuilders$DpProp;Landroidx/wear/protolayout/DimensionBuilders$DpProp;)Landroidx/wear/protolayout/ModifiersBuilders$Corner$Builder;",
  false,
)

///|
/// Sets the radius for the top-left corner of either circular or elliptical shapes.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Corner.Builder#setTopLeftRadius(androidx.wear.protolayout.DimensionBuilders.DpProp,%20androidx.wear.protolayout.DimensionBuilders.DpProp)>
pub fn[T0 : IsDimensionBuilders_DpProp, T1 : IsDimensionBuilders_DpProp] ModifiersBuilders_Corner_Builder::set_top_left_radius_dp_prop_dp_prop(
  self : ModifiersBuilders_Corner_Builder,
  x_radius : T0,
  y_radius : T1,
) -> ModifiersBuilders_Corner_Builder {
  let value = m_modifiers_builders_corner_builder__set_top_left_radius_dp_prop_dp_prop.invoke_obj_obj_obj(
    self.0,
    x_radius.as_dimension_builders_dp_prop().as_jobject(),
    y_radius.as_dimension_builders_dp_prop().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_Corner_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ModifiersBuilders_Corner_Builder::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_corner_builder__set_top_right_radius : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Corner$Builder", b"setTopRightRadius",
  b"(Landroidx/wear/protolayout/ModifiersBuilders$CornerRadius;)Landroidx/wear/protolayout/ModifiersBuilders$Corner$Builder;",
  false,
)

///|
/// Sets the radius for the top-right corner of either circular or elliptical shapes.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Corner.Builder#setTopRightRadius(androidx.wear.protolayout.ModifiersBuilders.CornerRadius)>
pub fn[T : IsModifiersBuilders_CornerRadius] ModifiersBuilders_Corner_Builder::set_top_right_radius(
  self : ModifiersBuilders_Corner_Builder,
  top_right_radius : T,
) -> ModifiersBuilders_Corner_Builder {
  let value = m_modifiers_builders_corner_builder__set_top_right_radius.invoke_obj_obj(
    self.0,
    top_right_radius.as_modifiers_builders_corner_radius().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_Corner_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ModifiersBuilders_Corner_Builder::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_corner_builder__set_top_right_radius_dp_prop_dp_prop : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Corner$Builder", b"setTopRightRadius",
  b"(Landroidx/wear/protolayout/DimensionBuilders$DpProp;Landroidx/wear/protolayout/DimensionBuilders$DpProp;)Landroidx/wear/protolayout/ModifiersBuilders$Corner$Builder;",
  false,
)

///|
/// Sets the radius for the top-right corner of either circular or elliptical shapes.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Corner.Builder#setTopRightRadius(androidx.wear.protolayout.DimensionBuilders.DpProp,%20androidx.wear.protolayout.DimensionBuilders.DpProp)>
pub fn[T0 : IsDimensionBuilders_DpProp, T1 : IsDimensionBuilders_DpProp] ModifiersBuilders_Corner_Builder::set_top_right_radius_dp_prop_dp_prop(
  self : ModifiersBuilders_Corner_Builder,
  x_radius : T0,
  y_radius : T1,
) -> ModifiersBuilders_Corner_Builder {
  let value = m_modifiers_builders_corner_builder__set_top_right_radius_dp_prop_dp_prop.invoke_obj_obj_obj(
    self.0,
    x_radius.as_dimension_builders_dp_prop().as_jobject(),
    y_radius.as_dimension_builders_dp_prop().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_Corner_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ModifiersBuilders_Corner_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ModifiersBuilders_Corner_Builder::cast(
  obj : T,
) -> ModifiersBuilders_Corner_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
