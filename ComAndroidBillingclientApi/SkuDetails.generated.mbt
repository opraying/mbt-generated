///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/SkuDetails>
/// java: com.android.billingclient.api.SkuDetails
pub struct SkuDetails {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for SkuDetails with fn as_jobject(self) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for SkuDetails with fn from_jobject(obj) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for SkuDetails with fn static_class_name() {
  Some(b"com/android/billingclient/api/SkuDetails")
}

///|
pub impl Eq for SkuDetails with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for SkuDetails with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for SkuDetails with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend SkuDetails with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend SkuDetails with Eq::{equal, not_equal}

///|
pub extend SkuDetails with Hash::{hash_combine, hash}

///|
pub extend SkuDetails with Show::{output, to_string}

///|
pub impl @debug.Debug for SkuDetails with fn to_repr(self) {
  @debug.Repr::opaque_("SkuDetails", @debug.Repr::literal(self.obj.to_string()))
}

///|
pub extend SkuDetails with @debug.Debug::{to_repr}

///|
pub(open) trait IsSkuDetails {
  fn as_sku_details(Self) -> SkuDetails
}

///|
pub impl IsSkuDetails for SkuDetails with fn as_sku_details(self) {
  self
}

///|
pub extend SkuDetails with IsSkuDetails::{as_sku_details}

///|
pub impl @JavaLang.IsObject for SkuDetails with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend SkuDetails with @JavaLang.IsObject::{as_object}

///|
let m_sku_details_equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/SkuDetails", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/SkuDetails#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] SkuDetails::equals(
  self : SkuDetails,
  o : T?,
) -> Bool {
  let args = m_sku_details_equals.borrow_args(1)
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  args.set_obj(0, held0)
  let value = m_sku_details_equals.invoke_bool(self.obj, args)
  m_sku_details_equals.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_sku_details_get_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/SkuDetails", b"getDescription", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/SkuDetails#getDescription()>
pub fn SkuDetails::get_description(self : SkuDetails) -> String {
  let args = @JniRuntime.Args::make(0)
  let value = m_sku_details_get_description.invoke_obj(self.obj, args)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(obj) => obj.as_string()
  }
}

///|
let m_sku_details_get_free_trial_period : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/SkuDetails", b"getFreeTrialPeriod", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/SkuDetails#getFreeTrialPeriod()>
pub fn SkuDetails::get_free_trial_period(self : SkuDetails) -> String {
  let args = @JniRuntime.Args::make(0)
  let value = m_sku_details_get_free_trial_period.invoke_obj(self.obj, args)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(obj) => obj.as_string()
  }
}

///|
let m_sku_details_get_icon_url : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/SkuDetails", b"getIconUrl", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/SkuDetails#getIconUrl()>
pub fn SkuDetails::get_icon_url(self : SkuDetails) -> String {
  let args = @JniRuntime.Args::make(0)
  let value = m_sku_details_get_icon_url.invoke_obj(self.obj, args)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(obj) => obj.as_string()
  }
}

///|
let m_sku_details_get_introductory_price : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/SkuDetails", b"getIntroductoryPrice", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/SkuDetails#getIntroductoryPrice()>
pub fn SkuDetails::get_introductory_price(self : SkuDetails) -> String {
  let args = @JniRuntime.Args::make(0)
  let value = m_sku_details_get_introductory_price.invoke_obj(self.obj, args)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(obj) => obj.as_string()
  }
}

///|
let m_sku_details_get_introductory_price_amount_micros : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/SkuDetails", b"getIntroductoryPriceAmountMicros",
  b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/SkuDetails#getIntroductoryPriceAmountMicros()>
pub fn SkuDetails::get_introductory_price_amount_micros(
  self : SkuDetails,
) -> Int64 {
  let args = @JniRuntime.Args::make(0)
  let value = m_sku_details_get_introductory_price_amount_micros.invoke_i64(
    self.obj,
    args,
  )
  value
}

///|
let m_sku_details_get_introductory_price_cycles : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/SkuDetails", b"getIntroductoryPriceCycles", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/SkuDetails#getIntroductoryPriceCycles()>
pub fn SkuDetails::get_introductory_price_cycles(self : SkuDetails) -> Int32 {
  let args = @JniRuntime.Args::make(0)
  let value = m_sku_details_get_introductory_price_cycles.invoke_i32(
    self.obj,
    args,
  )
  value
}

///|
let m_sku_details_get_introductory_price_period : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/SkuDetails", b"getIntroductoryPricePeriod", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/SkuDetails#getIntroductoryPricePeriod()>
pub fn SkuDetails::get_introductory_price_period(self : SkuDetails) -> String {
  let args = @JniRuntime.Args::make(0)
  let value = m_sku_details_get_introductory_price_period.invoke_obj(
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
let m_sku_details_get_original_json : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/SkuDetails", b"getOriginalJson", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/SkuDetails#getOriginalJson()>
pub fn SkuDetails::get_original_json(self : SkuDetails) -> String {
  let args = @JniRuntime.Args::make(0)
  let value = m_sku_details_get_original_json.invoke_obj(self.obj, args)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(obj) => obj.as_string()
  }
}

///|
let m_sku_details_get_original_price : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/SkuDetails", b"getOriginalPrice", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/SkuDetails#getOriginalPrice()>
pub fn SkuDetails::get_original_price(self : SkuDetails) -> String {
  let args = @JniRuntime.Args::make(0)
  let value = m_sku_details_get_original_price.invoke_obj(self.obj, args)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(obj) => obj.as_string()
  }
}

///|
let m_sku_details_get_original_price_amount_micros : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/SkuDetails", b"getOriginalPriceAmountMicros", b"()J",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/SkuDetails#getOriginalPriceAmountMicros()>
pub fn SkuDetails::get_original_price_amount_micros(self : SkuDetails) -> Int64 {
  let args = @JniRuntime.Args::make(0)
  let value = m_sku_details_get_original_price_amount_micros.invoke_i64(
    self.obj,
    args,
  )
  value
}

///|
let m_sku_details_get_price : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/SkuDetails", b"getPrice", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/SkuDetails#getPrice()>
pub fn SkuDetails::get_price(self : SkuDetails) -> String {
  let args = @JniRuntime.Args::make(0)
  let value = m_sku_details_get_price.invoke_obj(self.obj, args)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(obj) => obj.as_string()
  }
}

///|
let m_sku_details_get_price_amount_micros : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/SkuDetails", b"getPriceAmountMicros", b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/SkuDetails#getPriceAmountMicros()>
pub fn SkuDetails::get_price_amount_micros(self : SkuDetails) -> Int64 {
  let args = @JniRuntime.Args::make(0)
  let value = m_sku_details_get_price_amount_micros.invoke_i64(self.obj, args)
  value
}

///|
let m_sku_details_get_price_currency_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/SkuDetails", b"getPriceCurrencyCode", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/SkuDetails#getPriceCurrencyCode()>
pub fn SkuDetails::get_price_currency_code(self : SkuDetails) -> String {
  let args = @JniRuntime.Args::make(0)
  let value = m_sku_details_get_price_currency_code.invoke_obj(self.obj, args)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(obj) => obj.as_string()
  }
}

///|
let m_sku_details_get_sku : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/SkuDetails", b"getSku", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/SkuDetails#getSku()>
pub fn SkuDetails::get_sku(self : SkuDetails) -> String {
  let args = @JniRuntime.Args::make(0)
  let value = m_sku_details_get_sku.invoke_obj(self.obj, args)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(obj) => obj.as_string()
  }
}

///|
let m_sku_details_get_subscription_period : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/SkuDetails", b"getSubscriptionPeriod", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/SkuDetails#getSubscriptionPeriod()>
pub fn SkuDetails::get_subscription_period(self : SkuDetails) -> String {
  let args = @JniRuntime.Args::make(0)
  let value = m_sku_details_get_subscription_period.invoke_obj(self.obj, args)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(obj) => obj.as_string()
  }
}

///|
let m_sku_details_get_title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/SkuDetails", b"getTitle", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/SkuDetails#getTitle()>
pub fn SkuDetails::get_title(self : SkuDetails) -> String {
  let args = @JniRuntime.Args::make(0)
  let value = m_sku_details_get_title.invoke_obj(self.obj, args)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(obj) => obj.as_string()
  }
}

///|
let m_sku_details_get_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/SkuDetails", b"getType", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/SkuDetails#getType()>
pub fn SkuDetails::get_type(self : SkuDetails) -> String {
  let args = @JniRuntime.Args::make(0)
  let value = m_sku_details_get_type.invoke_obj(self.obj, args)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(obj) => obj.as_string()
  }
}

///|
let m_sku_details_hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/SkuDetails", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/SkuDetails#hashCode()>
pub fn SkuDetails::hash_code(self : SkuDetails) -> Int32 {
  let args = @JniRuntime.Args::make(0)
  let value = m_sku_details_hash_code.invoke_i32(self.obj, args)
  value
}

///|
let m_sku_details_new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/SkuDetails", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/SkuDetails#SkuDetails(java.lang.String)>
pub fn SkuDetails::new(
  json_sku_details : String,
) -> SkuDetails raise @JniRuntime.JniError {
  let args = m_sku_details_new.borrow_args(1)
  let held0 = match @JniRuntime.jstring(json_sku_details) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  args.set_obj(0, held0)
  let made = m_sku_details_new.invoke_new(args)
  m_sku_details_new.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => SkuDetails::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_sku_details_to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/SkuDetails", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/SkuDetails#toString()>
pub fn SkuDetails::to_string_(self : SkuDetails) -> String {
  let args = @JniRuntime.Args::make(0)
  let value = m_sku_details_to_string_.invoke_obj(self.obj, args)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(obj) => obj.as_string()
  }
}

///|
let m_sku_details_zza : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/SkuDetails", b"zza", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/SkuDetails#zza()>
pub fn SkuDetails::zza(self : SkuDetails) -> Int32 {
  let args = @JniRuntime.Args::make(0)
  let value = m_sku_details_zza.invoke_i32(self.obj, args)
  value
}

///|
let m_sku_details_zzb : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/SkuDetails", b"zzb", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/SkuDetails#zzb()>
pub fn SkuDetails::zzb(self : SkuDetails) -> String {
  let args = @JniRuntime.Args::make(0)
  let value = m_sku_details_zzb.invoke_obj(self.obj, args)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(obj) => obj.as_string()
  }
}

///|
let m_sku_details_zzc : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/SkuDetails", b"zzc", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/SkuDetails#zzc()>
pub fn SkuDetails::zzc(self : SkuDetails) -> String {
  let args = @JniRuntime.Args::make(0)
  let value = m_sku_details_zzc.invoke_obj(self.obj, args)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(obj) => obj.as_string()
  }
}

///|
let m_sku_details_zzd : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/SkuDetails", b"zzd", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/SkuDetails#zzd()>
pub fn SkuDetails::zzd(self : SkuDetails) -> String {
  let args = @JniRuntime.Args::make(0)
  let value = m_sku_details_zzd.invoke_obj(self.obj, args)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(obj) => obj.as_string()
  }
}

///|
let m_sku_details_zze : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/SkuDetails", b"zze", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/SkuDetails#zze()>
pub fn SkuDetails::zze(self : SkuDetails) -> String {
  let args = @JniRuntime.Args::make(0)
  let value = m_sku_details_zze.invoke_obj(self.obj, args)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(obj) => obj.as_string()
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] SkuDetails::cast(obj : T) -> SkuDetails? {
  @JniRuntime.cast(obj.as_jobject())
}
