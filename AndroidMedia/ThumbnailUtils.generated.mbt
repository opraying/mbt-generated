///|
/// Utilities for generating visual thumbnails from files.
/// Docs: <https://developer.android.com/reference/android/media/ThumbnailUtils>
/// java: android.media.ThumbnailUtils
pub struct ThumbnailUtils(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ThumbnailUtils with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ThumbnailUtils with fn from_jobject(obj) {
  ThumbnailUtils(obj)
}

///|
pub impl @JniRuntime.JavaObject for ThumbnailUtils with fn static_class_name() {
  Some(b"android/media/ThumbnailUtils")
}

///|
pub impl Eq for ThumbnailUtils with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ThumbnailUtils with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ThumbnailUtils with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ThumbnailUtils with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ThumbnailUtils with Eq::{equal, not_equal}

///|
pub extend ThumbnailUtils with Hash::{hash_combine, hash}

///|
pub extend ThumbnailUtils with Show::{output, to_string}

///|
pub impl @debug.Debug for ThumbnailUtils with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ThumbnailUtils",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ThumbnailUtils with @debug.Debug::{to_repr}

///|
pub(open) trait IsThumbnailUtils {
  fn as_thumbnail_utils(Self) -> ThumbnailUtils
}

///|
pub impl IsThumbnailUtils for ThumbnailUtils with fn as_thumbnail_utils(self) {
  self
}

///|
pub extend ThumbnailUtils with IsThumbnailUtils::{as_thumbnail_utils}

///|
pub impl @JavaLang.IsObject for ThumbnailUtils with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ThumbnailUtils with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/media/ThumbnailUtils#OPTIONS_RECYCLE_INPUT>
pub const ThumbnailUtils_OPTIONS_RECYCLE_INPUT : Int32 = 2

///|
let m_thumbnail_utils__create_audio_thumbnail : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ThumbnailUtils", b"createAudioThumbnail", b"(Ljava/lang/String;I)Landroid/graphics/Bitmap;",
  true,
)

///|
/// Create a thumbnail for given audio file.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/ThumbnailUtils#createAudioThumbnail(java.lang.String,%20int)>
pub fn ThumbnailUtils::create_audio_thumbnail(
  file_path : String,
  kind : Int32,
) -> @AndroidGraphics.Bitmap? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_thumbnail_utils__create_audio_thumbnail.borrow_args(2)
  args.set_string(0, file_path)
  args.set_i32(1, kind)
  let value = m_thumbnail_utils__create_audio_thumbnail.invoke_static_obj(args)
  args.drop_locals()
  m_thumbnail_utils__create_audio_thumbnail.release_args()
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Bitmap::from_jobject(obj))
  }
}

///|
pub fn ThumbnailUtils::create_audio_thumbnail_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_thumbnail_utils__create_audio_thumbnail_file_size_cancellation_signal : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ThumbnailUtils", b"createAudioThumbnail", b"(Ljava/io/File;Landroid/util/Size;Landroid/os/CancellationSignal;)Landroid/graphics/Bitmap;",
  true,
)

///|
/// Create a thumbnail for given audio file.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/ThumbnailUtils#createAudioThumbnail(java.io.File,%20android.util.Size,%20android.os.CancellationSignal)>
pub fn[
  T0 : @JavaIo.IsFile,
  T1 : @AndroidUtil.IsSize,
  T2 : @AndroidOs.IsCancellationSignal,
] ThumbnailUtils::create_audio_thumbnail_file_size_cancellation_signal(
  file : T0,
  size : T1,
  signal : T2?,
) -> @AndroidGraphics.Bitmap raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_thumbnail_utils__create_audio_thumbnail_file_size_cancellation_signal.borrow_args(
    3,
  )
  let held0 = file.as_file().as_jobject()
  args.set_obj(0, held0)
  let held1 = size.as_size().as_jobject()
  args.set_obj(1, held1)
  let held2 = match signal {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_cancellation_signal().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_thumbnail_utils__create_audio_thumbnail_file_size_cancellation_signal.invoke_static_obj(
    args,
  )
  m_thumbnail_utils__create_audio_thumbnail_file_size_cancellation_signal.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Bitmap::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Bitmap::from_jobject(obj)
  }
}

///|
pub fn ThumbnailUtils::create_audio_thumbnail_file_size_cancellation_signal_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_thumbnail_utils__create_image_thumbnail : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ThumbnailUtils", b"createImageThumbnail", b"(Ljava/lang/String;I)Landroid/graphics/Bitmap;",
  true,
)

///|
/// Create a thumbnail for given image file.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/ThumbnailUtils#createImageThumbnail(java.lang.String,%20int)>
pub fn ThumbnailUtils::create_image_thumbnail(
  file_path : String,
  kind : Int32,
) -> @AndroidGraphics.Bitmap? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_thumbnail_utils__create_image_thumbnail.borrow_args(2)
  args.set_string(0, file_path)
  args.set_i32(1, kind)
  let value = m_thumbnail_utils__create_image_thumbnail.invoke_static_obj(args)
  args.drop_locals()
  m_thumbnail_utils__create_image_thumbnail.release_args()
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Bitmap::from_jobject(obj))
  }
}

///|
pub fn ThumbnailUtils::create_image_thumbnail_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_thumbnail_utils__create_image_thumbnail_file_size_cancellation_signal : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ThumbnailUtils", b"createImageThumbnail", b"(Ljava/io/File;Landroid/util/Size;Landroid/os/CancellationSignal;)Landroid/graphics/Bitmap;",
  true,
)

///|
/// Create a thumbnail for given image file.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/ThumbnailUtils#createImageThumbnail(java.io.File,%20android.util.Size,%20android.os.CancellationSignal)>
pub fn[
  T0 : @JavaIo.IsFile,
  T1 : @AndroidUtil.IsSize,
  T2 : @AndroidOs.IsCancellationSignal,
] ThumbnailUtils::create_image_thumbnail_file_size_cancellation_signal(
  file : T0,
  size : T1,
  signal : T2?,
) -> @AndroidGraphics.Bitmap raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_thumbnail_utils__create_image_thumbnail_file_size_cancellation_signal.borrow_args(
    3,
  )
  let held0 = file.as_file().as_jobject()
  args.set_obj(0, held0)
  let held1 = size.as_size().as_jobject()
  args.set_obj(1, held1)
  let held2 = match signal {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_cancellation_signal().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_thumbnail_utils__create_image_thumbnail_file_size_cancellation_signal.invoke_static_obj(
    args,
  )
  m_thumbnail_utils__create_image_thumbnail_file_size_cancellation_signal.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Bitmap::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Bitmap::from_jobject(obj)
  }
}

///|
pub fn ThumbnailUtils::create_image_thumbnail_file_size_cancellation_signal_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_thumbnail_utils__create_video_thumbnail : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ThumbnailUtils", b"createVideoThumbnail", b"(Ljava/lang/String;I)Landroid/graphics/Bitmap;",
  true,
)

///|
/// Create a thumbnail for given video file.
/// Docs: <https://developer.android.com/reference/android/media/ThumbnailUtils#createVideoThumbnail(java.lang.String,%20int)>
pub fn ThumbnailUtils::create_video_thumbnail(
  file_path : String,
  kind : Int32,
) -> @AndroidGraphics.Bitmap? {
  let args = m_thumbnail_utils__create_video_thumbnail.borrow_args(2)
  args.set_string(0, file_path)
  args.set_i32(1, kind)
  let value = m_thumbnail_utils__create_video_thumbnail.invoke_static_obj(args)
  args.drop_locals()
  m_thumbnail_utils__create_video_thumbnail.release_args()
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Bitmap::from_jobject(obj))
  }
}

///|
let m_thumbnail_utils__create_video_thumbnail_file_size_cancellation_signal : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ThumbnailUtils", b"createVideoThumbnail", b"(Ljava/io/File;Landroid/util/Size;Landroid/os/CancellationSignal;)Landroid/graphics/Bitmap;",
  true,
)

///|
/// Create a thumbnail for given video file.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/ThumbnailUtils#createVideoThumbnail(java.io.File,%20android.util.Size,%20android.os.CancellationSignal)>
pub fn[
  T0 : @JavaIo.IsFile,
  T1 : @AndroidUtil.IsSize,
  T2 : @AndroidOs.IsCancellationSignal,
] ThumbnailUtils::create_video_thumbnail_file_size_cancellation_signal(
  file : T0,
  size : T1,
  signal : T2?,
) -> @AndroidGraphics.Bitmap raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_thumbnail_utils__create_video_thumbnail_file_size_cancellation_signal.borrow_args(
    3,
  )
  let held0 = file.as_file().as_jobject()
  args.set_obj(0, held0)
  let held1 = size.as_size().as_jobject()
  args.set_obj(1, held1)
  let held2 = match signal {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_cancellation_signal().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_thumbnail_utils__create_video_thumbnail_file_size_cancellation_signal.invoke_static_obj(
    args,
  )
  m_thumbnail_utils__create_video_thumbnail_file_size_cancellation_signal.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Bitmap::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Bitmap::from_jobject(obj)
  }
}

///|
pub fn ThumbnailUtils::create_video_thumbnail_file_size_cancellation_signal_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_thumbnail_utils__extract_thumbnail : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ThumbnailUtils", b"extractThumbnail", b"(Landroid/graphics/Bitmap;II)Landroid/graphics/Bitmap;",
  true,
)

///|
/// Creates a centered bitmap of the desired size.
/// Docs: <https://developer.android.com/reference/android/media/ThumbnailUtils#extractThumbnail(android.graphics.Bitmap,%20int,%20int)>
pub fn[T : @AndroidGraphics.IsBitmap] ThumbnailUtils::extract_thumbnail(
  source : T,
  width : Int32,
  height : Int32,
) -> @AndroidGraphics.Bitmap? {
  let args = m_thumbnail_utils__extract_thumbnail.borrow_args(3)
  let held0 = source.as_bitmap().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, width)
  args.set_i32(2, height)
  let value = m_thumbnail_utils__extract_thumbnail.invoke_static_obj(args)
  m_thumbnail_utils__extract_thumbnail.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Bitmap::from_jobject(obj))
  }
}

///|
let m_thumbnail_utils__extract_thumbnail_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ThumbnailUtils", b"extractThumbnail", b"(Landroid/graphics/Bitmap;III)Landroid/graphics/Bitmap;",
  true,
)

///|
/// Creates a centered bitmap of the desired size.
/// Docs: <https://developer.android.com/reference/android/media/ThumbnailUtils#extractThumbnail(android.graphics.Bitmap,%20int,%20int,%20int)>
pub fn[T : @AndroidGraphics.IsBitmap] ThumbnailUtils::extract_thumbnail_int(
  source : T,
  width : Int32,
  height : Int32,
  options : Int32,
) -> @AndroidGraphics.Bitmap? {
  let args = m_thumbnail_utils__extract_thumbnail_int.borrow_args(4)
  let held0 = source.as_bitmap().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, width)
  args.set_i32(2, height)
  args.set_i32(3, options)
  let value = m_thumbnail_utils__extract_thumbnail_int.invoke_static_obj(args)
  m_thumbnail_utils__extract_thumbnail_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Bitmap::from_jobject(obj))
  }
}

///|
let m_thumbnail_utils__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/ThumbnailUtils", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/ThumbnailUtils#ThumbnailUtils()>
pub fn ThumbnailUtils::new() -> ThumbnailUtils {
  let made = m_thumbnail_utils__new.invoke_new_0()
  match made {
    Some(obj) => ThumbnailUtils::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ThumbnailUtils::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ThumbnailUtils::cast(
  obj : T,
) -> ThumbnailUtils? {
  @JniRuntime.cast(obj.as_jobject())
}
