///|
/// This interface represents the return result from `WebViewCompat#addDocumentStartJavaScript(` android.webkit.WebView, String, java.util.Set)}.
/// Docs: <https://developer.android.com/reference/androidx/webkit/ScriptHandler>
/// java: androidx.webkit.ScriptHandler
pub struct ScriptHandler(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ScriptHandler with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ScriptHandler with fn from_jobject(obj) {
  ScriptHandler(obj)
}

///|
pub impl @JniRuntime.JavaObject for ScriptHandler with fn static_class_name() {
  Some(b"androidx/webkit/ScriptHandler")
}

///|
pub impl Eq for ScriptHandler with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ScriptHandler with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ScriptHandler with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ScriptHandler with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ScriptHandler with Eq::{equal, not_equal}

///|
pub extend ScriptHandler with Hash::{hash_combine, hash}

///|
pub extend ScriptHandler with Show::{output, to_string}

///|
pub impl @debug.Debug for ScriptHandler with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ScriptHandler",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ScriptHandler with @debug.Debug::{to_repr}

///|
pub(open) trait IsScriptHandler {
  fn as_script_handler(Self) -> ScriptHandler
}

///|
pub impl IsScriptHandler for ScriptHandler with fn as_script_handler(self) {
  self
}

///|
pub extend ScriptHandler with IsScriptHandler::{as_script_handler}

///|
pub impl @JavaLang.IsObject for ScriptHandler with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ScriptHandler with @JavaLang.IsObject::{as_object}

///|
let m_script_handler__remove : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/ScriptHandler", b"remove", b"()V", false,
)

///|
/// Removes the corresponding script, it will take effect from next page load.
/// Docs: <https://developer.android.com/reference/androidx/webkit/ScriptHandler#remove()>
pub fn ScriptHandler::remove(self : ScriptHandler) -> Unit {
  m_script_handler__remove.invoke_void_0(self.0)
}

///|
pub fn[T : @JniRuntime.JavaObject] ScriptHandler::cast(
  obj : T,
) -> ScriptHandler? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.webkit.ScriptHandler.remove`.
pub fn ScriptHandler::implement(
  remove : () -> Unit raise?,
) -> ScriptHandler raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"androidx/webkit/ScriptHandler"], (
    __sig,
    _args,
  ) => {
    if __sig == "remove()V" {
      remove()
      None
    } else {
      None
    }
  })
  ScriptHandler::from_jobject(__proxy)
}
