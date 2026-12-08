///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/ExternalOfferInformationDialogListener>
/// java: com.android.billingclient.api.ExternalOfferInformationDialogListener
pub struct ExternalOfferInformationDialogListener {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for ExternalOfferInformationDialogListener with fn as_jobject(
  self,
) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for ExternalOfferInformationDialogListener with fn from_jobject(
  obj,
) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for ExternalOfferInformationDialogListener with fn static_class_name() {
  Some(b"com/android/billingclient/api/ExternalOfferInformationDialogListener")
}

///|
pub impl Eq for ExternalOfferInformationDialogListener with fn equal(
  self,
  other,
) {
  self.obj == other.obj
}

///|
pub impl Hash for ExternalOfferInformationDialogListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for ExternalOfferInformationDialogListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend ExternalOfferInformationDialogListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend ExternalOfferInformationDialogListener with Eq::{equal, not_equal}

///|
pub extend ExternalOfferInformationDialogListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ExternalOfferInformationDialogListener with Show::{output, to_string}

///|
pub impl @debug.Debug for ExternalOfferInformationDialogListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ExternalOfferInformationDialogListener",
    @debug.Repr::literal(self.obj.to_string()),
  )
}

///|
pub extend ExternalOfferInformationDialogListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsExternalOfferInformationDialogListener {
  fn as_external_offer_information_dialog_listener(Self) -> ExternalOfferInformationDialogListener
}

///|
pub impl IsExternalOfferInformationDialogListener for ExternalOfferInformationDialogListener with fn as_external_offer_information_dialog_listener(
  self,
) {
  self
}

///|
pub extend ExternalOfferInformationDialogListener with IsExternalOfferInformationDialogListener::{
  as_external_offer_information_dialog_listener,
}

///|
pub impl @JavaLang.IsObject for ExternalOfferInformationDialogListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend ExternalOfferInformationDialogListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_external_offer_information_dialog_listener_on_external_offer_information_dialog_response : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/ExternalOfferInformationDialogListener", b"onExternalOfferInformationDialogResponse",
  b"(Lcom/android/billingclient/api/BillingResult;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/ExternalOfferInformationDialogListener#onExternalOfferInformationDialogResponse(com.android.billingclient.api.BillingResult)>
pub fn[T : IsBillingResult] ExternalOfferInformationDialogListener::on_external_offer_information_dialog_response(
  self : ExternalOfferInformationDialogListener,
  arg0 : T,
) -> Unit {
  let args = m_external_offer_information_dialog_listener_on_external_offer_information_dialog_response.borrow_args(
    1,
  )
  let held0 = arg0.as_billing_result().as_jobject()
  args.set_obj(0, held0)
  m_external_offer_information_dialog_listener_on_external_offer_information_dialog_response.invoke_void(
    self.obj,
    args,
  )
  m_external_offer_information_dialog_listener_on_external_offer_information_dialog_response.release_args()
  @JniRuntime.keepalive(held0)
}

///|
pub fn[T : @JniRuntime.JavaObject] ExternalOfferInformationDialogListener::cast(
  obj : T,
) -> ExternalOfferInformationDialogListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
pub fn ExternalOfferInformationDialogListener::implement(
  on_external_offer_information_dialog_response : (BillingResult) -> Unit,
) -> ExternalOfferInformationDialogListener raise @JniRuntime.JniError {
  let proxy = @JniRuntime.implement(
    [b"com/android/billingclient/api/ExternalOfferInformationDialogListener"],
    fn(name, args) {
      if name == "onExternalOfferInformationDialogResponse" &&
        args.length() >= 1 {
        match args[0] {
          Some(obj) =>
            on_external_offer_information_dialog_response(
              BillingResult::from_jobject(obj),
            )
          None => ()
        }
      }
      None
    },
  )
  ExternalOfferInformationDialogListener::from_jobject(proxy)
}
