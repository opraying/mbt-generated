/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.RequestMultiplePermissions.Companion>
/// java: androidx.activity.result.contract.ActivityResultContracts$RequestMultiplePermissions$Companion
pub struct ActivityResultContracts_RequestMultiplePermissions_Companion(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for ActivityResultContracts_RequestMultiplePermissions_Companion with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for ActivityResultContracts_RequestMultiplePermissions_Companion with from_jobject(obj) {
  ActivityResultContracts_RequestMultiplePermissions_Companion(obj)
}

pub impl @JniRuntime.JavaObject for ActivityResultContracts_RequestMultiplePermissions_Companion with static_class_name() {
  Some(b"androidx/activity/result/contract/ActivityResultContracts$RequestMultiplePermissions$Companion")
}

pub impl Eq for ActivityResultContracts_RequestMultiplePermissions_Companion with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for ActivityResultContracts_RequestMultiplePermissions_Companion with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for ActivityResultContracts_RequestMultiplePermissions_Companion with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend ActivityResultContracts_RequestMultiplePermissions_Companion with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend ActivityResultContracts_RequestMultiplePermissions_Companion with Eq::{equal, not_equal}

pub extend ActivityResultContracts_RequestMultiplePermissions_Companion with Hash::{hash_combine, hash}

pub extend ActivityResultContracts_RequestMultiplePermissions_Companion with Show::{output, to_string}

pub impl @debug.Debug for ActivityResultContracts_RequestMultiplePermissions_Companion with to_repr(self) {
  @debug.Repr::opaque_("ActivityResultContracts_RequestMultiplePermissions_Companion", @debug.Repr::literal(self.0.to_string()))
}

pub extend ActivityResultContracts_RequestMultiplePermissions_Companion with @debug.Debug::{to_repr}

pub(open) trait IsActivityResultContracts_RequestMultiplePermissions_Companion {
  as_activity_result_contracts_request_multiple_permissions_companion(Self) -> ActivityResultContracts_RequestMultiplePermissions_Companion
}

pub impl IsActivityResultContracts_RequestMultiplePermissions_Companion for ActivityResultContracts_RequestMultiplePermissions_Companion with as_activity_result_contracts_request_multiple_permissions_companion(self) {
  self
}

pub extend ActivityResultContracts_RequestMultiplePermissions_Companion with IsActivityResultContracts_RequestMultiplePermissions_Companion::{as_activity_result_contracts_request_multiple_permissions_companion}

pub impl @JavaLang.IsObject for ActivityResultContracts_RequestMultiplePermissions_Companion with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend ActivityResultContracts_RequestMultiplePermissions_Companion with @JavaLang.IsObject::{as_object}

pub fn[T : @JniRuntime.JavaObject] ActivityResultContracts_RequestMultiplePermissions_Companion::cast(obj : T) -> ActivityResultContracts_RequestMultiplePermissions_Companion? {
  @JniRuntime.cast(obj.as_jobject())
}

