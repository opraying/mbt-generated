///|
/// Builder for `MarqueeParameters`
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.MarqueeParameters.Builder>
/// java: androidx.wear.protolayout.LayoutElementBuilders$MarqueeParameters$Builder
pub struct LayoutElementBuilders_MarqueeParameters_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_MarqueeParameters_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_MarqueeParameters_Builder with fn from_jobject(
  obj,
) {
  LayoutElementBuilders_MarqueeParameters_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_MarqueeParameters_Builder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/LayoutElementBuilders$MarqueeParameters$Builder",
  )
}

///|
pub impl Eq for LayoutElementBuilders_MarqueeParameters_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementBuilders_MarqueeParameters_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementBuilders_MarqueeParameters_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementBuilders_MarqueeParameters_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementBuilders_MarqueeParameters_Builder with Eq::{
  equal,
  not_equal,
}

///|
pub extend LayoutElementBuilders_MarqueeParameters_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend LayoutElementBuilders_MarqueeParameters_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for LayoutElementBuilders_MarqueeParameters_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LayoutElementBuilders_MarqueeParameters_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementBuilders_MarqueeParameters_Builder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsLayoutElementBuilders_MarqueeParameters_Builder {
  fn as_layout_element_builders_marquee_parameters_builder(Self) -> LayoutElementBuilders_MarqueeParameters_Builder
}

///|
pub impl IsLayoutElementBuilders_MarqueeParameters_Builder for LayoutElementBuilders_MarqueeParameters_Builder with fn as_layout_element_builders_marquee_parameters_builder(
  self,
) {
  self
}

///|
pub extend LayoutElementBuilders_MarqueeParameters_Builder with IsLayoutElementBuilders_MarqueeParameters_Builder::{
  as_layout_element_builders_marquee_parameters_builder,
}

///|
pub impl @JavaLang.IsObject for LayoutElementBuilders_MarqueeParameters_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_MarqueeParameters_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_layout_element_builders_marquee_parameters_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$MarqueeParameters$Builder", b"<init>",
  b"()V", false,
)

///|
/// Creates an instance of `Builder`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.MarqueeParameters.Builder#Builder()>
pub fn LayoutElementBuilders_MarqueeParameters_Builder::new() -> LayoutElementBuilders_MarqueeParameters_Builder {
  let made = m_layout_element_builders_marquee_parameters_builder__new.invoke_new_0()
  match made {
    Some(obj) =>
      LayoutElementBuilders_MarqueeParameters_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_MarqueeParameters_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_layout_element_builders_marquee_parameters_builder__set_iterations : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$MarqueeParameters$Builder", b"setIterations",
  b"(I)Landroidx/wear/protolayout/LayoutElementBuilders$MarqueeParameters$Builder;",
  false,
)

///|
/// Sets the number of times to repeat the Marquee animation.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.MarqueeParameters.Builder#setIterations(int)>
pub fn LayoutElementBuilders_MarqueeParameters_Builder::set_iterations(
  self : LayoutElementBuilders_MarqueeParameters_Builder,
  iterations : Int32,
) -> LayoutElementBuilders_MarqueeParameters_Builder {
  let value = m_layout_element_builders_marquee_parameters_builder__set_iterations.invoke_obj_i32(
    self.0,
    iterations,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_MarqueeParameters_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      LayoutElementBuilders_MarqueeParameters_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] LayoutElementBuilders_MarqueeParameters_Builder::cast(
  obj : T,
) -> LayoutElementBuilders_MarqueeParameters_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
