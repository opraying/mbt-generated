///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/InAppMessageResult.InAppMessageResponseCode>
/// java: com.android.billingclient.api.InAppMessageResult$InAppMessageResponseCode
pub struct InAppMessageResult_InAppMessageResponseCode {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for InAppMessageResult_InAppMessageResponseCode with fn as_jobject(
  self,
) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for InAppMessageResult_InAppMessageResponseCode with fn from_jobject(
  obj,
) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for InAppMessageResult_InAppMessageResponseCode with fn static_class_name() {
  Some(
    b"com/android/billingclient/api/InAppMessageResult$InAppMessageResponseCode",
  )
}

///|
pub impl Eq for InAppMessageResult_InAppMessageResponseCode with fn equal(
  self,
  other,
) {
  self.obj == other.obj
}

///|
pub impl Hash for InAppMessageResult_InAppMessageResponseCode with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for InAppMessageResult_InAppMessageResponseCode with fn output(
  self,
  logger,
) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend InAppMessageResult_InAppMessageResponseCode with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend InAppMessageResult_InAppMessageResponseCode with Eq::{
  equal,
  not_equal,
}

///|
pub extend InAppMessageResult_InAppMessageResponseCode with Hash::{
  hash_combine,
  hash,
}

///|
pub extend InAppMessageResult_InAppMessageResponseCode with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for InAppMessageResult_InAppMessageResponseCode with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "InAppMessageResult_InAppMessageResponseCode",
    @debug.Repr::literal(self.obj.to_string()),
  )
}

///|
pub extend InAppMessageResult_InAppMessageResponseCode with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsInAppMessageResult_InAppMessageResponseCode {
  fn as_in_app_message_result_in_app_message_response_code(Self) -> InAppMessageResult_InAppMessageResponseCode
}

///|
pub impl IsInAppMessageResult_InAppMessageResponseCode for InAppMessageResult_InAppMessageResponseCode with fn as_in_app_message_result_in_app_message_response_code(
  self,
) {
  self
}

///|
pub extend InAppMessageResult_InAppMessageResponseCode with IsInAppMessageResult_InAppMessageResponseCode::{
  as_in_app_message_result_in_app_message_response_code,
}

///|
pub impl @JavaLang.IsObject for InAppMessageResult_InAppMessageResponseCode with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend InAppMessageResult_InAppMessageResponseCode with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLangAnnotation.IsAnnotation for InAppMessageResult_InAppMessageResponseCode with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.obj)
}

///|
pub extend InAppMessageResult_InAppMessageResponseCode with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/InAppMessageResult.InAppMessageResponseCode#NO_ACTION_NEEDED>
pub const InAppMessageResult_InAppMessageResponseCode_NO_ACTION_NEEDED : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/InAppMessageResult.InAppMessageResponseCode#SUBSCRIPTION_STATUS_UPDATED>
pub const InAppMessageResult_InAppMessageResponseCode_SUBSCRIPTION_STATUS_UPDATED : Int32 = 1

///|
pub fn[T : @JniRuntime.JavaObject] InAppMessageResult_InAppMessageResponseCode::cast(
  obj : T,
) -> InAppMessageResult_InAppMessageResponseCode? {
  @JniRuntime.cast(obj.as_jobject())
}
