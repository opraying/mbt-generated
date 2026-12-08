///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzcd>
/// java: com.android.billingclient.api.zzcd
pub struct Zzcd {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for Zzcd with fn as_jobject(self) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for Zzcd with fn from_jobject(obj) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for Zzcd with fn static_class_name() {
  Some(b"com/android/billingclient/api/zzcd")
}

///|
pub impl Eq for Zzcd with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for Zzcd with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for Zzcd with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend Zzcd with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend Zzcd with Eq::{equal, not_equal}

///|
pub extend Zzcd with Hash::{hash_combine, hash}

///|
pub extend Zzcd with Show::{output, to_string}

///|
pub impl @debug.Debug for Zzcd with fn to_repr(self) {
  @debug.Repr::opaque_("Zzcd", @debug.Repr::literal(self.obj.to_string()))
}

///|
pub extend Zzcd with @debug.Debug::{to_repr}

///|
pub(open) trait IsZzcd {
  fn as_zzcd(Self) -> Zzcd
}

///|
pub impl IsZzcd for Zzcd with fn as_zzcd(self) {
  self
}

///|
pub extend Zzcd with IsZzcd::{as_zzcd}

///|
pub impl @JavaLang.IsObject for Zzcd with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend Zzcd with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaUtilFunction.IsPredicate for Zzcd with fn as_predicate(self) {
  @JavaUtilFunction.Predicate::from_jobject(self.obj)
}

///|
pub extend Zzcd with @JavaUtilFunction.IsPredicate::{as_predicate}

///|
let m_zzcd_test_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/zzcd", b"test", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzcd#test(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Zzcd::test_(self : Zzcd, arg0 : T) -> Bool {
  let args = m_zzcd_test_.borrow_args(1)
  let held0 = arg0.as_object().as_jobject()
  args.set_obj(0, held0)
  let value = m_zzcd_test_.invoke_bool(self.obj, args)
  m_zzcd_test_.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] Zzcd::cast(obj : T) -> Zzcd? {
  @JniRuntime.cast(obj.as_jobject())
}
