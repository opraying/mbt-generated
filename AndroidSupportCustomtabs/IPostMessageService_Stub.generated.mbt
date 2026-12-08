///|
/// java: android.support.customtabs.IPostMessageService$Stub
/// shell: name only
pub struct IPostMessageService_Stub(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for IPostMessageService_Stub with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for IPostMessageService_Stub with fn from_jobject(
  obj,
) {
  IPostMessageService_Stub(obj)
}

///|
pub impl @JniRuntime.JavaObject for IPostMessageService_Stub with fn static_class_name() {
  Some(b"android/support/customtabs/IPostMessageService$Stub")
}

///|
pub impl Eq for IPostMessageService_Stub with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for IPostMessageService_Stub with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for IPostMessageService_Stub with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend IPostMessageService_Stub with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend IPostMessageService_Stub with Eq::{equal, not_equal}

///|
pub extend IPostMessageService_Stub with Hash::{hash_combine, hash}

///|
pub extend IPostMessageService_Stub with Show::{output, to_string}

///|
pub impl @debug.Debug for IPostMessageService_Stub with fn to_repr(self) {
  @debug.Repr::opaque_(
    "IPostMessageService_Stub",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend IPostMessageService_Stub with @debug.Debug::{to_repr}

///|
pub(open) trait IsIPostMessageService_Stub {
  fn as_i_post_message_service_stub(Self) -> IPostMessageService_Stub
}

///|
pub impl IsIPostMessageService_Stub for IPostMessageService_Stub with fn as_i_post_message_service_stub(
  self,
) {
  self
}

///|
pub extend IPostMessageService_Stub with IsIPostMessageService_Stub::{
  as_i_post_message_service_stub,
}

///|
pub impl IsIPostMessageService for IPostMessageService_Stub with fn as_i_post_message_service(
  self,
) {
  IPostMessageService::from_jobject(self.0)
}

///|
pub extend IPostMessageService_Stub with IsIPostMessageService::{
  as_i_post_message_service,
}
