///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/UserChoiceDetails>
/// java: com.android.billingclient.api.UserChoiceDetails
pub struct UserChoiceDetails {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for UserChoiceDetails with fn as_jobject(self) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for UserChoiceDetails with fn from_jobject(obj) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for UserChoiceDetails with fn static_class_name() {
  Some(b"com/android/billingclient/api/UserChoiceDetails")
}

///|
pub impl Eq for UserChoiceDetails with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for UserChoiceDetails with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for UserChoiceDetails with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend UserChoiceDetails with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend UserChoiceDetails with Eq::{equal, not_equal}

///|
pub extend UserChoiceDetails with Hash::{hash_combine, hash}

///|
pub extend UserChoiceDetails with Show::{output, to_string}

///|
pub impl @debug.Debug for UserChoiceDetails with fn to_repr(self) {
  @debug.Repr::opaque_(
    "UserChoiceDetails",
    @debug.Repr::literal(self.obj.to_string()),
  )
}

///|
pub extend UserChoiceDetails with @debug.Debug::{to_repr}

///|
pub(open) trait IsUserChoiceDetails {
  fn as_user_choice_details(Self) -> UserChoiceDetails
}

///|
pub impl IsUserChoiceDetails for UserChoiceDetails with fn as_user_choice_details(
  self,
) {
  self
}

///|
pub extend UserChoiceDetails with IsUserChoiceDetails::{as_user_choice_details}

///|
pub impl @JavaLang.IsObject for UserChoiceDetails with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend UserChoiceDetails with @JavaLang.IsObject::{as_object}

///|
let m_user_choice_details_get_external_transaction_token : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/UserChoiceDetails", b"getExternalTransactionToken",
  b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/UserChoiceDetails#getExternalTransactionToken()>
pub fn UserChoiceDetails::get_external_transaction_token(
  self : UserChoiceDetails,
) -> String {
  let args = @JniRuntime.Args::make(0)
  let value = m_user_choice_details_get_external_transaction_token.invoke_obj(
    self.obj,
    args,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(obj) => obj.as_string()
  }
}

///|
let m_user_choice_details_get_original_external_transaction_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/UserChoiceDetails", b"getOriginalExternalTransactionId",
  b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/UserChoiceDetails#getOriginalExternalTransactionId()>
pub fn UserChoiceDetails::get_original_external_transaction_id(
  self : UserChoiceDetails,
) -> String? {
  let args = @JniRuntime.Args::make(0)
  let value = m_user_choice_details_get_original_external_transaction_id.invoke_obj(
    self.obj,
    args,
  )
  match value {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
let m_user_choice_details_get_products : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/UserChoiceDetails", b"getProducts", b"()Ljava/util/List;",
  false,
)

///|
/// signature: ()Ljava/util/List<Lcom/android/billingclient/api/UserChoiceDetails$Product;>;
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/UserChoiceDetails#getProducts()>
pub fn UserChoiceDetails::get_products(
  self : UserChoiceDetails,
) -> @JavaUtil.List[UserChoiceDetails_Product] {
  let args = @JniRuntime.Args::make(0)
  let value = m_user_choice_details_get_products.invoke_obj(self.obj, args)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] UserChoiceDetails::cast(
  obj : T,
) -> UserChoiceDetails? {
  @JniRuntime.cast(obj.as_jobject())
}
