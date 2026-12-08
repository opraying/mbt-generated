///|
/// Builder for `ArcLine`.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders.ArcLine.Builder>
/// java: androidx.wear.tiles.LayoutElementBuilders$ArcLine$Builder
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
  Some(b"androidx/wear/tiles/LayoutElementBuilders$ArcLine$Builder")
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
  b"androidx/wear/tiles/LayoutElementBuilders$ArcLine$Builder", b"build", b"()Landroidx/wear/tiles/LayoutElementBuilders$ArcLine;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders.ArcLine.Builder#build()>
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
  b"androidx/wear/tiles/LayoutElementBuilders$ArcLine$Builder", b"<init>", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders.ArcLine.Builder#Builder()>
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
let m_layout_element_builders_arc_line_builder__set_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/LayoutElementBuilders$ArcLine$Builder", b"setColor", b"(Landroidx/wear/tiles/ColorBuilders$ColorProp;)Landroidx/wear/tiles/LayoutElementBuilders$ArcLine$Builder;",
  false,
)

///|
/// Sets the color of this line.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders.ArcLine.Builder#setColor(androidx.wear.tiles.ColorBuilders.ColorProp)>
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
let m_layout_element_builders_arc_line_builder__set_length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/LayoutElementBuilders$ArcLine$Builder", b"setLength", b"(Landroidx/wear/tiles/DimensionBuilders$DegreesProp;)Landroidx/wear/tiles/LayoutElementBuilders$ArcLine$Builder;",
  false,
)

///|
/// Sets the length of this line, in degrees.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders.ArcLine.Builder#setLength(androidx.wear.tiles.DimensionBuilders.DegreesProp)>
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
  b"androidx/wear/tiles/LayoutElementBuilders$ArcLine$Builder", b"setModifiers",
  b"(Landroidx/wear/tiles/ModifiersBuilders$ArcModifiers;)Landroidx/wear/tiles/LayoutElementBuilders$ArcLine$Builder;",
  false,
)

///|
/// Sets `androidx.wear.tiles.ModifiersBuilders.Modifiers` for this element.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders.ArcLine.Builder#setModifiers(androidx.wear.tiles.ModifiersBuilders.ArcModifiers)>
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
let m_layout_element_builders_arc_line_builder__set_thickness : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/LayoutElementBuilders$ArcLine$Builder", b"setThickness",
  b"(Landroidx/wear/tiles/DimensionBuilders$DpProp;)Landroidx/wear/tiles/LayoutElementBuilders$ArcLine$Builder;",
  false,
)

///|
/// Sets the thickness of this line.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders.ArcLine.Builder#setThickness(androidx.wear.tiles.DimensionBuilders.DpProp)>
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
