/// Represents launch handler client mode type value of a Launch Handler API https://developer.mozilla.org/en-US/docs/Web/API/Launch_Handler_API
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/LaunchHandlerClientMode>
/// java: androidx.browser.trusted.LaunchHandlerClientMode
pub struct LaunchHandlerClientMode(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for LaunchHandlerClientMode with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for LaunchHandlerClientMode with from_jobject(obj) {
  LaunchHandlerClientMode(obj)
}

pub impl @JniRuntime.JavaObject for LaunchHandlerClientMode with static_class_name() {
  Some(b"androidx/browser/trusted/LaunchHandlerClientMode")
}

pub impl Eq for LaunchHandlerClientMode with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for LaunchHandlerClientMode with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for LaunchHandlerClientMode with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend LaunchHandlerClientMode with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend LaunchHandlerClientMode with Eq::{equal, not_equal}

pub extend LaunchHandlerClientMode with Hash::{hash_combine, hash}

pub extend LaunchHandlerClientMode with Show::{output, to_string}

pub impl @debug.Debug for LaunchHandlerClientMode with to_repr(self) {
  @debug.Repr::opaque_("LaunchHandlerClientMode", @debug.Repr::literal(self.0.to_string()))
}

pub extend LaunchHandlerClientMode with @debug.Debug::{to_repr}

pub(open) trait IsLaunchHandlerClientMode {
  as_launch_handler_client_mode(Self) -> LaunchHandlerClientMode
}

pub impl IsLaunchHandlerClientMode for LaunchHandlerClientMode with as_launch_handler_client_mode(self) {
  self
}

pub extend LaunchHandlerClientMode with IsLaunchHandlerClientMode::{as_launch_handler_client_mode}

pub impl @JavaLang.IsObject for LaunchHandlerClientMode with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend LaunchHandlerClientMode with @JavaLang.IsObject::{as_object}

/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/LaunchHandlerClientMode#AUTO>
pub const LaunchHandlerClientMode_AUTO : Int = 0

/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/LaunchHandlerClientMode#FOCUS_EXISTING>
pub const LaunchHandlerClientMode_FOCUS_EXISTING : Int = 2

/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/LaunchHandlerClientMode#NAVIGATE_EXISTING>
pub const LaunchHandlerClientMode_NAVIGATE_EXISTING : Int = 1

/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/LaunchHandlerClientMode#NAVIGATE_NEW>
pub const LaunchHandlerClientMode_NAVIGATE_NEW : Int = 3

pub fn[T : @JniRuntime.JavaObject] LaunchHandlerClientMode::cast(obj : T) -> LaunchHandlerClientMode? {
  @JniRuntime.cast(obj.as_jobject())
}

