///|
/// Builder for `VerticalAlignmentProp`
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.VerticalAlignmentProp.Builder>
/// java: androidx.wear.protolayout.LayoutElementBuilders$VerticalAlignmentProp$Builder
pub struct LayoutElementBuilders_VerticalAlignmentProp_Builder(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_VerticalAlignmentProp_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_VerticalAlignmentProp_Builder with fn from_jobject(
  obj,
) {
  LayoutElementBuilders_VerticalAlignmentProp_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_VerticalAlignmentProp_Builder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/LayoutElementBuilders$VerticalAlignmentProp$Builder",
  )
}

///|
pub impl Eq for LayoutElementBuilders_VerticalAlignmentProp_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementBuilders_VerticalAlignmentProp_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementBuilders_VerticalAlignmentProp_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementBuilders_VerticalAlignmentProp_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementBuilders_VerticalAlignmentProp_Builder with Eq::{
  equal,
  not_equal,
}

///|
pub extend LayoutElementBuilders_VerticalAlignmentProp_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend LayoutElementBuilders_VerticalAlignmentProp_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for LayoutElementBuilders_VerticalAlignmentProp_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LayoutElementBuilders_VerticalAlignmentProp_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementBuilders_VerticalAlignmentProp_Builder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsLayoutElementBuilders_VerticalAlignmentProp_Builder {
  fn as_layout_element_builders_vertical_alignment_prop_builder(Self) -> LayoutElementBuilders_VerticalAlignmentProp_Builder
}

///|
pub impl IsLayoutElementBuilders_VerticalAlignmentProp_Builder for LayoutElementBuilders_VerticalAlignmentProp_Builder with fn as_layout_element_builders_vertical_alignment_prop_builder(
  self,
) {
  self
}

///|
pub extend LayoutElementBuilders_VerticalAlignmentProp_Builder with IsLayoutElementBuilders_VerticalAlignmentProp_Builder::{
  as_layout_element_builders_vertical_alignment_prop_builder,
}

///|
pub impl @JavaLang.IsObject for LayoutElementBuilders_VerticalAlignmentProp_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_VerticalAlignmentProp_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_layout_element_builders_vertical_alignment_prop_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$VerticalAlignmentProp$Builder",
  b"build", b"()Landroidx/wear/protolayout/LayoutElementBuilders$VerticalAlignmentProp;",
  false,
)

///|
/// Builds an instance from accumulated values.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.VerticalAlignmentProp.Builder#build()>
pub fn LayoutElementBuilders_VerticalAlignmentProp_Builder::build(
  self : LayoutElementBuilders_VerticalAlignmentProp_Builder,
) -> LayoutElementBuilders_VerticalAlignmentProp {
  let value = m_layout_element_builders_vertical_alignment_prop_builder__build.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_VerticalAlignmentProp::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_VerticalAlignmentProp::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_vertical_alignment_prop_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$VerticalAlignmentProp$Builder",
  b"<init>", b"()V", false,
)

///|
/// Creates an instance of `Builder`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.VerticalAlignmentProp.Builder#Builder()>
pub fn LayoutElementBuilders_VerticalAlignmentProp_Builder::new() -> LayoutElementBuilders_VerticalAlignmentProp_Builder {
  let made = m_layout_element_builders_vertical_alignment_prop_builder__new.invoke_new_0()
  match made {
    Some(obj) =>
      LayoutElementBuilders_VerticalAlignmentProp_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_VerticalAlignmentProp_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_layout_element_builders_vertical_alignment_prop_builder__set_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$VerticalAlignmentProp$Builder",
  b"setValue", b"(I)Landroidx/wear/protolayout/LayoutElementBuilders$VerticalAlignmentProp$Builder;",
  false,
)

///|
/// Sets the value.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.VerticalAlignmentProp.Builder#setValue(int)>
pub fn LayoutElementBuilders_VerticalAlignmentProp_Builder::set_value(
  self : LayoutElementBuilders_VerticalAlignmentProp_Builder,
  value : Int32,
) -> LayoutElementBuilders_VerticalAlignmentProp_Builder {
  let value = m_layout_element_builders_vertical_alignment_prop_builder__set_value.invoke_obj_i32(
    self.0,
    value,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_VerticalAlignmentProp_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      LayoutElementBuilders_VerticalAlignmentProp_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] LayoutElementBuilders_VerticalAlignmentProp_Builder::cast(
  obj : T,
) -> LayoutElementBuilders_VerticalAlignmentProp_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
