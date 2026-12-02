/// Docs: <https://developer.android.com/reference/androidx/core/os/BufferFillPolicy.Companion>
/// java: androidx.core.os.BufferFillPolicy$Companion
pub struct BufferFillPolicy_Companion(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for BufferFillPolicy_Companion with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for BufferFillPolicy_Companion with from_jobject(obj) {
  BufferFillPolicy_Companion(obj)
}

pub impl @JniRuntime.JavaObject for BufferFillPolicy_Companion with static_class_name() {
  Some(b"androidx/core/os/BufferFillPolicy$Companion")
}

pub impl Eq for BufferFillPolicy_Companion with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for BufferFillPolicy_Companion with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for BufferFillPolicy_Companion with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend BufferFillPolicy_Companion with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend BufferFillPolicy_Companion with Eq::{equal, not_equal}

pub extend BufferFillPolicy_Companion with Hash::{hash_combine, hash}

pub extend BufferFillPolicy_Companion with Show::{output, to_string}

pub impl @debug.Debug for BufferFillPolicy_Companion with to_repr(self) {
  @debug.Repr::opaque_("BufferFillPolicy_Companion", @debug.Repr::literal(self.0.to_string()))
}

pub extend BufferFillPolicy_Companion with @debug.Debug::{to_repr}

pub(open) trait IsBufferFillPolicy_Companion {
  as_buffer_fill_policy_companion(Self) -> BufferFillPolicy_Companion
}

pub impl IsBufferFillPolicy_Companion for BufferFillPolicy_Companion with as_buffer_fill_policy_companion(self) {
  self
}

pub extend BufferFillPolicy_Companion with IsBufferFillPolicy_Companion::{as_buffer_fill_policy_companion}

pub impl @JavaLang.IsObject for BufferFillPolicy_Companion with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend BufferFillPolicy_Companion with @JavaLang.IsObject::{as_object}

pub fn[T : @JniRuntime.JavaObject] BufferFillPolicy_Companion::cast(obj : T) -> BufferFillPolicy_Companion? {
  @JniRuntime.cast(obj.as_jobject())
}

