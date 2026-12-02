/// RestrictionAllowlist can be used to scope WebView behaviors to particular origin patterns.
/// Docs: <https://developer.android.com/reference/androidx/webkit/RestrictionAllowlist>
/// java: androidx.webkit.RestrictionAllowlist
pub struct RestrictionAllowlist(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for RestrictionAllowlist with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for RestrictionAllowlist with from_jobject(obj) {
  RestrictionAllowlist(obj)
}

pub impl @JniRuntime.JavaObject for RestrictionAllowlist with static_class_name() {
  Some(b"androidx/webkit/RestrictionAllowlist")
}

pub impl Eq for RestrictionAllowlist with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for RestrictionAllowlist with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for RestrictionAllowlist with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend RestrictionAllowlist with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend RestrictionAllowlist with Eq::{equal, not_equal}

pub extend RestrictionAllowlist with Hash::{hash_combine, hash}

pub extend RestrictionAllowlist with Show::{output, to_string}

pub impl @debug.Debug for RestrictionAllowlist with to_repr(self) {
  @debug.Repr::opaque_("RestrictionAllowlist", @debug.Repr::literal(self.0.to_string()))
}

pub extend RestrictionAllowlist with @debug.Debug::{to_repr}

pub(open) trait IsRestrictionAllowlist {
  as_restriction_allowlist(Self) -> RestrictionAllowlist
}

pub impl IsRestrictionAllowlist for RestrictionAllowlist with as_restriction_allowlist(self) {
  self
}

pub extend RestrictionAllowlist with IsRestrictionAllowlist::{as_restriction_allowlist}

pub impl @JavaLang.IsObject for RestrictionAllowlist with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend RestrictionAllowlist with @JavaLang.IsObject::{as_object}

pub fn[T : @JniRuntime.JavaObject] RestrictionAllowlist::cast(obj : T) -> RestrictionAllowlist? {
  @JniRuntime.cast(obj.as_jobject())
}

