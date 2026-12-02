/// Shared constants related to Unused App Restrictions (e.g.
/// Docs: <https://developer.android.com/reference/androidx/core/content/UnusedAppRestrictionsConstants>
/// java: androidx.core.content.UnusedAppRestrictionsConstants
pub struct UnusedAppRestrictionsConstants(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for UnusedAppRestrictionsConstants with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for UnusedAppRestrictionsConstants with from_jobject(obj) {
  UnusedAppRestrictionsConstants(obj)
}

pub impl @JniRuntime.JavaObject for UnusedAppRestrictionsConstants with static_class_name() {
  Some(b"androidx/core/content/UnusedAppRestrictionsConstants")
}

pub impl Eq for UnusedAppRestrictionsConstants with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for UnusedAppRestrictionsConstants with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for UnusedAppRestrictionsConstants with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend UnusedAppRestrictionsConstants with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend UnusedAppRestrictionsConstants with Eq::{equal, not_equal}

pub extend UnusedAppRestrictionsConstants with Hash::{hash_combine, hash}

pub extend UnusedAppRestrictionsConstants with Show::{output, to_string}

pub impl @debug.Debug for UnusedAppRestrictionsConstants with to_repr(self) {
  @debug.Repr::opaque_("UnusedAppRestrictionsConstants", @debug.Repr::literal(self.0.to_string()))
}

pub extend UnusedAppRestrictionsConstants with @debug.Debug::{to_repr}

pub(open) trait IsUnusedAppRestrictionsConstants {
  as_unused_app_restrictions_constants(Self) -> UnusedAppRestrictionsConstants
}

pub impl IsUnusedAppRestrictionsConstants for UnusedAppRestrictionsConstants with as_unused_app_restrictions_constants(self) {
  self
}

pub extend UnusedAppRestrictionsConstants with IsUnusedAppRestrictionsConstants::{as_unused_app_restrictions_constants}

pub impl @JavaLang.IsObject for UnusedAppRestrictionsConstants with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend UnusedAppRestrictionsConstants with @JavaLang.IsObject::{as_object}

/// Docs: <https://developer.android.com/reference/androidx/core/content/UnusedAppRestrictionsConstants#API_30>
pub const UnusedAppRestrictionsConstants_API_30 : Int = 4

/// Docs: <https://developer.android.com/reference/androidx/core/content/UnusedAppRestrictionsConstants#API_30_BACKPORT>
pub const UnusedAppRestrictionsConstants_API_30_BACKPORT : Int = 3

/// Docs: <https://developer.android.com/reference/androidx/core/content/UnusedAppRestrictionsConstants#API_31>
pub const UnusedAppRestrictionsConstants_API_31 : Int = 5

/// Docs: <https://developer.android.com/reference/androidx/core/content/UnusedAppRestrictionsConstants#DISABLED>
pub const UnusedAppRestrictionsConstants_DISABLED : Int = 2

/// Docs: <https://developer.android.com/reference/androidx/core/content/UnusedAppRestrictionsConstants#ERROR>
pub const UnusedAppRestrictionsConstants_ERROR : Int = 0

/// Docs: <https://developer.android.com/reference/androidx/core/content/UnusedAppRestrictionsConstants#FEATURE_NOT_AVAILABLE>
pub const UnusedAppRestrictionsConstants_FEATURE_NOT_AVAILABLE : Int = 1

pub fn[T : @JniRuntime.JavaObject] UnusedAppRestrictionsConstants::cast(obj : T) -> UnusedAppRestrictionsConstants? {
  @JniRuntime.cast(obj.as_jobject())
}

