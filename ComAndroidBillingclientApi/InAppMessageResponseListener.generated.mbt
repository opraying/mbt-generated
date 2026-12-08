///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/InAppMessageResponseListener>
/// java: com.android.billingclient.api.InAppMessageResponseListener
pub struct InAppMessageResponseListener {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for InAppMessageResponseListener with fn as_jobject(
  self,
) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for InAppMessageResponseListener with fn from_jobject(
  obj,
) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for InAppMessageResponseListener with fn static_class_name() {
  Some(b"com/android/billingclient/api/InAppMessageResponseListener")
}

///|
pub impl Eq for InAppMessageResponseListener with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for InAppMessageResponseListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for InAppMessageResponseListener with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend InAppMessageResponseListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend InAppMessageResponseListener with Eq::{equal, not_equal}

///|
pub extend InAppMessageResponseListener with Hash::{hash_combine, hash}

///|
pub extend InAppMessageResponseListener with Show::{output, to_string}

///|
pub impl @debug.Debug for InAppMessageResponseListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "InAppMessageResponseListener",
    @debug.Repr::literal(self.obj.to_string()),
  )
}

///|
pub extend InAppMessageResponseListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsInAppMessageResponseListener {
  fn as_in_app_message_response_listener(Self) -> InAppMessageResponseListener
}

///|
pub impl IsInAppMessageResponseListener for InAppMessageResponseListener with fn as_in_app_message_response_listener(
  self,
) {
  self
}

///|
pub extend InAppMessageResponseListener with IsInAppMessageResponseListener::{
  as_in_app_message_response_listener,
}

///|
pub impl @JavaLang.IsObject for InAppMessageResponseListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend InAppMessageResponseListener with @JavaLang.IsObject::{as_object}

///|
let m_in_app_message_response_listener_on_in_app_message_response : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/InAppMessageResponseListener", b"onInAppMessageResponse",
  b"(Lcom/android/billingclient/api/InAppMessageResult;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/InAppMessageResponseListener#onInAppMessageResponse(com.android.billingclient.api.InAppMessageResult)>
pub fn[T : IsInAppMessageResult] InAppMessageResponseListener::on_in_app_message_response(
  self : InAppMessageResponseListener,
  arg0 : T,
) -> Unit {
  let args = m_in_app_message_response_listener_on_in_app_message_response.borrow_args(
    1,
  )
  let held0 = arg0.as_in_app_message_result().as_jobject()
  args.set_obj(0, held0)
  m_in_app_message_response_listener_on_in_app_message_response.invoke_void(
    self.obj,
    args,
  )
  m_in_app_message_response_listener_on_in_app_message_response.release_args()
  @JniRuntime.keepalive(held0)
}

///|
pub fn[T : @JniRuntime.JavaObject] InAppMessageResponseListener::cast(
  obj : T,
) -> InAppMessageResponseListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
pub fn InAppMessageResponseListener::implement(
  on_in_app_message_response : (InAppMessageResult) -> Unit,
) -> InAppMessageResponseListener raise @JniRuntime.JniError {
  let proxy = @JniRuntime.implement(
    [b"com/android/billingclient/api/InAppMessageResponseListener"],
    fn(name, args) {
      if name == "onInAppMessageResponse" && args.length() >= 1 {
        match args[0] {
          Some(obj) =>
            on_in_app_message_response(InAppMessageResult::from_jobject(obj))
          None => ()
        }
      }
      None
    },
  )
  InAppMessageResponseListener::from_jobject(proxy)
}
