///|
/// Builder class for `CustomTabColorSchemeParams` objects.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabColorSchemeParams.Builder>
/// java: androidx.browser.customtabs.CustomTabColorSchemeParams$Builder
pub struct CustomTabColorSchemeParams_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CustomTabColorSchemeParams_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CustomTabColorSchemeParams_Builder with fn from_jobject(
  obj,
) {
  CustomTabColorSchemeParams_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for CustomTabColorSchemeParams_Builder with fn static_class_name() {
  Some(b"androidx/browser/customtabs/CustomTabColorSchemeParams$Builder")
}

///|
pub impl Eq for CustomTabColorSchemeParams_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CustomTabColorSchemeParams_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CustomTabColorSchemeParams_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CustomTabColorSchemeParams_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CustomTabColorSchemeParams_Builder with Eq::{equal, not_equal}

///|
pub extend CustomTabColorSchemeParams_Builder with Hash::{hash_combine, hash}

///|
pub extend CustomTabColorSchemeParams_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for CustomTabColorSchemeParams_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "CustomTabColorSchemeParams_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CustomTabColorSchemeParams_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsCustomTabColorSchemeParams_Builder {
  fn as_custom_tab_color_scheme_params_builder(Self) -> CustomTabColorSchemeParams_Builder
}

///|
pub impl IsCustomTabColorSchemeParams_Builder for CustomTabColorSchemeParams_Builder with fn as_custom_tab_color_scheme_params_builder(
  self,
) {
  self
}

///|
pub extend CustomTabColorSchemeParams_Builder with IsCustomTabColorSchemeParams_Builder::{
  as_custom_tab_color_scheme_params_builder,
}

///|
pub impl @JavaLang.IsObject for CustomTabColorSchemeParams_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CustomTabColorSchemeParams_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_custom_tab_color_scheme_params_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabColorSchemeParams$Builder", b"build", b"()Landroidx/browser/customtabs/CustomTabColorSchemeParams;",
  false,
)

///|
/// Combines all the options that have been into a `CustomTabColorSchemeParams` object.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabColorSchemeParams.Builder#build()>
pub fn CustomTabColorSchemeParams_Builder::build(
  self : CustomTabColorSchemeParams_Builder,
) -> CustomTabColorSchemeParams {
  let value = m_custom_tab_color_scheme_params_builder__build.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      CustomTabColorSchemeParams::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CustomTabColorSchemeParams::from_jobject(obj)
  }
}

///|
let m_custom_tab_color_scheme_params_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabColorSchemeParams$Builder", b"<init>", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabColorSchemeParams.Builder#Builder()>
pub fn CustomTabColorSchemeParams_Builder::new() -> CustomTabColorSchemeParams_Builder {
  let made = m_custom_tab_color_scheme_params_builder__new.invoke_new_0()
  match made {
    Some(obj) => CustomTabColorSchemeParams_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CustomTabColorSchemeParams_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_custom_tab_color_scheme_params_builder__set_navigation_bar_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabColorSchemeParams$Builder", b"setNavigationBarColor",
  b"(I)Landroidx/browser/customtabs/CustomTabColorSchemeParams$Builder;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabColorSchemeParams.Builder#setNavigationBarColor(int)>
pub fn CustomTabColorSchemeParams_Builder::set_navigation_bar_color(
  self : CustomTabColorSchemeParams_Builder,
  color : Int32,
) -> CustomTabColorSchemeParams_Builder {
  let value = m_custom_tab_color_scheme_params_builder__set_navigation_bar_color.invoke_obj_i32(
    self.0,
    color,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      CustomTabColorSchemeParams_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => CustomTabColorSchemeParams_Builder::from_jobject(obj)
  }
}

///|
let m_custom_tab_color_scheme_params_builder__set_navigation_bar_divider_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabColorSchemeParams$Builder", b"setNavigationBarDividerColor",
  b"(I)Landroidx/browser/customtabs/CustomTabColorSchemeParams$Builder;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabColorSchemeParams.Builder#setNavigationBarDividerColor(int)>
pub fn CustomTabColorSchemeParams_Builder::set_navigation_bar_divider_color(
  self : CustomTabColorSchemeParams_Builder,
  color : Int32,
) -> CustomTabColorSchemeParams_Builder {
  let value = m_custom_tab_color_scheme_params_builder__set_navigation_bar_divider_color.invoke_obj_i32(
    self.0,
    color,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      CustomTabColorSchemeParams_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => CustomTabColorSchemeParams_Builder::from_jobject(obj)
  }
}

///|
let m_custom_tab_color_scheme_params_builder__set_secondary_toolbar_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabColorSchemeParams$Builder", b"setSecondaryToolbarColor",
  b"(I)Landroidx/browser/customtabs/CustomTabColorSchemeParams$Builder;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabColorSchemeParams.Builder#setSecondaryToolbarColor(int)>
pub fn CustomTabColorSchemeParams_Builder::set_secondary_toolbar_color(
  self : CustomTabColorSchemeParams_Builder,
  color : Int32,
) -> CustomTabColorSchemeParams_Builder {
  let value = m_custom_tab_color_scheme_params_builder__set_secondary_toolbar_color.invoke_obj_i32(
    self.0,
    color,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      CustomTabColorSchemeParams_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => CustomTabColorSchemeParams_Builder::from_jobject(obj)
  }
}

///|
let m_custom_tab_color_scheme_params_builder__set_toolbar_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabColorSchemeParams$Builder", b"setToolbarColor",
  b"(I)Landroidx/browser/customtabs/CustomTabColorSchemeParams$Builder;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabColorSchemeParams.Builder#setToolbarColor(int)>
pub fn CustomTabColorSchemeParams_Builder::set_toolbar_color(
  self : CustomTabColorSchemeParams_Builder,
  color : Int32,
) -> CustomTabColorSchemeParams_Builder {
  let value = m_custom_tab_color_scheme_params_builder__set_toolbar_color.invoke_obj_i32(
    self.0,
    color,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      CustomTabColorSchemeParams_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => CustomTabColorSchemeParams_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] CustomTabColorSchemeParams_Builder::cast(
  obj : T,
) -> CustomTabColorSchemeParams_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
