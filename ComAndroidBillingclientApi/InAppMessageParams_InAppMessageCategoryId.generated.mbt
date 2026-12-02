/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/InAppMessageParams.InAppMessageCategoryId>
/// java: com.android.billingclient.api.InAppMessageParams$InAppMessageCategoryId
pub struct InAppMessageParams_InAppMessageCategoryId {
  priv obj : @JniRuntime.JObject
}

pub impl @JniRuntime.JavaObject for InAppMessageParams_InAppMessageCategoryId with as_jobject(self) {
  self.obj
}

pub impl @JniRuntime.JavaObject for InAppMessageParams_InAppMessageCategoryId with from_jobject(obj) {
  { obj, }
}

pub impl @JniRuntime.JavaObject for InAppMessageParams_InAppMessageCategoryId with static_class_name() {
  Some(b"com/android/billingclient/api/InAppMessageParams$InAppMessageCategoryId")
}

pub impl Eq for InAppMessageParams_InAppMessageCategoryId with equal(self, other) {
  self.obj == other.obj
}

pub impl Hash for InAppMessageParams_InAppMessageCategoryId with hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

pub impl Show for InAppMessageParams_InAppMessageCategoryId with output(self, logger) {
  logger.write_string(self.obj.to_string())
}

pub extend InAppMessageParams_InAppMessageCategoryId with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name}

pub extend InAppMessageParams_InAppMessageCategoryId with Eq::{equal, not_equal}

pub extend InAppMessageParams_InAppMessageCategoryId with Hash::{hash_combine, hash}

pub extend InAppMessageParams_InAppMessageCategoryId with Show::{output, to_string}

pub impl @debug.Debug for InAppMessageParams_InAppMessageCategoryId with to_repr(self) {
  @debug.Repr::opaque_("InAppMessageParams_InAppMessageCategoryId", @debug.Repr::literal(self.obj.to_string()))
}

pub extend InAppMessageParams_InAppMessageCategoryId with @debug.Debug::{to_repr}

pub(open) trait IsInAppMessageParams_InAppMessageCategoryId {
  as_in_app_message_params_in_app_message_category_id(Self) -> InAppMessageParams_InAppMessageCategoryId
}

pub impl IsInAppMessageParams_InAppMessageCategoryId for InAppMessageParams_InAppMessageCategoryId with as_in_app_message_params_in_app_message_category_id(self) {
  self
}

pub extend InAppMessageParams_InAppMessageCategoryId with IsInAppMessageParams_InAppMessageCategoryId::{as_in_app_message_params_in_app_message_category_id}

pub impl @JavaLang.IsObject for InAppMessageParams_InAppMessageCategoryId with as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

pub extend InAppMessageParams_InAppMessageCategoryId with @JavaLang.IsObject::{as_object}

pub impl @JavaLangAnnotation.IsAnnotation for InAppMessageParams_InAppMessageCategoryId with as_annotation(self) {
  @JavaLangAnnotation.Annotation::from_jobject(self.obj)
}

pub extend InAppMessageParams_InAppMessageCategoryId with @JavaLangAnnotation.IsAnnotation::{as_annotation}

/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/InAppMessageParams.InAppMessageCategoryId#TRANSACTIONAL>
pub const InAppMessageParams_InAppMessageCategoryId_TRANSACTIONAL : Int = 2

/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/InAppMessageParams.InAppMessageCategoryId#UNKNOWN_IN_APP_MESSAGE_CATEGORY_ID>
pub const InAppMessageParams_InAppMessageCategoryId_UNKNOWN_IN_APP_MESSAGE_CATEGORY_ID : Int = 0

pub fn[T : @JniRuntime.JavaObject] InAppMessageParams_InAppMessageCategoryId::cast(obj : T) -> InAppMessageParams_InAppMessageCategoryId? {
  @JniRuntime.cast(obj.as_jobject())
}

