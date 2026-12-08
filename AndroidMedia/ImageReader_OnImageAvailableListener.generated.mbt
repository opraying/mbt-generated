///|
/// Callback interface for being notified that a new image is available.
/// Docs: <https://developer.android.com/reference/android/media/ImageReader.OnImageAvailableListener>
/// java: android.media.ImageReader$OnImageAvailableListener
pub struct ImageReader_OnImageAvailableListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ImageReader_OnImageAvailableListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ImageReader_OnImageAvailableListener with fn from_jobject(
  obj,
) {
  ImageReader_OnImageAvailableListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for ImageReader_OnImageAvailableListener with fn static_class_name() {
  Some(b"android/media/ImageReader$OnImageAvailableListener")
}

///|
pub impl Eq for ImageReader_OnImageAvailableListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ImageReader_OnImageAvailableListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ImageReader_OnImageAvailableListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ImageReader_OnImageAvailableListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ImageReader_OnImageAvailableListener with Eq::{equal, not_equal}

///|
pub extend ImageReader_OnImageAvailableListener with Hash::{hash_combine, hash}

///|
pub extend ImageReader_OnImageAvailableListener with Show::{output, to_string}

///|
pub impl @debug.Debug for ImageReader_OnImageAvailableListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ImageReader_OnImageAvailableListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ImageReader_OnImageAvailableListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsImageReader_OnImageAvailableListener {
  fn as_image_reader_on_image_available_listener(Self) -> ImageReader_OnImageAvailableListener
}

///|
pub impl IsImageReader_OnImageAvailableListener for ImageReader_OnImageAvailableListener with fn as_image_reader_on_image_available_listener(
  self,
) {
  self
}

///|
pub extend ImageReader_OnImageAvailableListener with IsImageReader_OnImageAvailableListener::{
  as_image_reader_on_image_available_listener,
}

///|
pub impl @JavaLang.IsObject for ImageReader_OnImageAvailableListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ImageReader_OnImageAvailableListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_image_reader_on_image_available_listener__on_image_available : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ImageReader$OnImageAvailableListener", b"onImageAvailable", b"(Landroid/media/ImageReader;)V",
  false,
)

///|
/// Callback that is called when a new image is available from ImageReader.
/// Docs: <https://developer.android.com/reference/android/media/ImageReader.OnImageAvailableListener#onImageAvailable(android.media.ImageReader)>
pub fn[T : IsImageReader] ImageReader_OnImageAvailableListener::on_image_available(
  self : ImageReader_OnImageAvailableListener,
  reader : T,
) -> Unit {
  m_image_reader_on_image_available_listener__on_image_available.invoke_void_obj(
    self.0,
    reader.as_image_reader().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ImageReader_OnImageAvailableListener::cast(
  obj : T,
) -> ImageReader_OnImageAvailableListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.media.ImageReader$OnImageAvailableListener.onImageAvailable`.
pub fn ImageReader_OnImageAvailableListener::implement(
  on_image_available : (ImageReader?) -> Unit raise?,
) -> ImageReader_OnImageAvailableListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/media/ImageReader$OnImageAvailableListener"],
    (__sig, __args) => {
      if __sig == "onImageAvailable(Landroid/media/ImageReader;)V" &&
        __args.length() >= 1 {
        let __a0 : ImageReader? = match __args[0] {
          None => None
          Some(obj) => Some(ImageReader::from_jobject(obj))
        }
        on_image_available(__a0)
        None
      } else {
        None
      }
    },
  )
  ImageReader_OnImageAvailableListener::from_jobject(__proxy)
}
