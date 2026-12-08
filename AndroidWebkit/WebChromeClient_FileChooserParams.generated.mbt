///|
/// Parameters used in the `#onShowFileChooser` method.
/// Docs: <https://developer.android.com/reference/android/webkit/WebChromeClient.FileChooserParams>
/// java: android.webkit.WebChromeClient$FileChooserParams
pub struct WebChromeClient_FileChooserParams(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WebChromeClient_FileChooserParams with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WebChromeClient_FileChooserParams with fn from_jobject(
  obj,
) {
  WebChromeClient_FileChooserParams(obj)
}

///|
pub impl @JniRuntime.JavaObject for WebChromeClient_FileChooserParams with fn static_class_name() {
  Some(b"android/webkit/WebChromeClient$FileChooserParams")
}

///|
pub impl Eq for WebChromeClient_FileChooserParams with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WebChromeClient_FileChooserParams with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WebChromeClient_FileChooserParams with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WebChromeClient_FileChooserParams with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WebChromeClient_FileChooserParams with Eq::{equal, not_equal}

///|
pub extend WebChromeClient_FileChooserParams with Hash::{hash_combine, hash}

///|
pub extend WebChromeClient_FileChooserParams with Show::{output, to_string}

///|
pub impl @debug.Debug for WebChromeClient_FileChooserParams with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "WebChromeClient_FileChooserParams",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WebChromeClient_FileChooserParams with @debug.Debug::{to_repr}

///|
pub(open) trait IsWebChromeClient_FileChooserParams {
  fn as_web_chrome_client_file_chooser_params(Self) -> WebChromeClient_FileChooserParams
}

///|
pub impl IsWebChromeClient_FileChooserParams for WebChromeClient_FileChooserParams with fn as_web_chrome_client_file_chooser_params(
  self,
) {
  self
}

///|
pub extend WebChromeClient_FileChooserParams with IsWebChromeClient_FileChooserParams::{
  as_web_chrome_client_file_chooser_params,
}

///|
pub impl @JavaLang.IsObject for WebChromeClient_FileChooserParams with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WebChromeClient_FileChooserParams with @JavaLang.IsObject::{
  as_object,
}

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebChromeClient.FileChooserParams#MODE_OPEN>
pub const WebChromeClient_FileChooserParams_MODE_OPEN : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebChromeClient.FileChooserParams#MODE_OPEN_MULTIPLE>
pub const WebChromeClient_FileChooserParams_MODE_OPEN_MULTIPLE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebChromeClient.FileChooserParams#MODE_SAVE>
pub const WebChromeClient_FileChooserParams_MODE_SAVE : Int32 = 3

///|
let m_web_chrome_client_file_chooser_params__accept_types : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebChromeClient$FileChooserParams", b"getAcceptTypes", b"()[Ljava/lang/String;",
  false,
)

///|
/// Returns an array of acceptable MIME types.
/// Docs: <https://developer.android.com/reference/android/webkit/WebChromeClient.FileChooserParams#getAcceptTypes()>
pub fn WebChromeClient_FileChooserParams::accept_types(
  self : WebChromeClient_FileChooserParams,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let value = m_web_chrome_client_file_chooser_params__accept_types.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_web_chrome_client_file_chooser_params__create_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebChromeClient$FileChooserParams", b"createIntent", b"()Landroid/content/Intent;",
  false,
)

///|
/// Creates an intent that would start a file picker for file selection.
/// Docs: <https://developer.android.com/reference/android/webkit/WebChromeClient.FileChooserParams#createIntent()>
pub fn WebChromeClient_FileChooserParams::create_intent(
  self : WebChromeClient_FileChooserParams,
) -> @AndroidContent.Intent? {
  let value = m_web_chrome_client_file_chooser_params__create_intent.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.Intent::from_jobject(obj))
  }
}

///|
let m_web_chrome_client_file_chooser_params__filename_hint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebChromeClient$FileChooserParams", b"getFilenameHint", b"()Ljava/lang/String;",
  false,
)

///|
/// The file name of a default selection if specified, or `null`.
/// Docs: <https://developer.android.com/reference/android/webkit/WebChromeClient.FileChooserParams#getFilenameHint()>
pub fn WebChromeClient_FileChooserParams::filename_hint(
  self : WebChromeClient_FileChooserParams,
) -> String? {
  let value = m_web_chrome_client_file_chooser_params__filename_hint.invoke_string_0(
    self.0,
  )
  value
}

///|
let m_web_chrome_client_file_chooser_params__is_capture_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebChromeClient$FileChooserParams", b"isCaptureEnabled", b"()Z",
  false,
)

///|
/// Returns preference for a live media captured value (e.g.
/// Docs: <https://developer.android.com/reference/android/webkit/WebChromeClient.FileChooserParams#isCaptureEnabled()>
pub fn WebChromeClient_FileChooserParams::is_capture_enabled(
  self : WebChromeClient_FileChooserParams,
) -> Bool {
  let value = m_web_chrome_client_file_chooser_params__is_capture_enabled.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_web_chrome_client_file_chooser_params__mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebChromeClient$FileChooserParams", b"getMode", b"()I", false,
)

///|
/// Returns file chooser mode.
/// Docs: <https://developer.android.com/reference/android/webkit/WebChromeClient.FileChooserParams#getMode()>
pub fn WebChromeClient_FileChooserParams::mode(
  self : WebChromeClient_FileChooserParams,
) -> Int32 {
  let value = m_web_chrome_client_file_chooser_params__mode.invoke_i32_0(self.0)
  value
}

///|
let m_web_chrome_client_file_chooser_params__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebChromeClient$FileChooserParams", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebChromeClient.FileChooserParams#FileChooserParams()>
pub fn WebChromeClient_FileChooserParams::new() -> WebChromeClient_FileChooserParams {
  let made = m_web_chrome_client_file_chooser_params__new.invoke_new_0()
  match made {
    Some(obj) => WebChromeClient_FileChooserParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WebChromeClient_FileChooserParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_web_chrome_client_file_chooser_params__parse_result : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebChromeClient$FileChooserParams", b"parseResult", b"(ILandroid/content/Intent;)[Landroid/net/Uri;",
  true,
)

///|
/// Parse the result returned by the file picker activity.
/// Docs: <https://developer.android.com/reference/android/webkit/WebChromeClient.FileChooserParams#parseResult(int,%20android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] WebChromeClient_FileChooserParams::parse_result(
  result_code : Int32,
  data : T,
) -> @JniRuntime.JObjectArray[@AndroidNet.Uri]? {
  let args = m_web_chrome_client_file_chooser_params__parse_result.borrow_args(
    2,
  )
  args.set_i32(0, result_code)
  let held1 = data.as_intent().as_jobject()
  args.set_obj(1, held1)
  let value = m_web_chrome_client_file_chooser_params__parse_result.invoke_static_obj(
    args,
  )
  m_web_chrome_client_file_chooser_params__parse_result.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_web_chrome_client_file_chooser_params__title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebChromeClient$FileChooserParams", b"getTitle", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Returns the title to use for this file selector.
/// Docs: <https://developer.android.com/reference/android/webkit/WebChromeClient.FileChooserParams#getTitle()>
pub fn WebChromeClient_FileChooserParams::title(
  self : WebChromeClient_FileChooserParams,
) -> @JavaLang.CharSequence? {
  let value = m_web_chrome_client_file_chooser_params__title.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] WebChromeClient_FileChooserParams::cast(
  obj : T,
) -> WebChromeClient_FileChooserParams? {
  @JniRuntime.cast(obj.as_jobject())
}
