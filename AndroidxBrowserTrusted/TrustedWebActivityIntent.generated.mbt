///|
/// Holds an `Intent` and other data necessary to start a Trusted Web Activity.
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityIntent>
/// java: androidx.browser.trusted.TrustedWebActivityIntent
pub struct TrustedWebActivityIntent(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TrustedWebActivityIntent with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TrustedWebActivityIntent with fn from_jobject(
  obj,
) {
  TrustedWebActivityIntent(obj)
}

///|
pub impl @JniRuntime.JavaObject for TrustedWebActivityIntent with fn static_class_name() {
  Some(b"androidx/browser/trusted/TrustedWebActivityIntent")
}

///|
pub impl Eq for TrustedWebActivityIntent with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TrustedWebActivityIntent with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TrustedWebActivityIntent with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TrustedWebActivityIntent with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TrustedWebActivityIntent with Eq::{equal, not_equal}

///|
pub extend TrustedWebActivityIntent with Hash::{hash_combine, hash}

///|
pub extend TrustedWebActivityIntent with Show::{output, to_string}

///|
pub impl @debug.Debug for TrustedWebActivityIntent with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TrustedWebActivityIntent",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TrustedWebActivityIntent with @debug.Debug::{to_repr}

///|
pub(open) trait IsTrustedWebActivityIntent {
  fn as_trusted_web_activity_intent(Self) -> TrustedWebActivityIntent
}

///|
pub impl IsTrustedWebActivityIntent for TrustedWebActivityIntent with fn as_trusted_web_activity_intent(
  self,
) {
  self
}

///|
pub extend TrustedWebActivityIntent with IsTrustedWebActivityIntent::{
  as_trusted_web_activity_intent,
}

///|
pub impl @JavaLang.IsObject for TrustedWebActivityIntent with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TrustedWebActivityIntent with @JavaLang.IsObject::{as_object}

///|
let m_trusted_web_activity_intent__display_override_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/trusted/TrustedWebActivityIntent", b"getDisplayOverrideList",
  b"()Ljava/util/List;", false,
)

///|
/// Used by the web app manifest to specify the fallback order for display modes.
/// signature: ()Ljava/util/List<Landroidx/browser/trusted/TrustedWebActivityDisplayMode;>;
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityIntent#getDisplayOverrideList()>
pub fn TrustedWebActivityIntent::display_override_list(
  self : TrustedWebActivityIntent,
) -> @JavaUtil.List[TrustedWebActivityDisplayMode] {
  let value = m_trusted_web_activity_intent__display_override_list.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_trusted_web_activity_intent__file_handling_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/trusted/TrustedWebActivityIntent", b"getFileHandlingData", b"()Landroidx/browser/trusted/FileHandlingData;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityIntent#getFileHandlingData()>
pub fn TrustedWebActivityIntent::file_handling_data(
  self : TrustedWebActivityIntent,
) -> FileHandlingData? {
  let value = m_trusted_web_activity_intent__file_handling_data.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(FileHandlingData::from_jobject(obj))
  }
}

///|
let m_trusted_web_activity_intent__intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/trusted/TrustedWebActivityIntent", b"getIntent", b"()Landroid/content/Intent;",
  false,
)

///|
/// Returns the held `Intent`.
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityIntent#getIntent()>
pub fn TrustedWebActivityIntent::intent(
  self : TrustedWebActivityIntent,
) -> @AndroidContent.Intent {
  let value = m_trusted_web_activity_intent__intent.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidContent.Intent::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidContent.Intent::from_jobject(obj)
  }
}

///|
let m_trusted_web_activity_intent__launch_handler_client_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/trusted/TrustedWebActivityIntent", b"getLaunchHandlerClientMode",
  b"()I", false,
)

///|
/// Used for Launch Handler API to provide client mode to a browser.
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityIntent#getLaunchHandlerClientMode()>
pub fn TrustedWebActivityIntent::launch_handler_client_mode(
  self : TrustedWebActivityIntent,
) -> Int32 {
  let value = m_trusted_web_activity_intent__launch_handler_client_mode.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_trusted_web_activity_intent__launch_trusted_web_activity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/trusted/TrustedWebActivityIntent", b"launchTrustedWebActivity",
  b"(Landroid/content/Context;)V", false,
)

///|
/// Launches a Trusted Web Activity.
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityIntent#launchTrustedWebActivity(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] TrustedWebActivityIntent::launch_trusted_web_activity(
  self : TrustedWebActivityIntent,
  context : T,
) -> Unit {
  m_trusted_web_activity_intent__launch_trusted_web_activity.invoke_void_obj(
    self.0,
    context.as_context().as_jobject(),
  )
}

///|
let m_trusted_web_activity_intent__original_launch_url : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/trusted/TrustedWebActivityIntent", b"getOriginalLaunchUrl",
  b"()Landroid/net/Uri;", false,
)

///|
/// Used by Protocol Handlers to provide context for the browser.
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityIntent#getOriginalLaunchUrl()>
pub fn TrustedWebActivityIntent::original_launch_url(
  self : TrustedWebActivityIntent,
) -> @AndroidNet.Uri? {
  let value = m_trusted_web_activity_intent__original_launch_url.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TrustedWebActivityIntent::cast(
  obj : T,
) -> TrustedWebActivityIntent? {
  @JniRuntime.cast(obj.as_jobject())
}
