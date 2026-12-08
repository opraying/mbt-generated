///|
/// Configuration object for `WebViewCompat#startUpWebView(Context, WebViewStartUpConfig, WebViewOutcomeReceiver)`
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewStartUpConfig>
/// java: androidx.webkit.WebViewStartUpConfig
pub struct WebViewStartUpConfig(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WebViewStartUpConfig with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WebViewStartUpConfig with fn from_jobject(
  obj,
) {
  WebViewStartUpConfig(obj)
}

///|
pub impl @JniRuntime.JavaObject for WebViewStartUpConfig with fn static_class_name() {
  Some(b"androidx/webkit/WebViewStartUpConfig")
}

///|
pub impl Eq for WebViewStartUpConfig with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WebViewStartUpConfig with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WebViewStartUpConfig with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WebViewStartUpConfig with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WebViewStartUpConfig with Eq::{equal, not_equal}

///|
pub extend WebViewStartUpConfig with Hash::{hash_combine, hash}

///|
pub extend WebViewStartUpConfig with Show::{output, to_string}

///|
pub impl @debug.Debug for WebViewStartUpConfig with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WebViewStartUpConfig",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WebViewStartUpConfig with @debug.Debug::{to_repr}

///|
pub(open) trait IsWebViewStartUpConfig {
  fn as_web_view_start_up_config(Self) -> WebViewStartUpConfig
}

///|
pub impl IsWebViewStartUpConfig for WebViewStartUpConfig with fn as_web_view_start_up_config(
  self,
) {
  self
}

///|
pub extend WebViewStartUpConfig with IsWebViewStartUpConfig::{
  as_web_view_start_up_config,
}

///|
pub impl @JavaLang.IsObject for WebViewStartUpConfig with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WebViewStartUpConfig with @JavaLang.IsObject::{as_object}

///|
let m_web_view_start_up_config__accept : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewStartUpConfig", b"accept", b"(Ljava/util/function/BiConsumer;)V",
  false,
)

///|
/// Serializes the `WebViewStartUpConfig` to a `BiConsumer` for use with the support library glue layer.
/// signature: (Ljava/util/function/BiConsumer<Ljava/lang/Integer;Ljava/lang/Object;>;)V
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewStartUpConfig#accept(java.util.function.BiConsumer)>
pub fn[T : @JavaUtilFunction.IsBiConsumer] WebViewStartUpConfig::accept(
  self : WebViewStartUpConfig,
  chromium_config : T,
) -> Unit {
  m_web_view_start_up_config__accept.invoke_void_obj(
    self.0,
    chromium_config.as_bi_consumer().as_jobject(),
  )
}

///|
let m_web_view_start_up_config__background_executor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewStartUpConfig", b"getBackgroundExecutor", b"()Ljava/util/concurrent/Executor;",
  false,
)

///|
/// Returns the `Executor` that will be used to run background startup tasks.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewStartUpConfig#getBackgroundExecutor()>
pub fn WebViewStartUpConfig::background_executor(
  self : WebViewStartUpConfig,
) -> @JavaUtilConcurrent.Executor {
  let value = m_web_view_start_up_config__background_executor.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtilConcurrent.Executor::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtilConcurrent.Executor::from_jobject(obj)
  }
}

///|
let m_web_view_start_up_config__profiles_to_load_during_startup : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewStartUpConfig", b"getProfilesToLoadDuringStartup", b"()Ljava/util/Set;",
  false,
)

///|
/// Returns the `Set` of `Profile` names to be loaded during the UI thread blocking parts of WebView startup.
/// signature: ()Ljava/util/Set<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewStartUpConfig#getProfilesToLoadDuringStartup()>
pub fn WebViewStartUpConfig::profiles_to_load_during_startup(
  self : WebViewStartUpConfig,
) -> @JavaUtil.Set[@JavaLang.JString]? {
  let value = m_web_view_start_up_config__profiles_to_load_during_startup.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Set::from_jobject(obj))
  }
}

///|
let m_web_view_start_up_config__should_run_ui_thread_start_up_tasks : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewStartUpConfig", b"shouldRunUiThreadStartUpTasks", b"()Z",
  false,
)

///|
/// Whether to run only parts of startup that doesn't block the UI thread.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewStartUpConfig#shouldRunUiThreadStartUpTasks()>
pub fn WebViewStartUpConfig::should_run_ui_thread_start_up_tasks(
  self : WebViewStartUpConfig,
) -> Bool {
  let value = m_web_view_start_up_config__should_run_ui_thread_start_up_tasks.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] WebViewStartUpConfig::cast(
  obj : T,
) -> WebViewStartUpConfig? {
  @JniRuntime.cast(obj.as_jobject())
}
