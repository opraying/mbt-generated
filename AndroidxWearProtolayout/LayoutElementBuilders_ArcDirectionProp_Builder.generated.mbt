///|
/// Builder for `ArcDirectionProp`
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ArcDirectionProp.Builder>
/// java: androidx.wear.protolayout.LayoutElementBuilders$ArcDirectionProp$Builder
pub struct LayoutElementBuilders_ArcDirectionProp_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_ArcDirectionProp_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_ArcDirectionProp_Builder with fn from_jobject(
  obj,
) {
  LayoutElementBuilders_ArcDirectionProp_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_ArcDirectionProp_Builder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/LayoutElementBuilders$ArcDirectionProp$Builder",
  )
}

///|
pub impl Eq for LayoutElementBuilders_ArcDirectionProp_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementBuilders_ArcDirectionProp_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementBuilders_ArcDirectionProp_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementBuilders_ArcDirectionProp_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementBuilders_ArcDirectionProp_Builder with Eq::{
  equal,
  not_equal,
}

///|
pub extend LayoutElementBuilders_ArcDirectionProp_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend LayoutElementBuilders_ArcDirectionProp_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for LayoutElementBuilders_ArcDirectionProp_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LayoutElementBuilders_ArcDirectionProp_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementBuilders_ArcDirectionProp_Builder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsLayoutElementBuilders_ArcDirectionProp_Builder {
  fn as_layout_element_builders_arc_direction_prop_builder(Self) -> LayoutElementBuilders_ArcDirectionProp_Builder
}

///|
pub impl IsLayoutElementBuilders_ArcDirectionProp_Builder for LayoutElementBuilders_ArcDirectionProp_Builder with fn as_layout_element_builders_arc_direction_prop_builder(
  self,
) {
  self
}

///|
pub extend LayoutElementBuilders_ArcDirectionProp_Builder with IsLayoutElementBuilders_ArcDirectionProp_Builder::{
  as_layout_element_builders_arc_direction_prop_builder,
}

///|
pub impl @JavaLang.IsObject for LayoutElementBuilders_ArcDirectionProp_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_ArcDirectionProp_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_layout_element_builders_arc_direction_prop_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ArcDirectionProp$Builder", b"build",
  b"()Landroidx/wear/protolayout/LayoutElementBuilders$ArcDirectionProp;", false,
)

///|
/// Builds an instance from accumulated values.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ArcDirectionProp.Builder#build()>
pub fn LayoutElementBuilders_ArcDirectionProp_Builder::build(
  self : LayoutElementBuilders_ArcDirectionProp_Builder,
) -> LayoutElementBuilders_ArcDirectionProp {
  let value = m_layout_element_builders_arc_direction_prop_builder__build.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_ArcDirectionProp::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_ArcDirectionProp::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_arc_direction_prop_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ArcDirectionProp$Builder", b"<init>",
  b"(I)V", false,
)

///|
/// Creates an instance of `Builder` from the given value.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ArcDirectionProp.Builder#Builder(int)>
pub fn LayoutElementBuilders_ArcDirectionProp_Builder::new(
  value : Int32,
) -> LayoutElementBuilders_ArcDirectionProp_Builder {
  let made = m_layout_element_builders_arc_direction_prop_builder__new.invoke_new_i32(
    value,
  )
  match made {
    Some(obj) =>
      LayoutElementBuilders_ArcDirectionProp_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_ArcDirectionProp_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] LayoutElementBuilders_ArcDirectionProp_Builder::cast(
  obj : T,
) -> LayoutElementBuilders_ArcDirectionProp_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
