/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/LaunchHandlerClientMode.ClientMode>
/// java: androidx.browser.trusted.LaunchHandlerClientMode$ClientMode
pub struct LaunchHandlerClientMode_ClientMode(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for LaunchHandlerClientMode_ClientMode with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for LaunchHandlerClientMode_ClientMode with from_jobject(obj) {
  LaunchHandlerClientMode_ClientMode(obj)
}

pub impl @JniRuntime.JavaObject for LaunchHandlerClientMode_ClientMode with static_class_name() {
  Some(b"androidx/browser/trusted/LaunchHandlerClientMode$ClientMode")
}

pub impl Eq for LaunchHandlerClientMode_ClientMode with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for LaunchHandlerClientMode_ClientMode with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for LaunchHandlerClientMode_ClientMode with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend LaunchHandlerClientMode_ClientMode with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend LaunchHandlerClientMode_ClientMode with Eq::{equal, not_equal}

pub extend LaunchHandlerClientMode_ClientMode with Hash::{hash_combine, hash}

pub extend LaunchHandlerClientMode_ClientMode with Show::{output, to_string}

pub impl @debug.Debug for LaunchHandlerClientMode_ClientMode with to_repr(self) {
  @debug.Repr::opaque_("LaunchHandlerClientMode_ClientMode", @debug.Repr::literal(self.0.to_string()))
}

pub extend LaunchHandlerClientMode_ClientMode with @debug.Debug::{to_repr}

pub(open) trait IsLaunchHandlerClientMode_ClientMode {
  as_launch_handler_client_mode_client_mode(Self) -> LaunchHandlerClientMode_ClientMode
}

pub impl IsLaunchHandlerClientMode_ClientMode for LaunchHandlerClientMode_ClientMode with as_launch_handler_client_mode_client_mode(self) {
  self
}

pub extend LaunchHandlerClientMode_ClientMode with IsLaunchHandlerClientMode_ClientMode::{as_launch_handler_client_mode_client_mode}

pub impl @JavaLang.IsObject for LaunchHandlerClientMode_ClientMode with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend LaunchHandlerClientMode_ClientMode with @JavaLang.IsObject::{as_object}

pub impl @JavaLangAnnotation.IsAnnotation for LaunchHandlerClientMode_ClientMode with as_annotation(self) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

pub extend LaunchHandlerClientMode_ClientMode with @JavaLangAnnotation.IsAnnotation::{as_annotation}

pub fn[T : @JniRuntime.JavaObject] LaunchHandlerClientMode_ClientMode::cast(obj : T) -> LaunchHandlerClientMode_ClientMode? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.browser.trusted.LaunchHandlerClientMode$ClientMode.annotationType`.
pub fn LaunchHandlerClientMode_ClientMode::implement(annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?) -> LaunchHandlerClientMode_ClientMode raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"androidx/browser/trusted/LaunchHandlerClientMode$ClientMode"], (__sig, _args) => {
    if __sig == "annotationType()Ljava/lang/Class;" {
      match annotation_type() {
        None => None
        Some(__v) => Some(__v.as_jobject())
      }
    } else {
      None
    }
  })
  LaunchHandlerClientMode_ClientMode::from_jobject(__proxy)
}

