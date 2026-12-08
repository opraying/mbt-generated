///|
/// Utilities for encoding and decoding the Base64 representation of binary data.
/// Docs: <https://developer.android.com/reference/android/util/Base64>
/// java: android.util.Base64
pub struct Base64(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Base64 with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Base64 with fn from_jobject(obj) {
  Base64(obj)
}

///|
pub impl @JniRuntime.JavaObject for Base64 with fn static_class_name() {
  Some(b"android/util/Base64")
}

///|
pub impl Eq for Base64 with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Base64 with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Base64 with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Base64 with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Base64 with Eq::{equal, not_equal}

///|
pub extend Base64 with Hash::{hash_combine, hash}

///|
pub extend Base64 with Show::{output, to_string}

///|
pub impl @debug.Debug for Base64 with fn to_repr(self) {
  @debug.Repr::opaque_("Base64", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Base64 with @debug.Debug::{to_repr}

///|
pub(open) trait IsBase64 {
  fn as_base64(Self) -> Base64
}

///|
pub impl IsBase64 for Base64 with fn as_base64(self) {
  self
}

///|
pub extend Base64 with IsBase64::{as_base64}

///|
pub impl @JavaLang.IsObject for Base64 with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Base64 with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/util/Base64#CRLF>
pub const Base64_CRLF : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/util/Base64#DEFAULT>
pub const Base64_DEFAULT : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/util/Base64#NO_CLOSE>
pub const Base64_NO_CLOSE : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/util/Base64#NO_PADDING>
pub const Base64_NO_PADDING : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/util/Base64#NO_WRAP>
pub const Base64_NO_WRAP : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/util/Base64#URL_SAFE>
pub const Base64_URL_SAFE : Int32 = 8

///|
let m_base64__decode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Base64", b"decode", b"(Ljava/lang/String;I)[B", true,
)

///|
/// Decode the Base64-encoded data in input and return the data in a new byte array.
/// Docs: <https://developer.android.com/reference/android/util/Base64#decode(java.lang.String,%20int)>
pub fn Base64::decode(str : String, flags : Int32) -> @JniRuntime.JByteArray? {
  let args = m_base64__decode.borrow_args(2)
  args.set_string(0, str)
  args.set_i32(1, flags)
  let value = m_base64__decode.invoke_static_obj(args)
  args.drop_locals()
  m_base64__decode.release_args()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_base64__decode_array_byte_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Base64", b"decode", b"([BI)[B", true,
)

///|
/// Decode the Base64-encoded data in input and return the data in a new byte array.
/// Docs: <https://developer.android.com/reference/android/util/Base64#decode(byte[],%20int)>
pub fn Base64::decode_array_byte_int(
  input : @JniRuntime.JByteArray,
  flags : Int32,
) -> @JniRuntime.JByteArray? {
  let args = m_base64__decode_array_byte_int.borrow_args(2)
  let held0 = input.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, flags)
  let value = m_base64__decode_array_byte_int.invoke_static_obj(args)
  m_base64__decode_array_byte_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_base64__decode_array_byte_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Base64", b"decode", b"([BIII)[B", true,
)

///|
/// Decode the Base64-encoded data in input and return the data in a new byte array.
/// Docs: <https://developer.android.com/reference/android/util/Base64#decode(byte[],%20int,%20int,%20int)>
pub fn Base64::decode_array_byte_int_int_int(
  input : @JniRuntime.JByteArray,
  offset : Int32,
  len : Int32,
  flags : Int32,
) -> @JniRuntime.JByteArray? {
  let args = m_base64__decode_array_byte_int_int_int.borrow_args(4)
  let held0 = input.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  args.set_i32(2, len)
  args.set_i32(3, flags)
  let value = m_base64__decode_array_byte_int_int_int.invoke_static_obj(args)
  m_base64__decode_array_byte_int_int_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_base64__encode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Base64", b"encode", b"([BI)[B", true,
)

///|
/// Base64-encode the given data and return a newly allocated byte[] with the result.
/// Docs: <https://developer.android.com/reference/android/util/Base64#encode(byte[],%20int)>
pub fn Base64::encode(
  input : @JniRuntime.JByteArray,
  flags : Int32,
) -> @JniRuntime.JByteArray? {
  let args = m_base64__encode.borrow_args(2)
  let held0 = input.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, flags)
  let value = m_base64__encode.invoke_static_obj(args)
  m_base64__encode.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_base64__encode_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Base64", b"encode", b"([BIII)[B", true,
)

///|
/// Base64-encode the given data and return a newly allocated byte[] with the result.
/// Docs: <https://developer.android.com/reference/android/util/Base64#encode(byte[],%20int,%20int,%20int)>
pub fn Base64::encode_int_int(
  input : @JniRuntime.JByteArray,
  offset : Int32,
  len : Int32,
  flags : Int32,
) -> @JniRuntime.JByteArray? {
  let args = m_base64__encode_int_int.borrow_args(4)
  let held0 = input.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  args.set_i32(2, len)
  args.set_i32(3, flags)
  let value = m_base64__encode_int_int.invoke_static_obj(args)
  m_base64__encode_int_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_base64__encode_to_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Base64", b"encodeToString", b"([BI)Ljava/lang/String;", true,
)

///|
/// Base64-encode the given data and return a newly allocated String with the result.
/// Docs: <https://developer.android.com/reference/android/util/Base64#encodeToString(byte[],%20int)>
pub fn Base64::encode_to_string(
  input : @JniRuntime.JByteArray,
  flags : Int32,
) -> String? {
  let args = m_base64__encode_to_string.borrow_args(2)
  let held0 = input.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, flags)
  let value = m_base64__encode_to_string.invoke_static_string(args)
  m_base64__encode_to_string.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_base64__encode_to_string_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Base64", b"encodeToString", b"([BIII)Ljava/lang/String;", true,
)

///|
/// Base64-encode the given data and return a newly allocated String with the result.
/// Docs: <https://developer.android.com/reference/android/util/Base64#encodeToString(byte[],%20int,%20int,%20int)>
pub fn Base64::encode_to_string_int_int(
  input : @JniRuntime.JByteArray,
  offset : Int32,
  len : Int32,
  flags : Int32,
) -> String? {
  let args = m_base64__encode_to_string_int_int.borrow_args(4)
  let held0 = input.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  args.set_i32(2, len)
  args.set_i32(3, flags)
  let value = m_base64__encode_to_string_int_int.invoke_static_string(args)
  m_base64__encode_to_string_int_int.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] Base64::cast(obj : T) -> Base64? {
  @JniRuntime.cast(obj.as_jobject())
}
