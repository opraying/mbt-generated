///|
/// WebViewBuilder can be used in place of `android.webkit.WebView`'s constructor.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewBuilder>
/// java: androidx.webkit.WebViewBuilder
pub struct WebViewBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WebViewBuilder with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WebViewBuilder with fn from_jobject(obj) {
  WebViewBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for WebViewBuilder with fn static_class_name() {
  Some(b"androidx/webkit/WebViewBuilder")
}

///|
pub impl Eq for WebViewBuilder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WebViewBuilder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WebViewBuilder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WebViewBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WebViewBuilder with Eq::{equal, not_equal}

///|
pub extend WebViewBuilder with Hash::{hash_combine, hash}

///|
pub extend WebViewBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for WebViewBuilder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WebViewBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WebViewBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsWebViewBuilder {
  fn as_web_view_builder(Self) -> WebViewBuilder
}

///|
pub impl IsWebViewBuilder for WebViewBuilder with fn as_web_view_builder(self) {
  self
}

///|
pub extend WebViewBuilder with IsWebViewBuilder::{as_web_view_builder}

///|
pub impl @JavaLang.IsObject for WebViewBuilder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WebViewBuilder with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewBuilder#PRESET_LEGACY>
pub const WebViewBuilder_PRESET_LEGACY : Int32 = 0

///|
let m_web_view_builder__add_allowlist : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewBuilder", b"addAllowlist", b"(Landroidx/webkit/RestrictionAllowlist;)Landroidx/webkit/WebViewBuilder;",
  false,
)

///|
/// Add an allowlist of behaviors for a list of origin patterns.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewBuilder#addAllowlist(androidx.webkit.RestrictionAllowlist)>
pub fn[T : IsRestrictionAllowlist] WebViewBuilder::add_allowlist(
  self : WebViewBuilder,
  allow_list : T,
) -> WebViewBuilder {
  let value = m_web_view_builder__add_allowlist.invoke_obj_obj(
    self.0,
    allow_list.as_restriction_allowlist().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      WebViewBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WebViewBuilder::from_jobject(obj)
  }
}

///|
let m_web_view_builder__apply_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewBuilder", b"applyTo", b"(Landroid/webkit/WebView;)Landroid/webkit/WebView;",
  false,
)

///|
/// Applies a builder config to an existing but unused WebView.
/// signature: <T:Landroid/webkit/WebView;>(TT;)TT;
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewBuilder#applyTo(android.webkit.WebView)>
pub fn[T : @JniRuntime.JavaObject] WebViewBuilder::apply_to(
  self : WebViewBuilder,
  webview : T,
) -> T? {
  let value = m_web_view_builder__apply_to.invoke_obj_obj(
    self.0,
    webview.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(T::from_jobject(obj))
  }
}

///|
let m_web_view_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewBuilder", b"build", b"(Landroid/content/Context;)Landroid/webkit/WebView;",
  false,
)

///|
/// Constructs a new WebView with all the properties defined.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewBuilder#build(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] WebViewBuilder::build(
  self : WebViewBuilder,
  context : T,
) -> @AndroidWebkit.WebView {
  let value = m_web_view_builder__build.invoke_obj_obj(
    self.0,
    context.as_context().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidWebkit.WebView::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidWebkit.WebView::from_jobject(obj)
  }
}

///|
let m_web_view_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewBuilder", b"<init>", b"(I)V", false,
)

///|
/// Create a new builder with settings initialized to the given preset Preset.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewBuilder#WebViewBuilder(int)>
pub fn WebViewBuilder::new(preset : Int32) -> WebViewBuilder {
  let made = m_web_view_builder__new.invoke_new_i32(preset)
  match made {
    Some(obj) => WebViewBuilder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WebViewBuilder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_web_view_builder__restrict_java_script_interfaces : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewBuilder", b"restrictJavaScriptInterfaces", b"()Landroidx/webkit/WebViewBuilder;",
  false,
)

///|
/// Restrict `WebView#addJavascriptInterface(Object, String)` and `WebView#removeJavascriptInterface(String)` from being callable.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewBuilder#restrictJavaScriptInterfaces()>
pub fn WebViewBuilder::restrict_java_script_interfaces(
  self : WebViewBuilder,
) -> WebViewBuilder {
  let value = m_web_view_builder__restrict_java_script_interfaces.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      WebViewBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WebViewBuilder::from_jobject(obj)
  }
}

///|
let m_web_view_builder__set_profile : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewBuilder", b"setProfile", b"(Ljava/lang/String;)Landroidx/webkit/WebViewBuilder;",
  false,
)

///|
/// Set the profile for the WebView.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewBuilder#setProfile(java.lang.String)>
pub fn WebViewBuilder::set_profile(
  self : WebViewBuilder,
  profile_name : String,
) -> WebViewBuilder {
  let args = m_web_view_builder__set_profile.borrow_args(1)
  args.set_string(0, profile_name)
  let value = m_web_view_builder__set_profile.invoke_obj(self.0, args)
  args.drop_locals()
  m_web_view_builder__set_profile.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      WebViewBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WebViewBuilder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] WebViewBuilder::cast(
  obj : T,
) -> WebViewBuilder? {
  @JniRuntime.cast(obj.as_jobject())
}
