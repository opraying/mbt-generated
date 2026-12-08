///|
/// Docs: <https://developer.android.com/reference/java/io/DataInput>
/// java: java.io.DataInput
pub struct DataInput(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DataInput with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DataInput with fn from_jobject(obj) {
  DataInput(obj)
}

///|
pub impl @JniRuntime.JavaObject for DataInput with fn static_class_name() {
  Some(b"java/io/DataInput")
}

///|
pub impl Eq for DataInput with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DataInput with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DataInput with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DataInput with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DataInput with Eq::{equal, not_equal}

///|
pub extend DataInput with Hash::{hash_combine, hash}

///|
pub extend DataInput with Show::{output, to_string}

///|
pub impl @debug.Debug for DataInput with fn to_repr(self) {
  @debug.Repr::opaque_("DataInput", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend DataInput with @debug.Debug::{to_repr}

///|
pub(open) trait IsDataInput {
  fn as_data_input(Self) -> DataInput
}

///|
pub impl IsDataInput for DataInput with fn as_data_input(self) {
  self
}

///|
pub extend DataInput with IsDataInput::{as_data_input}

///|
pub impl @JavaLang.IsObject for DataInput with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DataInput with @JavaLang.IsObject::{as_object}

///|
let m_data_input__read_boolean : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/DataInput", b"readBoolean", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/DataInput#readBoolean()>
pub fn DataInput::read_boolean(
  self : DataInput,
) -> Bool raise @JniRuntime.JniError {
  let value = m_data_input__read_boolean.invoke_bool_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_data_input__read_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/DataInput", b"readByte", b"()B", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/DataInput#readByte()>
pub fn DataInput::read_byte(
  self : DataInput,
) -> Byte raise @JniRuntime.JniError {
  let value = m_data_input__read_byte.invoke_byte_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_data_input__read_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/DataInput", b"readChar", b"()C", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/DataInput#readChar()>
pub fn DataInput::read_char(
  self : DataInput,
) -> UInt16 raise @JniRuntime.JniError {
  let value = m_data_input__read_char.invoke_char_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_data_input__read_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/DataInput", b"readDouble", b"()D", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/DataInput#readDouble()>
pub fn DataInput::read_double(
  self : DataInput,
) -> Double raise @JniRuntime.JniError {
  let value = m_data_input__read_double.invoke_f64_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_data_input__read_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/DataInput", b"readFloat", b"()F", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/DataInput#readFloat()>
pub fn DataInput::read_float(
  self : DataInput,
) -> Float raise @JniRuntime.JniError {
  let value = m_data_input__read_float.invoke_f32_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_data_input__read_fully : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/DataInput", b"readFully", b"([B)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/DataInput#readFully(byte[])>
pub fn DataInput::read_fully(
  self : DataInput,
  buffer : @JniRuntime.JByteArray,
) -> Unit raise @JniRuntime.JniError {
  m_data_input__read_fully.invoke_void_obj(self.0, buffer.as_jobject())
  @JniRuntime.check_jni()
}

///|
let m_data_input__read_fully_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/DataInput", b"readFully", b"([BII)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/DataInput#readFully(byte[],%20int,%20int)>
pub fn DataInput::read_fully_int_int(
  self : DataInput,
  buffer : @JniRuntime.JByteArray,
  offset : Int32,
  length : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_data_input__read_fully_int_int.invoke_void_obj_i32_i32(
    self.0,
    buffer.as_jobject(),
    offset,
    length,
  )
  @JniRuntime.check_jni()
}

///|
let m_data_input__read_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/DataInput", b"readInt", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/DataInput#readInt()>
pub fn DataInput::read_int(
  self : DataInput,
) -> Int32 raise @JniRuntime.JniError {
  let value = m_data_input__read_int.invoke_i32_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_data_input__read_line : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/DataInput", b"readLine", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/DataInput#readLine()>
pub fn DataInput::read_line(
  self : DataInput,
) -> String? raise @JniRuntime.JniError {
  let value = m_data_input__read_line.invoke_string_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_data_input__read_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/DataInput", b"readLong", b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/DataInput#readLong()>
pub fn DataInput::read_long(
  self : DataInput,
) -> Int64 raise @JniRuntime.JniError {
  let value = m_data_input__read_long.invoke_i64_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_data_input__read_short : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/DataInput", b"readShort", b"()S", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/DataInput#readShort()>
pub fn DataInput::read_short(
  self : DataInput,
) -> Int16 raise @JniRuntime.JniError {
  let value = m_data_input__read_short.invoke_i16_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_data_input__read_unsigned_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/DataInput", b"readUnsignedByte", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/DataInput#readUnsignedByte()>
pub fn DataInput::read_unsigned_byte(
  self : DataInput,
) -> Int32 raise @JniRuntime.JniError {
  let value = m_data_input__read_unsigned_byte.invoke_i32_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_data_input__read_unsigned_short : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/DataInput", b"readUnsignedShort", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/DataInput#readUnsignedShort()>
pub fn DataInput::read_unsigned_short(
  self : DataInput,
) -> Int32 raise @JniRuntime.JniError {
  let value = m_data_input__read_unsigned_short.invoke_i32_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_data_input__read_utf : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/DataInput", b"readUTF", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/DataInput#readUTF()>
pub fn DataInput::read_utf(
  self : DataInput,
) -> String? raise @JniRuntime.JniError {
  let value = m_data_input__read_utf.invoke_string_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_data_input__skip_bytes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/DataInput", b"skipBytes", b"(I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/DataInput#skipBytes(int)>
pub fn DataInput::skip_bytes(
  self : DataInput,
  byte_count : Int32,
) -> Int32 raise @JniRuntime.JniError {
  let value = m_data_input__skip_bytes.invoke_i32_i32(self.0, byte_count)
  @JniRuntime.check_jni()
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] DataInput::cast(obj : T) -> DataInput? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `java.io.DataInput`.
pub fn DataInput::implement(
  read_fully? : (@JniRuntime.JByteArray?) -> Unit raise?,
  read_fully_int_int? : (@JniRuntime.JByteArray?, Int32, Int32) -> Unit raise?,
  skip_bytes? : (Int32) -> Int32 raise?,
  read_boolean? : () -> Bool raise?,
  read_byte? : () -> Byte raise?,
  read_unsigned_byte? : () -> Int32 raise?,
  read_short? : () -> Int16 raise?,
  read_unsigned_short? : () -> Int32 raise?,
  read_char? : () -> UInt16 raise?,
  read_int? : () -> Int32 raise?,
  read_long? : () -> Int64 raise?,
  read_float? : () -> Float raise?,
  read_double? : () -> Double raise?,
  read_line? : () -> String? raise?,
  read_utf? : () -> String? raise?,
) -> DataInput raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"java/io/DataInput"], (
    __sig,
    __args,
  ) => {
    if __sig == "readFully([B)V" && __args.length() >= 1 {
      match read_fully {
        None => None
        Some(__cb) => {
          let __a0 : @JniRuntime.JByteArray? = match __args[0] {
            None => None
            Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
          }
          __cb(__a0)
          None
        }
      }
    } else if __sig == "readFully([BII)V" && __args.length() >= 3 {
      match read_fully_int_int {
        None => None
        Some(__cb) => {
          let __a0 : @JniRuntime.JByteArray? = match __args[0] {
            None => None
            Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
          }
          let __a1 = @JniRuntime.unbox_int(__args[1])
          let __a2 = @JniRuntime.unbox_int(__args[2])
          __cb(__a0, __a1, __a2)
          None
        }
      }
    } else if __sig == "skipBytes(I)I" && __args.length() >= 1 {
      match skip_bytes {
        None => Some(@JniRuntime.box_int(0))
        Some(__cb) => {
          let __a0 = @JniRuntime.unbox_int(__args[0])
          Some(@JniRuntime.box_int(__cb(__a0)))
        }
      }
    } else if __sig == "readBoolean()Z" {
      match read_boolean {
        None => Some(@JniRuntime.box_bool(false))
        Some(__cb) => Some(@JniRuntime.box_bool(__cb()))
      }
    } else if __sig == "readByte()B" {
      match read_byte {
        None => Some(@JniRuntime.box_byte(b'\x00'))
        Some(__cb) => Some(@JniRuntime.box_byte(__cb()))
      }
    } else if __sig == "readUnsignedByte()I" {
      match read_unsigned_byte {
        None => Some(@JniRuntime.box_int(0))
        Some(__cb) => Some(@JniRuntime.box_int(__cb()))
      }
    } else if __sig == "readShort()S" {
      match read_short {
        None => Some(@JniRuntime.box_short((0 : Int16)))
        Some(__cb) => Some(@JniRuntime.box_short(__cb()))
      }
    } else if __sig == "readUnsignedShort()I" {
      match read_unsigned_short {
        None => Some(@JniRuntime.box_int(0))
        Some(__cb) => Some(@JniRuntime.box_int(__cb()))
      }
    } else if __sig == "readChar()C" {
      match read_char {
        None => Some(@JniRuntime.box_char((0 : UInt16)))
        Some(__cb) => Some(@JniRuntime.box_char(__cb()))
      }
    } else if __sig == "readInt()I" {
      match read_int {
        None => Some(@JniRuntime.box_int(0))
        Some(__cb) => Some(@JniRuntime.box_int(__cb()))
      }
    } else if __sig == "readLong()J" {
      match read_long {
        None => Some(@JniRuntime.box_long(0L))
        Some(__cb) => Some(@JniRuntime.box_long(__cb()))
      }
    } else if __sig == "readFloat()F" {
      match read_float {
        None => Some(@JniRuntime.box_float((0.0 : Float)))
        Some(__cb) => Some(@JniRuntime.box_float(__cb()))
      }
    } else if __sig == "readDouble()D" {
      match read_double {
        None => Some(@JniRuntime.box_double(0.0))
        Some(__cb) => Some(@JniRuntime.box_double(__cb()))
      }
    } else if __sig == "readLine()Ljava/lang/String;" {
      match read_line {
        None => None
        Some(__cb) =>
          match __cb() {
            None => None
            Some(__s) => @JniRuntime.jstring(__s)
          }
      }
    } else if __sig == "readUTF()Ljava/lang/String;" {
      match read_utf {
        None => None
        Some(__cb) =>
          match __cb() {
            None => None
            Some(__s) => @JniRuntime.jstring(__s)
          }
      }
    } else {
      None
    }
  })
  DataInput::from_jobject(__proxy)
}
