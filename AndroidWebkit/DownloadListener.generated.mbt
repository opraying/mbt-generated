///|
/// Docs: <https://developer.android.com/reference/android/webkit/DownloadListener>
/// java: android.webkit.DownloadListener
pub struct DownloadListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DownloadListener with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DownloadListener with fn from_jobject(obj) {
  DownloadListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for DownloadListener with fn static_class_name() {
  Some(b"android/webkit/DownloadListener")
}

///|
pub impl Eq for DownloadListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DownloadListener with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DownloadListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DownloadListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DownloadListener with Eq::{equal, not_equal}

///|
pub extend DownloadListener with Hash::{hash_combine, hash}

///|
pub extend DownloadListener with Show::{output, to_string}

///|
pub impl @debug.Debug for DownloadListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DownloadListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DownloadListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsDownloadListener {
  fn as_download_listener(Self) -> DownloadListener
}

///|
pub impl IsDownloadListener for DownloadListener with fn as_download_listener(
  self,
) {
  self
}

///|
pub extend DownloadListener with IsDownloadListener::{as_download_listener}

///|
pub impl @JavaLang.IsObject for DownloadListener with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DownloadListener with @JavaLang.IsObject::{as_object}

///|
let m_download_listener__on_download_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/DownloadListener", b"onDownloadStart", b"(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)V",
  false,
)

///|
/// Notify the host application that a file should be downloaded
/// Docs: <https://developer.android.com/reference/android/webkit/DownloadListener#onDownloadStart(java.lang.String,%20java.lang.String,%20java.lang.String,%20java.lang.String,%20long)>
pub fn DownloadListener::on_download_start(
  self : DownloadListener,
  url : String,
  user_agent : String,
  content_disposition : String,
  mimetype : String,
  content_length : Int64,
) -> Unit {
  let args = m_download_listener__on_download_start.borrow_args(5)
  args.set_string(0, url)
  args.set_string(1, user_agent)
  args.set_string(2, content_disposition)
  args.set_string(3, mimetype)
  args.set_i64(4, content_length)
  m_download_listener__on_download_start.invoke_void(self.0, args)
  args.drop_locals()
  m_download_listener__on_download_start.release_args()
}

///|
pub fn[T : @JniRuntime.JavaObject] DownloadListener::cast(
  obj : T,
) -> DownloadListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.webkit.DownloadListener.onDownloadStart`.
pub fn DownloadListener::implement(
  on_download_start : (String?, String?, String?, String?, Int64) -> Unit raise?,
) -> DownloadListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/webkit/DownloadListener"],
    (__sig, __args) => {
      if __sig ==
        "onDownloadStart(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)V" &&
        __args.length() >= 5 {
        let __a0 : String? = match __args[0] {
          None => None
          Some(obj) => Some(obj.as_string())
        }
        let __a1 : String? = match __args[1] {
          None => None
          Some(obj) => Some(obj.as_string())
        }
        let __a2 : String? = match __args[2] {
          None => None
          Some(obj) => Some(obj.as_string())
        }
        let __a3 : String? = match __args[3] {
          None => None
          Some(obj) => Some(obj.as_string())
        }
        let __a4 = @JniRuntime.unbox_long(__args[4])
        on_download_start(__a0, __a1, __a2, __a3, __a4)
        None
      } else {
        None
      }
    },
  )
  DownloadListener::from_jobject(__proxy)
}
