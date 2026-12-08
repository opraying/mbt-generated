///|
/// Builder for `Arc`.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders.Arc.Builder>
/// java: androidx.wear.tiles.LayoutElementBuilders$Arc$Builder
pub struct LayoutElementBuilders_Arc_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_Arc_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_Arc_Builder with fn from_jobject(
  obj,
) {
  LayoutElementBuilders_Arc_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_Arc_Builder with fn static_class_name() {
  Some(b"androidx/wear/tiles/LayoutElementBuilders$Arc$Builder")
}

///|
pub impl Eq for LayoutElementBuilders_Arc_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementBuilders_Arc_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementBuilders_Arc_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementBuilders_Arc_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementBuilders_Arc_Builder with Eq::{equal, not_equal}

///|
pub extend LayoutElementBuilders_Arc_Builder with Hash::{hash_combine, hash}

///|
pub extend LayoutElementBuilders_Arc_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutElementBuilders_Arc_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LayoutElementBuilders_Arc_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementBuilders_Arc_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementBuilders_Arc_Builder {
  fn as_layout_element_builders_arc_builder(Self) -> LayoutElementBuilders_Arc_Builder
}

///|
pub impl IsLayoutElementBuilders_Arc_Builder for LayoutElementBuilders_Arc_Builder with fn as_layout_element_builders_arc_builder(
  self,
) {
  self
}

///|
pub extend LayoutElementBuilders_Arc_Builder with IsLayoutElementBuilders_Arc_Builder::{
  as_layout_element_builders_arc_builder,
}

///|
pub impl IsLayoutElementBuilders_LayoutElement_Builder for LayoutElementBuilders_Arc_Builder with fn as_layout_element_builders_layout_element_builder(
  self,
) {
  LayoutElementBuilders_LayoutElement_Builder::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_Arc_Builder with IsLayoutElementBuilders_LayoutElement_Builder::{
  as_layout_element_builders_layout_element_builder,
}

///|
pub impl @JavaLang.IsObject for LayoutElementBuilders_Arc_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_Arc_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_layout_element_builders_arc_builder__add_content : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/LayoutElementBuilders$Arc$Builder", b"addContent", b"(Landroidx/wear/tiles/LayoutElementBuilders$ArcLayoutElement;)Landroidx/wear/tiles/LayoutElementBuilders$Arc$Builder;",
  false,
)

///|
/// Adds one item to contents of this container.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders.Arc.Builder#addContent(androidx.wear.tiles.LayoutElementBuilders.ArcLayoutElement)>
pub fn[T : IsLayoutElementBuilders_ArcLayoutElement] LayoutElementBuilders_Arc_Builder::add_content(
  self : LayoutElementBuilders_Arc_Builder,
  content : T,
) -> LayoutElementBuilders_Arc_Builder {
  let value = m_layout_element_builders_arc_builder__add_content.invoke_obj_obj(
    self.0,
    content.as_layout_element_builders_arc_layout_element().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_Arc_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LayoutElementBuilders_Arc_Builder::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_arc_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/LayoutElementBuilders$Arc$Builder", b"build", b"()Landroidx/wear/tiles/LayoutElementBuilders$Arc;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders.Arc.Builder#build()>
pub fn LayoutElementBuilders_Arc_Builder::build(
  self : LayoutElementBuilders_Arc_Builder,
) -> LayoutElementBuilders_Arc {
  let value = m_layout_element_builders_arc_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_Arc::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LayoutElementBuilders_Arc::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_arc_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/LayoutElementBuilders$Arc$Builder", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders.Arc.Builder#Builder()>
pub fn LayoutElementBuilders_Arc_Builder::new() -> LayoutElementBuilders_Arc_Builder {
  let made = m_layout_element_builders_arc_builder__new.invoke_new_0()
  match made {
    Some(obj) => LayoutElementBuilders_Arc_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_Arc_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_layout_element_builders_arc_builder__set_anchor_angle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/LayoutElementBuilders$Arc$Builder", b"setAnchorAngle", b"(Landroidx/wear/tiles/DimensionBuilders$DegreesProp;)Landroidx/wear/tiles/LayoutElementBuilders$Arc$Builder;",
  false,
)

///|
/// Sets the angle for the anchor, used with anchor_type to determine where to draw children.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders.Arc.Builder#setAnchorAngle(androidx.wear.tiles.DimensionBuilders.DegreesProp)>
pub fn[T : IsDimensionBuilders_DegreesProp] LayoutElementBuilders_Arc_Builder::set_anchor_angle(
  self : LayoutElementBuilders_Arc_Builder,
  anchor_angle : T,
) -> LayoutElementBuilders_Arc_Builder {
  let value = m_layout_element_builders_arc_builder__set_anchor_angle.invoke_obj_obj(
    self.0,
    anchor_angle.as_dimension_builders_degrees_prop().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_Arc_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LayoutElementBuilders_Arc_Builder::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_arc_builder__set_anchor_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/LayoutElementBuilders$Arc$Builder", b"setAnchorType", b"(Landroidx/wear/tiles/LayoutElementBuilders$ArcAnchorTypeProp;)Landroidx/wear/tiles/LayoutElementBuilders$Arc$Builder;",
  false,
)

///|
/// Sets how to align the contents of this container relative to anchor_angle.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders.Arc.Builder#setAnchorType(androidx.wear.tiles.LayoutElementBuilders.ArcAnchorTypeProp)>
pub fn[T : IsLayoutElementBuilders_ArcAnchorTypeProp] LayoutElementBuilders_Arc_Builder::set_anchor_type(
  self : LayoutElementBuilders_Arc_Builder,
  anchor_type : T,
) -> LayoutElementBuilders_Arc_Builder {
  let value = m_layout_element_builders_arc_builder__set_anchor_type.invoke_obj_obj(
    self.0,
    anchor_type.as_layout_element_builders_arc_anchor_type_prop().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_Arc_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LayoutElementBuilders_Arc_Builder::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_arc_builder__set_anchor_type_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/LayoutElementBuilders$Arc$Builder", b"setAnchorType", b"(I)Landroidx/wear/tiles/LayoutElementBuilders$Arc$Builder;",
  false,
)

///|
/// Sets how to align the contents of this container relative to anchor_angle.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders.Arc.Builder#setAnchorType(int)>
pub fn LayoutElementBuilders_Arc_Builder::set_anchor_type_int(
  self : LayoutElementBuilders_Arc_Builder,
  anchor_type : Int32,
) -> LayoutElementBuilders_Arc_Builder {
  let value = m_layout_element_builders_arc_builder__set_anchor_type_int.invoke_obj_i32(
    self.0,
    anchor_type,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_Arc_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LayoutElementBuilders_Arc_Builder::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_arc_builder__set_modifiers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/LayoutElementBuilders$Arc$Builder", b"setModifiers", b"(Landroidx/wear/tiles/ModifiersBuilders$Modifiers;)Landroidx/wear/tiles/LayoutElementBuilders$Arc$Builder;",
  false,
)

///|
/// Sets `androidx.wear.tiles.ModifiersBuilders.Modifiers` for this element.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders.Arc.Builder#setModifiers(androidx.wear.tiles.ModifiersBuilders.Modifiers)>
pub fn[T : IsModifiersBuilders_Modifiers] LayoutElementBuilders_Arc_Builder::set_modifiers(
  self : LayoutElementBuilders_Arc_Builder,
  modifiers : T,
) -> LayoutElementBuilders_Arc_Builder {
  let value = m_layout_element_builders_arc_builder__set_modifiers.invoke_obj_obj(
    self.0,
    modifiers.as_modifiers_builders_modifiers().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_Arc_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LayoutElementBuilders_Arc_Builder::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_arc_builder__set_vertical_align : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/LayoutElementBuilders$Arc$Builder", b"setVerticalAlign",
  b"(Landroidx/wear/tiles/LayoutElementBuilders$VerticalAlignmentProp;)Landroidx/wear/tiles/LayoutElementBuilders$Arc$Builder;",
  false,
)

///|
/// Sets vertical alignment of elements within the arc.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders.Arc.Builder#setVerticalAlign(androidx.wear.tiles.LayoutElementBuilders.VerticalAlignmentProp)>
pub fn[T : IsLayoutElementBuilders_VerticalAlignmentProp] LayoutElementBuilders_Arc_Builder::set_vertical_align(
  self : LayoutElementBuilders_Arc_Builder,
  vertical_align : T,
) -> LayoutElementBuilders_Arc_Builder {
  let value = m_layout_element_builders_arc_builder__set_vertical_align.invoke_obj_obj(
    self.0,
    vertical_align
    .as_layout_element_builders_vertical_alignment_prop()
    .as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_Arc_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LayoutElementBuilders_Arc_Builder::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_arc_builder__set_vertical_align_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/LayoutElementBuilders$Arc$Builder", b"setVerticalAlign",
  b"(I)Landroidx/wear/tiles/LayoutElementBuilders$Arc$Builder;", false,
)

///|
/// Sets vertical alignment of elements within the arc.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders.Arc.Builder#setVerticalAlign(int)>
pub fn LayoutElementBuilders_Arc_Builder::set_vertical_align_int(
  self : LayoutElementBuilders_Arc_Builder,
  vertical_align : Int32,
) -> LayoutElementBuilders_Arc_Builder {
  let value = m_layout_element_builders_arc_builder__set_vertical_align_int.invoke_obj_i32(
    self.0,
    vertical_align,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_Arc_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LayoutElementBuilders_Arc_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] LayoutElementBuilders_Arc_Builder::cast(
  obj : T,
) -> LayoutElementBuilders_Arc_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
