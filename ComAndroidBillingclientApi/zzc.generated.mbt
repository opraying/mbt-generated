///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzc>
/// java: com.android.billingclient.api.zzc
pub struct Zzc {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for Zzc with fn as_jobject(self) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for Zzc with fn from_jobject(obj) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for Zzc with fn static_class_name() {
  Some(b"com/android/billingclient/api/zzc")
}

///|
pub impl Eq for Zzc with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for Zzc with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for Zzc with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend Zzc with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend Zzc with Eq::{equal, not_equal}

///|
pub extend Zzc with Hash::{hash_combine, hash}

///|
pub extend Zzc with Show::{output, to_string}

///|
pub impl @debug.Debug for Zzc with fn to_repr(self) {
  @debug.Repr::opaque_("Zzc", @debug.Repr::literal(self.obj.to_string()))
}

///|
pub extend Zzc with @debug.Debug::{to_repr}

///|
pub(open) trait IsZzc {
  fn as_zzc(Self) -> Zzc
}

///|
pub impl IsZzc for Zzc with fn as_zzc(self) {
  self
}

///|
pub extend Zzc with IsZzc::{as_zzc}

///|
pub impl @JavaLang.IsObject for Zzc with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend Zzc with @JavaLang.IsObject::{as_object}

///|
let m_zzc_equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/zzc", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzc#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Zzc::equals(self : Zzc, arg0 : T?) -> Bool {
  let args = m_zzc_equals.borrow_args(1)
  let held0 = match arg0 {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  args.set_obj(0, held0)
  let value = m_zzc_equals.invoke_bool(self.obj, args)
  m_zzc_equals.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_zzc_hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/zzc", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzc#hashCode()>
pub fn Zzc::hash_code(self : Zzc) -> Int32 {
  let args = @JniRuntime.Args::make(0)
  let value = m_zzc_hash_code.invoke_i32(self.obj, args)
  value
}

///|
let m_zzc_to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/zzc", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzc#toString()>
pub fn Zzc::to_string_(self : Zzc) -> String? {
  let args = @JniRuntime.Args::make(0)
  let value = m_zzc_to_string_.invoke_obj(self.obj, args)
  match value {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Zzc::cast(obj : T) -> Zzc? {
  @JniRuntime.cast(obj.as_jobject())
}
