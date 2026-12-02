/// java: android.support.customtabs.IPostMessageService
/// shell: name only
pub struct IPostMessageService(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for IPostMessageService with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for IPostMessageService with from_jobject(obj) {
  IPostMessageService(obj)
}

pub impl @JniRuntime.JavaObject for IPostMessageService with static_class_name() {
  Some(b"android/support/customtabs/IPostMessageService")
}

pub impl Eq for IPostMessageService with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for IPostMessageService with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for IPostMessageService with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend IPostMessageService with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend IPostMessageService with Eq::{equal, not_equal}

pub extend IPostMessageService with Hash::{hash_combine, hash}

pub extend IPostMessageService with Show::{output, to_string}

pub impl @debug.Debug for IPostMessageService with to_repr(self) {
  @debug.Repr::opaque_("IPostMessageService", @debug.Repr::literal(self.0.to_string()))
}

pub extend IPostMessageService with @debug.Debug::{to_repr}

pub(open) trait IsIPostMessageService {
  as_i_post_message_service(Self) -> IPostMessageService
}

pub impl IsIPostMessageService for IPostMessageService with as_i_post_message_service(self) {
  self
}

pub extend IPostMessageService with IsIPostMessageService::{as_i_post_message_service}

