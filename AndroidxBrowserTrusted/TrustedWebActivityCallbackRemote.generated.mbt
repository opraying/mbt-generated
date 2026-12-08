///|
/// TrustedWebActivityCallbackRemote is used by client app to execute callbacks from a binder of `TrustedWebActivityCallback`.
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityCallbackRemote>
/// java: androidx.browser.trusted.TrustedWebActivityCallbackRemote
pub struct TrustedWebActivityCallbackRemote(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TrustedWebActivityCallbackRemote with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TrustedWebActivityCallbackRemote with fn from_jobject(
  obj,
) {
  TrustedWebActivityCallbackRemote(obj)
}

///|
pub impl @JniRuntime.JavaObject for TrustedWebActivityCallbackRemote with fn static_class_name() {
  Some(b"androidx/browser/trusted/TrustedWebActivityCallbackRemote")
}

///|
pub impl Eq for TrustedWebActivityCallbackRemote with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TrustedWebActivityCallbackRemote with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TrustedWebActivityCallbackRemote with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TrustedWebActivityCallbackRemote with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TrustedWebActivityCallbackRemote with Eq::{equal, not_equal}

///|
pub extend TrustedWebActivityCallbackRemote with Hash::{hash_combine, hash}

///|
pub extend TrustedWebActivityCallbackRemote with Show::{output, to_string}

///|
pub impl @debug.Debug for TrustedWebActivityCallbackRemote with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TrustedWebActivityCallbackRemote",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TrustedWebActivityCallbackRemote with @debug.Debug::{to_repr}

///|
pub(open) trait IsTrustedWebActivityCallbackRemote {
  fn as_trusted_web_activity_callback_remote(Self) -> TrustedWebActivityCallbackRemote
}

///|
pub impl IsTrustedWebActivityCallbackRemote for TrustedWebActivityCallbackRemote with fn as_trusted_web_activity_callback_remote(
  self,
) {
  self
}

///|
pub extend TrustedWebActivityCallbackRemote with IsTrustedWebActivityCallbackRemote::{
  as_trusted_web_activity_callback_remote,
}

///|
pub impl @JavaLang.IsObject for TrustedWebActivityCallbackRemote with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TrustedWebActivityCallbackRemote with @JavaLang.IsObject::{as_object}

///|
let m_trusted_web_activity_callback_remote__run_extra_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/trusted/TrustedWebActivityCallbackRemote", b"runExtraCallback",
  b"(Ljava/lang/String;Landroid/os/Bundle;)V", false,
)

///|
/// Runs the free-form callbacks that may be provided by the implementation.
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityCallbackRemote#runExtraCallback(java.lang.String,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] TrustedWebActivityCallbackRemote::run_extra_callback(
  self : TrustedWebActivityCallbackRemote,
  callback_name : String,
  args_ : T,
) -> Unit raise @JniRuntime.JniError {
  let args = m_trusted_web_activity_callback_remote__run_extra_callback.borrow_args(
    2,
  )
  args.set_string(0, callback_name)
  let held1 = args_.as_bundle().as_jobject()
  args.set_obj(1, held1)
  m_trusted_web_activity_callback_remote__run_extra_callback.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_trusted_web_activity_callback_remote__run_extra_callback.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
}

///|
pub fn[T : @JniRuntime.JavaObject] TrustedWebActivityCallbackRemote::cast(
  obj : T,
) -> TrustedWebActivityCallbackRemote? {
  @JniRuntime.cast(obj.as_jobject())
}
