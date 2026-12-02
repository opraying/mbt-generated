/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzv>
/// java: com.android.billingclient.api.zzv
pub struct Zzv {
  priv obj : @JniRuntime.JObject
}

pub impl @JniRuntime.JavaObject for Zzv with as_jobject(self) {
  self.obj
}

pub impl @JniRuntime.JavaObject for Zzv with from_jobject(obj) {
  { obj, }
}

pub impl @JniRuntime.JavaObject for Zzv with static_class_name() {
  Some(b"com/android/billingclient/api/zzv")
}

pub impl Eq for Zzv with equal(self, other) {
  self.obj == other.obj
}

pub impl Hash for Zzv with hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

pub impl Show for Zzv with output(self, logger) {
  logger.write_string(self.obj.to_string())
}

pub extend Zzv with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name}

pub extend Zzv with Eq::{equal, not_equal}

pub extend Zzv with Hash::{hash_combine, hash}

pub extend Zzv with Show::{output, to_string}

pub impl @debug.Debug for Zzv with to_repr(self) {
  @debug.Repr::opaque_("Zzv", @debug.Repr::literal(self.obj.to_string()))
}

pub extend Zzv with @debug.Debug::{to_repr}

pub(open) trait IsZzv {
  as_zzv(Self) -> Zzv
}

pub impl IsZzv for Zzv with as_zzv(self) {
  self
}

pub extend Zzv with IsZzv::{as_zzv}

pub impl @JavaLang.IsObject for Zzv with as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

pub extend Zzv with @JavaLang.IsObject::{as_object}

pub impl @JavaUtilConcurrent.IsCallable for Zzv with as_callable(self) {
  @JavaUtilConcurrent.Callable::from_jobject(self.obj)
}

pub extend Zzv with @JavaUtilConcurrent.IsCallable::{as_callable}

let m_zzv_call : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"com/android/billingclient/api/zzv", b"call", b"()Ljava/lang/Object;", false)
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzv#call()>
pub fn Zzv::call(self : Zzv) -> @JavaLang.Object? {
  let args = @JniRuntime.Args::make(0)
  let value = m_zzv_call.invoke_obj(self.obj, args)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

pub fn[T : @JniRuntime.JavaObject] Zzv::cast(obj : T) -> Zzv? {
  @JniRuntime.cast(obj.as_jobject())
}

