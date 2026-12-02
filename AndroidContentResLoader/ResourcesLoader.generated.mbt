/// java: android.content.res.loader.ResourcesLoader
/// shell: name only
pub struct ResourcesLoader(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for ResourcesLoader with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for ResourcesLoader with from_jobject(obj) {
  ResourcesLoader(obj)
}

pub impl @JniRuntime.JavaObject for ResourcesLoader with static_class_name() {
  Some(b"android/content/res/loader/ResourcesLoader")
}

pub impl Eq for ResourcesLoader with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for ResourcesLoader with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for ResourcesLoader with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend ResourcesLoader with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend ResourcesLoader with Eq::{equal, not_equal}

pub extend ResourcesLoader with Hash::{hash_combine, hash}

pub extend ResourcesLoader with Show::{output, to_string}

pub impl @debug.Debug for ResourcesLoader with to_repr(self) {
  @debug.Repr::opaque_("ResourcesLoader", @debug.Repr::literal(self.0.to_string()))
}

pub extend ResourcesLoader with @debug.Debug::{to_repr}

pub(open) trait IsResourcesLoader {
  as_resources_loader(Self) -> ResourcesLoader
}

pub impl IsResourcesLoader for ResourcesLoader with as_resources_loader(self) {
  self
}

pub extend ResourcesLoader with IsResourcesLoader::{as_resources_loader}

