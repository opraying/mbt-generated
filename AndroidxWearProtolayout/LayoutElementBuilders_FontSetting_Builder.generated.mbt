///|
/// Builder to create `FontSetting` objects.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.FontSetting.Builder>
/// java: androidx.wear.protolayout.LayoutElementBuilders$FontSetting$Builder
pub struct LayoutElementBuilders_FontSetting_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_FontSetting_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_FontSetting_Builder with fn from_jobject(
  obj,
) {
  LayoutElementBuilders_FontSetting_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_FontSetting_Builder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/LayoutElementBuilders$FontSetting$Builder")
}

///|
pub impl Eq for LayoutElementBuilders_FontSetting_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementBuilders_FontSetting_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementBuilders_FontSetting_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementBuilders_FontSetting_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementBuilders_FontSetting_Builder with Eq::{equal, not_equal}

///|
pub extend LayoutElementBuilders_FontSetting_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend LayoutElementBuilders_FontSetting_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for LayoutElementBuilders_FontSetting_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LayoutElementBuilders_FontSetting_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementBuilders_FontSetting_Builder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsLayoutElementBuilders_FontSetting_Builder {
  fn as_layout_element_builders_font_setting_builder(Self) -> LayoutElementBuilders_FontSetting_Builder
}

///|
pub impl IsLayoutElementBuilders_FontSetting_Builder for LayoutElementBuilders_FontSetting_Builder with fn as_layout_element_builders_font_setting_builder(
  self,
) {
  self
}

///|
pub extend LayoutElementBuilders_FontSetting_Builder with IsLayoutElementBuilders_FontSetting_Builder::{
  as_layout_element_builders_font_setting_builder,
}

///|
pub impl @JavaLang.IsObject for LayoutElementBuilders_FontSetting_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_FontSetting_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_layout_element_builders_font_setting_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$FontSetting$Builder", b"build",
  b"()Landroidx/wear/protolayout/LayoutElementBuilders$FontSetting;", false,
)

///|
/// Builds an instance with values accumulated in this Builder.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.FontSetting.Builder#build()>
pub fn LayoutElementBuilders_FontSetting_Builder::build(
  self : LayoutElementBuilders_FontSetting_Builder,
) -> LayoutElementBuilders_FontSetting {
  let value = m_layout_element_builders_font_setting_builder__build.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_FontSetting::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LayoutElementBuilders_FontSetting::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] LayoutElementBuilders_FontSetting_Builder::cast(
  obj : T,
) -> LayoutElementBuilders_FontSetting_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.wear.protolayout.LayoutElementBuilders$FontSetting$Builder.build`.
pub fn LayoutElementBuilders_FontSetting_Builder::implement(
  build : () -> LayoutElementBuilders_FontSetting raise?,
) -> LayoutElementBuilders_FontSetting_Builder raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/wear/protolayout/LayoutElementBuilders$FontSetting$Builder"],
    (__sig, _args) => {
      if __sig ==
        "build()Landroidx/wear/protolayout/LayoutElementBuilders$FontSetting;" {
        Some(build().as_jobject())
      } else {
        None
      }
    },
  )
  LayoutElementBuilders_FontSetting_Builder::from_jobject(__proxy)
}
