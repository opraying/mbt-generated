///|
/// Process Global Configuration for WebView.
/// Docs: <https://developer.android.com/reference/androidx/webkit/ProcessGlobalConfig>
/// java: androidx.webkit.ProcessGlobalConfig
pub struct ProcessGlobalConfig(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ProcessGlobalConfig with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ProcessGlobalConfig with fn from_jobject(
  obj,
) {
  ProcessGlobalConfig(obj)
}

///|
pub impl @JniRuntime.JavaObject for ProcessGlobalConfig with fn static_class_name() {
  Some(b"androidx/webkit/ProcessGlobalConfig")
}

///|
pub impl Eq for ProcessGlobalConfig with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ProcessGlobalConfig with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ProcessGlobalConfig with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ProcessGlobalConfig with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ProcessGlobalConfig with Eq::{equal, not_equal}

///|
pub extend ProcessGlobalConfig with Hash::{hash_combine, hash}

///|
pub extend ProcessGlobalConfig with Show::{output, to_string}

///|
pub impl @debug.Debug for ProcessGlobalConfig with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ProcessGlobalConfig",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ProcessGlobalConfig with @debug.Debug::{to_repr}

///|
pub(open) trait IsProcessGlobalConfig {
  fn as_process_global_config(Self) -> ProcessGlobalConfig
}

///|
pub impl IsProcessGlobalConfig for ProcessGlobalConfig with fn as_process_global_config(
  self,
) {
  self
}

///|
pub extend ProcessGlobalConfig with IsProcessGlobalConfig::{
  as_process_global_config,
}

///|
pub impl @JavaLang.IsObject for ProcessGlobalConfig with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ProcessGlobalConfig with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/ProcessGlobalConfig#UI_THREAD_STARTUP_MODE_ASYNC>
pub const ProcessGlobalConfig_UI_THREAD_STARTUP_MODE_ASYNC : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/ProcessGlobalConfig#UI_THREAD_STARTUP_MODE_ASYNC_LONG_TASKS>
pub const ProcessGlobalConfig_UI_THREAD_STARTUP_MODE_ASYNC_LONG_TASKS : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/ProcessGlobalConfig#UI_THREAD_STARTUP_MODE_ASYNC_SHORT_TASKS>
pub const ProcessGlobalConfig_UI_THREAD_STARTUP_MODE_ASYNC_SHORT_TASKS : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/ProcessGlobalConfig#UI_THREAD_STARTUP_MODE_ASYNC_VERY_SHORT_TASKS>
pub const ProcessGlobalConfig_UI_THREAD_STARTUP_MODE_ASYNC_VERY_SHORT_TASKS : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/ProcessGlobalConfig#UI_THREAD_STARTUP_MODE_ASYNC_WITHOUT_MULTI_PROCESS_STARTUP>
pub const ProcessGlobalConfig_UI_THREAD_STARTUP_MODE_ASYNC_WITHOUT_MULTI_PROCESS_STARTUP : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/ProcessGlobalConfig#UI_THREAD_STARTUP_MODE_DEFAULT>
pub const ProcessGlobalConfig_UI_THREAD_STARTUP_MODE_DEFAULT : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/ProcessGlobalConfig#UI_THREAD_STARTUP_MODE_SYNC>
pub const ProcessGlobalConfig_UI_THREAD_STARTUP_MODE_SYNC : Int32 = 0

///|
let m_process_global_config__apply : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/ProcessGlobalConfig", b"apply", b"(Landroidx/webkit/ProcessGlobalConfig;)V",
  true,
)

///|
/// Applies the configuration to be used by WebView on loading.
/// Docs: <https://developer.android.com/reference/androidx/webkit/ProcessGlobalConfig#apply(androidx.webkit.ProcessGlobalConfig)>
pub fn[T : IsProcessGlobalConfig] ProcessGlobalConfig::apply(
  config : T,
) -> Unit {
  m_process_global_config__apply.invoke_static_void_obj(
    config.as_process_global_config().as_jobject(),
  )
}

///|
let m_process_global_config__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/ProcessGlobalConfig", b"<init>", b"()V", false,
)

///|
/// Creates a `ProcessGlobalConfig` object.
/// Docs: <https://developer.android.com/reference/androidx/webkit/ProcessGlobalConfig#ProcessGlobalConfig()>
pub fn ProcessGlobalConfig::new() -> ProcessGlobalConfig {
  let made = m_process_global_config__new.invoke_new_0()
  match made {
    Some(obj) => ProcessGlobalConfig::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ProcessGlobalConfig::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_process_global_config__set_data_directory_suffix : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/ProcessGlobalConfig", b"setDataDirectorySuffix", b"(Landroid/content/Context;Ljava/lang/String;)Landroidx/webkit/ProcessGlobalConfig;",
  false,
)

///|
/// Define the directory used to store WebView data for the current process.
/// Docs: <https://developer.android.com/reference/androidx/webkit/ProcessGlobalConfig#setDataDirectorySuffix(android.content.Context,%20java.lang.String)>
pub fn[T : @AndroidContent.IsContext] ProcessGlobalConfig::set_data_directory_suffix(
  self : ProcessGlobalConfig,
  context : T,
  suffix : String,
) -> ProcessGlobalConfig {
  let args = m_process_global_config__set_data_directory_suffix.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, suffix)
  let value = m_process_global_config__set_data_directory_suffix.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_process_global_config__set_data_directory_suffix.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ProcessGlobalConfig::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ProcessGlobalConfig::from_jobject(obj)
  }
}

///|
let m_process_global_config__set_directory_base_paths : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/ProcessGlobalConfig", b"setDirectoryBasePaths", b"(Landroid/content/Context;Ljava/io/File;Ljava/io/File;)Landroidx/webkit/ProcessGlobalConfig;",
  false,
)

///|
/// Set the base directories that WebView will use for the current process.
/// Docs: <https://developer.android.com/reference/androidx/webkit/ProcessGlobalConfig#setDirectoryBasePaths(android.content.Context,%20java.io.File,%20java.io.File)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @JavaIo.IsFile, T2 : @JavaIo.IsFile] ProcessGlobalConfig::set_directory_base_paths(
  self : ProcessGlobalConfig,
  context : T0,
  data_directory_base_path : T1,
  cache_directory_base_path : T2,
) -> ProcessGlobalConfig {
  let args = m_process_global_config__set_directory_base_paths.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = data_directory_base_path.as_file().as_jobject()
  args.set_obj(1, held1)
  let held2 = cache_directory_base_path.as_file().as_jobject()
  args.set_obj(2, held2)
  let value = m_process_global_config__set_directory_base_paths.invoke_obj(
    self.0,
    args,
  )
  m_process_global_config__set_directory_base_paths.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      ProcessGlobalConfig::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ProcessGlobalConfig::from_jobject(obj)
  }
}

///|
let m_process_global_config__set_partitioned_cookies_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/ProcessGlobalConfig", b"setPartitionedCookiesEnabled", b"(Landroid/content/Context;Z)Landroidx/webkit/ProcessGlobalConfig;",
  false,
)

///|
/// Configures whether partitioned cookies should be enabled or not.
/// Docs: <https://developer.android.com/reference/androidx/webkit/ProcessGlobalConfig#setPartitionedCookiesEnabled(android.content.Context,%20boolean)>
pub fn[T : @AndroidContent.IsContext] ProcessGlobalConfig::set_partitioned_cookies_enabled(
  self : ProcessGlobalConfig,
  context : T,
  is_enabled : Bool,
) -> ProcessGlobalConfig {
  let args = m_process_global_config__set_partitioned_cookies_enabled.borrow_args(
    2,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, is_enabled)
  let value = m_process_global_config__set_partitioned_cookies_enabled.invoke_obj(
    self.0,
    args,
  )
  m_process_global_config__set_partitioned_cookies_enabled.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ProcessGlobalConfig::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ProcessGlobalConfig::from_jobject(obj)
  }
}

///|
let m_process_global_config__set_ui_thread_startup_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/ProcessGlobalConfig", b"setUiThreadStartupMode", b"(Landroid/content/Context;I)Landroidx/webkit/ProcessGlobalConfig;",
  false,
)

///|
/// Configures how WebView's UI thread initialization should be run.
/// Docs: <https://developer.android.com/reference/androidx/webkit/ProcessGlobalConfig#setUiThreadStartupMode(android.content.Context,%20int)>
pub fn[T : @AndroidContent.IsContext] ProcessGlobalConfig::set_ui_thread_startup_mode(
  self : ProcessGlobalConfig,
  context : T,
  startup_mode : Int32,
) -> ProcessGlobalConfig {
  let args = m_process_global_config__set_ui_thread_startup_mode.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, startup_mode)
  let value = m_process_global_config__set_ui_thread_startup_mode.invoke_obj(
    self.0,
    args,
  )
  m_process_global_config__set_ui_thread_startup_mode.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ProcessGlobalConfig::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ProcessGlobalConfig::from_jobject(obj)
  }
}

///|
let m_process_global_config__set_ui_thread_startup_mode_v2 : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/ProcessGlobalConfig", b"setUiThreadStartupModeV2", b"(Landroid/content/Context;I)Landroidx/webkit/ProcessGlobalConfig;",
  false,
)

///|
/// Configures how WebView's UI thread initialization should be run.
/// Docs: <https://developer.android.com/reference/androidx/webkit/ProcessGlobalConfig#setUiThreadStartupModeV2(android.content.Context,%20int)>
pub fn[T : @AndroidContent.IsContext] ProcessGlobalConfig::set_ui_thread_startup_mode_v2(
  self : ProcessGlobalConfig,
  context : T,
  startup_mode : Int32,
) -> ProcessGlobalConfig {
  let args = m_process_global_config__set_ui_thread_startup_mode_v2.borrow_args(
    2,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, startup_mode)
  let value = m_process_global_config__set_ui_thread_startup_mode_v2.invoke_obj(
    self.0,
    args,
  )
  m_process_global_config__set_ui_thread_startup_mode_v2.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ProcessGlobalConfig::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ProcessGlobalConfig::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ProcessGlobalConfig::cast(
  obj : T,
) -> ProcessGlobalConfig? {
  @JniRuntime.cast(obj.as_jobject())
}
