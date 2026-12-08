///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SNIMatcher>
/// java: javax.net.ssl.SNIMatcher
pub struct SNIMatcher(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SNIMatcher with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SNIMatcher with fn from_jobject(obj) {
  SNIMatcher(obj)
}

///|
pub impl @JniRuntime.JavaObject for SNIMatcher with fn static_class_name() {
  Some(b"javax/net/ssl/SNIMatcher")
}

///|
pub impl Eq for SNIMatcher with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SNIMatcher with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SNIMatcher with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SNIMatcher with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SNIMatcher with Eq::{equal, not_equal}

///|
pub extend SNIMatcher with Hash::{hash_combine, hash}

///|
pub extend SNIMatcher with Show::{output, to_string}

///|
pub impl @debug.Debug for SNIMatcher with fn to_repr(self) {
  @debug.Repr::opaque_("SNIMatcher", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend SNIMatcher with @debug.Debug::{to_repr}

///|
pub(open) trait IsSNIMatcher {
  fn as_sni_matcher(Self) -> SNIMatcher
}

///|
pub impl IsSNIMatcher for SNIMatcher with fn as_sni_matcher(self) {
  self
}

///|
pub extend SNIMatcher with IsSNIMatcher::{as_sni_matcher}

///|
pub impl @JavaLang.IsObject for SNIMatcher with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SNIMatcher with @JavaLang.IsObject::{as_object}

///|
let m_sni_matcher__get_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SNIMatcher", b"getType", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SNIMatcher#getType()>
pub fn SNIMatcher::get_type(self : SNIMatcher) -> Int32 {
  let value = m_sni_matcher__get_type.invoke_i32_0(self.0)
  value
}

///|
let m_sni_matcher__matches : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SNIMatcher", b"matches", b"(Ljavax/net/ssl/SNIServerName;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SNIMatcher#matches(javax.net.ssl.SNIServerName)>
pub fn[T : IsSNIServerName] SNIMatcher::matches(
  self : SNIMatcher,
  arg0 : T,
) -> Bool {
  let value = m_sni_matcher__matches.invoke_bool_obj(
    self.0,
    arg0.as_sni_server_name().as_jobject(),
  )
  value
}

///|
let m_sni_matcher__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SNIMatcher", b"<init>", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SNIMatcher#SNIMatcher(int)>
pub fn SNIMatcher::new(type_ : Int32) -> SNIMatcher {
  let made = m_sni_matcher__new.invoke_new_i32(type_)
  match made {
    Some(obj) => SNIMatcher::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SNIMatcher::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] SNIMatcher::cast(obj : T) -> SNIMatcher? {
  @JniRuntime.cast(obj.as_jobject())
}
