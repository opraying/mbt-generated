///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/UserChoiceDetails.Product>
/// java: com.android.billingclient.api.UserChoiceDetails$Product
pub struct UserChoiceDetails_Product {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for UserChoiceDetails_Product with fn as_jobject(
  self,
) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for UserChoiceDetails_Product with fn from_jobject(
  obj,
) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for UserChoiceDetails_Product with fn static_class_name() {
  Some(b"com/android/billingclient/api/UserChoiceDetails$Product")
}

///|
pub impl Eq for UserChoiceDetails_Product with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for UserChoiceDetails_Product with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for UserChoiceDetails_Product with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend UserChoiceDetails_Product with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend UserChoiceDetails_Product with Eq::{equal, not_equal}

///|
pub extend UserChoiceDetails_Product with Hash::{hash_combine, hash}

///|
pub extend UserChoiceDetails_Product with Show::{output, to_string}

///|
pub impl @debug.Debug for UserChoiceDetails_Product with fn to_repr(self) {
  @debug.Repr::opaque_(
    "UserChoiceDetails_Product",
    @debug.Repr::literal(self.obj.to_string()),
  )
}

///|
pub extend UserChoiceDetails_Product with @debug.Debug::{to_repr}

///|
pub(open) trait IsUserChoiceDetails_Product {
  fn as_user_choice_details_product(Self) -> UserChoiceDetails_Product
}

///|
pub impl IsUserChoiceDetails_Product for UserChoiceDetails_Product with fn as_user_choice_details_product(
  self,
) {
  self
}

///|
pub extend UserChoiceDetails_Product with IsUserChoiceDetails_Product::{
  as_user_choice_details_product,
}

///|
pub impl @JavaLang.IsObject for UserChoiceDetails_Product with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend UserChoiceDetails_Product with @JavaLang.IsObject::{as_object}

///|
let m_user_choice_details_product_equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/UserChoiceDetails$Product", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/UserChoiceDetails.Product#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] UserChoiceDetails_Product::equals(
  self : UserChoiceDetails_Product,
  o : T?,
) -> Bool {
  let args = m_user_choice_details_product_equals.borrow_args(1)
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  args.set_obj(0, held0)
  let value = m_user_choice_details_product_equals.invoke_bool(self.obj, args)
  m_user_choice_details_product_equals.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_user_choice_details_product_get_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/UserChoiceDetails$Product", b"getId", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/UserChoiceDetails.Product#getId()>
pub fn UserChoiceDetails_Product::get_id(
  self : UserChoiceDetails_Product,
) -> String {
  let args = @JniRuntime.Args::make(0)
  let value = m_user_choice_details_product_get_id.invoke_obj(self.obj, args)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(obj) => obj.as_string()
  }
}

///|
let m_user_choice_details_product_get_offer_token : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/UserChoiceDetails$Product", b"getOfferToken", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/UserChoiceDetails.Product#getOfferToken()>
pub fn UserChoiceDetails_Product::get_offer_token(
  self : UserChoiceDetails_Product,
) -> String? {
  let args = @JniRuntime.Args::make(0)
  let value = m_user_choice_details_product_get_offer_token.invoke_obj(
    self.obj,
    args,
  )
  match value {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
let m_user_choice_details_product_get_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/UserChoiceDetails$Product", b"getType", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/UserChoiceDetails.Product#getType()>
pub fn UserChoiceDetails_Product::get_type(
  self : UserChoiceDetails_Product,
) -> String {
  let args = @JniRuntime.Args::make(0)
  let value = m_user_choice_details_product_get_type.invoke_obj(self.obj, args)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(obj) => obj.as_string()
  }
}

///|
let m_user_choice_details_product_hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/UserChoiceDetails$Product", b"hashCode", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/UserChoiceDetails.Product#hashCode()>
pub fn UserChoiceDetails_Product::hash_code(
  self : UserChoiceDetails_Product,
) -> Int32 {
  let args = @JniRuntime.Args::make(0)
  let value = m_user_choice_details_product_hash_code.invoke_i32(self.obj, args)
  value
}

///|
let m_user_choice_details_product_to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/UserChoiceDetails$Product", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/UserChoiceDetails.Product#toString()>
pub fn UserChoiceDetails_Product::to_string_(
  self : UserChoiceDetails_Product,
) -> String {
  let args = @JniRuntime.Args::make(0)
  let value = m_user_choice_details_product_to_string_.invoke_obj(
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
pub fn[T : @JniRuntime.JavaObject] UserChoiceDetails_Product::cast(
  obj : T,
) -> UserChoiceDetails_Product? {
  @JniRuntime.cast(obj.as_jobject())
}
