///|
/// For supplying media data to the framework.
/// Docs: <https://developer.android.com/reference/android/media/MediaDataSource>
/// java: android.media.MediaDataSource
pub struct MediaDataSource(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaDataSource with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaDataSource with fn from_jobject(obj) {
  MediaDataSource(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaDataSource with fn static_class_name() {
  Some(b"android/media/MediaDataSource")
}

///|
pub impl Eq for MediaDataSource with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaDataSource with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaDataSource with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaDataSource with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaDataSource with Eq::{equal, not_equal}

///|
pub extend MediaDataSource with Hash::{hash_combine, hash}

///|
pub extend MediaDataSource with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaDataSource with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaDataSource",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaDataSource with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaDataSource {
  fn as_media_data_source(Self) -> MediaDataSource
}

///|
pub impl IsMediaDataSource for MediaDataSource with fn as_media_data_source(
  self,
) {
  self
}

///|
pub extend MediaDataSource with IsMediaDataSource::{as_media_data_source}

///|
pub impl @JavaIo.IsCloseable for MediaDataSource with fn as_closeable(self) {
  @JavaIo.Closeable::from_jobject(self.0)
}

///|
pub extend MediaDataSource with @JavaIo.IsCloseable::{as_closeable}

///|
pub impl @JavaLang.IsAutoCloseable for MediaDataSource with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend MediaDataSource with @JavaLang.IsAutoCloseable::{as_auto_closeable}

///|
pub impl @JavaLang.IsObject for MediaDataSource with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaDataSource with @JavaLang.IsObject::{as_object}

///|
let m_media_data_source__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaDataSource", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDataSource#MediaDataSource()>
pub fn MediaDataSource::new() -> MediaDataSource {
  let made = m_media_data_source__new.invoke_new_0()
  match made {
    Some(obj) => MediaDataSource::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MediaDataSource::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_media_data_source__read_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaDataSource", b"readAt", b"(J[BII)I", false,
)

///|
/// Called to request data from the given position.
/// Docs: <https://developer.android.com/reference/android/media/MediaDataSource#readAt(long,%20byte[],%20int,%20int)>
pub fn MediaDataSource::read_at(
  self : MediaDataSource,
  position : Int64,
  buffer : @JniRuntime.JByteArray,
  offset : Int32,
  size : Int32,
) -> Int32 raise @JniRuntime.JniError {
  let args = m_media_data_source__read_at.borrow_args(4)
  args.set_i64(0, position)
  let held1 = buffer.as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, offset)
  args.set_i32(3, size)
  let value = m_media_data_source__read_at.invoke_i32(self.0, args)
  m_media_data_source__read_at.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  value
}

///|
let m_media_data_source__size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaDataSource", b"getSize", b"()J", false,
)

///|
/// Called to get the size of the data source.
/// Docs: <https://developer.android.com/reference/android/media/MediaDataSource#getSize()>
pub fn MediaDataSource::size(
  self : MediaDataSource,
) -> Int64 raise @JniRuntime.JniError {
  let value = m_media_data_source__size.invoke_i64_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaDataSource::cast(
  obj : T,
) -> MediaDataSource? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/java/io/Closeable#close()>
pub fn MediaDataSource::close(
  self : MediaDataSource,
) -> Unit raise @JniRuntime.JniError {
  self.as_closeable().close()
}
