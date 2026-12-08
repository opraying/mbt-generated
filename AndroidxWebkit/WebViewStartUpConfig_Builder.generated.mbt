///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewStartUpConfig.Builder>
/// java: androidx.webkit.WebViewStartUpConfig$Builder
pub struct WebViewStartUpConfig_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WebViewStartUpConfig_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WebViewStartUpConfig_Builder with fn from_jobject(
  obj,
) {
  WebViewStartUpConfig_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for WebViewStartUpConfig_Builder with fn static_class_name() {
  Some(b"androidx/webkit/WebViewStartUpConfig$Builder")
}

///|
pub impl Eq for WebViewStartUpConfig_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WebViewStartUpConfig_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WebViewStartUpConfig_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WebViewStartUpConfig_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WebViewStartUpConfig_Builder with Eq::{equal, not_equal}

///|
pub extend WebViewStartUpConfig_Builder with Hash::{hash_combine, hash}

///|
pub extend WebViewStartUpConfig_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for WebViewStartUpConfig_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WebViewStartUpConfig_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WebViewStartUpConfig_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsWebViewStartUpConfig_Builder {
  fn as_web_view_start_up_config_builder(Self) -> WebViewStartUpConfig_Builder
}

///|
pub impl IsWebViewStartUpConfig_Builder for WebViewStartUpConfig_Builder with fn as_web_view_start_up_config_builder(
  self,
) {
  self
}

///|
pub extend WebViewStartUpConfig_Builder with IsWebViewStartUpConfig_Builder::{
  as_web_view_start_up_config_builder,
}

///|
pub impl @JavaLang.IsObject for WebViewStartUpConfig_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WebViewStartUpConfig_Builder with @JavaLang.IsObject::{as_object}

///|
let m_web_view_start_up_config_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewStartUpConfig$Builder", b"build", b"()Landroidx/webkit/WebViewStartUpConfig;",
  false,
)

///|
/// Build and return a `WebViewStartUpConfig` object.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewStartUpConfig.Builder#build()>
pub fn WebViewStartUpConfig_Builder::build(
  self : WebViewStartUpConfig_Builder,
) -> WebViewStartUpConfig {
  let value = m_web_view_start_up_config_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      WebViewStartUpConfig::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WebViewStartUpConfig::from_jobject(obj)
  }
}

///|
let m_web_view_start_up_config_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewStartUpConfig$Builder", b"<init>", b"(Ljava/util/concurrent/Executor;)V",
  false,
)

///|
/// Builder for `WebViewStartUpConfig`.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewStartUpConfig.Builder#Builder(java.util.concurrent.Executor)>
pub fn[T : @JavaUtilConcurrent.IsExecutor] WebViewStartUpConfig_Builder::new(
  executor : T,
) -> WebViewStartUpConfig_Builder {
  let made = m_web_view_start_up_config_builder__new.invoke_new_obj(
    executor.as_executor().as_jobject(),
  )
  match made {
    Some(obj) => WebViewStartUpConfig_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WebViewStartUpConfig_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_web_view_start_up_config_builder__set_profiles_to_load_during_startup : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewStartUpConfig$Builder", b"setProfilesToLoadDuringStartup",
  b"(Ljava/util/Set;)Landroidx/webkit/WebViewStartUpConfig$Builder;", false,
)

///|
/// Specifies a set of `Profile` names to load before the startup callback is invoked.
/// signature: (Ljava/util/Set<Ljava/lang/String;>;)Landroidx/webkit/WebViewStartUpConfig$Builder;
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewStartUpConfig.Builder#setProfilesToLoadDuringStartup(java.util.Set)>
pub fn[T : @JavaUtil.IsSet] WebViewStartUpConfig_Builder::set_profiles_to_load_during_startup(
  self : WebViewStartUpConfig_Builder,
  profiles : T,
) -> WebViewStartUpConfig_Builder {
  let value = m_web_view_start_up_config_builder__set_profiles_to_load_during_startup.invoke_obj_obj(
    self.0,
    profiles.as_set().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      WebViewStartUpConfig_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WebViewStartUpConfig_Builder::from_jobject(obj)
  }
}

///|
let m_web_view_start_up_config_builder__set_should_run_ui_thread_start_up_tasks : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewStartUpConfig$Builder", b"setShouldRunUiThreadStartUpTasks",
  b"(Z)Landroidx/webkit/WebViewStartUpConfig$Builder;", false,
)

///|
/// Setter to run only parts of startup that doesn't block the UI thread.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewStartUpConfig.Builder#setShouldRunUiThreadStartUpTasks(boolean)>
pub fn WebViewStartUpConfig_Builder::set_should_run_ui_thread_start_up_tasks(
  self : WebViewStartUpConfig_Builder,
  should_run_ui_thread_start_up_tasks : Bool,
) -> WebViewStartUpConfig_Builder {
  let args = m_web_view_start_up_config_builder__set_should_run_ui_thread_start_up_tasks.borrow_args(
    1,
  )
  args.set_bool(0, should_run_ui_thread_start_up_tasks)
  let value = m_web_view_start_up_config_builder__set_should_run_ui_thread_start_up_tasks.invoke_obj(
    self.0,
    args,
  )
  m_web_view_start_up_config_builder__set_should_run_ui_thread_start_up_tasks.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      WebViewStartUpConfig_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WebViewStartUpConfig_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] WebViewStartUpConfig_Builder::cast(
  obj : T,
) -> WebViewStartUpConfig_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
