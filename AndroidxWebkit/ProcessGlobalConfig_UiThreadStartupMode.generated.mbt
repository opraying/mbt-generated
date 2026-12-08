///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/ProcessGlobalConfig.UiThreadStartupMode>
/// java: androidx.webkit.ProcessGlobalConfig$UiThreadStartupMode
pub struct ProcessGlobalConfig_UiThreadStartupMode(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ProcessGlobalConfig_UiThreadStartupMode with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ProcessGlobalConfig_UiThreadStartupMode with fn from_jobject(
  obj,
) {
  ProcessGlobalConfig_UiThreadStartupMode(obj)
}

///|
pub impl @JniRuntime.JavaObject for ProcessGlobalConfig_UiThreadStartupMode with fn static_class_name() {
  Some(b"androidx/webkit/ProcessGlobalConfig$UiThreadStartupMode")
}

///|
pub impl Eq for ProcessGlobalConfig_UiThreadStartupMode with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ProcessGlobalConfig_UiThreadStartupMode with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ProcessGlobalConfig_UiThreadStartupMode with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ProcessGlobalConfig_UiThreadStartupMode with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ProcessGlobalConfig_UiThreadStartupMode with Eq::{equal, not_equal}

///|
pub extend ProcessGlobalConfig_UiThreadStartupMode with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ProcessGlobalConfig_UiThreadStartupMode with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ProcessGlobalConfig_UiThreadStartupMode with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ProcessGlobalConfig_UiThreadStartupMode",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ProcessGlobalConfig_UiThreadStartupMode with @debug.Debug::{to_repr}

///|
pub(open) trait IsProcessGlobalConfig_UiThreadStartupMode {
  fn as_process_global_config_ui_thread_startup_mode(Self) -> ProcessGlobalConfig_UiThreadStartupMode
}

///|
pub impl IsProcessGlobalConfig_UiThreadStartupMode for ProcessGlobalConfig_UiThreadStartupMode with fn as_process_global_config_ui_thread_startup_mode(
  self,
) {
  self
}

///|
pub extend ProcessGlobalConfig_UiThreadStartupMode with IsProcessGlobalConfig_UiThreadStartupMode::{
  as_process_global_config_ui_thread_startup_mode,
}

///|
pub impl @JavaLang.IsObject for ProcessGlobalConfig_UiThreadStartupMode with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ProcessGlobalConfig_UiThreadStartupMode with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLangAnnotation.IsAnnotation for ProcessGlobalConfig_UiThreadStartupMode with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend ProcessGlobalConfig_UiThreadStartupMode with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] ProcessGlobalConfig_UiThreadStartupMode::cast(
  obj : T,
) -> ProcessGlobalConfig_UiThreadStartupMode? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.webkit.ProcessGlobalConfig$UiThreadStartupMode.annotationType`.
pub fn ProcessGlobalConfig_UiThreadStartupMode::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> ProcessGlobalConfig_UiThreadStartupMode raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/webkit/ProcessGlobalConfig$UiThreadStartupMode"],
    (__sig, _args) => {
      if __sig == "annotationType()Ljava/lang/Class;" {
        match annotation_type() {
          None => None
          Some(__v) => Some(__v.as_jobject())
        }
      } else {
        None
      }
    },
  )
  ProcessGlobalConfig_UiThreadStartupMode::from_jobject(__proxy)
}
