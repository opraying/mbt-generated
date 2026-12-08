///|
/// ImageWriter callback interface, used to to asynchronously notify the application of various ImageWriter events.
/// Docs: <https://developer.android.com/reference/android/media/ImageWriter.OnImageReleasedListener>
/// java: android.media.ImageWriter$OnImageReleasedListener
pub struct ImageWriter_OnImageReleasedListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ImageWriter_OnImageReleasedListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ImageWriter_OnImageReleasedListener with fn from_jobject(
  obj,
) {
  ImageWriter_OnImageReleasedListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for ImageWriter_OnImageReleasedListener with fn static_class_name() {
  Some(b"android/media/ImageWriter$OnImageReleasedListener")
}

///|
pub impl Eq for ImageWriter_OnImageReleasedListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ImageWriter_OnImageReleasedListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ImageWriter_OnImageReleasedListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ImageWriter_OnImageReleasedListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ImageWriter_OnImageReleasedListener with Eq::{equal, not_equal}

///|
pub extend ImageWriter_OnImageReleasedListener with Hash::{hash_combine, hash}

///|
pub extend ImageWriter_OnImageReleasedListener with Show::{output, to_string}

///|
pub impl @debug.Debug for ImageWriter_OnImageReleasedListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ImageWriter_OnImageReleasedListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ImageWriter_OnImageReleasedListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsImageWriter_OnImageReleasedListener {
  fn as_image_writer_on_image_released_listener(Self) -> ImageWriter_OnImageReleasedListener
}

///|
pub impl IsImageWriter_OnImageReleasedListener for ImageWriter_OnImageReleasedListener with fn as_image_writer_on_image_released_listener(
  self,
) {
  self
}

///|
pub extend ImageWriter_OnImageReleasedListener with IsImageWriter_OnImageReleasedListener::{
  as_image_writer_on_image_released_listener,
}

///|
pub impl @JavaLang.IsObject for ImageWriter_OnImageReleasedListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ImageWriter_OnImageReleasedListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_image_writer_on_image_released_listener__on_image_released : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ImageWriter$OnImageReleasedListener", b"onImageReleased", b"(Landroid/media/ImageWriter;)V",
  false,
)

///|
/// Callback that is called when an input Image is released back to ImageWriter after the data consumption.
/// Docs: <https://developer.android.com/reference/android/media/ImageWriter.OnImageReleasedListener#onImageReleased(android.media.ImageWriter)>
pub fn[T : IsImageWriter] ImageWriter_OnImageReleasedListener::on_image_released(
  self : ImageWriter_OnImageReleasedListener,
  writer : T,
) -> Unit {
  m_image_writer_on_image_released_listener__on_image_released.invoke_void_obj(
    self.0,
    writer.as_image_writer().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ImageWriter_OnImageReleasedListener::cast(
  obj : T,
) -> ImageWriter_OnImageReleasedListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.media.ImageWriter$OnImageReleasedListener.onImageReleased`.
pub fn ImageWriter_OnImageReleasedListener::implement(
  on_image_released : (ImageWriter?) -> Unit raise?,
) -> ImageWriter_OnImageReleasedListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/media/ImageWriter$OnImageReleasedListener"],
    (__sig, __args) => {
      if __sig == "onImageReleased(Landroid/media/ImageWriter;)V" &&
        __args.length() >= 1 {
        let __a0 : ImageWriter? = match __args[0] {
          None => None
          Some(obj) => Some(ImageWriter::from_jobject(obj))
        }
        on_image_released(__a0)
        None
      } else {
        None
      }
    },
  )
  ImageWriter_OnImageReleasedListener::from_jobject(__proxy)
}
