/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzbt>
/// java: com.android.billingclient.api.zzbt
pub struct Zzbt {
  priv obj : @JniRuntime.JObject
}

pub impl @JniRuntime.JavaObject for Zzbt with as_jobject(self) {
  self.obj
}

pub impl @JniRuntime.JavaObject for Zzbt with from_jobject(obj) {
  { obj, }
}

pub impl @JniRuntime.JavaObject for Zzbt with static_class_name() {
  Some(b"com/android/billingclient/api/zzbt")
}

pub impl Eq for Zzbt with equal(self, other) {
  self.obj == other.obj
}

pub impl Hash for Zzbt with hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

pub impl Show for Zzbt with output(self, logger) {
  logger.write_string(self.obj.to_string())
}

pub extend Zzbt with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name}

pub extend Zzbt with Eq::{equal, not_equal}

pub extend Zzbt with Hash::{hash_combine, hash}

pub extend Zzbt with Show::{output, to_string}

pub impl @debug.Debug for Zzbt with to_repr(self) {
  @debug.Repr::opaque_("Zzbt", @debug.Repr::literal(self.obj.to_string()))
}

pub extend Zzbt with @debug.Debug::{to_repr}

pub(open) trait IsZzbt {
  as_zzbt(Self) -> Zzbt
}

pub impl IsZzbt for Zzbt with as_zzbt(self) {
  self
}

pub extend Zzbt with IsZzbt::{as_zzbt}

pub impl @JavaLang.IsObject for Zzbt with as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

pub extend Zzbt with @JavaLang.IsObject::{as_object}

pub impl @JavaUtilFunction.IsConsumer for Zzbt with as_consumer(self) {
  @JavaUtilFunction.Consumer::from_jobject(self.obj)
}

pub extend Zzbt with @JavaUtilFunction.IsConsumer::{as_consumer}

let m_zzbt_accept : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"com/android/billingclient/api/zzbt", b"accept", b"(Ljava/lang/Object;)V", false)
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzbt#accept(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Zzbt::accept(self : Zzbt, arg0 : T) -> Unit {
  let args = m_zzbt_accept.borrow_args(1)
  let held0 = arg0.as_object().as_jobject()
  args.set_obj(0, held0)
  m_zzbt_accept.invoke_void(self.obj, args)
  m_zzbt_accept.release_args()
  @JniRuntime.keepalive(held0)
}

pub fn[T : @JniRuntime.JavaObject] Zzbt::cast(obj : T) -> Zzbt? {
  @JniRuntime.cast(obj.as_jobject())
}

