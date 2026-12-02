/// Docs: <https://developer.android.com/reference/java/nio/file/CopyOption>
/// java: java.nio.file.CopyOption
pub struct CopyOption(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for CopyOption with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for CopyOption with from_jobject(obj) {
  CopyOption(obj)
}

pub impl @JniRuntime.JavaObject for CopyOption with static_class_name() {
  Some(b"java/nio/file/CopyOption")
}

pub impl Eq for CopyOption with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for CopyOption with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for CopyOption with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend CopyOption with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend CopyOption with Eq::{equal, not_equal}

pub extend CopyOption with Hash::{hash_combine, hash}

pub extend CopyOption with Show::{output, to_string}

pub impl @debug.Debug for CopyOption with to_repr(self) {
  @debug.Repr::opaque_("CopyOption", @debug.Repr::literal(self.0.to_string()))
}

pub extend CopyOption with @debug.Debug::{to_repr}

pub(open) trait IsCopyOption {
  as_copy_option(Self) -> CopyOption
}

pub impl IsCopyOption for CopyOption with as_copy_option(self) {
  self
}

pub extend CopyOption with IsCopyOption::{as_copy_option}

pub impl @JavaLang.IsObject for CopyOption with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend CopyOption with @JavaLang.IsObject::{as_object}

pub fn[T : @JniRuntime.JavaObject] CopyOption::cast(obj : T) -> CopyOption? {
  @JniRuntime.cast(obj.as_jobject())
}

