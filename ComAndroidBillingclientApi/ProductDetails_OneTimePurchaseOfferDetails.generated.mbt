///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/ProductDetails.OneTimePurchaseOfferDetails>
/// java: com.android.billingclient.api.ProductDetails$OneTimePurchaseOfferDetails
pub struct ProductDetails_OneTimePurchaseOfferDetails {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for ProductDetails_OneTimePurchaseOfferDetails with fn as_jobject(
  self,
) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for ProductDetails_OneTimePurchaseOfferDetails with fn from_jobject(
  obj,
) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for ProductDetails_OneTimePurchaseOfferDetails with fn static_class_name() {
  Some(
    b"com/android/billingclient/api/ProductDetails$OneTimePurchaseOfferDetails",
  )
}

///|
pub impl Eq for ProductDetails_OneTimePurchaseOfferDetails with fn equal(
  self,
  other,
) {
  self.obj == other.obj
}

///|
pub impl Hash for ProductDetails_OneTimePurchaseOfferDetails with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for ProductDetails_OneTimePurchaseOfferDetails with fn output(
  self,
  logger,
) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend ProductDetails_OneTimePurchaseOfferDetails with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend ProductDetails_OneTimePurchaseOfferDetails with Eq::{
  equal,
  not_equal,
}

///|
pub extend ProductDetails_OneTimePurchaseOfferDetails with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ProductDetails_OneTimePurchaseOfferDetails with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ProductDetails_OneTimePurchaseOfferDetails with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ProductDetails_OneTimePurchaseOfferDetails",
    @debug.Repr::literal(self.obj.to_string()),
  )
}

///|
pub extend ProductDetails_OneTimePurchaseOfferDetails with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsProductDetails_OneTimePurchaseOfferDetails {
  fn as_product_details_one_time_purchase_offer_details(Self) -> ProductDetails_OneTimePurchaseOfferDetails
}

///|
pub impl IsProductDetails_OneTimePurchaseOfferDetails for ProductDetails_OneTimePurchaseOfferDetails with fn as_product_details_one_time_purchase_offer_details(
  self,
) {
  self
}

///|
pub extend ProductDetails_OneTimePurchaseOfferDetails with IsProductDetails_OneTimePurchaseOfferDetails::{
  as_product_details_one_time_purchase_offer_details,
}

///|
pub impl @JavaLang.IsObject for ProductDetails_OneTimePurchaseOfferDetails with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend ProductDetails_OneTimePurchaseOfferDetails with @JavaLang.IsObject::{
  as_object,
}

///|
let m_product_details_one_time_purchase_offer_details_get_formatted_price : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/ProductDetails$OneTimePurchaseOfferDetails", b"getFormattedPrice",
  b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/ProductDetails.OneTimePurchaseOfferDetails#getFormattedPrice()>
pub fn ProductDetails_OneTimePurchaseOfferDetails::get_formatted_price(
  self : ProductDetails_OneTimePurchaseOfferDetails,
) -> String {
  let args = @JniRuntime.Args::make(0)
  let value = m_product_details_one_time_purchase_offer_details_get_formatted_price.invoke_obj(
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
let m_product_details_one_time_purchase_offer_details_get_price_amount_micros : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/ProductDetails$OneTimePurchaseOfferDetails", b"getPriceAmountMicros",
  b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/ProductDetails.OneTimePurchaseOfferDetails#getPriceAmountMicros()>
pub fn ProductDetails_OneTimePurchaseOfferDetails::get_price_amount_micros(
  self : ProductDetails_OneTimePurchaseOfferDetails,
) -> Int64 {
  let args = @JniRuntime.Args::make(0)
  let value = m_product_details_one_time_purchase_offer_details_get_price_amount_micros.invoke_i64(
    self.obj,
    args,
  )
  value
}

///|
let m_product_details_one_time_purchase_offer_details_get_price_currency_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/ProductDetails$OneTimePurchaseOfferDetails", b"getPriceCurrencyCode",
  b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/ProductDetails.OneTimePurchaseOfferDetails#getPriceCurrencyCode()>
pub fn ProductDetails_OneTimePurchaseOfferDetails::get_price_currency_code(
  self : ProductDetails_OneTimePurchaseOfferDetails,
) -> String {
  let args = @JniRuntime.Args::make(0)
  let value = m_product_details_one_time_purchase_offer_details_get_price_currency_code.invoke_obj(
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
let m_product_details_one_time_purchase_offer_details_zza : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/ProductDetails$OneTimePurchaseOfferDetails", b"zza",
  b"()Lcom/android/billingclient/api/zzcs;", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/ProductDetails.OneTimePurchaseOfferDetails#zza()>
pub fn ProductDetails_OneTimePurchaseOfferDetails::zza(
  self : ProductDetails_OneTimePurchaseOfferDetails,
) -> Zzcs? {
  let args = @JniRuntime.Args::make(0)
  let value = m_product_details_one_time_purchase_offer_details_zza.invoke_obj(
    self.obj,
    args,
  )
  match value {
    None => None
    Some(obj) => Some(Zzcs::from_jobject(obj))
  }
}

///|
let m_product_details_one_time_purchase_offer_details_zzb : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/ProductDetails$OneTimePurchaseOfferDetails", b"zzb",
  b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/ProductDetails.OneTimePurchaseOfferDetails#zzb()>
pub fn ProductDetails_OneTimePurchaseOfferDetails::zzb(
  self : ProductDetails_OneTimePurchaseOfferDetails,
) -> String? {
  let args = @JniRuntime.Args::make(0)
  let value = m_product_details_one_time_purchase_offer_details_zzb.invoke_obj(
    self.obj,
    args,
  )
  match value {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ProductDetails_OneTimePurchaseOfferDetails::cast(
  obj : T,
) -> ProductDetails_OneTimePurchaseOfferDetails? {
  @JniRuntime.cast(obj.as_jobject())
}
