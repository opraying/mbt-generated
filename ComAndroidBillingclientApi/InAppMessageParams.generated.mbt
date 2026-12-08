///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/InAppMessageParams>
/// java: com.android.billingclient.api.InAppMessageParams
pub struct InAppMessageParams {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for InAppMessageParams with fn as_jobject(self) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for InAppMessageParams with fn from_jobject(obj) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for InAppMessageParams with fn static_class_name() {
  Some(b"com/android/billingclient/api/InAppMessageParams")
}

///|
pub impl Eq for InAppMessageParams with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for InAppMessageParams with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for InAppMessageParams with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend InAppMessageParams with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend InAppMessageParams with Eq::{equal, not_equal}

///|
pub extend InAppMessageParams with Hash::{hash_combine, hash}

///|
pub extend InAppMessageParams with Show::{output, to_string}

///|
pub impl @debug.Debug for InAppMessageParams with fn to_repr(self) {
  @debug.Repr::opaque_(
    "InAppMessageParams",
    @debug.Repr::literal(self.obj.to_string()),
  )
}

///|
pub extend InAppMessageParams with @debug.Debug::{to_repr}

///|
pub(open) trait IsInAppMessageParams {
  fn as_in_app_message_params(Self) -> InAppMessageParams
}

///|
pub impl IsInAppMessageParams for InAppMessageParams with fn as_in_app_message_params(
  self,
) {
  self
}

///|
pub extend InAppMessageParams with IsInAppMessageParams::{
  as_in_app_message_params,
}

///|
pub impl @JavaLang.IsObject for InAppMessageParams with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend InAppMessageParams with @JavaLang.IsObject::{as_object}

///|
let m_in_app_message_params_new_builder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/InAppMessageParams", b"newBuilder", b"()Lcom/android/billingclient/api/InAppMessageParams$Builder;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/InAppMessageParams#newBuilder()>
pub fn InAppMessageParams::new_builder() -> InAppMessageParams_Builder {
  let args = @JniRuntime.Args::make(0)
  let value = m_in_app_message_params_new_builder.invoke_static_obj(args)
  match value {
    None => {
      @JniRuntime.abort_null()
      InAppMessageParams_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => InAppMessageParams_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] InAppMessageParams::cast(
  obj : T,
) -> InAppMessageParams? {
  @JniRuntime.cast(obj.as_jobject())
}
