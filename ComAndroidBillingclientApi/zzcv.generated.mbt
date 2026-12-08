///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzcv>
/// java: com.android.billingclient.api.zzcv
pub struct Zzcv {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for Zzcv with fn as_jobject(self) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for Zzcv with fn from_jobject(obj) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for Zzcv with fn static_class_name() {
  Some(b"com/android/billingclient/api/zzcv")
}

///|
pub impl Eq for Zzcv with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for Zzcv with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for Zzcv with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend Zzcv with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend Zzcv with Eq::{equal, not_equal}

///|
pub extend Zzcv with Hash::{hash_combine, hash}

///|
pub extend Zzcv with Show::{output, to_string}

///|
pub impl @debug.Debug for Zzcv with fn to_repr(self) {
  @debug.Repr::opaque_("Zzcv", @debug.Repr::literal(self.obj.to_string()))
}

///|
pub extend Zzcv with @debug.Debug::{to_repr}

///|
pub(open) trait IsZzcv {
  fn as_zzcv(Self) -> Zzcv
}

///|
pub impl IsZzcv for Zzcv with fn as_zzcv(self) {
  self
}

///|
pub extend Zzcv with IsZzcv::{as_zzcv}

///|
pub impl @JavaLang.IsObject for Zzcv with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend Zzcv with @JavaLang.IsObject::{as_object}

///|
let m_zzcv_new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/zzcv", b"<init>", b"(Lcom/android/billingclient/api/BillingResult;Ljava/util/List;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzcv#zzcv(com.android.billingclient.api.BillingResult,%20java.util.List)>
pub fn[T0 : IsBillingResult, T1 : @JavaUtil.IsList] Zzcv::new(
  arg0 : T0,
  arg1 : T1?,
) -> Zzcv {
  let args = m_zzcv_new.borrow_args(2)
  let held0 = arg0.as_billing_result().as_jobject()
  args.set_obj(0, held0)
  let held1 = match arg1 {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_list().as_jobject()
  }
  args.set_obj(1, held1)
  let made = m_zzcv_new.invoke_new(args)
  m_zzcv_new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => Zzcv::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Zzcv::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_zzcv_zza : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/zzcv", b"zza", b"()Lcom/android/billingclient/api/BillingResult;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzcv#zza()>
pub fn Zzcv::zza(self : Zzcv) -> BillingResult? {
  let args = @JniRuntime.Args::make(0)
  let value = m_zzcv_zza.invoke_obj(self.obj, args)
  match value {
    None => None
    Some(obj) => Some(BillingResult::from_jobject(obj))
  }
}

///|
let m_zzcv_zzb : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/zzcv", b"zzb", b"()Ljava/util/List;", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzcv#zzb()>
pub fn Zzcv::zzb(self : Zzcv) -> @JavaUtil.List[@JniRuntime.JObject]? {
  let args = @JniRuntime.Args::make(0)
  let value = m_zzcv_zzb.invoke_obj(self.obj, args)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Zzcv::cast(obj : T) -> Zzcv? {
  @JniRuntime.cast(obj.as_jobject())
}
