///|
/// Constructs instances of `TrustedWebActivityIntent` that can be used to start Trusted Web Activities (see `TrustedWebUtils` for more details).
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityIntentBuilder>
/// java: androidx.browser.trusted.TrustedWebActivityIntentBuilder
pub struct TrustedWebActivityIntentBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TrustedWebActivityIntentBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TrustedWebActivityIntentBuilder with fn from_jobject(
  obj,
) {
  TrustedWebActivityIntentBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for TrustedWebActivityIntentBuilder with fn static_class_name() {
  Some(b"androidx/browser/trusted/TrustedWebActivityIntentBuilder")
}

///|
pub impl Eq for TrustedWebActivityIntentBuilder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TrustedWebActivityIntentBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TrustedWebActivityIntentBuilder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TrustedWebActivityIntentBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TrustedWebActivityIntentBuilder with Eq::{equal, not_equal}

///|
pub extend TrustedWebActivityIntentBuilder with Hash::{hash_combine, hash}

///|
pub extend TrustedWebActivityIntentBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for TrustedWebActivityIntentBuilder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TrustedWebActivityIntentBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TrustedWebActivityIntentBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsTrustedWebActivityIntentBuilder {
  fn as_trusted_web_activity_intent_builder(Self) -> TrustedWebActivityIntentBuilder
}

///|
pub impl IsTrustedWebActivityIntentBuilder for TrustedWebActivityIntentBuilder with fn as_trusted_web_activity_intent_builder(
  self,
) {
  self
}

///|
pub extend TrustedWebActivityIntentBuilder with IsTrustedWebActivityIntentBuilder::{
  as_trusted_web_activity_intent_builder,
}

///|
pub impl @JavaLang.IsObject for TrustedWebActivityIntentBuilder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TrustedWebActivityIntentBuilder with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityIntentBuilder#EXTRA_ADDITIONAL_TRUSTED_ORIGINS>
pub const TrustedWebActivityIntentBuilder_EXTRA_ADDITIONAL_TRUSTED_ORIGINS : String = "android.support.customtabs.extra.ADDITIONAL_TRUSTED_ORIGINS"

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityIntentBuilder#EXTRA_DISPLAY_MODE>
pub const TrustedWebActivityIntentBuilder_EXTRA_DISPLAY_MODE : String = "androidx.browser.trusted.extra.DISPLAY_MODE"

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityIntentBuilder#EXTRA_DISPLAY_OVERRIDE>
pub const TrustedWebActivityIntentBuilder_EXTRA_DISPLAY_OVERRIDE : String = "androidx.browser.trusted.extra.DISPLAY_OVERRIDE"

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityIntentBuilder#EXTRA_FILE_HANDLING_DATA>
pub const TrustedWebActivityIntentBuilder_EXTRA_FILE_HANDLING_DATA : String = "androidx.browser.trusted.extra.FILE_HANDLING_DATA"

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityIntentBuilder#EXTRA_LAUNCH_HANDLER_CLIENT_MODE>
pub const TrustedWebActivityIntentBuilder_EXTRA_LAUNCH_HANDLER_CLIENT_MODE : String = "androidx.browser.trusted.extra.LAUNCH_HANDLER_CLIENT_MODE"

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityIntentBuilder#EXTRA_ORIGINAL_LAUNCH_URL>
pub const TrustedWebActivityIntentBuilder_EXTRA_ORIGINAL_LAUNCH_URL : String = "androidx.browser.trusted.extra.ORIGINAL_LAUNCH_URL"

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityIntentBuilder#EXTRA_SCREEN_ORIENTATION>
pub const TrustedWebActivityIntentBuilder_EXTRA_SCREEN_ORIENTATION : String = "androidx.browser.trusted.extra.SCREEN_ORIENTATION"

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityIntentBuilder#EXTRA_SHARE_DATA>
pub const TrustedWebActivityIntentBuilder_EXTRA_SHARE_DATA : String = "androidx.browser.trusted.extra.SHARE_DATA"

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityIntentBuilder#EXTRA_SHARE_TARGET>
pub const TrustedWebActivityIntentBuilder_EXTRA_SHARE_TARGET : String = "androidx.browser.trusted.extra.SHARE_TARGET"

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityIntentBuilder#EXTRA_SPLASH_SCREEN_PARAMS>
pub const TrustedWebActivityIntentBuilder_EXTRA_SPLASH_SCREEN_PARAMS : String = "androidx.browser.trusted.EXTRA_SPLASH_SCREEN_PARAMS"

///|
let m_trusted_web_activity_intent_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/trusted/TrustedWebActivityIntentBuilder", b"build", b"(Landroidx/browser/customtabs/CustomTabsSession;)Landroidx/browser/trusted/TrustedWebActivityIntent;",
  false,
)

///|
/// Builds an instance of `TrustedWebActivityIntent`.
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityIntentBuilder#build(androidx.browser.customtabs.CustomTabsSession)>
pub fn[T : @AndroidxBrowserCustomtabs.IsCustomTabsSession] TrustedWebActivityIntentBuilder::build(
  self : TrustedWebActivityIntentBuilder,
  session : T,
) -> TrustedWebActivityIntent {
  let value = m_trusted_web_activity_intent_builder__build.invoke_obj_obj(
    self.0,
    session.as_custom_tabs_session().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TrustedWebActivityIntent::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TrustedWebActivityIntent::from_jobject(obj)
  }
}

///|
let m_trusted_web_activity_intent_builder__build_custom_tabs_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/trusted/TrustedWebActivityIntentBuilder", b"buildCustomTabsIntent",
  b"()Landroidx/browser/customtabs/CustomTabsIntent;", false,
)

///|
/// Builds a `CustomTabsIntent` based on provided parameters.
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityIntentBuilder#buildCustomTabsIntent()>
pub fn TrustedWebActivityIntentBuilder::build_custom_tabs_intent(
  self : TrustedWebActivityIntentBuilder,
) -> @AndroidxBrowserCustomtabs.CustomTabsIntent {
  let value = m_trusted_web_activity_intent_builder__build_custom_tabs_intent.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxBrowserCustomtabs.CustomTabsIntent::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => @AndroidxBrowserCustomtabs.CustomTabsIntent::from_jobject(obj)
  }
}

///|
let m_trusted_web_activity_intent_builder__display_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/trusted/TrustedWebActivityIntentBuilder", b"getDisplayMode",
  b"()Landroidx/browser/trusted/TrustedWebActivityDisplayMode;", false,
)

///|
/// Returns `TrustedWebActivityDisplayMode` set on this Builder.
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityIntentBuilder#getDisplayMode()>
pub fn TrustedWebActivityIntentBuilder::display_mode(
  self : TrustedWebActivityIntentBuilder,
) -> TrustedWebActivityDisplayMode {
  let value = m_trusted_web_activity_intent_builder__display_mode.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TrustedWebActivityDisplayMode::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TrustedWebActivityDisplayMode::from_jobject(obj)
  }
}

///|
let m_trusted_web_activity_intent_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/trusted/TrustedWebActivityIntentBuilder", b"<init>", b"(Landroid/net/Uri;)V",
  false,
)

///|
/// Creates a Builder given the required parameters.
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityIntentBuilder#TrustedWebActivityIntentBuilder(android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] TrustedWebActivityIntentBuilder::new(
  uri : T,
) -> TrustedWebActivityIntentBuilder {
  let made = m_trusted_web_activity_intent_builder__new.invoke_new_obj(
    uri.as_uri().as_jobject(),
  )
  match made {
    Some(obj) => TrustedWebActivityIntentBuilder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TrustedWebActivityIntentBuilder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_trusted_web_activity_intent_builder__set_additional_trusted_origins : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/trusted/TrustedWebActivityIntentBuilder", b"setAdditionalTrustedOrigins",
  b"(Ljava/util/List;)Landroidx/browser/trusted/TrustedWebActivityIntentBuilder;",
  false,
)

///|
/// Sets a list of additional trusted origins that the user may navigate or be redirected to from the starting uri.
/// signature: (Ljava/util/List<Ljava/lang/String;>;)Landroidx/browser/trusted/TrustedWebActivityIntentBuilder;
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityIntentBuilder#setAdditionalTrustedOrigins(java.util.List)>
pub fn[T : @JavaUtil.IsList] TrustedWebActivityIntentBuilder::set_additional_trusted_origins(
  self : TrustedWebActivityIntentBuilder,
  origins : T,
) -> TrustedWebActivityIntentBuilder {
  let value = m_trusted_web_activity_intent_builder__set_additional_trusted_origins.invoke_obj_obj(
    self.0,
    origins.as_list().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TrustedWebActivityIntentBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TrustedWebActivityIntentBuilder::from_jobject(obj)
  }
}

///|
let m_trusted_web_activity_intent_builder__set_color_scheme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/trusted/TrustedWebActivityIntentBuilder", b"setColorScheme",
  b"(I)Landroidx/browser/trusted/TrustedWebActivityIntentBuilder;", false,
)

///|
/// Sets the color scheme, see `CustomTabsIntent.Builder#setColorScheme`.
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityIntentBuilder#setColorScheme(int)>
pub fn TrustedWebActivityIntentBuilder::set_color_scheme(
  self : TrustedWebActivityIntentBuilder,
  color_scheme : Int32,
) -> TrustedWebActivityIntentBuilder {
  let value = m_trusted_web_activity_intent_builder__set_color_scheme.invoke_obj_i32(
    self.0,
    color_scheme,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TrustedWebActivityIntentBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TrustedWebActivityIntentBuilder::from_jobject(obj)
  }
}

///|
let m_trusted_web_activity_intent_builder__set_color_scheme_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/trusted/TrustedWebActivityIntentBuilder", b"setColorSchemeParams",
  b"(ILandroidx/browser/customtabs/CustomTabColorSchemeParams;)Landroidx/browser/trusted/TrustedWebActivityIntentBuilder;",
  false,
)

///|
/// Sets `CustomTabColorSchemeParams` for the given color scheme.
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityIntentBuilder#setColorSchemeParams(int,%20androidx.browser.customtabs.CustomTabColorSchemeParams)>
pub fn[T : @AndroidxBrowserCustomtabs.IsCustomTabColorSchemeParams] TrustedWebActivityIntentBuilder::set_color_scheme_params(
  self : TrustedWebActivityIntentBuilder,
  color_scheme : Int32,
  params : T,
) -> TrustedWebActivityIntentBuilder {
  let value = m_trusted_web_activity_intent_builder__set_color_scheme_params.invoke_obj_i32_obj(
    self.0,
    color_scheme,
    params.as_custom_tab_color_scheme_params().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TrustedWebActivityIntentBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TrustedWebActivityIntentBuilder::from_jobject(obj)
  }
}

///|
let m_trusted_web_activity_intent_builder__set_default_color_scheme_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/trusted/TrustedWebActivityIntentBuilder", b"setDefaultColorSchemeParams",
  b"(Landroidx/browser/customtabs/CustomTabColorSchemeParams;)Landroidx/browser/trusted/TrustedWebActivityIntentBuilder;",
  false,
)

///|
/// Sets the default `CustomTabColorSchemeParams`.
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityIntentBuilder#setDefaultColorSchemeParams(androidx.browser.customtabs.CustomTabColorSchemeParams)>
pub fn[T : @AndroidxBrowserCustomtabs.IsCustomTabColorSchemeParams] TrustedWebActivityIntentBuilder::set_default_color_scheme_params(
  self : TrustedWebActivityIntentBuilder,
  params : T,
) -> TrustedWebActivityIntentBuilder {
  let value = m_trusted_web_activity_intent_builder__set_default_color_scheme_params.invoke_obj_obj(
    self.0,
    params.as_custom_tab_color_scheme_params().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TrustedWebActivityIntentBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TrustedWebActivityIntentBuilder::from_jobject(obj)
  }
}

///|
let m_trusted_web_activity_intent_builder__set_display_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/trusted/TrustedWebActivityIntentBuilder", b"setDisplayMode",
  b"(Landroidx/browser/trusted/TrustedWebActivityDisplayMode;)Landroidx/browser/trusted/TrustedWebActivityIntentBuilder;",
  false,
)

///|
/// Sets a `TrustedWebActivityDisplayMode`.
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityIntentBuilder#setDisplayMode(androidx.browser.trusted.TrustedWebActivityDisplayMode)>
pub fn[T : IsTrustedWebActivityDisplayMode] TrustedWebActivityIntentBuilder::set_display_mode(
  self : TrustedWebActivityIntentBuilder,
  display_mode : T,
) -> TrustedWebActivityIntentBuilder {
  let value = m_trusted_web_activity_intent_builder__set_display_mode.invoke_obj_obj(
    self.0,
    display_mode.as_trusted_web_activity_display_mode().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TrustedWebActivityIntentBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TrustedWebActivityIntentBuilder::from_jobject(obj)
  }
}

///|
let m_trusted_web_activity_intent_builder__set_display_override_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/trusted/TrustedWebActivityIntentBuilder", b"setDisplayOverrideList",
  b"(Ljava/util/List;)Landroidx/browser/trusted/TrustedWebActivityIntentBuilder;",
  false,
)

///|
/// Sets the display override fallback list for a Trusted Web Activity.
/// signature: (Ljava/util/List<Landroidx/browser/trusted/TrustedWebActivityDisplayMode;>;)Landroidx/browser/trusted/TrustedWebActivityIntentBuilder;
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityIntentBuilder#setDisplayOverrideList(java.util.List)>
pub fn[T : @JavaUtil.IsList] TrustedWebActivityIntentBuilder::set_display_override_list(
  self : TrustedWebActivityIntentBuilder,
  display_override_list : T?,
) -> TrustedWebActivityIntentBuilder {
  let held0 = match display_override_list {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_list().as_jobject()
  }
  let value = m_trusted_web_activity_intent_builder__set_display_override_list.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TrustedWebActivityIntentBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TrustedWebActivityIntentBuilder::from_jobject(obj)
  }
}

///|
let m_trusted_web_activity_intent_builder__set_file_handling_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/trusted/TrustedWebActivityIntentBuilder", b"setFileHandlingData",
  b"(Landroidx/browser/trusted/FileHandlingData;)Landroidx/browser/trusted/TrustedWebActivityIntentBuilder;",
  false,
)

///|
/// Sets the parameters for delivering launch files to the launch queue.
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityIntentBuilder#setFileHandlingData(androidx.browser.trusted.FileHandlingData)>
pub fn[T : IsFileHandlingData] TrustedWebActivityIntentBuilder::set_file_handling_data(
  self : TrustedWebActivityIntentBuilder,
  file_handling_data : T,
) -> TrustedWebActivityIntentBuilder {
  let value = m_trusted_web_activity_intent_builder__set_file_handling_data.invoke_obj_obj(
    self.0,
    file_handling_data.as_file_handling_data().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TrustedWebActivityIntentBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TrustedWebActivityIntentBuilder::from_jobject(obj)
  }
}

///|
let m_trusted_web_activity_intent_builder__set_launch_handler_client_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/trusted/TrustedWebActivityIntentBuilder", b"setLaunchHandlerClientMode",
  b"(I)Landroidx/browser/trusted/TrustedWebActivityIntentBuilder;", false,
)

///|
/// Sets the parameter for delivering Launch Handler API client mode via a Trusted Web Activity.
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityIntentBuilder#setLaunchHandlerClientMode(int)>
pub fn TrustedWebActivityIntentBuilder::set_launch_handler_client_mode(
  self : TrustedWebActivityIntentBuilder,
  launch_handler_client_mode : Int32,
) -> TrustedWebActivityIntentBuilder {
  let value = m_trusted_web_activity_intent_builder__set_launch_handler_client_mode.invoke_obj_i32(
    self.0,
    launch_handler_client_mode,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TrustedWebActivityIntentBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TrustedWebActivityIntentBuilder::from_jobject(obj)
  }
}

///|
let m_trusted_web_activity_intent_builder__set_navigation_bar_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/trusted/TrustedWebActivityIntentBuilder", b"setNavigationBarColor",
  b"(I)Landroidx/browser/trusted/TrustedWebActivityIntentBuilder;", false,
)

///|
/// Sets the navigation bar color, see `CustomTabsIntent.Builder#setNavigationBarColor`.
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityIntentBuilder#setNavigationBarColor(int)>
pub fn TrustedWebActivityIntentBuilder::set_navigation_bar_color(
  self : TrustedWebActivityIntentBuilder,
  color : Int32,
) -> TrustedWebActivityIntentBuilder {
  let value = m_trusted_web_activity_intent_builder__set_navigation_bar_color.invoke_obj_i32(
    self.0,
    color,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TrustedWebActivityIntentBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TrustedWebActivityIntentBuilder::from_jobject(obj)
  }
}

///|
let m_trusted_web_activity_intent_builder__set_navigation_bar_divider_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/trusted/TrustedWebActivityIntentBuilder", b"setNavigationBarDividerColor",
  b"(I)Landroidx/browser/trusted/TrustedWebActivityIntentBuilder;", false,
)

///|
/// Sets the navigation bar divider color, see `CustomTabsIntent.Builder#setNavigationBarDividerColor`.
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityIntentBuilder#setNavigationBarDividerColor(int)>
pub fn TrustedWebActivityIntentBuilder::set_navigation_bar_divider_color(
  self : TrustedWebActivityIntentBuilder,
  color : Int32,
) -> TrustedWebActivityIntentBuilder {
  let value = m_trusted_web_activity_intent_builder__set_navigation_bar_divider_color.invoke_obj_i32(
    self.0,
    color,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TrustedWebActivityIntentBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TrustedWebActivityIntentBuilder::from_jobject(obj)
  }
}

///|
let m_trusted_web_activity_intent_builder__set_original_launch_url : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/trusted/TrustedWebActivityIntentBuilder", b"setOriginalLaunchUrl",
  b"(Landroid/net/Uri;)Landroidx/browser/trusted/TrustedWebActivityIntentBuilder;",
  false,
)

///|
/// Sets the original launch URL.
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityIntentBuilder#setOriginalLaunchUrl(android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] TrustedWebActivityIntentBuilder::set_original_launch_url(
  self : TrustedWebActivityIntentBuilder,
  original_launch_url : T,
) -> TrustedWebActivityIntentBuilder {
  let value = m_trusted_web_activity_intent_builder__set_original_launch_url.invoke_obj_obj(
    self.0,
    original_launch_url.as_uri().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TrustedWebActivityIntentBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TrustedWebActivityIntentBuilder::from_jobject(obj)
  }
}

///|
let m_trusted_web_activity_intent_builder__set_screen_orientation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/trusted/TrustedWebActivityIntentBuilder", b"setScreenOrientation",
  b"(I)Landroidx/browser/trusted/TrustedWebActivityIntentBuilder;", false,
)

///|
/// Sets a screenOrientation.
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityIntentBuilder#setScreenOrientation(int)>
pub fn TrustedWebActivityIntentBuilder::set_screen_orientation(
  self : TrustedWebActivityIntentBuilder,
  orientation : Int32,
) -> TrustedWebActivityIntentBuilder {
  let value = m_trusted_web_activity_intent_builder__set_screen_orientation.invoke_obj_i32(
    self.0,
    orientation,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TrustedWebActivityIntentBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TrustedWebActivityIntentBuilder::from_jobject(obj)
  }
}

///|
let m_trusted_web_activity_intent_builder__set_share_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/trusted/TrustedWebActivityIntentBuilder", b"setShareParams",
  b"(Landroidx/browser/trusted/sharing/ShareTarget;Landroidx/browser/trusted/sharing/ShareData;)Landroidx/browser/trusted/TrustedWebActivityIntentBuilder;",
  false,
)

///|
/// Sets the parameters for delivering data to a Web Share Target via a Trusted Web Activity.
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityIntentBuilder#setShareParams(androidx.browser.trusted.sharing.ShareTarget,%20androidx.browser.trusted.sharing.ShareData)>
pub fn[
  T0 : @AndroidxBrowserTrustedSharing.IsShareTarget,
  T1 : @AndroidxBrowserTrustedSharing.IsShareData,
] TrustedWebActivityIntentBuilder::set_share_params(
  self : TrustedWebActivityIntentBuilder,
  share_target : T0,
  share_data : T1,
) -> TrustedWebActivityIntentBuilder {
  let value = m_trusted_web_activity_intent_builder__set_share_params.invoke_obj_obj_obj(
    self.0,
    share_target.as_share_target().as_jobject(),
    share_data.as_share_data().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TrustedWebActivityIntentBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TrustedWebActivityIntentBuilder::from_jobject(obj)
  }
}

///|
let m_trusted_web_activity_intent_builder__set_splash_screen_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/trusted/TrustedWebActivityIntentBuilder", b"setSplashScreenParams",
  b"(Landroid/os/Bundle;)Landroidx/browser/trusted/TrustedWebActivityIntentBuilder;",
  false,
)

///|
/// Sets the parameters of a splash screen shown while the web page is loading, such as background color.
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityIntentBuilder#setSplashScreenParams(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] TrustedWebActivityIntentBuilder::set_splash_screen_params(
  self : TrustedWebActivityIntentBuilder,
  splash_screen_params : T,
) -> TrustedWebActivityIntentBuilder {
  let value = m_trusted_web_activity_intent_builder__set_splash_screen_params.invoke_obj_obj(
    self.0,
    splash_screen_params.as_bundle().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TrustedWebActivityIntentBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TrustedWebActivityIntentBuilder::from_jobject(obj)
  }
}

///|
let m_trusted_web_activity_intent_builder__set_toolbar_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/trusted/TrustedWebActivityIntentBuilder", b"setToolbarColor",
  b"(I)Landroidx/browser/trusted/TrustedWebActivityIntentBuilder;", false,
)

///|
/// Sets the color applied to the toolbar and the status bar, see `CustomTabsIntent.Builder#setToolbarColor`.
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityIntentBuilder#setToolbarColor(int)>
pub fn TrustedWebActivityIntentBuilder::set_toolbar_color(
  self : TrustedWebActivityIntentBuilder,
  color : Int32,
) -> TrustedWebActivityIntentBuilder {
  let value = m_trusted_web_activity_intent_builder__set_toolbar_color.invoke_obj_i32(
    self.0,
    color,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TrustedWebActivityIntentBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TrustedWebActivityIntentBuilder::from_jobject(obj)
  }
}

///|
let m_trusted_web_activity_intent_builder__uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/trusted/TrustedWebActivityIntentBuilder", b"getUri", b"()Landroid/net/Uri;",
  false,
)

///|
/// Returns the `Uri` to be launched with this Builder.
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityIntentBuilder#getUri()>
pub fn TrustedWebActivityIntentBuilder::uri(
  self : TrustedWebActivityIntentBuilder,
) -> @AndroidNet.Uri {
  let value = m_trusted_web_activity_intent_builder__uri.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidNet.Uri::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidNet.Uri::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TrustedWebActivityIntentBuilder::cast(
  obj : T,
) -> TrustedWebActivityIntentBuilder? {
  @JniRuntime.cast(obj.as_jobject())
}
