///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/UserChoiceBillingListener>
/// java: com.android.billingclient.api.UserChoiceBillingListener
pub struct UserChoiceBillingListener {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for UserChoiceBillingListener with fn as_jobject(
  self,
) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for UserChoiceBillingListener with fn from_jobject(
  obj,
) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for UserChoiceBillingListener with fn static_class_name() {
  Some(b"com/android/billingclient/api/UserChoiceBillingListener")
}

///|
pub impl Eq for UserChoiceBillingListener with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for UserChoiceBillingListener with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for UserChoiceBillingListener with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend UserChoiceBillingListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend UserChoiceBillingListener with Eq::{equal, not_equal}

///|
pub extend UserChoiceBillingListener with Hash::{hash_combine, hash}

///|
pub extend UserChoiceBillingListener with Show::{output, to_string}

///|
pub impl @debug.Debug for UserChoiceBillingListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "UserChoiceBillingListener",
    @debug.Repr::literal(self.obj.to_string()),
  )
}

///|
pub extend UserChoiceBillingListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsUserChoiceBillingListener {
  fn as_user_choice_billing_listener(Self) -> UserChoiceBillingListener
}

///|
pub impl IsUserChoiceBillingListener for UserChoiceBillingListener with fn as_user_choice_billing_listener(
  self,
) {
  self
}

///|
pub extend UserChoiceBillingListener with IsUserChoiceBillingListener::{
  as_user_choice_billing_listener,
}

///|
pub impl @JavaLang.IsObject for UserChoiceBillingListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend UserChoiceBillingListener with @JavaLang.IsObject::{as_object}

///|
let m_user_choice_billing_listener_user_selected_alternative_billing : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/UserChoiceBillingListener", b"userSelectedAlternativeBilling",
  b"(Lcom/android/billingclient/api/UserChoiceDetails;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/UserChoiceBillingListener#userSelectedAlternativeBilling(com.android.billingclient.api.UserChoiceDetails)>
pub fn[T : IsUserChoiceDetails] UserChoiceBillingListener::user_selected_alternative_billing(
  self : UserChoiceBillingListener,
  arg0 : T,
) -> Unit {
  let args = m_user_choice_billing_listener_user_selected_alternative_billing.borrow_args(
    1,
  )
  let held0 = arg0.as_user_choice_details().as_jobject()
  args.set_obj(0, held0)
  m_user_choice_billing_listener_user_selected_alternative_billing.invoke_void(
    self.obj,
    args,
  )
  m_user_choice_billing_listener_user_selected_alternative_billing.release_args()
  @JniRuntime.keepalive(held0)
}

///|
pub fn[T : @JniRuntime.JavaObject] UserChoiceBillingListener::cast(
  obj : T,
) -> UserChoiceBillingListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
pub fn UserChoiceBillingListener::implement(
  user_selected_alternative_billing : (UserChoiceDetails) -> Unit,
) -> UserChoiceBillingListener raise @JniRuntime.JniError {
  let proxy = @JniRuntime.implement(
    [b"com/android/billingclient/api/UserChoiceBillingListener"],
    fn(name, args) {
      if name == "userSelectedAlternativeBilling" && args.length() >= 1 {
        match args[0] {
          Some(obj) =>
            user_selected_alternative_billing(
              UserChoiceDetails::from_jobject(obj),
            )
          None => ()
        }
      }
      None
    },
  )
  UserChoiceBillingListener::from_jobject(proxy)
}
