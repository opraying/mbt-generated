///|
/// signature: Ljava/nio/Buffer;Ljava/lang/Comparable<Ljava/nio/ByteBuffer;>;
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer>
/// java: java.nio.ByteBuffer
pub struct ByteBuffer(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ByteBuffer with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ByteBuffer with fn from_jobject(obj) {
  ByteBuffer(obj)
}

///|
pub impl @JniRuntime.JavaObject for ByteBuffer with fn static_class_name() {
  Some(b"java/nio/ByteBuffer")
}

///|
pub impl Eq for ByteBuffer with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ByteBuffer with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ByteBuffer with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ByteBuffer with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ByteBuffer with Eq::{equal, not_equal}

///|
pub extend ByteBuffer with Hash::{hash_combine, hash}

///|
pub extend ByteBuffer with Show::{output, to_string}

///|
pub impl @debug.Debug for ByteBuffer with fn to_repr(self) {
  @debug.Repr::opaque_("ByteBuffer", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend ByteBuffer with @debug.Debug::{to_repr}

///|
pub(open) trait IsByteBuffer {
  fn as_byte_buffer(Self) -> ByteBuffer
}

///|
pub impl IsByteBuffer for ByteBuffer with fn as_byte_buffer(self) {
  self
}

///|
pub extend ByteBuffer with IsByteBuffer::{as_byte_buffer}

///|
pub impl @JavaLang.IsComparable for ByteBuffer with fn as_comparable(self) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend ByteBuffer with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsObject for ByteBuffer with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ByteBuffer with @JavaLang.IsObject::{as_object}

///|
pub impl IsBuffer for ByteBuffer with fn as_buffer(self) {
  Buffer::from_jobject(self.0)
}

///|
pub extend ByteBuffer with IsBuffer::{as_buffer}

///|
let m_byte_buffer__aligned_slice : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ByteBuffer", b"alignedSlice", b"(I)Ljava/nio/ByteBuffer;", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#alignedSlice(int)>
pub fn ByteBuffer::aligned_slice(
  self : ByteBuffer,
  unit_size : Int32,
) -> ByteBuffer raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_byte_buffer__aligned_slice.invoke_obj_i32(self.0, unit_size)
  match value {
    None => {
      @JniRuntime.abort_null()
      ByteBuffer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ByteBuffer::from_jobject(obj)
  }
}

///|
pub fn ByteBuffer::aligned_slice_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_byte_buffer__alignment_offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ByteBuffer", b"alignmentOffset", b"(II)I", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#alignmentOffset(int,%20int)>
pub fn ByteBuffer::alignment_offset(
  self : ByteBuffer,
  index : Int32,
  unit_size : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_byte_buffer__alignment_offset.invoke_i32_i32_i32(
    self.0,
    index,
    unit_size,
  )
  value
}

///|
pub fn ByteBuffer::alignment_offset_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_byte_buffer__allocate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ByteBuffer", b"allocate", b"(I)Ljava/nio/ByteBuffer;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#allocate(int)>
pub fn ByteBuffer::allocate(capacity : Int32) -> ByteBuffer {
  let value = m_byte_buffer__allocate.invoke_static_obj_i32(capacity)
  match value {
    None => {
      @JniRuntime.abort_null()
      ByteBuffer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ByteBuffer::from_jobject(obj)
  }
}

///|
let m_byte_buffer__allocate_direct : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ByteBuffer", b"allocateDirect", b"(I)Ljava/nio/ByteBuffer;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#allocateDirect(int)>
pub fn ByteBuffer::allocate_direct(capacity : Int32) -> ByteBuffer {
  let value = m_byte_buffer__allocate_direct.invoke_static_obj_i32(capacity)
  match value {
    None => {
      @JniRuntime.abort_null()
      ByteBuffer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ByteBuffer::from_jobject(obj)
  }
}

///|
let m_byte_buffer__array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ByteBuffer", b"array", b"()[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#array()>
pub fn ByteBuffer::array(self : ByteBuffer) -> @JniRuntime.JByteArray {
  let value = m_byte_buffer__array.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JByteArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JByteArray::from_jobject(obj)
  }
}

///|
let m_byte_buffer__array_offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ByteBuffer", b"arrayOffset", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#arrayOffset()>
pub fn ByteBuffer::array_offset(self : ByteBuffer) -> Int32 {
  let value = m_byte_buffer__array_offset.invoke_i32_0(self.0)
  value
}

///|
let m_byte_buffer__as_char_buffer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ByteBuffer", b"asCharBuffer", b"()Ljava/nio/CharBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#asCharBuffer()>
pub fn ByteBuffer::as_char_buffer(self : ByteBuffer) -> CharBuffer {
  let value = m_byte_buffer__as_char_buffer.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      CharBuffer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CharBuffer::from_jobject(obj)
  }
}

///|
let m_byte_buffer__as_double_buffer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ByteBuffer", b"asDoubleBuffer", b"()Ljava/nio/DoubleBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#asDoubleBuffer()>
pub fn ByteBuffer::as_double_buffer(self : ByteBuffer) -> DoubleBuffer {
  let value = m_byte_buffer__as_double_buffer.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      DoubleBuffer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DoubleBuffer::from_jobject(obj)
  }
}

///|
let m_byte_buffer__as_float_buffer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ByteBuffer", b"asFloatBuffer", b"()Ljava/nio/FloatBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#asFloatBuffer()>
pub fn ByteBuffer::as_float_buffer(self : ByteBuffer) -> FloatBuffer {
  let value = m_byte_buffer__as_float_buffer.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      FloatBuffer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => FloatBuffer::from_jobject(obj)
  }
}

///|
let m_byte_buffer__as_int_buffer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ByteBuffer", b"asIntBuffer", b"()Ljava/nio/IntBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#asIntBuffer()>
pub fn ByteBuffer::as_int_buffer(self : ByteBuffer) -> IntBuffer {
  let value = m_byte_buffer__as_int_buffer.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      IntBuffer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => IntBuffer::from_jobject(obj)
  }
}

///|
let m_byte_buffer__as_long_buffer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ByteBuffer", b"asLongBuffer", b"()Ljava/nio/LongBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#asLongBuffer()>
pub fn ByteBuffer::as_long_buffer(self : ByteBuffer) -> LongBuffer {
  let value = m_byte_buffer__as_long_buffer.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      LongBuffer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LongBuffer::from_jobject(obj)
  }
}

///|
let m_byte_buffer__as_read_only_buffer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ByteBuffer", b"asReadOnlyBuffer", b"()Ljava/nio/ByteBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#asReadOnlyBuffer()>
pub fn ByteBuffer::as_read_only_buffer(self : ByteBuffer) -> ByteBuffer {
  let value = m_byte_buffer__as_read_only_buffer.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ByteBuffer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ByteBuffer::from_jobject(obj)
  }
}

///|
let m_byte_buffer__as_short_buffer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ByteBuffer", b"asShortBuffer", b"()Ljava/nio/ShortBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#asShortBuffer()>
pub fn ByteBuffer::as_short_buffer(self : ByteBuffer) -> ShortBuffer {
  let value = m_byte_buffer__as_short_buffer.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ShortBuffer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ShortBuffer::from_jobject(obj)
  }
}

///|
let m_byte_buffer__char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ByteBuffer", b"getChar", b"()C", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#getChar()>
pub fn ByteBuffer::char(self : ByteBuffer) -> UInt16 {
  let value = m_byte_buffer__char.invoke_char_0(self.0)
  value
}

///|
let m_byte_buffer__clear : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ByteBuffer", b"clear", b"()Ljava/nio/Buffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#clear()>
pub fn ByteBuffer::clear(self : ByteBuffer) -> Buffer {
  let value = m_byte_buffer__clear.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Buffer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Buffer::from_jobject(obj)
  }
}

///|
let m_byte_buffer__compact : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ByteBuffer", b"compact", b"()Ljava/nio/ByteBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#compact()>
pub fn ByteBuffer::compact(self : ByteBuffer) -> ByteBuffer {
  let value = m_byte_buffer__compact.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ByteBuffer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ByteBuffer::from_jobject(obj)
  }
}

///|
let m_byte_buffer__compare_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ByteBuffer", b"compareTo", b"(Ljava/nio/ByteBuffer;)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#compareTo(java.nio.ByteBuffer)>
pub fn[T : IsByteBuffer] ByteBuffer::compare_to(
  self : ByteBuffer,
  that : T,
) -> Int32 {
  let value = m_byte_buffer__compare_to.invoke_i32_obj(
    self.0,
    that.as_byte_buffer().as_jobject(),
  )
  value
}

///|
let m_byte_buffer__double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ByteBuffer", b"getDouble", b"()D", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#getDouble()>
pub fn ByteBuffer::double(self : ByteBuffer) -> Double {
  let value = m_byte_buffer__double.invoke_f64_0(self.0)
  value
}

///|
let m_byte_buffer__duplicate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ByteBuffer", b"duplicate", b"()Ljava/nio/ByteBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#duplicate()>
pub fn ByteBuffer::duplicate(self : ByteBuffer) -> ByteBuffer {
  let value = m_byte_buffer__duplicate.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ByteBuffer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ByteBuffer::from_jobject(obj)
  }
}

///|
let m_byte_buffer__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ByteBuffer", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] ByteBuffer::equals(
  self : ByteBuffer,
  ob : T?,
) -> Bool {
  let held0 = match ob {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_byte_buffer__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_byte_buffer__flip : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ByteBuffer", b"flip", b"()Ljava/nio/Buffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#flip()>
pub fn ByteBuffer::flip(self : ByteBuffer) -> Buffer {
  let value = m_byte_buffer__flip.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Buffer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Buffer::from_jobject(obj)
  }
}

///|
let m_byte_buffer__float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ByteBuffer", b"getFloat", b"()F", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#getFloat()>
pub fn ByteBuffer::float(self : ByteBuffer) -> Float {
  let value = m_byte_buffer__float.invoke_f32_0(self.0)
  value
}

///|
let m_byte_buffer__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ByteBuffer", b"get", b"()B", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#get()>
pub fn ByteBuffer::get(self : ByteBuffer) -> Byte {
  let value = m_byte_buffer__get.invoke_byte_0(self.0)
  value
}

///|
let m_byte_buffer__get_array_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ByteBuffer", b"get", b"([B)Ljava/nio/ByteBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#get(byte[])>
pub fn ByteBuffer::get_array_byte(
  self : ByteBuffer,
  dst : @JniRuntime.JByteArray,
) -> ByteBuffer {
  let value = m_byte_buffer__get_array_byte.invoke_obj_obj(
    self.0,
    dst.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ByteBuffer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ByteBuffer::from_jobject(obj)
  }
}

///|
let m_byte_buffer__get_array_byte_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ByteBuffer", b"get", b"([BII)Ljava/nio/ByteBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#get(byte[],%20int,%20int)>
pub fn ByteBuffer::get_array_byte_int_int(
  self : ByteBuffer,
  dst : @JniRuntime.JByteArray,
  offset : Int32,
  length : Int32,
) -> ByteBuffer {
  let args = m_byte_buffer__get_array_byte_int_int.borrow_args(3)
  let held0 = dst.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  args.set_i32(2, length)
  let value = m_byte_buffer__get_array_byte_int_int.invoke_obj(self.0, args)
  m_byte_buffer__get_array_byte_int_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ByteBuffer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ByteBuffer::from_jobject(obj)
  }
}

///|
let m_byte_buffer__get_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ByteBuffer", b"getChar", b"(I)C", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#getChar(int)>
pub fn ByteBuffer::get_char(self : ByteBuffer, arg0 : Int32) -> UInt16 {
  let value = m_byte_buffer__get_char.invoke_char_i32(self.0, arg0)
  value
}

///|
let m_byte_buffer__get_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ByteBuffer", b"getDouble", b"(I)D", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#getDouble(int)>
pub fn ByteBuffer::get_double(self : ByteBuffer, arg0 : Int32) -> Double {
  let value = m_byte_buffer__get_double.invoke_f64_i32(self.0, arg0)
  value
}

///|
let m_byte_buffer__get_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ByteBuffer", b"getFloat", b"(I)F", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#getFloat(int)>
pub fn ByteBuffer::get_float(self : ByteBuffer, id : Int32) -> Float {
  let value = m_byte_buffer__get_float.invoke_f32_i32(self.0, id)
  value
}

///|
let m_byte_buffer__get_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ByteBuffer", b"get", b"(I)B", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#get(int)>
pub fn ByteBuffer::get_int(self : ByteBuffer, arg0 : Int32) -> Byte {
  let args = m_byte_buffer__get_int.borrow_args(1)
  args.set_i32(0, arg0)
  let value = m_byte_buffer__get_int.invoke_byte(self.0, args)
  m_byte_buffer__get_int.release_args()
  value
}

///|
let m_byte_buffer__get_int_array_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ByteBuffer", b"get", b"(I[B)Ljava/nio/ByteBuffer;", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#get(int,%20byte[])>
pub fn ByteBuffer::get_int_array_byte(
  self : ByteBuffer,
  index : Int32,
  dst : @JniRuntime.JByteArray,
) -> ByteBuffer raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_byte_buffer__get_int_array_byte.invoke_obj_i32_obj(
    self.0,
    index,
    dst.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ByteBuffer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ByteBuffer::from_jobject(obj)
  }
}

///|
pub fn ByteBuffer::get_int_array_byte_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_byte_buffer__get_int_array_byte_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ByteBuffer", b"get", b"(I[BII)Ljava/nio/ByteBuffer;", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#get(int,%20byte[],%20int,%20int)>
pub fn ByteBuffer::get_int_array_byte_int_int(
  self : ByteBuffer,
  index : Int32,
  dst : @JniRuntime.JByteArray,
  offset : Int32,
  length : Int32,
) -> ByteBuffer raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_byte_buffer__get_int_array_byte_int_int.borrow_args(4)
  args.set_i32(0, index)
  let held1 = dst.as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, offset)
  args.set_i32(3, length)
  let value = m_byte_buffer__get_int_array_byte_int_int.invoke_obj(self.0, args)
  m_byte_buffer__get_int_array_byte_int_int.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      ByteBuffer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ByteBuffer::from_jobject(obj)
  }
}

///|
pub fn ByteBuffer::get_int_array_byte_int_int_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_byte_buffer__get_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ByteBuffer", b"getInt", b"(I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#getInt(int)>
pub fn ByteBuffer::get_int_int(
  self : ByteBuffer,
  column_index : Int32,
) -> Int32 {
  let value = m_byte_buffer__get_int_int.invoke_i32_i32(self.0, column_index)
  value
}

///|
let m_byte_buffer__get_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ByteBuffer", b"getLong", b"(I)J", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#getLong(int)>
pub fn ByteBuffer::get_long(self : ByteBuffer, column_index : Int32) -> Int64 {
  let value = m_byte_buffer__get_long.invoke_i64_i32(self.0, column_index)
  value
}

///|
let m_byte_buffer__get_short : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ByteBuffer", b"getShort", b"(I)S", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#getShort(int)>
pub fn ByteBuffer::get_short(self : ByteBuffer, arg0 : Int32) -> Int16 {
  let args = m_byte_buffer__get_short.borrow_args(1)
  args.set_i32(0, arg0)
  let value = m_byte_buffer__get_short.invoke_i16(self.0, args)
  m_byte_buffer__get_short.release_args()
  value
}

///|
let m_byte_buffer__has_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ByteBuffer", b"hasArray", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#hasArray()>
pub fn ByteBuffer::has_array(self : ByteBuffer) -> Bool {
  let value = m_byte_buffer__has_array.invoke_bool_0(self.0)
  value
}

///|
let m_byte_buffer__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ByteBuffer", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#hashCode()>
pub fn ByteBuffer::hash_code(self : ByteBuffer) -> Int32 {
  let value = m_byte_buffer__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_byte_buffer__int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ByteBuffer", b"getInt", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#getInt()>
pub fn ByteBuffer::int(self : ByteBuffer) -> Int32 {
  let value = m_byte_buffer__int.invoke_i32_0(self.0)
  value
}

///|
let m_byte_buffer__is_direct : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ByteBuffer", b"isDirect", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#isDirect()>
pub fn ByteBuffer::is_direct(self : ByteBuffer) -> Bool {
  let value = m_byte_buffer__is_direct.invoke_bool_0(self.0)
  value
}

///|
let m_byte_buffer__limit_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ByteBuffer", b"limit", b"(I)Ljava/nio/Buffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#limit(int)>
pub fn ByteBuffer::limit_int(self : ByteBuffer, new_limit : Int32) -> Buffer {
  let value = m_byte_buffer__limit_int.invoke_obj_i32(self.0, new_limit)
  match value {
    None => {
      @JniRuntime.abort_null()
      Buffer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Buffer::from_jobject(obj)
  }
}

///|
let m_byte_buffer__long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ByteBuffer", b"getLong", b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#getLong()>
pub fn ByteBuffer::long(self : ByteBuffer) -> Int64 {
  let value = m_byte_buffer__long.invoke_i64_0(self.0)
  value
}

///|
let m_byte_buffer__mark : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ByteBuffer", b"mark", b"()Ljava/nio/Buffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#mark()>
pub fn ByteBuffer::mark(self : ByteBuffer) -> Buffer {
  let value = m_byte_buffer__mark.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Buffer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Buffer::from_jobject(obj)
  }
}

///|
let m_byte_buffer__mismatch : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ByteBuffer", b"mismatch", b"(Ljava/nio/ByteBuffer;)I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#mismatch(java.nio.ByteBuffer)>
pub fn[T : IsByteBuffer] ByteBuffer::mismatch(
  self : ByteBuffer,
  that : T,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_byte_buffer__mismatch.invoke_i32_obj(
    self.0,
    that.as_byte_buffer().as_jobject(),
  )
  value
}

///|
pub fn ByteBuffer::mismatch_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_byte_buffer__order : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ByteBuffer", b"order", b"()Ljava/nio/ByteOrder;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#order()>
pub fn ByteBuffer::order(self : ByteBuffer) -> ByteOrder {
  let value = m_byte_buffer__order.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ByteOrder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ByteOrder::from_jobject(obj)
  }
}

///|
let m_byte_buffer__order_byte_order : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ByteBuffer", b"order", b"(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#order(java.nio.ByteOrder)>
pub fn[T : IsByteOrder] ByteBuffer::order_byte_order(
  self : ByteBuffer,
  bo : T,
) -> ByteBuffer {
  let value = m_byte_buffer__order_byte_order.invoke_obj_obj(
    self.0,
    bo.as_byte_order().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ByteBuffer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ByteBuffer::from_jobject(obj)
  }
}

///|
let m_byte_buffer__position_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ByteBuffer", b"position", b"(I)Ljava/nio/Buffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#position(int)>
pub fn ByteBuffer::position_int(
  self : ByteBuffer,
  new_position : Int32,
) -> Buffer {
  let value = m_byte_buffer__position_int.invoke_obj_i32(self.0, new_position)
  match value {
    None => {
      @JniRuntime.abort_null()
      Buffer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Buffer::from_jobject(obj)
  }
}

///|
let m_byte_buffer__put : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ByteBuffer", b"put", b"(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#put(java.nio.ByteBuffer)>
pub fn[T : IsByteBuffer] ByteBuffer::put(
  self : ByteBuffer,
  src : T,
) -> ByteBuffer {
  let value = m_byte_buffer__put.invoke_obj_obj(
    self.0,
    src.as_byte_buffer().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ByteBuffer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ByteBuffer::from_jobject(obj)
  }
}

///|
let m_byte_buffer__put_array_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ByteBuffer", b"put", b"([B)Ljava/nio/ByteBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#put(byte[])>
pub fn ByteBuffer::put_array_byte(
  self : ByteBuffer,
  src : @JniRuntime.JByteArray,
) -> ByteBuffer {
  let value = m_byte_buffer__put_array_byte.invoke_obj_obj(
    self.0,
    src.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ByteBuffer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ByteBuffer::from_jobject(obj)
  }
}

///|
let m_byte_buffer__put_array_byte_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ByteBuffer", b"put", b"([BII)Ljava/nio/ByteBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#put(byte[],%20int,%20int)>
pub fn ByteBuffer::put_array_byte_int_int(
  self : ByteBuffer,
  src : @JniRuntime.JByteArray,
  offset : Int32,
  length : Int32,
) -> ByteBuffer {
  let args = m_byte_buffer__put_array_byte_int_int.borrow_args(3)
  let held0 = src.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  args.set_i32(2, length)
  let value = m_byte_buffer__put_array_byte_int_int.invoke_obj(self.0, args)
  m_byte_buffer__put_array_byte_int_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ByteBuffer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ByteBuffer::from_jobject(obj)
  }
}

///|
let m_byte_buffer__put_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ByteBuffer", b"put", b"(B)Ljava/nio/ByteBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#put(byte)>
pub fn ByteBuffer::put_byte(self : ByteBuffer, arg0 : Byte) -> ByteBuffer {
  let args = m_byte_buffer__put_byte.borrow_args(1)
  args.set_byte(0, arg0)
  let value = m_byte_buffer__put_byte.invoke_obj(self.0, args)
  m_byte_buffer__put_byte.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ByteBuffer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ByteBuffer::from_jobject(obj)
  }
}

///|
let m_byte_buffer__put_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ByteBuffer", b"putChar", b"(C)Ljava/nio/ByteBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#putChar(char)>
pub fn ByteBuffer::put_char(self : ByteBuffer, arg0 : UInt16) -> ByteBuffer {
  let args = m_byte_buffer__put_char.borrow_args(1)
  args.set_u16(0, arg0)
  let value = m_byte_buffer__put_char.invoke_obj(self.0, args)
  m_byte_buffer__put_char.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ByteBuffer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ByteBuffer::from_jobject(obj)
  }
}

///|
let m_byte_buffer__put_char_int_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ByteBuffer", b"putChar", b"(IC)Ljava/nio/ByteBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#putChar(int,%20char)>
pub fn ByteBuffer::put_char_int_char(
  self : ByteBuffer,
  arg0 : Int32,
  arg1 : UInt16,
) -> ByteBuffer {
  let args = m_byte_buffer__put_char_int_char.borrow_args(2)
  args.set_i32(0, arg0)
  args.set_u16(1, arg1)
  let value = m_byte_buffer__put_char_int_char.invoke_obj(self.0, args)
  m_byte_buffer__put_char_int_char.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ByteBuffer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ByteBuffer::from_jobject(obj)
  }
}

///|
let m_byte_buffer__put_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ByteBuffer", b"putDouble", b"(D)Ljava/nio/ByteBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#putDouble(double)>
pub fn ByteBuffer::put_double(self : ByteBuffer, value : Double) -> ByteBuffer {
  let args = m_byte_buffer__put_double.borrow_args(1)
  args.set_f64(0, value)
  let value = m_byte_buffer__put_double.invoke_obj(self.0, args)
  m_byte_buffer__put_double.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ByteBuffer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ByteBuffer::from_jobject(obj)
  }
}

///|
let m_byte_buffer__put_double_int_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ByteBuffer", b"putDouble", b"(ID)Ljava/nio/ByteBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#putDouble(int,%20double)>
pub fn ByteBuffer::put_double_int_double(
  self : ByteBuffer,
  arg0 : Int32,
  arg1 : Double,
) -> ByteBuffer {
  let args = m_byte_buffer__put_double_int_double.borrow_args(2)
  args.set_i32(0, arg0)
  args.set_f64(1, arg1)
  let value = m_byte_buffer__put_double_int_double.invoke_obj(self.0, args)
  m_byte_buffer__put_double_int_double.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ByteBuffer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ByteBuffer::from_jobject(obj)
  }
}

///|
let m_byte_buffer__put_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ByteBuffer", b"putFloat", b"(F)Ljava/nio/ByteBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#putFloat(float)>
pub fn ByteBuffer::put_float(self : ByteBuffer, value : Float) -> ByteBuffer {
  let args = m_byte_buffer__put_float.borrow_args(1)
  args.set_f32(0, value)
  let value = m_byte_buffer__put_float.invoke_obj(self.0, args)
  m_byte_buffer__put_float.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ByteBuffer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ByteBuffer::from_jobject(obj)
  }
}

///|
let m_byte_buffer__put_float_int_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ByteBuffer", b"putFloat", b"(IF)Ljava/nio/ByteBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#putFloat(int,%20float)>
pub fn ByteBuffer::put_float_int_float(
  self : ByteBuffer,
  arg0 : Int32,
  arg1 : Float,
) -> ByteBuffer {
  let args = m_byte_buffer__put_float_int_float.borrow_args(2)
  args.set_i32(0, arg0)
  args.set_f32(1, arg1)
  let value = m_byte_buffer__put_float_int_float.invoke_obj(self.0, args)
  m_byte_buffer__put_float_int_float.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ByteBuffer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ByteBuffer::from_jobject(obj)
  }
}

///|
let m_byte_buffer__put_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ByteBuffer", b"putInt", b"(I)Ljava/nio/ByteBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#putInt(int)>
pub fn ByteBuffer::put_int(self : ByteBuffer, value : Int32) -> ByteBuffer {
  let value = m_byte_buffer__put_int.invoke_obj_i32(self.0, value)
  match value {
    None => {
      @JniRuntime.abort_null()
      ByteBuffer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ByteBuffer::from_jobject(obj)
  }
}

///|
let m_byte_buffer__put_int_array_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ByteBuffer", b"put", b"(I[B)Ljava/nio/ByteBuffer;", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#put(int,%20byte[])>
pub fn ByteBuffer::put_int_array_byte(
  self : ByteBuffer,
  index : Int32,
  src : @JniRuntime.JByteArray,
) -> ByteBuffer raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_byte_buffer__put_int_array_byte.invoke_obj_i32_obj(
    self.0,
    index,
    src.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ByteBuffer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ByteBuffer::from_jobject(obj)
  }
}

///|
pub fn ByteBuffer::put_int_array_byte_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_byte_buffer__put_int_array_byte_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ByteBuffer", b"put", b"(I[BII)Ljava/nio/ByteBuffer;", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#put(int,%20byte[],%20int,%20int)>
pub fn ByteBuffer::put_int_array_byte_int_int(
  self : ByteBuffer,
  index : Int32,
  src : @JniRuntime.JByteArray,
  offset : Int32,
  length : Int32,
) -> ByteBuffer raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_byte_buffer__put_int_array_byte_int_int.borrow_args(4)
  args.set_i32(0, index)
  let held1 = src.as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, offset)
  args.set_i32(3, length)
  let value = m_byte_buffer__put_int_array_byte_int_int.invoke_obj(self.0, args)
  m_byte_buffer__put_int_array_byte_int_int.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      ByteBuffer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ByteBuffer::from_jobject(obj)
  }
}

///|
pub fn ByteBuffer::put_int_array_byte_int_int_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_byte_buffer__put_int_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ByteBuffer", b"put", b"(IB)Ljava/nio/ByteBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#put(int,%20byte)>
pub fn ByteBuffer::put_int_byte(
  self : ByteBuffer,
  arg0 : Int32,
  arg1 : Byte,
) -> ByteBuffer {
  let args = m_byte_buffer__put_int_byte.borrow_args(2)
  args.set_i32(0, arg0)
  args.set_byte(1, arg1)
  let value = m_byte_buffer__put_int_byte.invoke_obj(self.0, args)
  m_byte_buffer__put_int_byte.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ByteBuffer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ByteBuffer::from_jobject(obj)
  }
}

///|
let m_byte_buffer__put_int_byte_buffer_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ByteBuffer", b"put", b"(ILjava/nio/ByteBuffer;II)Ljava/nio/ByteBuffer;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#put(int,%20java.nio.ByteBuffer,%20int,%20int)>
pub fn[T : IsByteBuffer] ByteBuffer::put_int_byte_buffer_int_int(
  self : ByteBuffer,
  index : Int32,
  src : T,
  offset : Int32,
  length : Int32,
) -> ByteBuffer raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_byte_buffer__put_int_byte_buffer_int_int.borrow_args(4)
  args.set_i32(0, index)
  let held1 = src.as_byte_buffer().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, offset)
  args.set_i32(3, length)
  let value = m_byte_buffer__put_int_byte_buffer_int_int.invoke_obj(
    self.0,
    args,
  )
  m_byte_buffer__put_int_byte_buffer_int_int.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      ByteBuffer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ByteBuffer::from_jobject(obj)
  }
}

///|
pub fn ByteBuffer::put_int_byte_buffer_int_int_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_byte_buffer__put_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ByteBuffer", b"putInt", b"(II)Ljava/nio/ByteBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#putInt(int,%20int)>
pub fn ByteBuffer::put_int_int(
  self : ByteBuffer,
  arg0 : Int32,
  arg1 : Int32,
) -> ByteBuffer {
  let value = m_byte_buffer__put_int_int.invoke_obj_i32_i32(self.0, arg0, arg1)
  match value {
    None => {
      @JniRuntime.abort_null()
      ByteBuffer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ByteBuffer::from_jobject(obj)
  }
}

///|
let m_byte_buffer__put_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ByteBuffer", b"putLong", b"(J)Ljava/nio/ByteBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#putLong(long)>
pub fn ByteBuffer::put_long(self : ByteBuffer, value : Int64) -> ByteBuffer {
  let value = m_byte_buffer__put_long.invoke_obj_i64(self.0, value)
  match value {
    None => {
      @JniRuntime.abort_null()
      ByteBuffer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ByteBuffer::from_jobject(obj)
  }
}

///|
let m_byte_buffer__put_long_int_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ByteBuffer", b"putLong", b"(IJ)Ljava/nio/ByteBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#putLong(int,%20long)>
pub fn ByteBuffer::put_long_int_long(
  self : ByteBuffer,
  key : Int32,
  value : Int64,
) -> ByteBuffer {
  let args = m_byte_buffer__put_long_int_long.borrow_args(2)
  args.set_i32(0, key)
  args.set_i64(1, value)
  let value = m_byte_buffer__put_long_int_long.invoke_obj(self.0, args)
  m_byte_buffer__put_long_int_long.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ByteBuffer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ByteBuffer::from_jobject(obj)
  }
}

///|
let m_byte_buffer__put_short : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ByteBuffer", b"putShort", b"(S)Ljava/nio/ByteBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#putShort(short)>
pub fn ByteBuffer::put_short(self : ByteBuffer, arg0 : Int16) -> ByteBuffer {
  let args = m_byte_buffer__put_short.borrow_args(1)
  args.set_i16(0, arg0)
  let value = m_byte_buffer__put_short.invoke_obj(self.0, args)
  m_byte_buffer__put_short.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ByteBuffer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ByteBuffer::from_jobject(obj)
  }
}

///|
let m_byte_buffer__put_short_int_short : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ByteBuffer", b"putShort", b"(IS)Ljava/nio/ByteBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#putShort(int,%20short)>
pub fn ByteBuffer::put_short_int_short(
  self : ByteBuffer,
  arg0 : Int32,
  arg1 : Int16,
) -> ByteBuffer {
  let args = m_byte_buffer__put_short_int_short.borrow_args(2)
  args.set_i32(0, arg0)
  args.set_i16(1, arg1)
  let value = m_byte_buffer__put_short_int_short.invoke_obj(self.0, args)
  m_byte_buffer__put_short_int_short.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ByteBuffer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ByteBuffer::from_jobject(obj)
  }
}

///|
let m_byte_buffer__reset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ByteBuffer", b"reset", b"()Ljava/nio/Buffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#reset()>
pub fn ByteBuffer::reset(self : ByteBuffer) -> Buffer {
  let value = m_byte_buffer__reset.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Buffer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Buffer::from_jobject(obj)
  }
}

///|
let m_byte_buffer__rewind : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ByteBuffer", b"rewind", b"()Ljava/nio/Buffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#rewind()>
pub fn ByteBuffer::rewind(self : ByteBuffer) -> Buffer {
  let value = m_byte_buffer__rewind.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Buffer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Buffer::from_jobject(obj)
  }
}

///|
let m_byte_buffer__short : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ByteBuffer", b"getShort", b"()S", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#getShort()>
pub fn ByteBuffer::short(self : ByteBuffer) -> Int16 {
  let value = m_byte_buffer__short.invoke_i16_0(self.0)
  value
}

///|
let m_byte_buffer__slice : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ByteBuffer", b"slice", b"()Ljava/nio/ByteBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#slice()>
pub fn ByteBuffer::slice(self : ByteBuffer) -> ByteBuffer {
  let value = m_byte_buffer__slice.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ByteBuffer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ByteBuffer::from_jobject(obj)
  }
}

///|
let m_byte_buffer__slice_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ByteBuffer", b"slice", b"(II)Ljava/nio/ByteBuffer;", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#slice(int,%20int)>
pub fn ByteBuffer::slice_int_int(
  self : ByteBuffer,
  arg0 : Int32,
  arg1 : Int32,
) -> ByteBuffer raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_byte_buffer__slice_int_int.invoke_obj_i32_i32(
    self.0,
    arg0,
    arg1,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ByteBuffer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ByteBuffer::from_jobject(obj)
  }
}

///|
pub fn ByteBuffer::slice_int_int_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_byte_buffer__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ByteBuffer", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#toString()>
pub fn ByteBuffer::to_string_(self : ByteBuffer) -> String {
  let value = m_byte_buffer__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_byte_buffer__wrap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ByteBuffer", b"wrap", b"([B)Ljava/nio/ByteBuffer;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#wrap(byte[])>
pub fn ByteBuffer::wrap(array : @JniRuntime.JByteArray) -> ByteBuffer {
  let value = m_byte_buffer__wrap.invoke_static_obj_obj(array.as_jobject())
  match value {
    None => {
      @JniRuntime.abort_null()
      ByteBuffer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ByteBuffer::from_jobject(obj)
  }
}

///|
let m_byte_buffer__wrap_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ByteBuffer", b"wrap", b"([BII)Ljava/nio/ByteBuffer;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#wrap(byte[],%20int,%20int)>
pub fn ByteBuffer::wrap_int_int(
  array : @JniRuntime.JByteArray,
  offset : Int32,
  length : Int32,
) -> ByteBuffer {
  let args = m_byte_buffer__wrap_int_int.borrow_args(3)
  let held0 = array.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  args.set_i32(2, length)
  let value = m_byte_buffer__wrap_int_int.invoke_static_obj(args)
  m_byte_buffer__wrap_int_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ByteBuffer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ByteBuffer::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ByteBuffer::cast(obj : T) -> ByteBuffer? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/Buffer#capacity()>
pub fn ByteBuffer::capacity(self : ByteBuffer) -> Int32 {
  self.as_buffer().capacity()
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/Buffer#position()>
pub fn ByteBuffer::position(self : ByteBuffer) -> Int32 {
  self.as_buffer().position()
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/Buffer#limit()>
pub fn ByteBuffer::limit(self : ByteBuffer) -> Int32 {
  self.as_buffer().limit()
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/Buffer#remaining()>
pub fn ByteBuffer::remaining(self : ByteBuffer) -> Int32 {
  self.as_buffer().remaining()
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/Buffer#hasRemaining()>
pub fn ByteBuffer::has_remaining(self : ByteBuffer) -> Bool {
  self.as_buffer().has_remaining()
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/Buffer#isReadOnly()>
pub fn ByteBuffer::is_read_only(self : ByteBuffer) -> Bool {
  self.as_buffer().is_read_only()
}
