///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/ProductDetails.SubscriptionOfferDetails>
/// java: com.android.billingclient.api.ProductDetails$SubscriptionOfferDetails
pub struct ProductDetails_SubscriptionOfferDetails {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for ProductDetails_SubscriptionOfferDetails with fn as_jobject(
  self,
) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for ProductDetails_SubscriptionOfferDetails with fn from_jobject(
  obj,
) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for ProductDetails_SubscriptionOfferDetails with fn static_class_name() {
  Some(b"com/android/billingclient/api/ProductDetails$SubscriptionOfferDetails")
}

///|
pub impl Eq for ProductDetails_SubscriptionOfferDetails with fn equal(
  self,
  other,
) {
  self.obj == other.obj
}

///|
pub impl Hash for ProductDetails_SubscriptionOfferDetails with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for ProductDetails_SubscriptionOfferDetails with fn output(
  self,
  logger,
) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend ProductDetails_SubscriptionOfferDetails with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend ProductDetails_SubscriptionOfferDetails with Eq::{equal, not_equal}

///|
pub extend ProductDetails_SubscriptionOfferDetails with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ProductDetails_SubscriptionOfferDetails with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ProductDetails_SubscriptionOfferDetails with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ProductDetails_SubscriptionOfferDetails",
    @debug.Repr::literal(self.obj.to_string()),
  )
}

///|
pub extend ProductDetails_SubscriptionOfferDetails with @debug.Debug::{to_repr}

///|
pub(open) trait IsProductDetails_SubscriptionOfferDetails {
  fn as_product_details_subscription_offer_details(Self) -> ProductDetails_SubscriptionOfferDetails
}

///|
pub impl IsProductDetails_SubscriptionOfferDetails for ProductDetails_SubscriptionOfferDetails with fn as_product_details_subscription_offer_details(
  self,
) {
  self
}

///|
pub extend ProductDetails_SubscriptionOfferDetails with IsProductDetails_SubscriptionOfferDetails::{
  as_product_details_subscription_offer_details,
}

///|
pub impl @JavaLang.IsObject for ProductDetails_SubscriptionOfferDetails with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend ProductDetails_SubscriptionOfferDetails with @JavaLang.IsObject::{
  as_object,
}

///|
let m_product_details_subscription_offer_details_get_base_plan_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/ProductDetails$SubscriptionOfferDetails", b"getBasePlanId",
  b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/ProductDetails.SubscriptionOfferDetails#getBasePlanId()>
pub fn ProductDetails_SubscriptionOfferDetails::get_base_plan_id(
  self : ProductDetails_SubscriptionOfferDetails,
) -> String {
  let args = @JniRuntime.Args::make(0)
  let value = m_product_details_subscription_offer_details_get_base_plan_id.invoke_obj(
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
let m_product_details_subscription_offer_details_get_installment_plan_details : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/ProductDetails$SubscriptionOfferDetails", b"getInstallmentPlanDetails",
  b"()Lcom/android/billingclient/api/ProductDetails$InstallmentPlanDetails;", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/ProductDetails.SubscriptionOfferDetails#getInstallmentPlanDetails()>
pub fn ProductDetails_SubscriptionOfferDetails::get_installment_plan_details(
  self : ProductDetails_SubscriptionOfferDetails,
) -> ProductDetails_InstallmentPlanDetails? {
  let args = @JniRuntime.Args::make(0)
  let value = m_product_details_subscription_offer_details_get_installment_plan_details.invoke_obj(
    self.obj,
    args,
  )
  match value {
    None => None
    Some(obj) => Some(ProductDetails_InstallmentPlanDetails::from_jobject(obj))
  }
}

///|
let m_product_details_subscription_offer_details_get_offer_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/ProductDetails$SubscriptionOfferDetails", b"getOfferId",
  b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/ProductDetails.SubscriptionOfferDetails#getOfferId()>
pub fn ProductDetails_SubscriptionOfferDetails::get_offer_id(
  self : ProductDetails_SubscriptionOfferDetails,
) -> String? {
  let args = @JniRuntime.Args::make(0)
  let value = m_product_details_subscription_offer_details_get_offer_id.invoke_obj(
    self.obj,
    args,
  )
  match value {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
let m_product_details_subscription_offer_details_get_offer_tags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/ProductDetails$SubscriptionOfferDetails", b"getOfferTags",
  b"()Ljava/util/List;", false,
)

///|
/// signature: ()Ljava/util/List<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/ProductDetails.SubscriptionOfferDetails#getOfferTags()>
pub fn ProductDetails_SubscriptionOfferDetails::get_offer_tags(
  self : ProductDetails_SubscriptionOfferDetails,
) -> @JavaUtil.List[@JavaLang.JString] {
  let args = @JniRuntime.Args::make(0)
  let value = m_product_details_subscription_offer_details_get_offer_tags.invoke_obj(
    self.obj,
    args,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_product_details_subscription_offer_details_get_offer_token : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/ProductDetails$SubscriptionOfferDetails", b"getOfferToken",
  b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/ProductDetails.SubscriptionOfferDetails#getOfferToken()>
pub fn ProductDetails_SubscriptionOfferDetails::get_offer_token(
  self : ProductDetails_SubscriptionOfferDetails,
) -> String {
  let args = @JniRuntime.Args::make(0)
  let value = m_product_details_subscription_offer_details_get_offer_token.invoke_obj(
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
let m_product_details_subscription_offer_details_get_pricing_phases : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/ProductDetails$SubscriptionOfferDetails", b"getPricingPhases",
  b"()Lcom/android/billingclient/api/ProductDetails$PricingPhases;", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/ProductDetails.SubscriptionOfferDetails#getPricingPhases()>
pub fn ProductDetails_SubscriptionOfferDetails::get_pricing_phases(
  self : ProductDetails_SubscriptionOfferDetails,
) -> ProductDetails_PricingPhases {
  let args = @JniRuntime.Args::make(0)
  let value = m_product_details_subscription_offer_details_get_pricing_phases.invoke_obj(
    self.obj,
    args,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ProductDetails_PricingPhases::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ProductDetails_PricingPhases::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ProductDetails_SubscriptionOfferDetails::cast(
  obj : T,
) -> ProductDetails_SubscriptionOfferDetails? {
  @JniRuntime.cast(obj.as_jobject())
}
