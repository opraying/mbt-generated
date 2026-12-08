///|
/// Docs: <https://developer.android.com/reference/java/io/RandomAccessFile>
/// java: java.io.RandomAccessFile
pub struct RandomAccessFile(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RandomAccessFile with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RandomAccessFile with fn from_jobject(obj) {
  RandomAccessFile(obj)
}

///|
pub impl @JniRuntime.JavaObject for RandomAccessFile with fn static_class_name() {
  Some(b"java/io/RandomAccessFile")
}

///|
pub impl Eq for RandomAccessFile with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RandomAccessFile with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RandomAccessFile with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RandomAccessFile with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RandomAccessFile with Eq::{equal, not_equal}

///|
pub extend RandomAccessFile with Hash::{hash_combine, hash}

///|
pub extend RandomAccessFile with Show::{output, to_string}

///|
pub impl @debug.Debug for RandomAccessFile with fn to_repr(self) {
  @debug.Repr::opaque_(
    "RandomAccessFile",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RandomAccessFile with @debug.Debug::{to_repr}

///|
pub(open) trait IsRandomAccessFile {
  fn as_random_access_file(Self) -> RandomAccessFile
}

///|
pub impl IsRandomAccessFile for RandomAccessFile with fn as_random_access_file(
  self,
) {
  self
}

///|
pub extend RandomAccessFile with IsRandomAccessFile::{as_random_access_file}

///|
pub impl IsCloseable for RandomAccessFile with fn as_closeable(self) {
  Closeable::from_jobject(self.0)
}

///|
pub extend RandomAccessFile with IsCloseable::{as_closeable}

///|
pub impl IsDataInput for RandomAccessFile with fn as_data_input(self) {
  DataInput::from_jobject(self.0)
}

///|
pub extend RandomAccessFile with IsDataInput::{as_data_input}

///|
pub impl IsDataOutput for RandomAccessFile with fn as_data_output(self) {
  DataOutput::from_jobject(self.0)
}

///|
pub extend RandomAccessFile with IsDataOutput::{as_data_output}

///|
pub impl @JavaLang.IsAutoCloseable for RandomAccessFile with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend RandomAccessFile with @JavaLang.IsAutoCloseable::{as_auto_closeable}

///|
pub impl @JavaLang.IsObject for RandomAccessFile with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RandomAccessFile with @JavaLang.IsObject::{as_object}

///|
let m_random_access_file__channel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/RandomAccessFile", b"getChannel", b"()Ljava/nio/channels/FileChannel;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/RandomAccessFile#getChannel()>
pub fn RandomAccessFile::channel(
  self : RandomAccessFile,
) -> @JavaNioChannels.FileChannel? {
  let value = m_random_access_file__channel.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaNioChannels.FileChannel::from_jobject(obj))
  }
}

///|
let m_random_access_file__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/RandomAccessFile", b"close", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/RandomAccessFile#close()>
pub fn RandomAccessFile::close(
  self : RandomAccessFile,
) -> Unit raise @JniRuntime.JniError {
  m_random_access_file__close.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_random_access_file__fd : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/RandomAccessFile", b"getFD", b"()Ljava/io/FileDescriptor;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/RandomAccessFile#getFD()>
pub fn RandomAccessFile::fd(
  self : RandomAccessFile,
) -> FileDescriptor? raise @JniRuntime.JniError {
  let value = m_random_access_file__fd.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(FileDescriptor::from_jobject(obj))
  }
}

///|
let m_random_access_file__file_pointer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/RandomAccessFile", b"getFilePointer", b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/RandomAccessFile#getFilePointer()>
pub fn RandomAccessFile::file_pointer(
  self : RandomAccessFile,
) -> Int64 raise @JniRuntime.JniError {
  let value = m_random_access_file__file_pointer.invoke_i64_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_random_access_file__finalize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/RandomAccessFile", b"finalize", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/RandomAccessFile#finalize()>
pub fn RandomAccessFile::finalize(
  self : RandomAccessFile,
) -> Unit raise @JniRuntime.JniError {
  m_random_access_file__finalize.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_random_access_file__length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/RandomAccessFile", b"length", b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/RandomAccessFile#length()>
pub fn RandomAccessFile::length(
  self : RandomAccessFile,
) -> Int64 raise @JniRuntime.JniError {
  let value = m_random_access_file__length.invoke_i64_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_random_access_file__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/RandomAccessFile", b"<init>", b"(Ljava/io/File;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/RandomAccessFile#RandomAccessFile(java.io.File,%20java.lang.String)>
pub fn[T : IsFile] RandomAccessFile::new(
  file : T,
  mode : String,
) -> RandomAccessFile raise @JniRuntime.JniError {
  let args = m_random_access_file__new.borrow_args(2)
  let held0 = file.as_file().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, mode)
  let made = m_random_access_file__new.invoke_new(args)
  args.drop_locals()
  m_random_access_file__new.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => RandomAccessFile::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_random_access_file__new_string_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/RandomAccessFile", b"<init>", b"(Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/RandomAccessFile#RandomAccessFile(java.lang.String,%20java.lang.String)>
pub fn RandomAccessFile::new_string_string(
  name : String,
  mode : String,
) -> RandomAccessFile raise @JniRuntime.JniError {
  let args = m_random_access_file__new_string_string.borrow_args(2)
  args.set_string(0, name)
  args.set_string(1, mode)
  let made = m_random_access_file__new_string_string.invoke_new(args)
  args.drop_locals()
  m_random_access_file__new_string_string.release_args()
  match made {
    Some(obj) => RandomAccessFile::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_random_access_file__read : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/RandomAccessFile", b"read", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/RandomAccessFile#read()>
pub fn RandomAccessFile::read(
  self : RandomAccessFile,
) -> Int32 raise @JniRuntime.JniError {
  let value = m_random_access_file__read.invoke_i32_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_random_access_file__read_array_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/RandomAccessFile", b"read", b"([B)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/RandomAccessFile#read(byte[])>
pub fn RandomAccessFile::read_array_byte(
  self : RandomAccessFile,
  b : @JniRuntime.JByteArray,
) -> Int32 raise @JniRuntime.JniError {
  let value = m_random_access_file__read_array_byte.invoke_i32_obj(
    self.0,
    b.as_jobject(),
  )
  @JniRuntime.check_jni()
  value
}

///|
let m_random_access_file__read_array_byte_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/RandomAccessFile", b"read", b"([BII)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/RandomAccessFile#read(byte[],%20int,%20int)>
pub fn RandomAccessFile::read_array_byte_int_int(
  self : RandomAccessFile,
  b : @JniRuntime.JByteArray,
  off : Int32,
  len : Int32,
) -> Int32 raise @JniRuntime.JniError {
  let args = m_random_access_file__read_array_byte_int_int.borrow_args(3)
  let held0 = b.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, off)
  args.set_i32(2, len)
  let value = m_random_access_file__read_array_byte_int_int.invoke_i32(
    self.0,
    args,
  )
  m_random_access_file__read_array_byte_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  value
}

///|
let m_random_access_file__read_boolean : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/RandomAccessFile", b"readBoolean", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/RandomAccessFile#readBoolean()>
pub fn RandomAccessFile::read_boolean(
  self : RandomAccessFile,
) -> Bool raise @JniRuntime.JniError {
  let value = m_random_access_file__read_boolean.invoke_bool_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_random_access_file__read_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/RandomAccessFile", b"readByte", b"()B", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/RandomAccessFile#readByte()>
pub fn RandomAccessFile::read_byte(
  self : RandomAccessFile,
) -> Byte raise @JniRuntime.JniError {
  let value = m_random_access_file__read_byte.invoke_byte_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_random_access_file__read_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/RandomAccessFile", b"readChar", b"()C", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/RandomAccessFile#readChar()>
pub fn RandomAccessFile::read_char(
  self : RandomAccessFile,
) -> UInt16 raise @JniRuntime.JniError {
  let value = m_random_access_file__read_char.invoke_char_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_random_access_file__read_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/RandomAccessFile", b"readDouble", b"()D", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/RandomAccessFile#readDouble()>
pub fn RandomAccessFile::read_double(
  self : RandomAccessFile,
) -> Double raise @JniRuntime.JniError {
  let value = m_random_access_file__read_double.invoke_f64_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_random_access_file__read_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/RandomAccessFile", b"readFloat", b"()F", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/RandomAccessFile#readFloat()>
pub fn RandomAccessFile::read_float(
  self : RandomAccessFile,
) -> Float raise @JniRuntime.JniError {
  let value = m_random_access_file__read_float.invoke_f32_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_random_access_file__read_fully : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/RandomAccessFile", b"readFully", b"([B)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/RandomAccessFile#readFully(byte[])>
pub fn RandomAccessFile::read_fully(
  self : RandomAccessFile,
  b : @JniRuntime.JByteArray,
) -> Unit raise @JniRuntime.JniError {
  m_random_access_file__read_fully.invoke_void_obj(self.0, b.as_jobject())
  @JniRuntime.check_jni()
}

///|
let m_random_access_file__read_fully_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/RandomAccessFile", b"readFully", b"([BII)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/RandomAccessFile#readFully(byte[],%20int,%20int)>
pub fn RandomAccessFile::read_fully_int_int(
  self : RandomAccessFile,
  b : @JniRuntime.JByteArray,
  off : Int32,
  len : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_random_access_file__read_fully_int_int.invoke_void_obj_i32_i32(
    self.0,
    b.as_jobject(),
    off,
    len,
  )
  @JniRuntime.check_jni()
}

///|
let m_random_access_file__read_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/RandomAccessFile", b"readInt", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/RandomAccessFile#readInt()>
pub fn RandomAccessFile::read_int(
  self : RandomAccessFile,
) -> Int32 raise @JniRuntime.JniError {
  let value = m_random_access_file__read_int.invoke_i32_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_random_access_file__read_line : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/RandomAccessFile", b"readLine", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/RandomAccessFile#readLine()>
pub fn RandomAccessFile::read_line(
  self : RandomAccessFile,
) -> String? raise @JniRuntime.JniError {
  let value = m_random_access_file__read_line.invoke_string_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_random_access_file__read_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/RandomAccessFile", b"readLong", b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/RandomAccessFile#readLong()>
pub fn RandomAccessFile::read_long(
  self : RandomAccessFile,
) -> Int64 raise @JniRuntime.JniError {
  let value = m_random_access_file__read_long.invoke_i64_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_random_access_file__read_short : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/RandomAccessFile", b"readShort", b"()S", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/RandomAccessFile#readShort()>
pub fn RandomAccessFile::read_short(
  self : RandomAccessFile,
) -> Int16 raise @JniRuntime.JniError {
  let value = m_random_access_file__read_short.invoke_i16_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_random_access_file__read_unsigned_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/RandomAccessFile", b"readUnsignedByte", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/RandomAccessFile#readUnsignedByte()>
pub fn RandomAccessFile::read_unsigned_byte(
  self : RandomAccessFile,
) -> Int32 raise @JniRuntime.JniError {
  let value = m_random_access_file__read_unsigned_byte.invoke_i32_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_random_access_file__read_unsigned_short : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/RandomAccessFile", b"readUnsignedShort", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/RandomAccessFile#readUnsignedShort()>
pub fn RandomAccessFile::read_unsigned_short(
  self : RandomAccessFile,
) -> Int32 raise @JniRuntime.JniError {
  let value = m_random_access_file__read_unsigned_short.invoke_i32_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_random_access_file__read_utf : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/RandomAccessFile", b"readUTF", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/RandomAccessFile#readUTF()>
pub fn RandomAccessFile::read_utf(
  self : RandomAccessFile,
) -> String? raise @JniRuntime.JniError {
  let value = m_random_access_file__read_utf.invoke_string_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_random_access_file__seek : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/RandomAccessFile", b"seek", b"(J)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/RandomAccessFile#seek(long)>
pub fn RandomAccessFile::seek(
  self : RandomAccessFile,
  pos : Int64,
) -> Unit raise @JniRuntime.JniError {
  m_random_access_file__seek.invoke_void_i64(self.0, pos)
  @JniRuntime.check_jni()
}

///|
let m_random_access_file__set_length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/RandomAccessFile", b"setLength", b"(J)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/RandomAccessFile#setLength(long)>
pub fn RandomAccessFile::set_length(
  self : RandomAccessFile,
  new_length : Int64,
) -> Unit raise @JniRuntime.JniError {
  m_random_access_file__set_length.invoke_void_i64(self.0, new_length)
  @JniRuntime.check_jni()
}

///|
let m_random_access_file__skip_bytes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/RandomAccessFile", b"skipBytes", b"(I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/RandomAccessFile#skipBytes(int)>
pub fn RandomAccessFile::skip_bytes(
  self : RandomAccessFile,
  n : Int32,
) -> Int32 raise @JniRuntime.JniError {
  let value = m_random_access_file__skip_bytes.invoke_i32_i32(self.0, n)
  @JniRuntime.check_jni()
  value
}

///|
let m_random_access_file__write : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/RandomAccessFile", b"write", b"([B)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/RandomAccessFile#write(byte[])>
pub fn RandomAccessFile::write(
  self : RandomAccessFile,
  b : @JniRuntime.JByteArray,
) -> Unit raise @JniRuntime.JniError {
  m_random_access_file__write.invoke_void_obj(self.0, b.as_jobject())
  @JniRuntime.check_jni()
}

///|
let m_random_access_file__write_boolean : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/RandomAccessFile", b"writeBoolean", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/RandomAccessFile#writeBoolean(boolean)>
pub fn RandomAccessFile::write_boolean(
  self : RandomAccessFile,
  v : Bool,
) -> Unit raise @JniRuntime.JniError {
  m_random_access_file__write_boolean.invoke_void_bool(self.0, v)
  @JniRuntime.check_jni()
}

///|
let m_random_access_file__write_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/RandomAccessFile", b"writeByte", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/RandomAccessFile#writeByte(int)>
pub fn RandomAccessFile::write_byte(
  self : RandomAccessFile,
  v : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_random_access_file__write_byte.invoke_void_i32(self.0, v)
  @JniRuntime.check_jni()
}

///|
let m_random_access_file__write_bytes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/RandomAccessFile", b"writeBytes", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/RandomAccessFile#writeBytes(java.lang.String)>
pub fn RandomAccessFile::write_bytes(
  self : RandomAccessFile,
  s : String,
) -> Unit raise @JniRuntime.JniError {
  let args = m_random_access_file__write_bytes.borrow_args(1)
  args.set_string(0, s)
  m_random_access_file__write_bytes.invoke_void(self.0, args)
  args.drop_locals()
  m_random_access_file__write_bytes.release_args()
  @JniRuntime.check_jni()
}

///|
let m_random_access_file__write_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/RandomAccessFile", b"writeChar", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/RandomAccessFile#writeChar(int)>
pub fn RandomAccessFile::write_char(
  self : RandomAccessFile,
  v : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_random_access_file__write_char.invoke_void_i32(self.0, v)
  @JniRuntime.check_jni()
}

///|
let m_random_access_file__write_chars : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/RandomAccessFile", b"writeChars", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/RandomAccessFile#writeChars(java.lang.String)>
pub fn RandomAccessFile::write_chars(
  self : RandomAccessFile,
  s : String,
) -> Unit raise @JniRuntime.JniError {
  let args = m_random_access_file__write_chars.borrow_args(1)
  args.set_string(0, s)
  m_random_access_file__write_chars.invoke_void(self.0, args)
  args.drop_locals()
  m_random_access_file__write_chars.release_args()
  @JniRuntime.check_jni()
}

///|
let m_random_access_file__write_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/RandomAccessFile", b"writeDouble", b"(D)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/RandomAccessFile#writeDouble(double)>
pub fn RandomAccessFile::write_double(
  self : RandomAccessFile,
  v : Double,
) -> Unit raise @JniRuntime.JniError {
  m_random_access_file__write_double.invoke_void_f64(self.0, v)
  @JniRuntime.check_jni()
}

///|
let m_random_access_file__write_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/RandomAccessFile", b"writeFloat", b"(F)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/RandomAccessFile#writeFloat(float)>
pub fn RandomAccessFile::write_float(
  self : RandomAccessFile,
  v : Float,
) -> Unit raise @JniRuntime.JniError {
  m_random_access_file__write_float.invoke_void_f32(self.0, v)
  @JniRuntime.check_jni()
}

///|
let m_random_access_file__write_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/RandomAccessFile", b"write", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/RandomAccessFile#write(int)>
pub fn RandomAccessFile::write_int(
  self : RandomAccessFile,
  b : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_random_access_file__write_int.invoke_void_i32(self.0, b)
  @JniRuntime.check_jni()
}

///|
let m_random_access_file__write_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/RandomAccessFile", b"write", b"([BII)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/RandomAccessFile#write(byte[],%20int,%20int)>
pub fn RandomAccessFile::write_int_int(
  self : RandomAccessFile,
  b : @JniRuntime.JByteArray,
  off : Int32,
  len : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_random_access_file__write_int_int.invoke_void_obj_i32_i32(
    self.0,
    b.as_jobject(),
    off,
    len,
  )
  @JniRuntime.check_jni()
}

///|
let m_random_access_file__write_int_void : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/RandomAccessFile", b"writeInt", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/RandomAccessFile#writeInt(int)>
pub fn RandomAccessFile::write_int_void(
  self : RandomAccessFile,
  v : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_random_access_file__write_int_void.invoke_void_i32(self.0, v)
  @JniRuntime.check_jni()
}

///|
let m_random_access_file__write_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/RandomAccessFile", b"writeLong", b"(J)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/RandomAccessFile#writeLong(long)>
pub fn RandomAccessFile::write_long(
  self : RandomAccessFile,
  v : Int64,
) -> Unit raise @JniRuntime.JniError {
  m_random_access_file__write_long.invoke_void_i64(self.0, v)
  @JniRuntime.check_jni()
}

///|
let m_random_access_file__write_short : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/RandomAccessFile", b"writeShort", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/RandomAccessFile#writeShort(int)>
pub fn RandomAccessFile::write_short(
  self : RandomAccessFile,
  v : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_random_access_file__write_short.invoke_void_i32(self.0, v)
  @JniRuntime.check_jni()
}

///|
let m_random_access_file__write_utf : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/RandomAccessFile", b"writeUTF", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/RandomAccessFile#writeUTF(java.lang.String)>
pub fn RandomAccessFile::write_utf(
  self : RandomAccessFile,
  str : String,
) -> Unit raise @JniRuntime.JniError {
  let args = m_random_access_file__write_utf.borrow_args(1)
  args.set_string(0, str)
  m_random_access_file__write_utf.invoke_void(self.0, args)
  args.drop_locals()
  m_random_access_file__write_utf.release_args()
  @JniRuntime.check_jni()
}

///|
pub fn[T : @JniRuntime.JavaObject] RandomAccessFile::cast(
  obj : T,
) -> RandomAccessFile? {
  @JniRuntime.cast(obj.as_jobject())
}
