///|
/// Collection of all media with MIME type of `image/*`.
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Images>
/// java: android.provider.MediaStore$Images
pub struct MediaStore_Images(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaStore_Images with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaStore_Images with fn from_jobject(obj) {
  MediaStore_Images(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaStore_Images with fn static_class_name() {
  Some(b"android/provider/MediaStore$Images")
}

///|
pub impl Eq for MediaStore_Images with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaStore_Images with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaStore_Images with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaStore_Images with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaStore_Images with Eq::{equal, not_equal}

///|
pub extend MediaStore_Images with Hash::{hash_combine, hash}

///|
pub extend MediaStore_Images with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaStore_Images with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaStore_Images",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaStore_Images with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaStore_Images {
  fn as_media_store_images(Self) -> MediaStore_Images
}

///|
pub impl IsMediaStore_Images for MediaStore_Images with fn as_media_store_images(
  self,
) {
  self
}

///|
pub extend MediaStore_Images with IsMediaStore_Images::{as_media_store_images}

///|
pub impl @JavaLang.IsObject for MediaStore_Images with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaStore_Images with @JavaLang.IsObject::{as_object}

///|
let m_media_store_images__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/MediaStore$Images", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/MediaStore.Images#Images()>
pub fn MediaStore_Images::new() -> MediaStore_Images {
  let made = m_media_store_images__new.invoke_new_0()
  match made {
    Some(obj) => MediaStore_Images::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MediaStore_Images::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaStore_Images::cast(
  obj : T,
) -> MediaStore_Images? {
  @JniRuntime.cast(obj.as_jobject())
}
