///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/ProductDetails.PricingPhases>
/// java: com.android.billingclient.api.ProductDetails$PricingPhases
pub struct ProductDetails_PricingPhases {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for ProductDetails_PricingPhases with fn as_jobject(
  self,
) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for ProductDetails_PricingPhases with fn from_jobject(
  obj,
) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for ProductDetails_PricingPhases with fn static_class_name() {
  Some(b"com/android/billingclient/api/ProductDetails$PricingPhases")
}

///|
pub impl Eq for ProductDetails_PricingPhases with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for ProductDetails_PricingPhases with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for ProductDetails_PricingPhases with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend ProductDetails_PricingPhases with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend ProductDetails_PricingPhases with Eq::{equal, not_equal}

///|
pub extend ProductDetails_PricingPhases with Hash::{hash_combine, hash}

///|
pub extend ProductDetails_PricingPhases with Show::{output, to_string}

///|
pub impl @debug.Debug for ProductDetails_PricingPhases with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ProductDetails_PricingPhases",
    @debug.Repr::literal(self.obj.to_string()),
  )
}

///|
pub extend ProductDetails_PricingPhases with @debug.Debug::{to_repr}

///|
pub(open) trait IsProductDetails_PricingPhases {
  fn as_product_details_pricing_phases(Self) -> ProductDetails_PricingPhases
}

///|
pub impl IsProductDetails_PricingPhases for ProductDetails_PricingPhases with fn as_product_details_pricing_phases(
  self,
) {
  self
}

///|
pub extend ProductDetails_PricingPhases with IsProductDetails_PricingPhases::{
  as_product_details_pricing_phases,
}

///|
pub impl @JavaLang.IsObject for ProductDetails_PricingPhases with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend ProductDetails_PricingPhases with @JavaLang.IsObject::{as_object}

///|
let m_product_details_pricing_phases_get_pricing_phase_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/ProductDetails$PricingPhases", b"getPricingPhaseList",
  b"()Ljava/util/List;", false,
)

///|
/// signature: ()Ljava/util/List<Lcom/android/billingclient/api/ProductDetails$PricingPhase;>;
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/ProductDetails.PricingPhases#getPricingPhaseList()>
pub fn ProductDetails_PricingPhases::get_pricing_phase_list(
  self : ProductDetails_PricingPhases,
) -> @JavaUtil.List[ProductDetails_PricingPhase] {
  let args = @JniRuntime.Args::make(0)
  let value = m_product_details_pricing_phases_get_pricing_phase_list.invoke_obj(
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
pub fn[T : @JniRuntime.JavaObject] ProductDetails_PricingPhases::cast(
  obj : T,
) -> ProductDetails_PricingPhases? {
  @JniRuntime.cast(obj.as_jobject())
}
