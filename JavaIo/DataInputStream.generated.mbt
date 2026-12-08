///|
/// Docs: <https://developer.android.com/reference/java/io/DataInputStream>
/// java: java.io.DataInputStream
pub struct DataInputStream(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DataInputStream with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DataInputStream with fn from_jobject(obj) {
  DataInputStream(obj)
}

///|
pub impl @JniRuntime.JavaObject for DataInputStream with fn static_class_name() {
  Some(b"java/io/DataInputStream")
}

///|
pub impl Eq for DataInputStream with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DataInputStream with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DataInputStream with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DataInputStream with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DataInputStream with Eq::{equal, not_equal}

///|
pub extend DataInputStream with Hash::{hash_combine, hash}

///|
pub extend DataInputStream with Show::{output, to_string}

///|
pub impl @debug.Debug for DataInputStream with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DataInputStream",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DataInputStream with @debug.Debug::{to_repr}

///|
pub(open) trait IsDataInputStream {
  fn as_data_input_stream(Self) -> DataInputStream
}

///|
pub impl IsDataInputStream for DataInputStream with fn as_data_input_stream(
  self,
) {
  self
}

///|
pub extend DataInputStream with IsDataInputStream::{as_data_input_stream}

///|
pub impl IsCloseable for DataInputStream with fn as_closeable(self) {
  Closeable::from_jobject(self.0)
}

///|
pub extend DataInputStream with IsCloseable::{as_closeable}

///|
pub impl IsDataInput for DataInputStream with fn as_data_input(self) {
  DataInput::from_jobject(self.0)
}

///|
pub extend DataInputStream with IsDataInput::{as_data_input}

///|
pub impl IsFilterInputStream for DataInputStream with fn as_filter_input_stream(
  self,
) {
  FilterInputStream::from_jobject(self.0)
}

///|
pub extend DataInputStream with IsFilterInputStream::{as_filter_input_stream}

///|
pub impl IsInputStream for DataInputStream with fn as_input_stream(self) {
  InputStream::from_jobject(self.0)
}

///|
pub extend DataInputStream with IsInputStream::{as_input_stream}

///|
pub impl @JavaLang.IsAutoCloseable for DataInputStream with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend DataInputStream with @JavaLang.IsAutoCloseable::{as_auto_closeable}

///|
pub impl @JavaLang.IsObject for DataInputStream with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DataInputStream with @JavaLang.IsObject::{as_object}

///|
let m_data_input_stream__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/DataInputStream", b"<init>", b"(Ljava/io/InputStream;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/DataInputStream#DataInputStream(java.io.InputStream)>
pub fn[T : IsInputStream] DataInputStream::new(in_ : T) -> DataInputStream {
  let made = m_data_input_stream__new.invoke_new_obj(
    in_.as_input_stream().as_jobject(),
  )
  match made {
    Some(obj) => DataInputStream::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DataInputStream::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_data_input_stream__read_array_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/DataInputStream", b"read", b"([B)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/DataInputStream#read(byte[])>
pub fn DataInputStream::read_array_byte(
  self : DataInputStream,
  b : @JniRuntime.JByteArray,
) -> Int32 raise @JniRuntime.JniError {
  let value = m_data_input_stream__read_array_byte.invoke_i32_obj(
    self.0,
    b.as_jobject(),
  )
  @JniRuntime.check_jni()
  value
}

///|
let m_data_input_stream__read_array_byte_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/DataInputStream", b"read", b"([BII)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/DataInputStream#read(byte[],%20int,%20int)>
pub fn DataInputStream::read_array_byte_int_int(
  self : DataInputStream,
  b : @JniRuntime.JByteArray,
  off : Int32,
  len : Int32,
) -> Int32 raise @JniRuntime.JniError {
  let args = m_data_input_stream__read_array_byte_int_int.borrow_args(3)
  let held0 = b.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, off)
  args.set_i32(2, len)
  let value = m_data_input_stream__read_array_byte_int_int.invoke_i32(
    self.0,
    args,
  )
  m_data_input_stream__read_array_byte_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  value
}

///|
let m_data_input_stream__read_boolean : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/DataInputStream", b"readBoolean", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/DataInputStream#readBoolean()>
pub fn DataInputStream::read_boolean(
  self : DataInputStream,
) -> Bool raise @JniRuntime.JniError {
  let value = m_data_input_stream__read_boolean.invoke_bool_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_data_input_stream__read_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/DataInputStream", b"readByte", b"()B", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/DataInputStream#readByte()>
pub fn DataInputStream::read_byte(
  self : DataInputStream,
) -> Byte raise @JniRuntime.JniError {
  let value = m_data_input_stream__read_byte.invoke_byte_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_data_input_stream__read_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/DataInputStream", b"readChar", b"()C", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/DataInputStream#readChar()>
pub fn DataInputStream::read_char(
  self : DataInputStream,
) -> UInt16 raise @JniRuntime.JniError {
  let value = m_data_input_stream__read_char.invoke_char_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_data_input_stream__read_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/DataInputStream", b"readDouble", b"()D", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/DataInputStream#readDouble()>
pub fn DataInputStream::read_double(
  self : DataInputStream,
) -> Double raise @JniRuntime.JniError {
  let value = m_data_input_stream__read_double.invoke_f64_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_data_input_stream__read_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/DataInputStream", b"readFloat", b"()F", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/DataInputStream#readFloat()>
pub fn DataInputStream::read_float(
  self : DataInputStream,
) -> Float raise @JniRuntime.JniError {
  let value = m_data_input_stream__read_float.invoke_f32_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_data_input_stream__read_fully : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/DataInputStream", b"readFully", b"([B)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/DataInputStream#readFully(byte[])>
pub fn DataInputStream::read_fully(
  self : DataInputStream,
  b : @JniRuntime.JByteArray,
) -> Unit raise @JniRuntime.JniError {
  m_data_input_stream__read_fully.invoke_void_obj(self.0, b.as_jobject())
  @JniRuntime.check_jni()
}

///|
let m_data_input_stream__read_fully_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/DataInputStream", b"readFully", b"([BII)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/DataInputStream#readFully(byte[],%20int,%20int)>
pub fn DataInputStream::read_fully_int_int(
  self : DataInputStream,
  b : @JniRuntime.JByteArray,
  off : Int32,
  len : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_data_input_stream__read_fully_int_int.invoke_void_obj_i32_i32(
    self.0,
    b.as_jobject(),
    off,
    len,
  )
  @JniRuntime.check_jni()
}

///|
let m_data_input_stream__read_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/DataInputStream", b"readInt", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/DataInputStream#readInt()>
pub fn DataInputStream::read_int(
  self : DataInputStream,
) -> Int32 raise @JniRuntime.JniError {
  let value = m_data_input_stream__read_int.invoke_i32_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_data_input_stream__read_line : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/DataInputStream", b"readLine", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/DataInputStream#readLine()>
pub fn DataInputStream::read_line(
  self : DataInputStream,
) -> String? raise @JniRuntime.JniError {
  let value = m_data_input_stream__read_line.invoke_string_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_data_input_stream__read_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/DataInputStream", b"readLong", b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/DataInputStream#readLong()>
pub fn DataInputStream::read_long(
  self : DataInputStream,
) -> Int64 raise @JniRuntime.JniError {
  let value = m_data_input_stream__read_long.invoke_i64_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_data_input_stream__read_short : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/DataInputStream", b"readShort", b"()S", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/DataInputStream#readShort()>
pub fn DataInputStream::read_short(
  self : DataInputStream,
) -> Int16 raise @JniRuntime.JniError {
  let value = m_data_input_stream__read_short.invoke_i16_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_data_input_stream__read_unsigned_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/DataInputStream", b"readUnsignedByte", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/DataInputStream#readUnsignedByte()>
pub fn DataInputStream::read_unsigned_byte(
  self : DataInputStream,
) -> Int32 raise @JniRuntime.JniError {
  let value = m_data_input_stream__read_unsigned_byte.invoke_i32_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_data_input_stream__read_unsigned_short : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/DataInputStream", b"readUnsignedShort", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/DataInputStream#readUnsignedShort()>
pub fn DataInputStream::read_unsigned_short(
  self : DataInputStream,
) -> Int32 raise @JniRuntime.JniError {
  let value = m_data_input_stream__read_unsigned_short.invoke_i32_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_data_input_stream__read_utf : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/DataInputStream", b"readUTF", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/DataInputStream#readUTF()>
pub fn DataInputStream::read_utf(
  self : DataInputStream,
) -> String? raise @JniRuntime.JniError {
  let value = m_data_input_stream__read_utf.invoke_string_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_data_input_stream__read_utf_data_input : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/DataInputStream", b"readUTF", b"(Ljava/io/DataInput;)Ljava/lang/String;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/DataInputStream#readUTF(java.io.DataInput)>
pub fn[T : IsDataInput] DataInputStream::read_utf_data_input(
  in_ : T,
) -> String? raise @JniRuntime.JniError {
  let value = m_data_input_stream__read_utf_data_input.invoke_static_string_obj(
    in_.as_data_input().as_jobject(),
  )
  @JniRuntime.check_jni()
  value
}

///|
let m_data_input_stream__skip_bytes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/DataInputStream", b"skipBytes", b"(I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/DataInputStream#skipBytes(int)>
pub fn DataInputStream::skip_bytes(
  self : DataInputStream,
  n : Int32,
) -> Int32 raise @JniRuntime.JniError {
  let value = m_data_input_stream__skip_bytes.invoke_i32_i32(self.0, n)
  @JniRuntime.check_jni()
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] DataInputStream::cast(
  obj : T,
) -> DataInputStream? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/java/io/FilterInputStream#read()>
pub fn DataInputStream::read(
  self : DataInputStream,
) -> Int32 raise @JniRuntime.JniError {
  self.as_filter_input_stream().read()
}

///|
/// Docs: <https://developer.android.com/reference/java/io/FilterInputStream#skip(long)>
pub fn DataInputStream::skip(
  self : DataInputStream,
  n : Int64,
) -> Int64 raise @JniRuntime.JniError {
  self.as_filter_input_stream().skip(n)
}

///|
/// Docs: <https://developer.android.com/reference/java/io/FilterInputStream#available()>
pub fn DataInputStream::available(
  self : DataInputStream,
) -> Int32 raise @JniRuntime.JniError {
  self.as_filter_input_stream().available()
}

///|
/// Docs: <https://developer.android.com/reference/java/io/FilterInputStream#close()>
pub fn DataInputStream::close(
  self : DataInputStream,
) -> Unit raise @JniRuntime.JniError {
  self.as_filter_input_stream().close()
}

///|
/// Docs: <https://developer.android.com/reference/java/io/FilterInputStream#mark(int)>
pub fn DataInputStream::mark(self : DataInputStream, readlimit : Int32) -> Unit {
  self.as_filter_input_stream().mark(readlimit)
}

///|
/// Docs: <https://developer.android.com/reference/java/io/FilterInputStream#reset()>
pub fn DataInputStream::reset(
  self : DataInputStream,
) -> Unit raise @JniRuntime.JniError {
  self.as_filter_input_stream().reset()
}

///|
/// Docs: <https://developer.android.com/reference/java/io/FilterInputStream#markSupported()>
pub fn DataInputStream::mark_supported(self : DataInputStream) -> Bool {
  self.as_filter_input_stream().mark_supported()
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/InputStream#readAllBytes()>
pub fn DataInputStream::read_all_bytes(
  self : DataInputStream,
) -> @JniRuntime.JByteArray raise @JniRuntime.JniError {
  self.as_input_stream().read_all_bytes()
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/InputStream#readNBytes(int)>
pub fn DataInputStream::read_n_bytes(
  self : DataInputStream,
  len : Int32,
) -> @JniRuntime.JByteArray? raise @JniRuntime.JniError {
  self.as_input_stream().read_n_bytes(len)
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/InputStream#readNBytes(byte[],%20int,%20int)>
pub fn DataInputStream::read_n_bytes_array_byte_int_int(
  self : DataInputStream,
  b : @JniRuntime.JByteArray,
  off : Int32,
  len : Int32,
) -> Int32 raise @JniRuntime.JniError {
  self.as_input_stream().read_n_bytes_array_byte_int_int(b, off, len)
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/InputStream#skipNBytes(long)>
pub fn DataInputStream::skip_n_bytes(
  self : DataInputStream,
  n : Int64,
) -> Unit raise @JniRuntime.JniError {
  self.as_input_stream().skip_n_bytes(n)
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/InputStream#transferTo(java.io.OutputStream)>
pub fn[T : IsOutputStream] DataInputStream::transfer_to(
  self : DataInputStream,
  out : T,
) -> Int64 raise @JniRuntime.JniError {
  self.as_input_stream().transfer_to(out)
}
