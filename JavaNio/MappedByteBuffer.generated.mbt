///|
/// Docs: <https://developer.android.com/reference/java/nio/MappedByteBuffer>
/// java: java.nio.MappedByteBuffer
pub struct MappedByteBuffer(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MappedByteBuffer with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MappedByteBuffer with fn from_jobject(obj) {
  MappedByteBuffer(obj)
}

///|
pub impl @JniRuntime.JavaObject for MappedByteBuffer with fn static_class_name() {
  Some(b"java/nio/MappedByteBuffer")
}

///|
pub impl Eq for MappedByteBuffer with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MappedByteBuffer with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MappedByteBuffer with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MappedByteBuffer with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MappedByteBuffer with Eq::{equal, not_equal}

///|
pub extend MappedByteBuffer with Hash::{hash_combine, hash}

///|
pub extend MappedByteBuffer with Show::{output, to_string}

///|
pub impl @debug.Debug for MappedByteBuffer with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MappedByteBuffer",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MappedByteBuffer with @debug.Debug::{to_repr}

///|
pub(open) trait IsMappedByteBuffer {
  fn as_mapped_byte_buffer(Self) -> MappedByteBuffer
}

///|
pub impl IsMappedByteBuffer for MappedByteBuffer with fn as_mapped_byte_buffer(
  self,
) {
  self
}

///|
pub extend MappedByteBuffer with IsMappedByteBuffer::{as_mapped_byte_buffer}

///|
pub impl @JavaLang.IsComparable for MappedByteBuffer with fn as_comparable(self) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend MappedByteBuffer with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsObject for MappedByteBuffer with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MappedByteBuffer with @JavaLang.IsObject::{as_object}

///|
pub impl IsBuffer for MappedByteBuffer with fn as_buffer(self) {
  Buffer::from_jobject(self.0)
}

///|
pub extend MappedByteBuffer with IsBuffer::{as_buffer}

///|
pub impl IsByteBuffer for MappedByteBuffer with fn as_byte_buffer(self) {
  ByteBuffer::from_jobject(self.0)
}

///|
pub extend MappedByteBuffer with IsByteBuffer::{as_byte_buffer}

///|
let m_mapped_byte_buffer__clear : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/MappedByteBuffer", b"clear", b"()Ljava/nio/Buffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/MappedByteBuffer#clear()>
pub fn MappedByteBuffer::clear(self : MappedByteBuffer) -> Buffer? {
  let value = m_mapped_byte_buffer__clear.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Buffer::from_jobject(obj))
  }
}

///|
let m_mapped_byte_buffer__compact : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/MappedByteBuffer", b"compact", b"()Ljava/nio/ByteBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/MappedByteBuffer#compact()>
pub fn MappedByteBuffer::compact(self : MappedByteBuffer) -> ByteBuffer? {
  let value = m_mapped_byte_buffer__compact.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ByteBuffer::from_jobject(obj))
  }
}

///|
let m_mapped_byte_buffer__duplicate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/MappedByteBuffer", b"duplicate", b"()Ljava/nio/ByteBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/MappedByteBuffer#duplicate()>
pub fn MappedByteBuffer::duplicate(self : MappedByteBuffer) -> ByteBuffer? {
  let value = m_mapped_byte_buffer__duplicate.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ByteBuffer::from_jobject(obj))
  }
}

///|
let m_mapped_byte_buffer__flip : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/MappedByteBuffer", b"flip", b"()Ljava/nio/Buffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/MappedByteBuffer#flip()>
pub fn MappedByteBuffer::flip(self : MappedByteBuffer) -> Buffer? {
  let value = m_mapped_byte_buffer__flip.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Buffer::from_jobject(obj))
  }
}

///|
let m_mapped_byte_buffer__force : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/MappedByteBuffer", b"force", b"()Ljava/nio/MappedByteBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/MappedByteBuffer#force()>
pub fn MappedByteBuffer::force(self : MappedByteBuffer) -> MappedByteBuffer? {
  let value = m_mapped_byte_buffer__force.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(MappedByteBuffer::from_jobject(obj))
  }
}

///|
let m_mapped_byte_buffer__force_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/MappedByteBuffer", b"force", b"(II)Ljava/nio/MappedByteBuffer;", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/nio/MappedByteBuffer#force(int,%20int)>
pub fn MappedByteBuffer::force_int_int(
  self : MappedByteBuffer,
  index : Int32,
  length : Int32,
) -> MappedByteBuffer? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_mapped_byte_buffer__force_int_int.invoke_obj_i32_i32(
    self.0,
    index,
    length,
  )
  match value {
    None => None
    Some(obj) => Some(MappedByteBuffer::from_jobject(obj))
  }
}

///|
pub fn MappedByteBuffer::force_int_int_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_mapped_byte_buffer__is_loaded : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/MappedByteBuffer", b"isLoaded", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/MappedByteBuffer#isLoaded()>
pub fn MappedByteBuffer::is_loaded(self : MappedByteBuffer) -> Bool {
  let value = m_mapped_byte_buffer__is_loaded.invoke_bool_0(self.0)
  value
}

///|
let m_mapped_byte_buffer__limit_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/MappedByteBuffer", b"limit", b"(I)Ljava/nio/Buffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/MappedByteBuffer#limit(int)>
pub fn MappedByteBuffer::limit_int(
  self : MappedByteBuffer,
  new_limit : Int32,
) -> Buffer? {
  let value = m_mapped_byte_buffer__limit_int.invoke_obj_i32(self.0, new_limit)
  match value {
    None => None
    Some(obj) => Some(Buffer::from_jobject(obj))
  }
}

///|
let m_mapped_byte_buffer__load : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/MappedByteBuffer", b"load", b"()Ljava/nio/MappedByteBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/MappedByteBuffer#load()>
pub fn MappedByteBuffer::load(self : MappedByteBuffer) -> MappedByteBuffer? {
  let value = m_mapped_byte_buffer__load.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(MappedByteBuffer::from_jobject(obj))
  }
}

///|
let m_mapped_byte_buffer__mark : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/MappedByteBuffer", b"mark", b"()Ljava/nio/Buffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/MappedByteBuffer#mark()>
pub fn MappedByteBuffer::mark(self : MappedByteBuffer) -> Buffer? {
  let value = m_mapped_byte_buffer__mark.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Buffer::from_jobject(obj))
  }
}

///|
let m_mapped_byte_buffer__position_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/MappedByteBuffer", b"position", b"(I)Ljava/nio/Buffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/MappedByteBuffer#position(int)>
pub fn MappedByteBuffer::position_int(
  self : MappedByteBuffer,
  new_position : Int32,
) -> Buffer? {
  let value = m_mapped_byte_buffer__position_int.invoke_obj_i32(
    self.0,
    new_position,
  )
  match value {
    None => None
    Some(obj) => Some(Buffer::from_jobject(obj))
  }
}

///|
let m_mapped_byte_buffer__reset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/MappedByteBuffer", b"reset", b"()Ljava/nio/Buffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/MappedByteBuffer#reset()>
pub fn MappedByteBuffer::reset(self : MappedByteBuffer) -> Buffer? {
  let value = m_mapped_byte_buffer__reset.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Buffer::from_jobject(obj))
  }
}

///|
let m_mapped_byte_buffer__rewind : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/MappedByteBuffer", b"rewind", b"()Ljava/nio/Buffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/MappedByteBuffer#rewind()>
pub fn MappedByteBuffer::rewind(self : MappedByteBuffer) -> Buffer? {
  let value = m_mapped_byte_buffer__rewind.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Buffer::from_jobject(obj))
  }
}

///|
let m_mapped_byte_buffer__slice : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/MappedByteBuffer", b"slice", b"()Ljava/nio/ByteBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/MappedByteBuffer#slice()>
pub fn MappedByteBuffer::slice(self : MappedByteBuffer) -> ByteBuffer? {
  let value = m_mapped_byte_buffer__slice.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ByteBuffer::from_jobject(obj))
  }
}

///|
let m_mapped_byte_buffer__slice_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/MappedByteBuffer", b"slice", b"(II)Ljava/nio/MappedByteBuffer;", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/nio/MappedByteBuffer#slice(int,%20int)>
pub fn MappedByteBuffer::slice_int_int(
  self : MappedByteBuffer,
  arg0 : Int32,
  arg1 : Int32,
) -> MappedByteBuffer? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_mapped_byte_buffer__slice_int_int.invoke_obj_i32_i32(
    self.0,
    arg0,
    arg1,
  )
  match value {
    None => None
    Some(obj) => Some(MappedByteBuffer::from_jobject(obj))
  }
}

///|
pub fn MappedByteBuffer::slice_int_int_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] MappedByteBuffer::cast(
  obj : T,
) -> MappedByteBuffer? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#asReadOnlyBuffer()>
pub fn MappedByteBuffer::as_read_only_buffer(
  self : MappedByteBuffer,
) -> ByteBuffer {
  self.as_byte_buffer().as_read_only_buffer()
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#get()>
pub fn MappedByteBuffer::get(self : MappedByteBuffer) -> Byte {
  self.as_byte_buffer().get()
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#put(byte)>
pub fn MappedByteBuffer::put_byte(
  self : MappedByteBuffer,
  arg0 : Byte,
) -> ByteBuffer {
  self.as_byte_buffer().put_byte(arg0)
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#get(int)>
pub fn MappedByteBuffer::get_int(self : MappedByteBuffer, arg0 : Int32) -> Byte {
  self.as_byte_buffer().get_int(arg0)
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#put(int,%20byte)>
pub fn MappedByteBuffer::put_int_byte(
  self : MappedByteBuffer,
  arg0 : Int32,
  arg1 : Byte,
) -> ByteBuffer {
  self.as_byte_buffer().put_int_byte(arg0, arg1)
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#get(byte[],%20int,%20int)>
pub fn MappedByteBuffer::get_array_byte_int_int(
  self : MappedByteBuffer,
  dst : @JniRuntime.JByteArray,
  offset : Int32,
  length : Int32,
) -> ByteBuffer {
  self.as_byte_buffer().get_array_byte_int_int(dst, offset, length)
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#get(byte[])>
pub fn MappedByteBuffer::get_array_byte(
  self : MappedByteBuffer,
  dst : @JniRuntime.JByteArray,
) -> ByteBuffer {
  self.as_byte_buffer().get_array_byte(dst)
}

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#get(int,%20byte[],%20int,%20int)>
pub fn MappedByteBuffer::get_int_array_byte_int_int(
  self : MappedByteBuffer,
  index : Int32,
  dst : @JniRuntime.JByteArray,
  offset : Int32,
  length : Int32,
) -> ByteBuffer raise @JniRuntime.JniError {
  self.as_byte_buffer().get_int_array_byte_int_int(index, dst, offset, length)
}

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#get(int,%20byte[])>
pub fn MappedByteBuffer::get_int_array_byte(
  self : MappedByteBuffer,
  index : Int32,
  dst : @JniRuntime.JByteArray,
) -> ByteBuffer raise @JniRuntime.JniError {
  self.as_byte_buffer().get_int_array_byte(index, dst)
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#put(java.nio.ByteBuffer)>
pub fn[T : IsByteBuffer] MappedByteBuffer::put(
  self : MappedByteBuffer,
  src : T,
) -> ByteBuffer {
  self.as_byte_buffer().put(src)
}

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#put(int,%20java.nio.ByteBuffer,%20int,%20int)>
pub fn[T : IsByteBuffer] MappedByteBuffer::put_int_byte_buffer_int_int(
  self : MappedByteBuffer,
  index : Int32,
  src : T,
  offset : Int32,
  length : Int32,
) -> ByteBuffer raise @JniRuntime.JniError {
  self.as_byte_buffer().put_int_byte_buffer_int_int(index, src, offset, length)
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#put(byte[],%20int,%20int)>
pub fn MappedByteBuffer::put_array_byte_int_int(
  self : MappedByteBuffer,
  src : @JniRuntime.JByteArray,
  offset : Int32,
  length : Int32,
) -> ByteBuffer {
  self.as_byte_buffer().put_array_byte_int_int(src, offset, length)
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#put(byte[])>
pub fn MappedByteBuffer::put_array_byte(
  self : MappedByteBuffer,
  src : @JniRuntime.JByteArray,
) -> ByteBuffer {
  self.as_byte_buffer().put_array_byte(src)
}

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#put(int,%20byte[],%20int,%20int)>
pub fn MappedByteBuffer::put_int_array_byte_int_int(
  self : MappedByteBuffer,
  index : Int32,
  src : @JniRuntime.JByteArray,
  offset : Int32,
  length : Int32,
) -> ByteBuffer raise @JniRuntime.JniError {
  self.as_byte_buffer().put_int_array_byte_int_int(index, src, offset, length)
}

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#put(int,%20byte[])>
pub fn MappedByteBuffer::put_int_array_byte(
  self : MappedByteBuffer,
  index : Int32,
  src : @JniRuntime.JByteArray,
) -> ByteBuffer raise @JniRuntime.JniError {
  self.as_byte_buffer().put_int_array_byte(index, src)
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#hasArray()>
pub fn MappedByteBuffer::has_array(self : MappedByteBuffer) -> Bool {
  self.as_byte_buffer().has_array()
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#array()>
pub fn MappedByteBuffer::array(
  self : MappedByteBuffer,
) -> @JniRuntime.JByteArray {
  self.as_byte_buffer().array()
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#arrayOffset()>
pub fn MappedByteBuffer::array_offset(self : MappedByteBuffer) -> Int32 {
  self.as_byte_buffer().array_offset()
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#isDirect()>
pub fn MappedByteBuffer::is_direct(self : MappedByteBuffer) -> Bool {
  self.as_byte_buffer().is_direct()
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#toString()>
pub fn MappedByteBuffer::to_string_(self : MappedByteBuffer) -> String {
  self.as_byte_buffer().to_string_()
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#hashCode()>
pub fn MappedByteBuffer::hash_code(self : MappedByteBuffer) -> Int32 {
  self.as_byte_buffer().hash_code()
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] MappedByteBuffer::equals(
  self : MappedByteBuffer,
  ob : T?,
) -> Bool {
  self.as_byte_buffer().equals(ob)
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#compareTo(java.nio.ByteBuffer)>
pub fn[T : IsByteBuffer] MappedByteBuffer::compare_to(
  self : MappedByteBuffer,
  that : T,
) -> Int32 {
  self.as_byte_buffer().compare_to(that)
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#mismatch(java.nio.ByteBuffer)>
pub fn[T : IsByteBuffer] MappedByteBuffer::mismatch(
  self : MappedByteBuffer,
  that : T,
) -> Int32 raise @JniRuntime.JniError {
  self.as_byte_buffer().mismatch(that)
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#order()>
pub fn MappedByteBuffer::order(self : MappedByteBuffer) -> ByteOrder {
  self.as_byte_buffer().order()
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#order(java.nio.ByteOrder)>
pub fn[T : IsByteOrder] MappedByteBuffer::order_byte_order(
  self : MappedByteBuffer,
  bo : T,
) -> ByteBuffer {
  self.as_byte_buffer().order_byte_order(bo)
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#alignmentOffset(int,%20int)>
pub fn MappedByteBuffer::alignment_offset(
  self : MappedByteBuffer,
  index : Int32,
  unit_size : Int32,
) -> Int32 raise @JniRuntime.JniError {
  self.as_byte_buffer().alignment_offset(index, unit_size)
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#alignedSlice(int)>
pub fn MappedByteBuffer::aligned_slice(
  self : MappedByteBuffer,
  unit_size : Int32,
) -> ByteBuffer raise @JniRuntime.JniError {
  self.as_byte_buffer().aligned_slice(unit_size)
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#getChar()>
pub fn MappedByteBuffer::char(self : MappedByteBuffer) -> UInt16 {
  self.as_byte_buffer().char()
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#putChar(char)>
pub fn MappedByteBuffer::put_char(
  self : MappedByteBuffer,
  arg0 : UInt16,
) -> ByteBuffer {
  self.as_byte_buffer().put_char(arg0)
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#getChar(int)>
pub fn MappedByteBuffer::get_char(
  self : MappedByteBuffer,
  arg0 : Int32,
) -> UInt16 {
  self.as_byte_buffer().get_char(arg0)
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#putChar(int,%20char)>
pub fn MappedByteBuffer::put_char_int_char(
  self : MappedByteBuffer,
  arg0 : Int32,
  arg1 : UInt16,
) -> ByteBuffer {
  self.as_byte_buffer().put_char_int_char(arg0, arg1)
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#asCharBuffer()>
pub fn MappedByteBuffer::as_char_buffer(self : MappedByteBuffer) -> CharBuffer {
  self.as_byte_buffer().as_char_buffer()
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#getShort()>
pub fn MappedByteBuffer::short(self : MappedByteBuffer) -> Int16 {
  self.as_byte_buffer().short()
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#putShort(short)>
pub fn MappedByteBuffer::put_short(
  self : MappedByteBuffer,
  arg0 : Int16,
) -> ByteBuffer {
  self.as_byte_buffer().put_short(arg0)
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#getShort(int)>
pub fn MappedByteBuffer::get_short(
  self : MappedByteBuffer,
  arg0 : Int32,
) -> Int16 {
  self.as_byte_buffer().get_short(arg0)
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#putShort(int,%20short)>
pub fn MappedByteBuffer::put_short_int_short(
  self : MappedByteBuffer,
  arg0 : Int32,
  arg1 : Int16,
) -> ByteBuffer {
  self.as_byte_buffer().put_short_int_short(arg0, arg1)
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#asShortBuffer()>
pub fn MappedByteBuffer::as_short_buffer(
  self : MappedByteBuffer,
) -> ShortBuffer {
  self.as_byte_buffer().as_short_buffer()
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#getInt()>
pub fn MappedByteBuffer::int(self : MappedByteBuffer) -> Int32 {
  self.as_byte_buffer().int()
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#putInt(int)>
pub fn MappedByteBuffer::put_int(
  self : MappedByteBuffer,
  value : Int32,
) -> ByteBuffer {
  self.as_byte_buffer().put_int(value)
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#getInt(int)>
pub fn MappedByteBuffer::get_int_int(
  self : MappedByteBuffer,
  column_index : Int32,
) -> Int32 {
  self.as_byte_buffer().get_int_int(column_index)
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#putInt(int,%20int)>
pub fn MappedByteBuffer::put_int_int(
  self : MappedByteBuffer,
  arg0 : Int32,
  arg1 : Int32,
) -> ByteBuffer {
  self.as_byte_buffer().put_int_int(arg0, arg1)
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#asIntBuffer()>
pub fn MappedByteBuffer::as_int_buffer(self : MappedByteBuffer) -> IntBuffer {
  self.as_byte_buffer().as_int_buffer()
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#getLong()>
pub fn MappedByteBuffer::long(self : MappedByteBuffer) -> Int64 {
  self.as_byte_buffer().long()
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#putLong(long)>
pub fn MappedByteBuffer::put_long(
  self : MappedByteBuffer,
  value : Int64,
) -> ByteBuffer {
  self.as_byte_buffer().put_long(value)
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#getLong(int)>
pub fn MappedByteBuffer::get_long(
  self : MappedByteBuffer,
  column_index : Int32,
) -> Int64 {
  self.as_byte_buffer().get_long(column_index)
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#putLong(int,%20long)>
pub fn MappedByteBuffer::put_long_int_long(
  self : MappedByteBuffer,
  key : Int32,
  value : Int64,
) -> ByteBuffer {
  self.as_byte_buffer().put_long_int_long(key, value)
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#asLongBuffer()>
pub fn MappedByteBuffer::as_long_buffer(self : MappedByteBuffer) -> LongBuffer {
  self.as_byte_buffer().as_long_buffer()
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#getFloat()>
pub fn MappedByteBuffer::float(self : MappedByteBuffer) -> Float {
  self.as_byte_buffer().float()
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#putFloat(float)>
pub fn MappedByteBuffer::put_float(
  self : MappedByteBuffer,
  value : Float,
) -> ByteBuffer {
  self.as_byte_buffer().put_float(value)
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#getFloat(int)>
pub fn MappedByteBuffer::get_float(
  self : MappedByteBuffer,
  id : Int32,
) -> Float {
  self.as_byte_buffer().get_float(id)
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#putFloat(int,%20float)>
pub fn MappedByteBuffer::put_float_int_float(
  self : MappedByteBuffer,
  arg0 : Int32,
  arg1 : Float,
) -> ByteBuffer {
  self.as_byte_buffer().put_float_int_float(arg0, arg1)
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#asFloatBuffer()>
pub fn MappedByteBuffer::as_float_buffer(
  self : MappedByteBuffer,
) -> FloatBuffer {
  self.as_byte_buffer().as_float_buffer()
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#getDouble()>
pub fn MappedByteBuffer::double(self : MappedByteBuffer) -> Double {
  self.as_byte_buffer().double()
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#putDouble(double)>
pub fn MappedByteBuffer::put_double(
  self : MappedByteBuffer,
  value : Double,
) -> ByteBuffer {
  self.as_byte_buffer().put_double(value)
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#getDouble(int)>
pub fn MappedByteBuffer::get_double(
  self : MappedByteBuffer,
  arg0 : Int32,
) -> Double {
  self.as_byte_buffer().get_double(arg0)
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#putDouble(int,%20double)>
pub fn MappedByteBuffer::put_double_int_double(
  self : MappedByteBuffer,
  arg0 : Int32,
  arg1 : Double,
) -> ByteBuffer {
  self.as_byte_buffer().put_double_int_double(arg0, arg1)
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/ByteBuffer#asDoubleBuffer()>
pub fn MappedByteBuffer::as_double_buffer(
  self : MappedByteBuffer,
) -> DoubleBuffer {
  self.as_byte_buffer().as_double_buffer()
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/Buffer#capacity()>
pub fn MappedByteBuffer::capacity(self : MappedByteBuffer) -> Int32 {
  self.as_buffer().capacity()
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/Buffer#position()>
pub fn MappedByteBuffer::position(self : MappedByteBuffer) -> Int32 {
  self.as_buffer().position()
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/Buffer#limit()>
pub fn MappedByteBuffer::limit(self : MappedByteBuffer) -> Int32 {
  self.as_buffer().limit()
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/Buffer#remaining()>
pub fn MappedByteBuffer::remaining(self : MappedByteBuffer) -> Int32 {
  self.as_buffer().remaining()
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/Buffer#hasRemaining()>
pub fn MappedByteBuffer::has_remaining(self : MappedByteBuffer) -> Bool {
  self.as_buffer().has_remaining()
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/Buffer#isReadOnly()>
pub fn MappedByteBuffer::is_read_only(self : MappedByteBuffer) -> Bool {
  self.as_buffer().is_read_only()
}
