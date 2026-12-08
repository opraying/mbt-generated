///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/ProductDetails.PricingPhase>
/// java: com.android.billingclient.api.ProductDetails$PricingPhase
pub struct ProductDetails_PricingPhase {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for ProductDetails_PricingPhase with fn as_jobject(
  self,
) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for ProductDetails_PricingPhase with fn from_jobject(
  obj,
) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for ProductDetails_PricingPhase with fn static_class_name() {
  Some(b"com/android/billingclient/api/ProductDetails$PricingPhase")
}

///|
pub impl Eq for ProductDetails_PricingPhase with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for ProductDetails_PricingPhase with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for ProductDetails_PricingPhase with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend ProductDetails_PricingPhase with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend ProductDetails_PricingPhase with Eq::{equal, not_equal}

///|
pub extend ProductDetails_PricingPhase with Hash::{hash_combine, hash}

///|
pub extend ProductDetails_PricingPhase with Show::{output, to_string}

///|
pub impl @debug.Debug for ProductDetails_PricingPhase with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ProductDetails_PricingPhase",
    @debug.Repr::literal(self.obj.to_string()),
  )
}

///|
pub extend ProductDetails_PricingPhase with @debug.Debug::{to_repr}

///|
pub(open) trait IsProductDetails_PricingPhase {
  fn as_product_details_pricing_phase(Self) -> ProductDetails_PricingPhase
}

///|
pub impl IsProductDetails_PricingPhase for ProductDetails_PricingPhase with fn as_product_details_pricing_phase(
  self,
) {
  self
}

///|
pub extend ProductDetails_PricingPhase with IsProductDetails_PricingPhase::{
  as_product_details_pricing_phase,
}

///|
pub impl @JavaLang.IsObject for ProductDetails_PricingPhase with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend ProductDetails_PricingPhase with @JavaLang.IsObject::{as_object}

///|
let m_product_details_pricing_phase_get_billing_cycle_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/ProductDetails$PricingPhase", b"getBillingCycleCount",
  b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/ProductDetails.PricingPhase#getBillingCycleCount()>
pub fn ProductDetails_PricingPhase::get_billing_cycle_count(
  self : ProductDetails_PricingPhase,
) -> Int32 {
  let args = @JniRuntime.Args::make(0)
  let value = m_product_details_pricing_phase_get_billing_cycle_count.invoke_i32(
    self.obj,
    args,
  )
  value
}

///|
let m_product_details_pricing_phase_get_billing_period : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/ProductDetails$PricingPhase", b"getBillingPeriod",
  b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/ProductDetails.PricingPhase#getBillingPeriod()>
pub fn ProductDetails_PricingPhase::get_billing_period(
  self : ProductDetails_PricingPhase,
) -> String {
  let args = @JniRuntime.Args::make(0)
  let value = m_product_details_pricing_phase_get_billing_period.invoke_obj(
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
let m_product_details_pricing_phase_get_formatted_price : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/ProductDetails$PricingPhase", b"getFormattedPrice",
  b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/ProductDetails.PricingPhase#getFormattedPrice()>
pub fn ProductDetails_PricingPhase::get_formatted_price(
  self : ProductDetails_PricingPhase,
) -> String {
  let args = @JniRuntime.Args::make(0)
  let value = m_product_details_pricing_phase_get_formatted_price.invoke_obj(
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
let m_product_details_pricing_phase_get_price_amount_micros : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/ProductDetails$PricingPhase", b"getPriceAmountMicros",
  b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/ProductDetails.PricingPhase#getPriceAmountMicros()>
pub fn ProductDetails_PricingPhase::get_price_amount_micros(
  self : ProductDetails_PricingPhase,
) -> Int64 {
  let args = @JniRuntime.Args::make(0)
  let value = m_product_details_pricing_phase_get_price_amount_micros.invoke_i64(
    self.obj,
    args,
  )
  value
}

///|
let m_product_details_pricing_phase_get_price_currency_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/ProductDetails$PricingPhase", b"getPriceCurrencyCode",
  b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/ProductDetails.PricingPhase#getPriceCurrencyCode()>
pub fn ProductDetails_PricingPhase::get_price_currency_code(
  self : ProductDetails_PricingPhase,
) -> String {
  let args = @JniRuntime.Args::make(0)
  let value = m_product_details_pricing_phase_get_price_currency_code.invoke_obj(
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
let m_product_details_pricing_phase_get_recurrence_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/ProductDetails$PricingPhase", b"getRecurrenceMode",
  b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/ProductDetails.PricingPhase#getRecurrenceMode()>
pub fn ProductDetails_PricingPhase::get_recurrence_mode(
  self : ProductDetails_PricingPhase,
) -> Int32 {
  let args = @JniRuntime.Args::make(0)
  let value = m_product_details_pricing_phase_get_recurrence_mode.invoke_i32(
    self.obj,
    args,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] ProductDetails_PricingPhase::cast(
  obj : T,
) -> ProductDetails_PricingPhase? {
  @JniRuntime.cast(obj.as_jobject())
}
