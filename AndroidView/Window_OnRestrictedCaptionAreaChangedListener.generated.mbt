///|
/// Callback for clients that want to be aware of where caption draws content.
/// Docs: <https://developer.android.com/reference/android/view/Window.OnRestrictedCaptionAreaChangedListener>
/// java: android.view.Window$OnRestrictedCaptionAreaChangedListener
pub struct Window_OnRestrictedCaptionAreaChangedListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Window_OnRestrictedCaptionAreaChangedListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Window_OnRestrictedCaptionAreaChangedListener with fn from_jobject(
  obj,
) {
  Window_OnRestrictedCaptionAreaChangedListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for Window_OnRestrictedCaptionAreaChangedListener with fn static_class_name() {
  Some(b"android/view/Window$OnRestrictedCaptionAreaChangedListener")
}

///|
pub impl Eq for Window_OnRestrictedCaptionAreaChangedListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for Window_OnRestrictedCaptionAreaChangedListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Window_OnRestrictedCaptionAreaChangedListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Window_OnRestrictedCaptionAreaChangedListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Window_OnRestrictedCaptionAreaChangedListener with Eq::{
  equal,
  not_equal,
}

///|
pub extend Window_OnRestrictedCaptionAreaChangedListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend Window_OnRestrictedCaptionAreaChangedListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for Window_OnRestrictedCaptionAreaChangedListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "Window_OnRestrictedCaptionAreaChangedListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Window_OnRestrictedCaptionAreaChangedListener with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsWindow_OnRestrictedCaptionAreaChangedListener {
  fn as_window_on_restricted_caption_area_changed_listener(Self) -> Window_OnRestrictedCaptionAreaChangedListener
}

///|
pub impl IsWindow_OnRestrictedCaptionAreaChangedListener for Window_OnRestrictedCaptionAreaChangedListener with fn as_window_on_restricted_caption_area_changed_listener(
  self,
) {
  self
}

///|
pub extend Window_OnRestrictedCaptionAreaChangedListener with IsWindow_OnRestrictedCaptionAreaChangedListener::{
  as_window_on_restricted_caption_area_changed_listener,
}

///|
pub impl @JavaLang.IsObject for Window_OnRestrictedCaptionAreaChangedListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Window_OnRestrictedCaptionAreaChangedListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_window_on_restricted_caption_area_changed_listener__on_restricted_caption_area_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Window$OnRestrictedCaptionAreaChangedListener", b"onRestrictedCaptionAreaChanged",
  b"(Landroid/graphics/Rect;)V", false,
)

///|
/// Called when the area where caption draws content changes.
/// Docs: <https://developer.android.com/reference/android/view/Window.OnRestrictedCaptionAreaChangedListener#onRestrictedCaptionAreaChanged(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] Window_OnRestrictedCaptionAreaChangedListener::on_restricted_caption_area_changed(
  self : Window_OnRestrictedCaptionAreaChangedListener,
  rect : T,
) -> Unit {
  m_window_on_restricted_caption_area_changed_listener__on_restricted_caption_area_changed.invoke_void_obj(
    self.0,
    rect.as_rect().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] Window_OnRestrictedCaptionAreaChangedListener::cast(
  obj : T,
) -> Window_OnRestrictedCaptionAreaChangedListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.view.Window$OnRestrictedCaptionAreaChangedListener.onRestrictedCaptionAreaChanged`.
pub fn Window_OnRestrictedCaptionAreaChangedListener::implement(
  on_restricted_caption_area_changed : (@AndroidGraphics.Rect?) -> Unit raise?,
) -> Window_OnRestrictedCaptionAreaChangedListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/view/Window$OnRestrictedCaptionAreaChangedListener"],
    (__sig, __args) => {
      if __sig == "onRestrictedCaptionAreaChanged(Landroid/graphics/Rect;)V" &&
        __args.length() >= 1 {
        let __a0 : @AndroidGraphics.Rect? = match __args[0] {
          None => None
          Some(obj) => Some(@AndroidGraphics.Rect::from_jobject(obj))
        }
        on_restricted_caption_area_changed(__a0)
        None
      } else {
        None
      }
    },
  )
  Window_OnRestrictedCaptionAreaChangedListener::from_jobject(__proxy)
}
