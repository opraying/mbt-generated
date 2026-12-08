///|
/// This interface is used to implement plugins in a WebView.
/// Docs: <https://developer.android.com/reference/android/webkit/PluginStub>
/// java: android.webkit.PluginStub
pub struct PluginStub(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PluginStub with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PluginStub with fn from_jobject(obj) {
  PluginStub(obj)
}

///|
pub impl @JniRuntime.JavaObject for PluginStub with fn static_class_name() {
  Some(b"android/webkit/PluginStub")
}

///|
pub impl Eq for PluginStub with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PluginStub with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PluginStub with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PluginStub with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PluginStub with Eq::{equal, not_equal}

///|
pub extend PluginStub with Hash::{hash_combine, hash}

///|
pub extend PluginStub with Show::{output, to_string}

///|
pub impl @debug.Debug for PluginStub with fn to_repr(self) {
  @debug.Repr::opaque_("PluginStub", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend PluginStub with @debug.Debug::{to_repr}

///|
pub(open) trait IsPluginStub {
  fn as_plugin_stub(Self) -> PluginStub
}

///|
pub impl IsPluginStub for PluginStub with fn as_plugin_stub(self) {
  self
}

///|
pub extend PluginStub with IsPluginStub::{as_plugin_stub}

///|
pub impl @JavaLang.IsObject for PluginStub with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PluginStub with @JavaLang.IsObject::{as_object}

///|
let m_plugin_stub__get_embedded_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/PluginStub", b"getEmbeddedView", b"(ILandroid/content/Context;)Landroid/view/View;",
  false,
)

///|
/// Return a custom embedded view to draw the plugin.
/// Docs: <https://developer.android.com/reference/android/webkit/PluginStub#getEmbeddedView(int,%20android.content.Context)>
pub fn[T : @AndroidContent.IsContext] PluginStub::get_embedded_view(
  self : PluginStub,
  npp : Int32,
  context : T,
) -> @AndroidView.View? {
  let value = m_plugin_stub__get_embedded_view.invoke_obj_i32_obj(
    self.0,
    npp,
    context.as_context().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
let m_plugin_stub__get_full_screen_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/PluginStub", b"getFullScreenView", b"(ILandroid/content/Context;)Landroid/view/View;",
  false,
)

///|
/// Return a custom full-screen view to be displayed when the user requests a plugin display as full-screen.
/// Docs: <https://developer.android.com/reference/android/webkit/PluginStub#getFullScreenView(int,%20android.content.Context)>
pub fn[T : @AndroidContent.IsContext] PluginStub::get_full_screen_view(
  self : PluginStub,
  npp : Int32,
  context : T,
) -> @AndroidView.View? {
  let value = m_plugin_stub__get_full_screen_view.invoke_obj_i32_obj(
    self.0,
    npp,
    context.as_context().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] PluginStub::cast(obj : T) -> PluginStub? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.webkit.PluginStub`.
pub fn PluginStub::implement(
  get_embedded_view? : (Int32, @AndroidContent.Context?) -> @AndroidView.View? raise?,
  get_full_screen_view? : (Int32, @AndroidContent.Context?) -> @AndroidView.View? raise?,
) -> PluginStub raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"android/webkit/PluginStub"], (
    __sig,
    __args,
  ) => {
    if __sig == "getEmbeddedView(ILandroid/content/Context;)Landroid/view/View;" &&
      __args.length() >= 2 {
      match get_embedded_view {
        None => None
        Some(__cb) => {
          let __a0 = @JniRuntime.unbox_int(__args[0])
          let __a1 : @AndroidContent.Context? = match __args[1] {
            None => None
            Some(obj) => Some(@AndroidContent.Context::from_jobject(obj))
          }
          match __cb(__a0, __a1) {
            None => None
            Some(__v) => Some(__v.as_jobject())
          }
        }
      }
    } else if __sig ==
      "getFullScreenView(ILandroid/content/Context;)Landroid/view/View;" &&
      __args.length() >= 2 {
      match get_full_screen_view {
        None => None
        Some(__cb) => {
          let __a0 = @JniRuntime.unbox_int(__args[0])
          let __a1 : @AndroidContent.Context? = match __args[1] {
            None => None
            Some(obj) => Some(@AndroidContent.Context::from_jobject(obj))
          }
          match __cb(__a0, __a1) {
            None => None
            Some(__v) => Some(__v.as_jobject())
          }
        }
      }
    } else {
      None
    }
  })
  PluginStub::from_jobject(__proxy)
}
