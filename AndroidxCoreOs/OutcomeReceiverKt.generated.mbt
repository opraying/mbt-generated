///|
/// Docs: <https://developer.android.com/reference/androidx/core/os/OutcomeReceiverKt>
/// java: androidx.core.os.OutcomeReceiverKt
pub struct OutcomeReceiverKt(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for OutcomeReceiverKt with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for OutcomeReceiverKt with fn from_jobject(obj) {
  OutcomeReceiverKt(obj)
}

///|
pub impl @JniRuntime.JavaObject for OutcomeReceiverKt with fn static_class_name() {
  Some(b"androidx/core/os/OutcomeReceiverKt")
}

///|
pub impl Eq for OutcomeReceiverKt with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for OutcomeReceiverKt with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for OutcomeReceiverKt with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend OutcomeReceiverKt with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend OutcomeReceiverKt with Eq::{equal, not_equal}

///|
pub extend OutcomeReceiverKt with Hash::{hash_combine, hash}

///|
pub extend OutcomeReceiverKt with Show::{output, to_string}

///|
pub impl @debug.Debug for OutcomeReceiverKt with fn to_repr(self) {
  @debug.Repr::opaque_(
    "OutcomeReceiverKt",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend OutcomeReceiverKt with @debug.Debug::{to_repr}

///|
pub(open) trait IsOutcomeReceiverKt {
  fn as_outcome_receiver_kt(Self) -> OutcomeReceiverKt
}

///|
pub impl IsOutcomeReceiverKt for OutcomeReceiverKt with fn as_outcome_receiver_kt(
  self,
) {
  self
}

///|
pub extend OutcomeReceiverKt with IsOutcomeReceiverKt::{as_outcome_receiver_kt}

///|
pub impl @JavaLang.IsObject for OutcomeReceiverKt with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend OutcomeReceiverKt with @JavaLang.IsObject::{as_object}

///|
pub fn[T : @JniRuntime.JavaObject] OutcomeReceiverKt::cast(
  obj : T,
) -> OutcomeReceiverKt? {
  @JniRuntime.cast(obj.as_jobject())
}
