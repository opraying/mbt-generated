///|
/// Builder for `FontFeatureSetting`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.FontFeatureSetting.Builder>
/// java: androidx.wear.protolayout.LayoutElementBuilders$FontFeatureSetting$Builder
pub struct LayoutElementBuilders_FontFeatureSetting_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_FontFeatureSetting_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_FontFeatureSetting_Builder with fn from_jobject(
  obj,
) {
  LayoutElementBuilders_FontFeatureSetting_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_FontFeatureSetting_Builder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/LayoutElementBuilders$FontFeatureSetting$Builder",
  )
}

///|
pub impl Eq for LayoutElementBuilders_FontFeatureSetting_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementBuilders_FontFeatureSetting_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementBuilders_FontFeatureSetting_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementBuilders_FontFeatureSetting_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementBuilders_FontFeatureSetting_Builder with Eq::{
  equal,
  not_equal,
}

///|
pub extend LayoutElementBuilders_FontFeatureSetting_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend LayoutElementBuilders_FontFeatureSetting_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for LayoutElementBuilders_FontFeatureSetting_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LayoutElementBuilders_FontFeatureSetting_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementBuilders_FontFeatureSetting_Builder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsLayoutElementBuilders_FontFeatureSetting_Builder {
  fn as_layout_element_builders_font_feature_setting_builder(Self) -> LayoutElementBuilders_FontFeatureSetting_Builder
}

///|
pub impl IsLayoutElementBuilders_FontFeatureSetting_Builder for LayoutElementBuilders_FontFeatureSetting_Builder with fn as_layout_element_builders_font_feature_setting_builder(
  self,
) {
  self
}

///|
pub extend LayoutElementBuilders_FontFeatureSetting_Builder with IsLayoutElementBuilders_FontFeatureSetting_Builder::{
  as_layout_element_builders_font_feature_setting_builder,
}

///|
pub impl IsLayoutElementBuilders_FontSetting_Builder for LayoutElementBuilders_FontFeatureSetting_Builder with fn as_layout_element_builders_font_setting_builder(
  self,
) {
  LayoutElementBuilders_FontSetting_Builder::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_FontFeatureSetting_Builder with IsLayoutElementBuilders_FontSetting_Builder::{
  as_layout_element_builders_font_setting_builder,
}

///|
pub impl @JavaLang.IsObject for LayoutElementBuilders_FontFeatureSetting_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_FontFeatureSetting_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_layout_element_builders_font_feature_setting_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$FontFeatureSetting$Builder",
  b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Creates an instance of `Builder`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.FontFeatureSetting.Builder#Builder(java.lang.String)>
pub fn LayoutElementBuilders_FontFeatureSetting_Builder::new(
  tag : String,
) -> LayoutElementBuilders_FontFeatureSetting_Builder {
  let args = m_layout_element_builders_font_feature_setting_builder__new.borrow_args(
    1,
  )
  args.set_string(0, tag)
  let made = m_layout_element_builders_font_feature_setting_builder__new.invoke_new(
    args,
  )
  args.drop_locals()
  m_layout_element_builders_font_feature_setting_builder__new.release_args()
  match made {
    Some(obj) =>
      LayoutElementBuilders_FontFeatureSetting_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_FontFeatureSetting_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] LayoutElementBuilders_FontFeatureSetting_Builder::cast(
  obj : T,
) -> LayoutElementBuilders_FontFeatureSetting_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
