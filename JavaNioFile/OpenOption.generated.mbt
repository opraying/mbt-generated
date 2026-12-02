/// Docs: <https://developer.android.com/reference/java/nio/file/OpenOption>
/// java: java.nio.file.OpenOption
pub struct OpenOption(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for OpenOption with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for OpenOption with from_jobject(obj) {
  OpenOption(obj)
}

pub impl @JniRuntime.JavaObject for OpenOption with static_class_name() {
  Some(b"java/nio/file/OpenOption")
}

pub impl Eq for OpenOption with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for OpenOption with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for OpenOption with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend OpenOption with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend OpenOption with Eq::{equal, not_equal}

pub extend OpenOption with Hash::{hash_combine, hash}

pub extend OpenOption with Show::{output, to_string}

pub impl @debug.Debug for OpenOption with to_repr(self) {
  @debug.Repr::opaque_("OpenOption", @debug.Repr::literal(self.0.to_string()))
}

pub extend OpenOption with @debug.Debug::{to_repr}

pub(open) trait IsOpenOption {
  as_open_option(Self) -> OpenOption
}

pub impl IsOpenOption for OpenOption with as_open_option(self) {
  self
}

pub extend OpenOption with IsOpenOption::{as_open_option}

pub impl @JavaLang.IsObject for OpenOption with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend OpenOption with @JavaLang.IsObject::{as_object}

pub fn[T : @JniRuntime.JavaObject] OpenOption::cast(obj : T) -> OpenOption? {
  @JniRuntime.cast(obj.as_jobject())
}

