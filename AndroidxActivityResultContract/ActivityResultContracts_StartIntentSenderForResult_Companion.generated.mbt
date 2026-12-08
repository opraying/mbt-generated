///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts.StartIntentSenderForResult.Companion>
/// java: androidx.activity.result.contract.ActivityResultContracts$StartIntentSenderForResult$Companion
pub struct ActivityResultContracts_StartIntentSenderForResult_Companion(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for ActivityResultContracts_StartIntentSenderForResult_Companion with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActivityResultContracts_StartIntentSenderForResult_Companion with fn from_jobject(
  obj,
) {
  ActivityResultContracts_StartIntentSenderForResult_Companion(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActivityResultContracts_StartIntentSenderForResult_Companion with fn static_class_name() {
  Some(
    b"androidx/activity/result/contract/ActivityResultContracts$StartIntentSenderForResult$Companion",
  )
}

///|
pub impl Eq for ActivityResultContracts_StartIntentSenderForResult_Companion with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ActivityResultContracts_StartIntentSenderForResult_Companion with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActivityResultContracts_StartIntentSenderForResult_Companion with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActivityResultContracts_StartIntentSenderForResult_Companion with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActivityResultContracts_StartIntentSenderForResult_Companion with Eq::{
  equal,
  not_equal,
}

///|
pub extend ActivityResultContracts_StartIntentSenderForResult_Companion with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ActivityResultContracts_StartIntentSenderForResult_Companion with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ActivityResultContracts_StartIntentSenderForResult_Companion with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ActivityResultContracts_StartIntentSenderForResult_Companion",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActivityResultContracts_StartIntentSenderForResult_Companion with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsActivityResultContracts_StartIntentSenderForResult_Companion {
  fn as_activity_result_contracts_start_intent_sender_for_result_companion(Self) -> ActivityResultContracts_StartIntentSenderForResult_Companion
}

///|
pub impl IsActivityResultContracts_StartIntentSenderForResult_Companion for ActivityResultContracts_StartIntentSenderForResult_Companion with fn as_activity_result_contracts_start_intent_sender_for_result_companion(
  self,
) {
  self
}

///|
pub extend ActivityResultContracts_StartIntentSenderForResult_Companion with IsActivityResultContracts_StartIntentSenderForResult_Companion::{
  as_activity_result_contracts_start_intent_sender_for_result_companion,
}

///|
pub impl @JavaLang.IsObject for ActivityResultContracts_StartIntentSenderForResult_Companion with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ActivityResultContracts_StartIntentSenderForResult_Companion with @JavaLang.IsObject::{
  as_object,
}

///|
pub fn[T : @JniRuntime.JavaObject] ActivityResultContracts_StartIntentSenderForResult_Companion::cast(
  obj : T,
) -> ActivityResultContracts_StartIntentSenderForResult_Companion? {
  @JniRuntime.cast(obj.as_jobject())
}
