/// java: androidx.webkit.internal.WebSettingsAdapter
/// shell: name only
pub struct WebSettingsAdapter(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for WebSettingsAdapter with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for WebSettingsAdapter with from_jobject(obj) {
  WebSettingsAdapter(obj)
}

pub impl @JniRuntime.JavaObject for WebSettingsAdapter with static_class_name() {
  Some(b"androidx/webkit/internal/WebSettingsAdapter")
}

pub impl Eq for WebSettingsAdapter with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for WebSettingsAdapter with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for WebSettingsAdapter with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend WebSettingsAdapter with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend WebSettingsAdapter with Eq::{equal, not_equal}

pub extend WebSettingsAdapter with Hash::{hash_combine, hash}

pub extend WebSettingsAdapter with Show::{output, to_string}

pub impl @debug.Debug for WebSettingsAdapter with to_repr(self) {
  @debug.Repr::opaque_("WebSettingsAdapter", @debug.Repr::literal(self.0.to_string()))
}

pub extend WebSettingsAdapter with @debug.Debug::{to_repr}

pub(open) trait IsWebSettingsAdapter {
  as_web_settings_adapter(Self) -> WebSettingsAdapter
}

pub impl IsWebSettingsAdapter for WebSettingsAdapter with as_web_settings_adapter(self) {
  self
}

pub extend WebSettingsAdapter with IsWebSettingsAdapter::{as_web_settings_adapter}

