///|
/// Interface to listen for new pictures as they change.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView.PictureListener>
/// java: android.webkit.WebView$PictureListener
pub struct WebView_PictureListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WebView_PictureListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WebView_PictureListener with fn from_jobject(
  obj,
) {
  WebView_PictureListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for WebView_PictureListener with fn static_class_name() {
  Some(b"android/webkit/WebView$PictureListener")
}

///|
pub impl Eq for WebView_PictureListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WebView_PictureListener with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WebView_PictureListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WebView_PictureListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WebView_PictureListener with Eq::{equal, not_equal}

///|
pub extend WebView_PictureListener with Hash::{hash_combine, hash}

///|
pub extend WebView_PictureListener with Show::{output, to_string}

///|
pub impl @debug.Debug for WebView_PictureListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WebView_PictureListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WebView_PictureListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsWebView_PictureListener {
  fn as_web_view_picture_listener(Self) -> WebView_PictureListener
}

///|
pub impl IsWebView_PictureListener for WebView_PictureListener with fn as_web_view_picture_listener(
  self,
) {
  self
}

///|
pub extend WebView_PictureListener with IsWebView_PictureListener::{
  as_web_view_picture_listener,
}

///|
pub impl @JavaLang.IsObject for WebView_PictureListener with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WebView_PictureListener with @JavaLang.IsObject::{as_object}

///|
let m_web_view_picture_listener__on_new_picture : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView$PictureListener", b"onNewPicture", b"(Landroid/webkit/WebView;Landroid/graphics/Picture;)V",
  false,
)

///|
/// Used to provide notification that the WebView's picture has changed.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView.PictureListener#onNewPicture(android.webkit.WebView,%20android.graphics.Picture)>
pub fn[T0 : IsWebView, T1 : @AndroidGraphics.IsPicture] WebView_PictureListener::on_new_picture(
  self : WebView_PictureListener,
  view : T0,
  picture : T1?,
) -> Unit {
  let held1 = match picture {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_picture().as_jobject()
  }
  m_web_view_picture_listener__on_new_picture.invoke_void_obj_obj(
    self.0,
    view.as_web_view().as_jobject(),
    held1,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] WebView_PictureListener::cast(
  obj : T,
) -> WebView_PictureListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.webkit.WebView$PictureListener.onNewPicture`.
pub fn WebView_PictureListener::implement(
  on_new_picture : (WebView?, @AndroidGraphics.Picture?) -> Unit raise?,
) -> WebView_PictureListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/webkit/WebView$PictureListener"],
    (__sig, __args) => {
      if __sig ==
        "onNewPicture(Landroid/webkit/WebView;Landroid/graphics/Picture;)V" &&
        __args.length() >= 2 {
        let __a0 : WebView? = match __args[0] {
          None => None
          Some(obj) => Some(WebView::from_jobject(obj))
        }
        let __a1 : @AndroidGraphics.Picture? = match __args[1] {
          None => None
          Some(obj) => Some(@AndroidGraphics.Picture::from_jobject(obj))
        }
        on_new_picture(__a0, __a1)
        None
      } else {
        None
      }
    },
  )
  WebView_PictureListener::from_jobject(__proxy)
}
