///|
/// Interface for receiving icons from the database.
/// Docs: <https://developer.android.com/reference/android/webkit/WebIconDatabase.IconListener>
/// java: android.webkit.WebIconDatabase$IconListener
pub struct WebIconDatabase_IconListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WebIconDatabase_IconListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WebIconDatabase_IconListener with fn from_jobject(
  obj,
) {
  WebIconDatabase_IconListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for WebIconDatabase_IconListener with fn static_class_name() {
  Some(b"android/webkit/WebIconDatabase$IconListener")
}

///|
pub impl Eq for WebIconDatabase_IconListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WebIconDatabase_IconListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WebIconDatabase_IconListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WebIconDatabase_IconListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WebIconDatabase_IconListener with Eq::{equal, not_equal}

///|
pub extend WebIconDatabase_IconListener with Hash::{hash_combine, hash}

///|
pub extend WebIconDatabase_IconListener with Show::{output, to_string}

///|
pub impl @debug.Debug for WebIconDatabase_IconListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WebIconDatabase_IconListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WebIconDatabase_IconListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsWebIconDatabase_IconListener {
  fn as_web_icon_database_icon_listener(Self) -> WebIconDatabase_IconListener
}

///|
pub impl IsWebIconDatabase_IconListener for WebIconDatabase_IconListener with fn as_web_icon_database_icon_listener(
  self,
) {
  self
}

///|
pub extend WebIconDatabase_IconListener with IsWebIconDatabase_IconListener::{
  as_web_icon_database_icon_listener,
}

///|
pub impl @JavaLang.IsObject for WebIconDatabase_IconListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WebIconDatabase_IconListener with @JavaLang.IsObject::{as_object}

///|
let m_web_icon_database_icon_listener__on_received_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebIconDatabase$IconListener", b"onReceivedIcon", b"(Ljava/lang/String;Landroid/graphics/Bitmap;)V",
  false,
)

///|
/// Called when the icon has been retrieved from the database and the result is non-null.
/// Docs: <https://developer.android.com/reference/android/webkit/WebIconDatabase.IconListener#onReceivedIcon(java.lang.String,%20android.graphics.Bitmap)>
pub fn[T : @AndroidGraphics.IsBitmap] WebIconDatabase_IconListener::on_received_icon(
  self : WebIconDatabase_IconListener,
  url : String,
  icon : T,
) -> Unit {
  let args = m_web_icon_database_icon_listener__on_received_icon.borrow_args(2)
  args.set_string(0, url)
  let held1 = icon.as_bitmap().as_jobject()
  args.set_obj(1, held1)
  m_web_icon_database_icon_listener__on_received_icon.invoke_void(self.0, args)
  args.drop_locals()
  m_web_icon_database_icon_listener__on_received_icon.release_args()
  @JniRuntime.keepalive(held1)
}

///|
pub fn[T : @JniRuntime.JavaObject] WebIconDatabase_IconListener::cast(
  obj : T,
) -> WebIconDatabase_IconListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.webkit.WebIconDatabase$IconListener.onReceivedIcon`.
pub fn WebIconDatabase_IconListener::implement(
  on_received_icon : (String?, @AndroidGraphics.Bitmap?) -> Unit raise?,
) -> WebIconDatabase_IconListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/webkit/WebIconDatabase$IconListener"],
    (__sig, __args) => {
      if __sig == "onReceivedIcon(Ljava/lang/String;Landroid/graphics/Bitmap;)V" &&
        __args.length() >= 2 {
        let __a0 : String? = match __args[0] {
          None => None
          Some(obj) => Some(obj.as_string())
        }
        let __a1 : @AndroidGraphics.Bitmap? = match __args[1] {
          None => None
          Some(obj) => Some(@AndroidGraphics.Bitmap::from_jobject(obj))
        }
        on_received_icon(__a0, __a1)
        None
      } else {
        None
      }
    },
  )
  WebIconDatabase_IconListener::from_jobject(__proxy)
}
