///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/AlternativeBillingOnlyInformationDialogListener>
/// java: com.android.billingclient.api.AlternativeBillingOnlyInformationDialogListener
pub struct AlternativeBillingOnlyInformationDialogListener {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for AlternativeBillingOnlyInformationDialogListener with fn as_jobject(
  self,
) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for AlternativeBillingOnlyInformationDialogListener with fn from_jobject(
  obj,
) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for AlternativeBillingOnlyInformationDialogListener with fn static_class_name() {
  Some(
    b"com/android/billingclient/api/AlternativeBillingOnlyInformationDialogListener",
  )
}

///|
pub impl Eq for AlternativeBillingOnlyInformationDialogListener with fn equal(
  self,
  other,
) {
  self.obj == other.obj
}

///|
pub impl Hash for AlternativeBillingOnlyInformationDialogListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for AlternativeBillingOnlyInformationDialogListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend AlternativeBillingOnlyInformationDialogListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend AlternativeBillingOnlyInformationDialogListener with Eq::{
  equal,
  not_equal,
}

///|
pub extend AlternativeBillingOnlyInformationDialogListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend AlternativeBillingOnlyInformationDialogListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for AlternativeBillingOnlyInformationDialogListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "AlternativeBillingOnlyInformationDialogListener",
    @debug.Repr::literal(self.obj.to_string()),
  )
}

///|
pub extend AlternativeBillingOnlyInformationDialogListener with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsAlternativeBillingOnlyInformationDialogListener {
  fn as_alternative_billing_only_information_dialog_listener(Self) -> AlternativeBillingOnlyInformationDialogListener
}

///|
pub impl IsAlternativeBillingOnlyInformationDialogListener for AlternativeBillingOnlyInformationDialogListener with fn as_alternative_billing_only_information_dialog_listener(
  self,
) {
  self
}

///|
pub extend AlternativeBillingOnlyInformationDialogListener with IsAlternativeBillingOnlyInformationDialogListener::{
  as_alternative_billing_only_information_dialog_listener,
}

///|
pub impl @JavaLang.IsObject for AlternativeBillingOnlyInformationDialogListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend AlternativeBillingOnlyInformationDialogListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_alternative_billing_only_information_dialog_listener_on_alternative_billing_only_information_dialog_response : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/AlternativeBillingOnlyInformationDialogListener",
  b"onAlternativeBillingOnlyInformationDialogResponse", b"(Lcom/android/billingclient/api/BillingResult;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/AlternativeBillingOnlyInformationDialogListener#onAlternativeBillingOnlyInformationDialogResponse(com.android.billingclient.api.BillingResult)>
pub fn[T : IsBillingResult] AlternativeBillingOnlyInformationDialogListener::on_alternative_billing_only_information_dialog_response(
  self : AlternativeBillingOnlyInformationDialogListener,
  arg0 : T,
) -> Unit {
  let args = m_alternative_billing_only_information_dialog_listener_on_alternative_billing_only_information_dialog_response.borrow_args(
    1,
  )
  let held0 = arg0.as_billing_result().as_jobject()
  args.set_obj(0, held0)
  m_alternative_billing_only_information_dialog_listener_on_alternative_billing_only_information_dialog_response.invoke_void(
    self.obj,
    args,
  )
  m_alternative_billing_only_information_dialog_listener_on_alternative_billing_only_information_dialog_response.release_args()
  @JniRuntime.keepalive(held0)
}

///|
pub fn[T : @JniRuntime.JavaObject] AlternativeBillingOnlyInformationDialogListener::cast(
  obj : T,
) -> AlternativeBillingOnlyInformationDialogListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
pub fn AlternativeBillingOnlyInformationDialogListener::implement(
  on_alternative_billing_only_information_dialog_response : (BillingResult) -> Unit,
) -> AlternativeBillingOnlyInformationDialogListener raise @JniRuntime.JniError {
  let proxy = @JniRuntime.implement(
    [
      b"com/android/billingclient/api/AlternativeBillingOnlyInformationDialogListener",
    ],
    fn(name, args) {
      if name == "onAlternativeBillingOnlyInformationDialogResponse" &&
        args.length() >= 1 {
        match args[0] {
          Some(obj) =>
            on_alternative_billing_only_information_dialog_response(
              BillingResult::from_jobject(obj),
            )
          None => ()
        }
      }
      None
    },
  )
  AlternativeBillingOnlyInformationDialogListener::from_jobject(proxy)
}
