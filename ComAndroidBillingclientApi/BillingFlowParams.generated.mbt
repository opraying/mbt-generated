///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingFlowParams>
/// java: com.android.billingclient.api.BillingFlowParams
pub struct BillingFlowParams {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for BillingFlowParams with fn as_jobject(self) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for BillingFlowParams with fn from_jobject(obj) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for BillingFlowParams with fn static_class_name() {
  Some(b"com/android/billingclient/api/BillingFlowParams")
}

///|
pub impl Eq for BillingFlowParams with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for BillingFlowParams with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for BillingFlowParams with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend BillingFlowParams with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend BillingFlowParams with Eq::{equal, not_equal}

///|
pub extend BillingFlowParams with Hash::{hash_combine, hash}

///|
pub extend BillingFlowParams with Show::{output, to_string}

///|
pub impl @debug.Debug for BillingFlowParams with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BillingFlowParams",
    @debug.Repr::literal(self.obj.to_string()),
  )
}

///|
pub extend BillingFlowParams with @debug.Debug::{to_repr}

///|
pub(open) trait IsBillingFlowParams {
  fn as_billing_flow_params(Self) -> BillingFlowParams
}

///|
pub impl IsBillingFlowParams for BillingFlowParams with fn as_billing_flow_params(
  self,
) {
  self
}

///|
pub extend BillingFlowParams with IsBillingFlowParams::{as_billing_flow_params}

///|
pub impl @JavaLang.IsObject for BillingFlowParams with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend BillingFlowParams with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingFlowParams#EXTRA_PARAM_KEY_ACCOUNT_ID>
pub const BillingFlowParams_EXTRA_PARAM_KEY_ACCOUNT_ID : String = "accountId"

///|
let m_billing_flow_params_new_builder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/BillingFlowParams", b"newBuilder", b"()Lcom/android/billingclient/api/BillingFlowParams$Builder;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingFlowParams#newBuilder()>
pub fn BillingFlowParams::new_builder() -> BillingFlowParams_Builder {
  let args = @JniRuntime.Args::make(0)
  let value = m_billing_flow_params_new_builder.invoke_static_obj(args)
  match value {
    None => {
      @JniRuntime.abort_null()
      BillingFlowParams_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BillingFlowParams_Builder::from_jobject(obj)
  }
}

///|
let m_billing_flow_params_zza : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/BillingFlowParams", b"zza", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingFlowParams#zza()>
pub fn BillingFlowParams::zza(self : BillingFlowParams) -> Int32 {
  let args = @JniRuntime.Args::make(0)
  let value = m_billing_flow_params_zza.invoke_i32(self.obj, args)
  value
}

///|
let m_billing_flow_params_zzc : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/BillingFlowParams", b"zzc", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingFlowParams#zzc()>
pub fn BillingFlowParams::zzc(self : BillingFlowParams) -> String? {
  let args = @JniRuntime.Args::make(0)
  let value = m_billing_flow_params_zzc.invoke_obj(self.obj, args)
  match value {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
let m_billing_flow_params_zzd : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/BillingFlowParams", b"zzd", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingFlowParams#zzd()>
pub fn BillingFlowParams::zzd(self : BillingFlowParams) -> String? {
  let args = @JniRuntime.Args::make(0)
  let value = m_billing_flow_params_zzd.invoke_obj(self.obj, args)
  match value {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
let m_billing_flow_params_zze : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/BillingFlowParams", b"zze", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingFlowParams#zze()>
pub fn BillingFlowParams::zze(self : BillingFlowParams) -> String? {
  let args = @JniRuntime.Args::make(0)
  let value = m_billing_flow_params_zze.invoke_obj(self.obj, args)
  match value {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
let m_billing_flow_params_zzf : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/BillingFlowParams", b"zzf", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingFlowParams#zzf()>
pub fn BillingFlowParams::zzf(self : BillingFlowParams) -> String? {
  let args = @JniRuntime.Args::make(0)
  let value = m_billing_flow_params_zzf.invoke_obj(self.obj, args)
  match value {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
let m_billing_flow_params_zzg : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/BillingFlowParams", b"zzg", b"()Ljava/util/ArrayList;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingFlowParams#zzg()>
pub fn BillingFlowParams::zzg(
  self : BillingFlowParams,
) -> @JavaUtil.ArrayList[@JniRuntime.JObject] {
  let args = @JniRuntime.Args::make(0)
  let value = m_billing_flow_params_zzg.invoke_obj(self.obj, args)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.ArrayList::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.ArrayList::from_jobject(obj)
  }
}

///|
let m_billing_flow_params_zzh : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/BillingFlowParams", b"zzh", b"()Ljava/util/List;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingFlowParams#zzh()>
pub fn BillingFlowParams::zzh(
  self : BillingFlowParams,
) -> @JavaUtil.List[@JniRuntime.JObject] {
  let args = @JniRuntime.Args::make(0)
  let value = m_billing_flow_params_zzh.invoke_obj(self.obj, args)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_billing_flow_params_zzp : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/BillingFlowParams", b"zzp", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/BillingFlowParams#zzp()>
pub fn BillingFlowParams::zzp(self : BillingFlowParams) -> Bool {
  let args = @JniRuntime.Args::make(0)
  let value = m_billing_flow_params_zzp.invoke_bool(self.obj, args)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] BillingFlowParams::cast(
  obj : T,
) -> BillingFlowParams? {
  @JniRuntime.cast(obj.as_jobject())
}
