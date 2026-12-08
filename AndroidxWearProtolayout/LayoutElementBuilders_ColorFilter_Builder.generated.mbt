///|
/// Builder for `ColorFilter`
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ColorFilter.Builder>
/// java: androidx.wear.protolayout.LayoutElementBuilders$ColorFilter$Builder
pub struct LayoutElementBuilders_ColorFilter_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_ColorFilter_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_ColorFilter_Builder with fn from_jobject(
  obj,
) {
  LayoutElementBuilders_ColorFilter_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_ColorFilter_Builder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/LayoutElementBuilders$ColorFilter$Builder")
}

///|
pub impl Eq for LayoutElementBuilders_ColorFilter_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementBuilders_ColorFilter_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementBuilders_ColorFilter_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementBuilders_ColorFilter_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementBuilders_ColorFilter_Builder with Eq::{equal, not_equal}

///|
pub extend LayoutElementBuilders_ColorFilter_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend LayoutElementBuilders_ColorFilter_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for LayoutElementBuilders_ColorFilter_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LayoutElementBuilders_ColorFilter_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementBuilders_ColorFilter_Builder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsLayoutElementBuilders_ColorFilter_Builder {
  fn as_layout_element_builders_color_filter_builder(Self) -> LayoutElementBuilders_ColorFilter_Builder
}

///|
pub impl IsLayoutElementBuilders_ColorFilter_Builder for LayoutElementBuilders_ColorFilter_Builder with fn as_layout_element_builders_color_filter_builder(
  self,
) {
  self
}

///|
pub extend LayoutElementBuilders_ColorFilter_Builder with IsLayoutElementBuilders_ColorFilter_Builder::{
  as_layout_element_builders_color_filter_builder,
}

///|
pub impl @JavaLang.IsObject for LayoutElementBuilders_ColorFilter_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_ColorFilter_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_layout_element_builders_color_filter_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ColorFilter$Builder", b"build",
  b"()Landroidx/wear/protolayout/LayoutElementBuilders$ColorFilter;", false,
)

///|
/// Builds an instance from accumulated values.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ColorFilter.Builder#build()>
pub fn LayoutElementBuilders_ColorFilter_Builder::build(
  self : LayoutElementBuilders_ColorFilter_Builder,
) -> LayoutElementBuilders_ColorFilter {
  let value = m_layout_element_builders_color_filter_builder__build.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_ColorFilter::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LayoutElementBuilders_ColorFilter::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_color_filter_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ColorFilter$Builder", b"<init>",
  b"()V", false,
)

///|
/// Creates an instance of `Builder`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ColorFilter.Builder#Builder()>
pub fn LayoutElementBuilders_ColorFilter_Builder::new() -> LayoutElementBuilders_ColorFilter_Builder {
  let made = m_layout_element_builders_color_filter_builder__new.invoke_new_0()
  match made {
    Some(obj) => LayoutElementBuilders_ColorFilter_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_ColorFilter_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_layout_element_builders_color_filter_builder__set_tint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ColorFilter$Builder", b"setTint",
  b"(Landroidx/wear/protolayout/ColorBuilders$ColorProp;)Landroidx/wear/protolayout/LayoutElementBuilders$ColorFilter$Builder;",
  false,
)

///|
/// Sets the tint color to use.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ColorFilter.Builder#setTint(androidx.wear.protolayout.ColorBuilders.ColorProp)>
pub fn[T : IsColorBuilders_ColorProp] LayoutElementBuilders_ColorFilter_Builder::set_tint(
  self : LayoutElementBuilders_ColorFilter_Builder,
  tint : T,
) -> LayoutElementBuilders_ColorFilter_Builder {
  let value = m_layout_element_builders_color_filter_builder__set_tint.invoke_obj_obj(
    self.0,
    tint.as_color_builders_color_prop().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_ColorFilter_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_ColorFilter_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] LayoutElementBuilders_ColorFilter_Builder::cast(
  obj : T,
) -> LayoutElementBuilders_ColorFilter_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
