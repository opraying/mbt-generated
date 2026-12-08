///|
/// Builder for `ArcLine`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ArcLine.Builder>
/// java: androidx.wear.protolayout.LayoutElementBuilders$ArcLine$Builder
pub struct LayoutElementBuilders_ArcLine_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_ArcLine_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_ArcLine_Builder with fn from_jobject(
  obj,
) {
  LayoutElementBuilders_ArcLine_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_ArcLine_Builder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/LayoutElementBuilders$ArcLine$Builder")
}

///|
pub impl Eq for LayoutElementBuilders_ArcLine_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementBuilders_ArcLine_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementBuilders_ArcLine_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementBuilders_ArcLine_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementBuilders_ArcLine_Builder with Eq::{equal, not_equal}

///|
pub extend LayoutElementBuilders_ArcLine_Builder with Hash::{hash_combine, hash}

///|
pub extend LayoutElementBuilders_ArcLine_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutElementBuilders_ArcLine_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LayoutElementBuilders_ArcLine_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementBuilders_ArcLine_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementBuilders_ArcLine_Builder {
  fn as_layout_element_builders_arc_line_builder(Self) -> LayoutElementBuilders_ArcLine_Builder
}

///|
pub impl IsLayoutElementBuilders_ArcLine_Builder for LayoutElementBuilders_ArcLine_Builder with fn as_layout_element_builders_arc_line_builder(
  self,
) {
  self
}

///|
pub extend LayoutElementBuilders_ArcLine_Builder with IsLayoutElementBuilders_ArcLine_Builder::{
  as_layout_element_builders_arc_line_builder,
}

///|
pub impl IsLayoutElementBuilders_ArcLayoutElement_Builder for LayoutElementBuilders_ArcLine_Builder with fn as_layout_element_builders_arc_layout_element_builder(
  self,
) {
  LayoutElementBuilders_ArcLayoutElement_Builder::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_ArcLine_Builder with IsLayoutElementBuilders_ArcLayoutElement_Builder::{
  as_layout_element_builders_arc_layout_element_builder,
}

///|
pub impl @JavaLang.IsObject for LayoutElementBuilders_ArcLine_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_ArcLine_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_layout_element_builders_arc_line_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ArcLine$Builder", b"build", b"()Landroidx/wear/protolayout/LayoutElementBuilders$ArcLine;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ArcLine.Builder#build()>
pub fn LayoutElementBuilders_ArcLine_Builder::build(
  self : LayoutElementBuilders_ArcLine_Builder,
) -> LayoutElementBuilders_ArcLine {
  let value = m_layout_element_builders_arc_line_builder__build.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_ArcLine::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LayoutElementBuilders_ArcLine::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_arc_line_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ArcLine$Builder", b"<init>",
  b"()V", false,
)

///|
/// Creates an instance of `Builder`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ArcLine.Builder#Builder()>
pub fn LayoutElementBuilders_ArcLine_Builder::new() -> LayoutElementBuilders_ArcLine_Builder {
  let made = m_layout_element_builders_arc_line_builder__new.invoke_new_0()
  match made {
    Some(obj) => LayoutElementBuilders_ArcLine_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_ArcLine_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_layout_element_builders_arc_line_builder__set_arc_direction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ArcLine$Builder", b"setArcDirection",
  b"(Landroidx/wear/protolayout/LayoutElementBuilders$ArcDirectionProp;)Landroidx/wear/protolayout/LayoutElementBuilders$ArcLine$Builder;",
  false,
)

///|
/// Sets the direction in which this line is drawn.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ArcLine.Builder#setArcDirection(androidx.wear.protolayout.LayoutElementBuilders.ArcDirectionProp)>
pub fn[T : IsLayoutElementBuilders_ArcDirectionProp] LayoutElementBuilders_ArcLine_Builder::set_arc_direction(
  self : LayoutElementBuilders_ArcLine_Builder,
  arc_direction : T,
) -> LayoutElementBuilders_ArcLine_Builder {
  let value = m_layout_element_builders_arc_line_builder__set_arc_direction.invoke_obj_obj(
    self.0,
    arc_direction.as_layout_element_builders_arc_direction_prop().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_ArcLine_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_ArcLine_Builder::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_arc_line_builder__set_arc_direction_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ArcLine$Builder", b"setArcDirection",
  b"(I)Landroidx/wear/protolayout/LayoutElementBuilders$ArcLine$Builder;", false,
)

///|
/// Sets the direction in which this line is drawn.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ArcLine.Builder#setArcDirection(int)>
pub fn LayoutElementBuilders_ArcLine_Builder::set_arc_direction_int(
  self : LayoutElementBuilders_ArcLine_Builder,
  arc_direction : Int32,
) -> LayoutElementBuilders_ArcLine_Builder {
  let value = m_layout_element_builders_arc_line_builder__set_arc_direction_int.invoke_obj_i32(
    self.0,
    arc_direction,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_ArcLine_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_ArcLine_Builder::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_arc_line_builder__set_brush : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ArcLine$Builder", b"setBrush",
  b"(Landroidx/wear/protolayout/ColorBuilders$Brush;)Landroidx/wear/protolayout/LayoutElementBuilders$ArcLine$Builder;",
  false,
)

///|
/// Sets a brush used to draw this line.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ArcLine.Builder#setBrush(androidx.wear.protolayout.ColorBuilders.Brush)>
pub fn[T : IsColorBuilders_Brush] LayoutElementBuilders_ArcLine_Builder::set_brush(
  self : LayoutElementBuilders_ArcLine_Builder,
  brush : T,
) -> LayoutElementBuilders_ArcLine_Builder {
  let value = m_layout_element_builders_arc_line_builder__set_brush.invoke_obj_obj(
    self.0,
    brush.as_color_builders_brush().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_ArcLine_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_ArcLine_Builder::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_arc_line_builder__set_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ArcLine$Builder", b"setColor",
  b"(Landroidx/wear/protolayout/ColorBuilders$ColorProp;)Landroidx/wear/protolayout/LayoutElementBuilders$ArcLine$Builder;",
  false,
)

///|
/// Sets the color of this line.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ArcLine.Builder#setColor(androidx.wear.protolayout.ColorBuilders.ColorProp)>
pub fn[T : IsColorBuilders_ColorProp] LayoutElementBuilders_ArcLine_Builder::set_color(
  self : LayoutElementBuilders_ArcLine_Builder,
  color : T,
) -> LayoutElementBuilders_ArcLine_Builder {
  let value = m_layout_element_builders_arc_line_builder__set_color.invoke_obj_obj(
    self.0,
    color.as_color_builders_color_prop().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_ArcLine_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_ArcLine_Builder::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_arc_line_builder__set_layout_constraints_for_dynamic_length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ArcLine$Builder", b"setLayoutConstraintsForDynamicLength",
  b"(Landroidx/wear/protolayout/DimensionBuilders$AngularLayoutConstraint;)Landroidx/wear/protolayout/LayoutElementBuilders$ArcLine$Builder;",
  false,
)

///|
/// Sets the bounding constraints for the layout affected by the dynamic value from `#setLength(DegreesProp)`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ArcLine.Builder#setLayoutConstraintsForDynamicLength(androidx.wear.protolayout.DimensionBuilders.AngularLayoutConstraint)>
pub fn[T : IsDimensionBuilders_AngularLayoutConstraint] LayoutElementBuilders_ArcLine_Builder::set_layout_constraints_for_dynamic_length(
  self : LayoutElementBuilders_ArcLine_Builder,
  angular_layout_constraint : T,
) -> LayoutElementBuilders_ArcLine_Builder {
  let value = m_layout_element_builders_arc_line_builder__set_layout_constraints_for_dynamic_length.invoke_obj_obj(
    self.0,
    angular_layout_constraint
    .as_dimension_builders_angular_layout_constraint()
    .as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_ArcLine_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_ArcLine_Builder::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_arc_line_builder__set_length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ArcLine$Builder", b"setLength",
  b"(Landroidx/wear/protolayout/DimensionBuilders$DegreesProp;)Landroidx/wear/protolayout/LayoutElementBuilders$ArcLine$Builder;",
  false,
)

///|
/// Sets the length of this line, in degrees.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ArcLine.Builder#setLength(androidx.wear.protolayout.DimensionBuilders.DegreesProp)>
pub fn[T : IsDimensionBuilders_DegreesProp] LayoutElementBuilders_ArcLine_Builder::set_length(
  self : LayoutElementBuilders_ArcLine_Builder,
  length : T,
) -> LayoutElementBuilders_ArcLine_Builder {
  let value = m_layout_element_builders_arc_line_builder__set_length.invoke_obj_obj(
    self.0,
    length.as_dimension_builders_degrees_prop().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_ArcLine_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_ArcLine_Builder::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_arc_line_builder__set_modifiers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ArcLine$Builder", b"setModifiers",
  b"(Landroidx/wear/protolayout/ModifiersBuilders$ArcModifiers;)Landroidx/wear/protolayout/LayoutElementBuilders$ArcLine$Builder;",
  false,
)

///|
/// Sets `androidx.wear.protolayout.ModifiersBuilders.Modifiers` for this element.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ArcLine.Builder#setModifiers(androidx.wear.protolayout.ModifiersBuilders.ArcModifiers)>
pub fn[T : IsModifiersBuilders_ArcModifiers] LayoutElementBuilders_ArcLine_Builder::set_modifiers(
  self : LayoutElementBuilders_ArcLine_Builder,
  modifiers : T,
) -> LayoutElementBuilders_ArcLine_Builder {
  let value = m_layout_element_builders_arc_line_builder__set_modifiers.invoke_obj_obj(
    self.0,
    modifiers.as_modifiers_builders_arc_modifiers().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_ArcLine_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_ArcLine_Builder::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_arc_line_builder__set_stroke_cap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ArcLine$Builder", b"setStrokeCap",
  b"(Landroidx/wear/protolayout/LayoutElementBuilders$StrokeCapProp;)Landroidx/wear/protolayout/LayoutElementBuilders$ArcLine$Builder;",
  false,
)

///|
/// Sets the line stroke cap.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ArcLine.Builder#setStrokeCap(androidx.wear.protolayout.LayoutElementBuilders.StrokeCapProp)>
pub fn[T : IsLayoutElementBuilders_StrokeCapProp] LayoutElementBuilders_ArcLine_Builder::set_stroke_cap(
  self : LayoutElementBuilders_ArcLine_Builder,
  stroke_cap : T,
) -> LayoutElementBuilders_ArcLine_Builder {
  let value = m_layout_element_builders_arc_line_builder__set_stroke_cap.invoke_obj_obj(
    self.0,
    stroke_cap.as_layout_element_builders_stroke_cap_prop().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_ArcLine_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_ArcLine_Builder::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_arc_line_builder__set_stroke_cap_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ArcLine$Builder", b"setStrokeCap",
  b"(I)Landroidx/wear/protolayout/LayoutElementBuilders$ArcLine$Builder;", false,
)

///|
/// Sets the line stroke cap.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ArcLine.Builder#setStrokeCap(int)>
pub fn LayoutElementBuilders_ArcLine_Builder::set_stroke_cap_int(
  self : LayoutElementBuilders_ArcLine_Builder,
  stroke_cap : Int32,
) -> LayoutElementBuilders_ArcLine_Builder {
  let value = m_layout_element_builders_arc_line_builder__set_stroke_cap_int.invoke_obj_i32(
    self.0,
    stroke_cap,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_ArcLine_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_ArcLine_Builder::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_arc_line_builder__set_thickness : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ArcLine$Builder", b"setThickness",
  b"(Landroidx/wear/protolayout/DimensionBuilders$DpProp;)Landroidx/wear/protolayout/LayoutElementBuilders$ArcLine$Builder;",
  false,
)

///|
/// Sets the thickness of this line.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ArcLine.Builder#setThickness(androidx.wear.protolayout.DimensionBuilders.DpProp)>
pub fn[T : IsDimensionBuilders_DpProp] LayoutElementBuilders_ArcLine_Builder::set_thickness(
  self : LayoutElementBuilders_ArcLine_Builder,
  thickness : T,
) -> LayoutElementBuilders_ArcLine_Builder {
  let value = m_layout_element_builders_arc_line_builder__set_thickness.invoke_obj_obj(
    self.0,
    thickness.as_dimension_builders_dp_prop().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_ArcLine_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_ArcLine_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] LayoutElementBuilders_ArcLine_Builder::cast(
  obj : T,
) -> LayoutElementBuilders_ArcLine_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
