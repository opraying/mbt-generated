///|
/// java: android.telephony.SmsMessage
/// shell: name only
pub struct SmsMessage(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SmsMessage with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SmsMessage with fn from_jobject(obj) {
  SmsMessage(obj)
}

///|
pub impl @JniRuntime.JavaObject for SmsMessage with fn static_class_name() {
  Some(b"android/telephony/SmsMessage")
}

///|
pub impl Eq for SmsMessage with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SmsMessage with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SmsMessage with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SmsMessage with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SmsMessage with Eq::{equal, not_equal}

///|
pub extend SmsMessage with Hash::{hash_combine, hash}

///|
pub extend SmsMessage with Show::{output, to_string}

///|
pub impl @debug.Debug for SmsMessage with fn to_repr(self) {
  @debug.Repr::opaque_("SmsMessage", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend SmsMessage with @debug.Debug::{to_repr}

///|
pub(open) trait IsSmsMessage {
  fn as_sms_message(Self) -> SmsMessage
}

///|
pub impl IsSmsMessage for SmsMessage with fn as_sms_message(self) {
  self
}

///|
pub extend SmsMessage with IsSmsMessage::{as_sms_message}
