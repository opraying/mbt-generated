///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/ProductDetails>
/// java: com.android.billingclient.api.ProductDetails
pub struct ProductDetails {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for ProductDetails with fn as_jobject(self) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for ProductDetails with fn from_jobject(obj) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for ProductDetails with fn static_class_name() {
  Some(b"com/android/billingclient/api/ProductDetails")
}

///|
pub impl Eq for ProductDetails with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for ProductDetails with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for ProductDetails with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend ProductDetails with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend ProductDetails with Eq::{equal, not_equal}

///|
pub extend ProductDetails with Hash::{hash_combine, hash}

///|
pub extend ProductDetails with Show::{output, to_string}

///|
pub impl @debug.Debug for ProductDetails with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ProductDetails",
    @debug.Repr::literal(self.obj.to_string()),
  )
}

///|
pub extend ProductDetails with @debug.Debug::{to_repr}

///|
pub(open) trait IsProductDetails {
  fn as_product_details(Self) -> ProductDetails
}

///|
pub impl IsProductDetails for ProductDetails with fn as_product_details(self) {
  self
}

///|
pub extend ProductDetails with IsProductDetails::{as_product_details}

///|
pub impl @JavaLang.IsObject for ProductDetails with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend ProductDetails with @JavaLang.IsObject::{as_object}

///|
let m_product_details_equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/ProductDetails", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/ProductDetails#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] ProductDetails::equals(
  self : ProductDetails,
  o : T?,
) -> Bool {
  let args = m_product_details_equals.borrow_args(1)
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  args.set_obj(0, held0)
  let value = m_product_details_equals.invoke_bool(self.obj, args)
  m_product_details_equals.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_product_details_get_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/ProductDetails", b"getDescription", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/ProductDetails#getDescription()>
pub fn ProductDetails::get_description(self : ProductDetails) -> String {
  let args = @JniRuntime.Args::make(0)
  let value = m_product_details_get_description.invoke_obj(self.obj, args)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(obj) => obj.as_string()
  }
}

///|
let m_product_details_get_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/ProductDetails", b"getName", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/ProductDetails#getName()>
pub fn ProductDetails::get_name(self : ProductDetails) -> String {
  let args = @JniRuntime.Args::make(0)
  let value = m_product_details_get_name.invoke_obj(self.obj, args)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(obj) => obj.as_string()
  }
}

///|
let m_product_details_get_one_time_purchase_offer_details : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/ProductDetails", b"getOneTimePurchaseOfferDetails",
  b"()Lcom/android/billingclient/api/ProductDetails$OneTimePurchaseOfferDetails;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/ProductDetails#getOneTimePurchaseOfferDetails()>
pub fn ProductDetails::get_one_time_purchase_offer_details(
  self : ProductDetails,
) -> ProductDetails_OneTimePurchaseOfferDetails? {
  let args = @JniRuntime.Args::make(0)
  let value = m_product_details_get_one_time_purchase_offer_details.invoke_obj(
    self.obj,
    args,
  )
  match value {
    None => None
    Some(obj) =>
      Some(ProductDetails_OneTimePurchaseOfferDetails::from_jobject(obj))
  }
}

///|
let m_product_details_get_product_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/ProductDetails", b"getProductId", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/ProductDetails#getProductId()>
pub fn ProductDetails::get_product_id(self : ProductDetails) -> String {
  let args = @JniRuntime.Args::make(0)
  let value = m_product_details_get_product_id.invoke_obj(self.obj, args)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(obj) => obj.as_string()
  }
}

///|
let m_product_details_get_product_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/ProductDetails", b"getProductType", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/ProductDetails#getProductType()>
pub fn ProductDetails::get_product_type(self : ProductDetails) -> String {
  let args = @JniRuntime.Args::make(0)
  let value = m_product_details_get_product_type.invoke_obj(self.obj, args)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(obj) => obj.as_string()
  }
}

///|
let m_product_details_get_subscription_offer_details : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/ProductDetails", b"getSubscriptionOfferDetails",
  b"()Ljava/util/List;", false,
)

///|
/// signature: ()Ljava/util/List<Lcom/android/billingclient/api/ProductDetails$SubscriptionOfferDetails;>;
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/ProductDetails#getSubscriptionOfferDetails()>
pub fn ProductDetails::get_subscription_offer_details(
  self : ProductDetails,
) -> @JavaUtil.List[ProductDetails_SubscriptionOfferDetails]? {
  let args = @JniRuntime.Args::make(0)
  let value = m_product_details_get_subscription_offer_details.invoke_obj(
    self.obj,
    args,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
let m_product_details_get_title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/ProductDetails", b"getTitle", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/ProductDetails#getTitle()>
pub fn ProductDetails::get_title(self : ProductDetails) -> String {
  let args = @JniRuntime.Args::make(0)
  let value = m_product_details_get_title.invoke_obj(self.obj, args)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(obj) => obj.as_string()
  }
}

///|
let m_product_details_hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/ProductDetails", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/ProductDetails#hashCode()>
pub fn ProductDetails::hash_code(self : ProductDetails) -> Int32 {
  let args = @JniRuntime.Args::make(0)
  let value = m_product_details_hash_code.invoke_i32(self.obj, args)
  value
}

///|
let m_product_details_to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/ProductDetails", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/ProductDetails#toString()>
pub fn ProductDetails::to_string_(self : ProductDetails) -> String {
  let args = @JniRuntime.Args::make(0)
  let value = m_product_details_to_string_.invoke_obj(self.obj, args)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(obj) => obj.as_string()
  }
}

///|
let m_product_details_zza : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/ProductDetails", b"zza", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/ProductDetails#zza()>
pub fn ProductDetails::zza(self : ProductDetails) -> String {
  let args = @JniRuntime.Args::make(0)
  let value = m_product_details_zza.invoke_obj(self.obj, args)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(obj) => obj.as_string()
  }
}

///|
let m_product_details_zzc : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/ProductDetails", b"zzc", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/ProductDetails#zzc()>
pub fn ProductDetails::zzc(self : ProductDetails) -> String? {
  let args = @JniRuntime.Args::make(0)
  let value = m_product_details_zzc.invoke_obj(self.obj, args)
  match value {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ProductDetails::cast(
  obj : T,
) -> ProductDetails? {
  @JniRuntime.cast(obj.as_jobject())
}
