///|
/// The CallLog provider contains information about placed and received calls.
/// Docs: <https://developer.android.com/reference/android/provider/CallLog>
/// java: android.provider.CallLog
pub struct CallLog(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CallLog with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CallLog with fn from_jobject(obj) {
  CallLog(obj)
}

///|
pub impl @JniRuntime.JavaObject for CallLog with fn static_class_name() {
  Some(b"android/provider/CallLog")
}

///|
pub impl Eq for CallLog with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CallLog with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CallLog with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CallLog with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CallLog with Eq::{equal, not_equal}

///|
pub extend CallLog with Hash::{hash_combine, hash}

///|
pub extend CallLog with Show::{output, to_string}

///|
pub impl @debug.Debug for CallLog with fn to_repr(self) {
  @debug.Repr::opaque_("CallLog", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend CallLog with @debug.Debug::{to_repr}

///|
pub(open) trait IsCallLog {
  fn as_call_log(Self) -> CallLog
}

///|
pub impl IsCallLog for CallLog with fn as_call_log(self) {
  self
}

///|
pub extend CallLog with IsCallLog::{as_call_log}

///|
pub impl @JavaLang.IsObject for CallLog with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CallLog with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/CallLog#AUTHORITY>
pub const CallLog_AUTHORITY : String = "call_log"

///|
let f_call_log__content_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/CallLog", b"CONTENT_URI", b"Landroid/net/Uri;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/CallLog#CONTENT_URI>
pub fn CallLog::get_content_uri() -> @AndroidNet.Uri? {
  match f_call_log__content_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_call_log__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/CallLog", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/CallLog#CallLog()>
pub fn CallLog::new() -> CallLog {
  let made = m_call_log__new.invoke_new_0()
  match made {
    Some(obj) => CallLog::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CallLog::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] CallLog::cast(obj : T) -> CallLog? {
  @JniRuntime.cast(obj.as_jobject())
}
