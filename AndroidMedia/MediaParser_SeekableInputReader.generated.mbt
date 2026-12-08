///|
/// `InputReader` that allows setting the read position.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaParser.SeekableInputReader>
/// java: android.media.MediaParser$SeekableInputReader
pub struct MediaParser_SeekableInputReader(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaParser_SeekableInputReader with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaParser_SeekableInputReader with fn from_jobject(
  obj,
) {
  MediaParser_SeekableInputReader(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaParser_SeekableInputReader with fn static_class_name() {
  Some(b"android/media/MediaParser$SeekableInputReader")
}

///|
pub impl Eq for MediaParser_SeekableInputReader with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaParser_SeekableInputReader with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaParser_SeekableInputReader with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaParser_SeekableInputReader with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaParser_SeekableInputReader with Eq::{equal, not_equal}

///|
pub extend MediaParser_SeekableInputReader with Hash::{hash_combine, hash}

///|
pub extend MediaParser_SeekableInputReader with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaParser_SeekableInputReader with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaParser_SeekableInputReader",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaParser_SeekableInputReader with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaParser_SeekableInputReader {
  fn as_media_parser_seekable_input_reader(Self) -> MediaParser_SeekableInputReader
}

///|
pub impl IsMediaParser_SeekableInputReader for MediaParser_SeekableInputReader with fn as_media_parser_seekable_input_reader(
  self,
) {
  self
}

///|
pub extend MediaParser_SeekableInputReader with IsMediaParser_SeekableInputReader::{
  as_media_parser_seekable_input_reader,
}

///|
pub impl IsMediaParser_InputReader for MediaParser_SeekableInputReader with fn as_media_parser_input_reader(
  self,
) {
  MediaParser_InputReader::from_jobject(self.0)
}

///|
pub extend MediaParser_SeekableInputReader with IsMediaParser_InputReader::{
  as_media_parser_input_reader,
}

///|
pub impl @JavaLang.IsObject for MediaParser_SeekableInputReader with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaParser_SeekableInputReader with @JavaLang.IsObject::{as_object}

///|
let m_media_parser_seekable_input_reader__seek_to_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaParser$SeekableInputReader", b"seekToPosition", b"(J)V", false,
)

///|
/// Sets the read position at the given `position`.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaParser.SeekableInputReader#seekToPosition(long)>
pub fn MediaParser_SeekableInputReader::seek_to_position(
  self : MediaParser_SeekableInputReader,
  position : Int64,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_media_parser_seekable_input_reader__seek_to_position.invoke_void_i64(
    self.0,
    position,
  )
}

///|
pub fn MediaParser_SeekableInputReader::seek_to_position_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaParser_SeekableInputReader::cast(
  obj : T,
) -> MediaParser_SeekableInputReader? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Reads up to `readLength` bytes of data and stores them into `buffer`, starting at index `offset`.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaParser.InputReader#read(byte[],%20int,%20int)>
pub fn MediaParser_SeekableInputReader::read(
  self : MediaParser_SeekableInputReader,
  buffer : @JniRuntime.JByteArray,
  offset : Int32,
  read_length : Int32,
) -> Int32 raise @JniRuntime.JniError {
  self.as_media_parser_input_reader().read(buffer, offset, read_length)
}

///|
/// Returns the current read position (byte offset) in the stream.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaParser.InputReader#getPosition()>
pub fn MediaParser_SeekableInputReader::position(
  self : MediaParser_SeekableInputReader,
) -> Int64 raise @JniRuntime.JniError {
  self.as_media_parser_input_reader().position()
}

///|
/// Returns the length of the input in bytes, or -1 if the length is unknown.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaParser.InputReader#getLength()>
pub fn MediaParser_SeekableInputReader::length(
  self : MediaParser_SeekableInputReader,
) -> Int64 raise @JniRuntime.JniError {
  self.as_media_parser_input_reader().length()
}

///|
/// Proxy implementing `android.media.MediaParser$SeekableInputReader`.
pub fn MediaParser_SeekableInputReader::implement(
  seek_to_position? : (Int64) -> Unit raise?,
  read? : (@JniRuntime.JByteArray, Int32, Int32) -> Int32 raise?,
  position? : () -> Int64 raise?,
  length? : () -> Int64 raise?,
) -> MediaParser_SeekableInputReader raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/media/MediaParser$SeekableInputReader"],
    (__sig, __args) => {
      if __sig == "seekToPosition(J)V" && __args.length() >= 1 {
        match seek_to_position {
          None => None
          Some(__cb) => {
            let __a0 = @JniRuntime.unbox_long(__args[0])
            __cb(__a0)
            None
          }
        }
      } else if __sig == "read([BII)I" && __args.length() >= 3 {
        match read {
          None => Some(@JniRuntime.box_int(0))
          Some(__cb) => {
            let __a0 : @JniRuntime.JByteArray = match __args[0] {
              None => {
                @JniRuntime.abort_null()
                @JniRuntime.JByteArray::from_jobject(@JniRuntime.null_object())
              }
              Some(obj) => @JniRuntime.JByteArray::from_jobject(obj)
            }
            let __a1 = @JniRuntime.unbox_int(__args[1])
            let __a2 = @JniRuntime.unbox_int(__args[2])
            Some(@JniRuntime.box_int(__cb(__a0, __a1, __a2)))
          }
        }
      } else if __sig == "getPosition()J" {
        match position {
          None => Some(@JniRuntime.box_long(0L))
          Some(__cb) => Some(@JniRuntime.box_long(__cb()))
        }
      } else if __sig == "getLength()J" {
        match length {
          None => Some(@JniRuntime.box_long(0L))
          Some(__cb) => Some(@JniRuntime.box_long(__cb()))
        }
      } else {
        None
      }
    },
  )
  MediaParser_SeekableInputReader::from_jobject(__proxy)
}
