/// java: androidx.loader.app.LoaderManager
/// shell: name only
pub struct LoaderManager(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for LoaderManager with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for LoaderManager with from_jobject(obj) {
  LoaderManager(obj)
}

pub impl @JniRuntime.JavaObject for LoaderManager with static_class_name() {
  Some(b"androidx/loader/app/LoaderManager")
}

pub impl Eq for LoaderManager with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for LoaderManager with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for LoaderManager with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend LoaderManager with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend LoaderManager with Eq::{equal, not_equal}

pub extend LoaderManager with Hash::{hash_combine, hash}

pub extend LoaderManager with Show::{output, to_string}

pub impl @debug.Debug for LoaderManager with to_repr(self) {
  @debug.Repr::opaque_("LoaderManager", @debug.Repr::literal(self.0.to_string()))
}

pub extend LoaderManager with @debug.Debug::{to_repr}

pub(open) trait IsLoaderManager {
  as_loader_manager(Self) -> LoaderManager
}

pub impl IsLoaderManager for LoaderManager with as_loader_manager(self) {
  self
}

pub extend LoaderManager with IsLoaderManager::{as_loader_manager}

