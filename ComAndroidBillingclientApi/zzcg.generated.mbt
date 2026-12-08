///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzcg>
/// java: com.android.billingclient.api.zzcg
pub struct Zzcg {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for Zzcg with fn as_jobject(self) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for Zzcg with fn from_jobject(obj) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for Zzcg with fn static_class_name() {
  Some(b"com/android/billingclient/api/zzcg")
}

///|
pub impl Eq for Zzcg with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for Zzcg with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for Zzcg with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend Zzcg with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend Zzcg with Eq::{equal, not_equal}

///|
pub extend Zzcg with Hash::{hash_combine, hash}

///|
pub extend Zzcg with Show::{output, to_string}

///|
pub impl @debug.Debug for Zzcg with fn to_repr(self) {
  @debug.Repr::opaque_("Zzcg", @debug.Repr::literal(self.obj.to_string()))
}

///|
pub extend Zzcg with @debug.Debug::{to_repr}

///|
pub(open) trait IsZzcg {
  fn as_zzcg(Self) -> Zzcg
}

///|
pub impl IsZzcg for Zzcg with fn as_zzcg(self) {
  self
}

///|
pub extend Zzcg with IsZzcg::{as_zzcg}

///|
pub impl @JavaLang.IsObject for Zzcg with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend Zzcg with @JavaLang.IsObject::{as_object}

///|
let m_zzcg_zza : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/zzcg", b"zza", b"(Ljava/lang/Exception;)Ljava/lang/String;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzcg#zza(java.lang.Exception)>
pub fn[T : @JavaLang.IsException] Zzcg::zza(arg0 : T) -> String? {
  let args = m_zzcg_zza.borrow_args(1)
  let held0 = arg0.as_exception().as_jobject()
  args.set_obj(0, held0)
  let value = m_zzcg_zza.invoke_static_obj(args)
  m_zzcg_zza.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
let m_zzcg_zzb : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/zzcg", b"zzb", b"(IILcom/android/billingclient/api/BillingResult;)Lcom/google/android/gms/internal/play_billing/zzjz;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzcg#zzb(int,%20int,%20com.android.billingclient.api.BillingResult)>
pub fn[T : IsBillingResult] Zzcg::zzb(
  arg0 : Int32,
  arg1 : Int32,
  arg2 : T,
) -> @ComGoogleAndroidGmsInternalPlay_billing.Zzjz? {
  let args = m_zzcg_zzb.borrow_args(3)
  args.set_i32(0, arg0)
  args.set_i32(1, arg1)
  let held2 = arg2.as_billing_result().as_jobject()
  args.set_obj(2, held2)
  let value = m_zzcg_zzb.invoke_static_obj(args)
  m_zzcg_zzb.release_args()
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) =>
      Some(@ComGoogleAndroidGmsInternalPlay_billing.Zzjz::from_jobject(obj))
  }
}

///|
let m_zzcg_zzc : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/zzcg", b"zzc", b"(IILcom/android/billingclient/api/BillingResult;Ljava/lang/String;)Lcom/google/android/gms/internal/play_billing/zzjz;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzcg#zzc(int,%20int,%20com.android.billingclient.api.BillingResult,%20java.lang.String)>
pub fn[T : IsBillingResult] Zzcg::zzc(
  arg0 : Int32,
  arg1 : Int32,
  arg2 : T,
  arg3 : String?,
) -> @ComGoogleAndroidGmsInternalPlay_billing.Zzjz? {
  let args = m_zzcg_zzc.borrow_args(4)
  args.set_i32(0, arg0)
  args.set_i32(1, arg1)
  let held2 = arg2.as_billing_result().as_jobject()
  args.set_obj(2, held2)
  let held3 = match arg3 {
    None => @JniRuntime.null_object()
    Some(text) =>
      match @JniRuntime.jstring(text) {
        None => @JniRuntime.null_object()
        Some(obj) => obj
      }
  }
  args.set_obj(3, held3)
  let value = m_zzcg_zzc.invoke_static_obj(args)
  m_zzcg_zzc.release_args()
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  match value {
    None => None
    Some(obj) =>
      Some(@ComGoogleAndroidGmsInternalPlay_billing.Zzjz::from_jobject(obj))
  }
}

///|
let m_zzcg_zzd : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/zzcg", b"zzd", b"(I)Lcom/google/android/gms/internal/play_billing/zzkd;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzcg#zzd(int)>
pub fn Zzcg::zzd(
  arg0 : Int32,
) -> @ComGoogleAndroidGmsInternalPlay_billing.Zzkd? {
  let args = m_zzcg_zzd.borrow_args(1)
  args.set_i32(0, arg0)
  let value = m_zzcg_zzd.invoke_static_obj(args)
  m_zzcg_zzd.release_args()
  match value {
    None => None
    Some(obj) =>
      Some(@ComGoogleAndroidGmsInternalPlay_billing.Zzkd::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Zzcg::cast(obj : T) -> Zzcg? {
  @JniRuntime.cast(obj.as_jobject())
}
