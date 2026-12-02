/// java: android.support.customtabs.ICustomTabsService
/// shell: name only
pub struct ICustomTabsService(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for ICustomTabsService with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for ICustomTabsService with from_jobject(obj) {
  ICustomTabsService(obj)
}

pub impl @JniRuntime.JavaObject for ICustomTabsService with static_class_name() {
  Some(b"android/support/customtabs/ICustomTabsService")
}

pub impl Eq for ICustomTabsService with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for ICustomTabsService with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for ICustomTabsService with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend ICustomTabsService with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend ICustomTabsService with Eq::{equal, not_equal}

pub extend ICustomTabsService with Hash::{hash_combine, hash}

pub extend ICustomTabsService with Show::{output, to_string}

pub impl @debug.Debug for ICustomTabsService with to_repr(self) {
  @debug.Repr::opaque_("ICustomTabsService", @debug.Repr::literal(self.0.to_string()))
}

pub extend ICustomTabsService with @debug.Debug::{to_repr}

pub(open) trait IsICustomTabsService {
  as_i_custom_tabs_service(Self) -> ICustomTabsService
}

pub impl IsICustomTabsService for ICustomTabsService with as_i_custom_tabs_service(self) {
  self
}

pub extend ICustomTabsService with IsICustomTabsService::{as_i_custom_tabs_service}

