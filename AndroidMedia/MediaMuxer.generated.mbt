///|
/// MediaMuxer facilitates muxing elementary streams.
/// Docs: <https://developer.android.com/reference/android/media/MediaMuxer>
/// java: android.media.MediaMuxer
pub struct MediaMuxer(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaMuxer with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaMuxer with fn from_jobject(obj) {
  MediaMuxer(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaMuxer with fn static_class_name() {
  Some(b"android/media/MediaMuxer")
}

///|
pub impl Eq for MediaMuxer with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaMuxer with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaMuxer with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaMuxer with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaMuxer with Eq::{equal, not_equal}

///|
pub extend MediaMuxer with Hash::{hash_combine, hash}

///|
pub extend MediaMuxer with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaMuxer with fn to_repr(self) {
  @debug.Repr::opaque_("MediaMuxer", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend MediaMuxer with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaMuxer {
  fn as_media_muxer(Self) -> MediaMuxer
}

///|
pub impl IsMediaMuxer for MediaMuxer with fn as_media_muxer(self) {
  self
}

///|
pub extend MediaMuxer with IsMediaMuxer::{as_media_muxer}

///|
pub impl @JavaLang.IsObject for MediaMuxer with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaMuxer with @JavaLang.IsObject::{as_object}

///|
let m_media_muxer__add_track : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaMuxer", b"addTrack", b"(Landroid/media/MediaFormat;)I", false,
)

///|
/// Adds a track with the specified format.
/// Docs: <https://developer.android.com/reference/android/media/MediaMuxer#addTrack(android.media.MediaFormat)>
pub fn[T : IsMediaFormat] MediaMuxer::add_track(
  self : MediaMuxer,
  format : T,
) -> Int32 {
  let value = m_media_muxer__add_track.invoke_i32_obj(
    self.0,
    format.as_media_format().as_jobject(),
  )
  value
}

///|
let m_media_muxer__finalize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaMuxer", b"finalize", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaMuxer#finalize()>
pub fn MediaMuxer::finalize(
  self : MediaMuxer,
) -> Unit raise @JniRuntime.JniError {
  m_media_muxer__finalize.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_media_muxer__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaMuxer", b"<init>", b"(Ljava/lang/String;I)V", false,
)

///|
/// Creates a media muxer that writes to the specified path.
/// Docs: <https://developer.android.com/reference/android/media/MediaMuxer#MediaMuxer(java.lang.String,%20int)>
pub fn MediaMuxer::new(
  path : String,
  format : Int32,
) -> MediaMuxer raise @JniRuntime.JniError {
  let args = m_media_muxer__new.borrow_args(2)
  args.set_string(0, path)
  args.set_i32(1, format)
  let made = m_media_muxer__new.invoke_new(args)
  args.drop_locals()
  m_media_muxer__new.release_args()
  match made {
    Some(obj) => MediaMuxer::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_media_muxer__new_file_descriptor_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaMuxer", b"<init>", b"(Ljava/io/FileDescriptor;I)V", false,
)

///|
/// Creates a media muxer that writes to the specified FileDescriptor.
/// Docs: <https://developer.android.com/reference/android/media/MediaMuxer#MediaMuxer(java.io.FileDescriptor,%20int)>
pub fn[T : @JavaIo.IsFileDescriptor] MediaMuxer::new_file_descriptor_int(
  fd : T,
  format : Int32,
) -> MediaMuxer raise @JniRuntime.JniError {
  let args = m_media_muxer__new_file_descriptor_int.borrow_args(2)
  let held0 = fd.as_file_descriptor().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, format)
  let made = m_media_muxer__new_file_descriptor_int.invoke_new(args)
  m_media_muxer__new_file_descriptor_int.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => MediaMuxer::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_media_muxer__release : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaMuxer", b"release", b"()V", false,
)

///|
/// Make sure you call this when you're done to free up any resources instead of relying on the garbage collector to do this for you at some point in the future.
/// Docs: <https://developer.android.com/reference/android/media/MediaMuxer#release()>
pub fn MediaMuxer::release(self : MediaMuxer) -> Unit {
  m_media_muxer__release.invoke_void_0(self.0)
}

///|
let m_media_muxer__set_location : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaMuxer", b"setLocation", b"(FF)V", false,
)

///|
/// Set and store the geodata (latitude and longitude) in the output file.
/// Docs: <https://developer.android.com/reference/android/media/MediaMuxer#setLocation(float,%20float)>
pub fn MediaMuxer::set_location(
  self : MediaMuxer,
  latitude : Float,
  longitude : Float,
) -> Unit {
  m_media_muxer__set_location.invoke_void_f32_f32(self.0, latitude, longitude)
}

///|
let m_media_muxer__set_orientation_hint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaMuxer", b"setOrientationHint", b"(I)V", false,
)

///|
/// Sets the orientation hint for output video playback.
/// Docs: <https://developer.android.com/reference/android/media/MediaMuxer#setOrientationHint(int)>
pub fn MediaMuxer::set_orientation_hint(
  self : MediaMuxer,
  degrees : Int32,
) -> Unit {
  m_media_muxer__set_orientation_hint.invoke_void_i32(self.0, degrees)
}

///|
let m_media_muxer__start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaMuxer", b"start", b"()V", false,
)

///|
/// Starts the muxer.
/// Docs: <https://developer.android.com/reference/android/media/MediaMuxer#start()>
pub fn MediaMuxer::start(self : MediaMuxer) -> Unit {
  m_media_muxer__start.invoke_void_0(self.0)
}

///|
let m_media_muxer__stop : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaMuxer", b"stop", b"()V", false,
)

///|
/// Stops the muxer.
/// Docs: <https://developer.android.com/reference/android/media/MediaMuxer#stop()>
pub fn MediaMuxer::stop(self : MediaMuxer) -> Unit {
  m_media_muxer__stop.invoke_void_0(self.0)
}

///|
let m_media_muxer__write_sample_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaMuxer", b"writeSampleData", b"(ILjava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V",
  false,
)

///|
/// Writes an encoded sample into the muxer.
/// Docs: <https://developer.android.com/reference/android/media/MediaMuxer#writeSampleData(int,%20java.nio.ByteBuffer,%20android.media.MediaCodec.BufferInfo)>
pub fn[T1 : @JavaNio.IsByteBuffer, T2 : IsMediaCodec_BufferInfo] MediaMuxer::write_sample_data(
  self : MediaMuxer,
  track_index : Int32,
  byte_buf : T1,
  buffer_info : T2,
) -> Unit {
  let args = m_media_muxer__write_sample_data.borrow_args(3)
  args.set_i32(0, track_index)
  let held1 = byte_buf.as_byte_buffer().as_jobject()
  args.set_obj(1, held1)
  let held2 = buffer_info.as_media_codec_buffer_info().as_jobject()
  args.set_obj(2, held2)
  m_media_muxer__write_sample_data.invoke_void(self.0, args)
  m_media_muxer__write_sample_data.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaMuxer::cast(obj : T) -> MediaMuxer? {
  @JniRuntime.cast(obj.as_jobject())
}
