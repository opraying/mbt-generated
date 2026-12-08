///|
/// Builder for `ArcSpacer`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ArcSpacer.Builder>
/// java: androidx.wear.protolayout.LayoutElementBuilders$ArcSpacer$Builder
pub struct LayoutElementBuilders_ArcSpacer_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_ArcSpacer_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_ArcSpacer_Builder with fn from_jobject(
  obj,
) {
  LayoutElementBuilders_ArcSpacer_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_ArcSpacer_Builder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/LayoutElementBuilders$ArcSpacer$Builder")
}

///|
pub impl Eq for LayoutElementBuilders_ArcSpacer_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementBuilders_ArcSpacer_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementBuilders_ArcSpacer_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementBuilders_ArcSpacer_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementBuilders_ArcSpacer_Builder with Eq::{equal, not_equal}

///|
pub extend LayoutElementBuilders_ArcSpacer_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend LayoutElementBuilders_ArcSpacer_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for LayoutElementBuilders_ArcSpacer_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LayoutElementBuilders_ArcSpacer_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementBuilders_ArcSpacer_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementBuilders_ArcSpacer_Builder {
  fn as_layout_element_builders_arc_spacer_builder(Self) -> LayoutElementBuilders_ArcSpacer_Builder
}

///|
pub impl IsLayoutElementBuilders_ArcSpacer_Builder for LayoutElementBuilders_ArcSpacer_Builder with fn as_layout_element_builders_arc_spacer_builder(
  self,
) {
  self
}

///|
pub extend LayoutElementBuilders_ArcSpacer_Builder with IsLayoutElementBuilders_ArcSpacer_Builder::{
  as_layout_element_builders_arc_spacer_builder,
}

///|
pub impl IsLayoutElementBuilders_ArcLayoutElement_Builder for LayoutElementBuilders_ArcSpacer_Builder with fn as_layout_element_builders_arc_layout_element_builder(
  self,
) {
  LayoutElementBuilders_ArcLayoutElement_Builder::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_ArcSpacer_Builder with IsLayoutElementBuilders_ArcLayoutElement_Builder::{
  as_layout_element_builders_arc_layout_element_builder,
}

///|
pub impl @JavaLang.IsObject for LayoutElementBuilders_ArcSpacer_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_ArcSpacer_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_layout_element_builders_arc_spacer_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ArcSpacer$Builder", b"build",
  b"()Landroidx/wear/protolayout/LayoutElementBuilders$ArcSpacer;", false,
)

///|
/// Builds an instance from accumulated values.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ArcSpacer.Builder#build()>
pub fn LayoutElementBuilders_ArcSpacer_Builder::build(
  self : LayoutElementBuilders_ArcSpacer_Builder,
) -> LayoutElementBuilders_ArcSpacer {
  let value = m_layout_element_builders_arc_spacer_builder__build.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_ArcSpacer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LayoutElementBuilders_ArcSpacer::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_arc_spacer_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ArcSpacer$Builder", b"<init>",
  b"()V", false,
)

///|
/// Creates an instance of `Builder`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ArcSpacer.Builder#Builder()>
pub fn LayoutElementBuilders_ArcSpacer_Builder::new() -> LayoutElementBuilders_ArcSpacer_Builder {
  let made = m_layout_element_builders_arc_spacer_builder__new.invoke_new_0()
  match made {
    Some(obj) => LayoutElementBuilders_ArcSpacer_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_ArcSpacer_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_layout_element_builders_arc_spacer_builder__set_length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ArcSpacer$Builder", b"setLength",
  b"(Landroidx/wear/protolayout/DimensionBuilders$DegreesProp;)Landroidx/wear/protolayout/LayoutElementBuilders$ArcSpacer$Builder;",
  false,
)

///|
/// Sets the length of this spacer, in degrees.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ArcSpacer.Builder#setLength(androidx.wear.protolayout.DimensionBuilders.DegreesProp)>
pub fn[T : IsDimensionBuilders_DegreesProp] LayoutElementBuilders_ArcSpacer_Builder::set_length(
  self : LayoutElementBuilders_ArcSpacer_Builder,
  length : T,
) -> LayoutElementBuilders_ArcSpacer_Builder {
  let value = m_layout_element_builders_arc_spacer_builder__set_length.invoke_obj_obj(
    self.0,
    length.as_dimension_builders_degrees_prop().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_ArcSpacer_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_ArcSpacer_Builder::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_arc_spacer_builder__set_modifiers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ArcSpacer$Builder", b"setModifiers",
  b"(Landroidx/wear/protolayout/ModifiersBuilders$ArcModifiers;)Landroidx/wear/protolayout/LayoutElementBuilders$ArcSpacer$Builder;",
  false,
)

///|
/// Sets `androidx.wear.protolayout.ModifiersBuilders.Modifiers` for this element.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ArcSpacer.Builder#setModifiers(androidx.wear.protolayout.ModifiersBuilders.ArcModifiers)>
pub fn[T : IsModifiersBuilders_ArcModifiers] LayoutElementBuilders_ArcSpacer_Builder::set_modifiers(
  self : LayoutElementBuilders_ArcSpacer_Builder,
  modifiers : T,
) -> LayoutElementBuilders_ArcSpacer_Builder {
  let value = m_layout_element_builders_arc_spacer_builder__set_modifiers.invoke_obj_obj(
    self.0,
    modifiers.as_modifiers_builders_arc_modifiers().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_ArcSpacer_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_ArcSpacer_Builder::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_arc_spacer_builder__set_thickness : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ArcSpacer$Builder", b"setThickness",
  b"(Landroidx/wear/protolayout/DimensionBuilders$DpProp;)Landroidx/wear/protolayout/LayoutElementBuilders$ArcSpacer$Builder;",
  false,
)

///|
/// Sets the thickness of this spacer, in DP.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ArcSpacer.Builder#setThickness(androidx.wear.protolayout.DimensionBuilders.DpProp)>
pub fn[T : IsDimensionBuilders_DpProp] LayoutElementBuilders_ArcSpacer_Builder::set_thickness(
  self : LayoutElementBuilders_ArcSpacer_Builder,
  thickness : T,
) -> LayoutElementBuilders_ArcSpacer_Builder {
  let value = m_layout_element_builders_arc_spacer_builder__set_thickness.invoke_obj_obj(
    self.0,
    thickness.as_dimension_builders_dp_prop().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_ArcSpacer_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_ArcSpacer_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] LayoutElementBuilders_ArcSpacer_Builder::cast(
  obj : T,
) -> LayoutElementBuilders_ArcSpacer_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
