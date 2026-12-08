///|
/// Contains visual parameters of a Custom Tab that may depend on the color scheme.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabColorSchemeParams>
/// java: androidx.browser.customtabs.CustomTabColorSchemeParams
pub struct CustomTabColorSchemeParams(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CustomTabColorSchemeParams with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CustomTabColorSchemeParams with fn from_jobject(
  obj,
) {
  CustomTabColorSchemeParams(obj)
}

///|
pub impl @JniRuntime.JavaObject for CustomTabColorSchemeParams with fn static_class_name() {
  Some(b"androidx/browser/customtabs/CustomTabColorSchemeParams")
}

///|
pub impl Eq for CustomTabColorSchemeParams with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CustomTabColorSchemeParams with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CustomTabColorSchemeParams with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CustomTabColorSchemeParams with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CustomTabColorSchemeParams with Eq::{equal, not_equal}

///|
pub extend CustomTabColorSchemeParams with Hash::{hash_combine, hash}

///|
pub extend CustomTabColorSchemeParams with Show::{output, to_string}

///|
pub impl @debug.Debug for CustomTabColorSchemeParams with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CustomTabColorSchemeParams",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CustomTabColorSchemeParams with @debug.Debug::{to_repr}

///|
pub(open) trait IsCustomTabColorSchemeParams {
  fn as_custom_tab_color_scheme_params(Self) -> CustomTabColorSchemeParams
}

///|
pub impl IsCustomTabColorSchemeParams for CustomTabColorSchemeParams with fn as_custom_tab_color_scheme_params(
  self,
) {
  self
}

///|
pub extend CustomTabColorSchemeParams with IsCustomTabColorSchemeParams::{
  as_custom_tab_color_scheme_params,
}

///|
pub impl @JavaLang.IsObject for CustomTabColorSchemeParams with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CustomTabColorSchemeParams with @JavaLang.IsObject::{as_object}

///|
let f_custom_tab_color_scheme_params__navigation_bar_color : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/browser/customtabs/CustomTabColorSchemeParams", b"navigationBarColor",
  b"Ljava/lang/Integer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabColorSchemeParams#navigationBarColor>
pub fn CustomTabColorSchemeParams::get_navigation_bar_color(
  self : CustomTabColorSchemeParams,
) -> @JavaLang.Integer? {
  match f_custom_tab_color_scheme_params__navigation_bar_color.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JavaLang.Integer::from_jobject(obj))
  }
}

///|
let f_custom_tab_color_scheme_params__navigation_bar_divider_color : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/browser/customtabs/CustomTabColorSchemeParams", b"navigationBarDividerColor",
  b"Ljava/lang/Integer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabColorSchemeParams#navigationBarDividerColor>
pub fn CustomTabColorSchemeParams::get_navigation_bar_divider_color(
  self : CustomTabColorSchemeParams,
) -> @JavaLang.Integer? {
  match
    f_custom_tab_color_scheme_params__navigation_bar_divider_color.get_obj(
      self.0,
    ) {
    None => None
    Some(obj) => Some(@JavaLang.Integer::from_jobject(obj))
  }
}

///|
let f_custom_tab_color_scheme_params__secondary_toolbar_color : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/browser/customtabs/CustomTabColorSchemeParams", b"secondaryToolbarColor",
  b"Ljava/lang/Integer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabColorSchemeParams#secondaryToolbarColor>
pub fn CustomTabColorSchemeParams::get_secondary_toolbar_color(
  self : CustomTabColorSchemeParams,
) -> @JavaLang.Integer? {
  match
    f_custom_tab_color_scheme_params__secondary_toolbar_color.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JavaLang.Integer::from_jobject(obj))
  }
}

///|
let f_custom_tab_color_scheme_params__toolbar_color : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/browser/customtabs/CustomTabColorSchemeParams", b"toolbarColor", b"Ljava/lang/Integer;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabColorSchemeParams#toolbarColor>
pub fn CustomTabColorSchemeParams::get_toolbar_color(
  self : CustomTabColorSchemeParams,
) -> @JavaLang.Integer? {
  match f_custom_tab_color_scheme_params__toolbar_color.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JavaLang.Integer::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] CustomTabColorSchemeParams::cast(
  obj : T,
) -> CustomTabColorSchemeParams? {
  @JniRuntime.cast(obj.as_jobject())
}
