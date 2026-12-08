///|
/// Provides input data to `MediaParser`.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaParser.InputReader>
/// java: android.media.MediaParser$InputReader
pub struct MediaParser_InputReader(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaParser_InputReader with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaParser_InputReader with fn from_jobject(
  obj,
) {
  MediaParser_InputReader(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaParser_InputReader with fn static_class_name() {
  Some(b"android/media/MediaParser$InputReader")
}

///|
pub impl Eq for MediaParser_InputReader with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaParser_InputReader with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaParser_InputReader with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaParser_InputReader with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaParser_InputReader with Eq::{equal, not_equal}

///|
pub extend MediaParser_InputReader with Hash::{hash_combine, hash}

///|
pub extend MediaParser_InputReader with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaParser_InputReader with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaParser_InputReader",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaParser_InputReader with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaParser_InputReader {
  fn as_media_parser_input_reader(Self) -> MediaParser_InputReader
}

///|
pub impl IsMediaParser_InputReader for MediaParser_InputReader with fn as_media_parser_input_reader(
  self,
) {
  self
}

///|
pub extend MediaParser_InputReader with IsMediaParser_InputReader::{
  as_media_parser_input_reader,
}

///|
pub impl @JavaLang.IsObject for MediaParser_InputReader with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaParser_InputReader with @JavaLang.IsObject::{as_object}

///|
let m_media_parser_input_reader__length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaParser$InputReader", b"getLength", b"()J", false,
)

///|
/// Returns the length of the input in bytes, or -1 if the length is unknown.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaParser.InputReader#getLength()>
pub fn MediaParser_InputReader::length(
  self : MediaParser_InputReader,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_media_parser_input_reader__length.invoke_i64_0(self.0)
  value
}

///|
pub fn MediaParser_InputReader::length_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_parser_input_reader__position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaParser$InputReader", b"getPosition", b"()J", false,
)

///|
/// Returns the current read position (byte offset) in the stream.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaParser.InputReader#getPosition()>
pub fn MediaParser_InputReader::position(
  self : MediaParser_InputReader,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_media_parser_input_reader__position.invoke_i64_0(self.0)
  value
}

///|
pub fn MediaParser_InputReader::position_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_parser_input_reader__read : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaParser$InputReader", b"read", b"([BII)I", false,
)

///|
/// Reads up to `readLength` bytes of data and stores them into `buffer`, starting at index `offset`.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaParser.InputReader#read(byte[],%20int,%20int)>
pub fn MediaParser_InputReader::read(
  self : MediaParser_InputReader,
  buffer : @JniRuntime.JByteArray,
  offset : Int32,
  read_length : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_media_parser_input_reader__read.borrow_args(3)
  let held0 = buffer.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  args.set_i32(2, read_length)
  let value = m_media_parser_input_reader__read.invoke_i32(self.0, args)
  m_media_parser_input_reader__read.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  value
}

///|
pub fn MediaParser_InputReader::read_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaParser_InputReader::cast(
  obj : T,
) -> MediaParser_InputReader? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.media.MediaParser$InputReader`.
pub fn MediaParser_InputReader::implement(
  read? : (@JniRuntime.JByteArray, Int32, Int32) -> Int32 raise?,
  position? : () -> Int64 raise?,
  length? : () -> Int64 raise?,
) -> MediaParser_InputReader raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/media/MediaParser$InputReader"],
    (__sig, __args) => {
      if __sig == "read([BII)I" && __args.length() >= 3 {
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
  MediaParser_InputReader::from_jobject(__proxy)
}
