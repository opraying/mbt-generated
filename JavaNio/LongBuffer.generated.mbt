///|
/// signature: Ljava/nio/Buffer;Ljava/lang/Comparable<Ljava/nio/LongBuffer;>;
/// Docs: <https://developer.android.com/reference/java/nio/LongBuffer>
/// java: java.nio.LongBuffer
pub struct LongBuffer(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LongBuffer with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LongBuffer with fn from_jobject(obj) {
  LongBuffer(obj)
}

///|
pub impl @JniRuntime.JavaObject for LongBuffer with fn static_class_name() {
  Some(b"java/nio/LongBuffer")
}

///|
pub impl Eq for LongBuffer with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LongBuffer with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LongBuffer with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LongBuffer with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LongBuffer with Eq::{equal, not_equal}

///|
pub extend LongBuffer with Hash::{hash_combine, hash}

///|
pub extend LongBuffer with Show::{output, to_string}

///|
pub impl @debug.Debug for LongBuffer with fn to_repr(self) {
  @debug.Repr::opaque_("LongBuffer", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend LongBuffer with @debug.Debug::{to_repr}

///|
pub(open) trait IsLongBuffer {
  fn as_long_buffer(Self) -> LongBuffer
}

///|
pub impl IsLongBuffer for LongBuffer with fn as_long_buffer(self) {
  self
}

///|
pub extend LongBuffer with IsLongBuffer::{as_long_buffer}

///|
pub impl @JavaLang.IsComparable for LongBuffer with fn as_comparable(self) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend LongBuffer with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsObject for LongBuffer with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LongBuffer with @JavaLang.IsObject::{as_object}

///|
pub impl IsBuffer for LongBuffer with fn as_buffer(self) {
  Buffer::from_jobject(self.0)
}

///|
pub extend LongBuffer with IsBuffer::{as_buffer}

///|
let m_long_buffer__allocate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/LongBuffer", b"allocate", b"(I)Ljava/nio/LongBuffer;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/LongBuffer#allocate(int)>
pub fn LongBuffer::allocate(capacity : Int32) -> LongBuffer? {
  let value = m_long_buffer__allocate.invoke_static_obj_i32(capacity)
  match value {
    None => None
    Some(obj) => Some(LongBuffer::from_jobject(obj))
  }
}

///|
let m_long_buffer__array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/LongBuffer", b"array", b"()[J", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/LongBuffer#array()>
pub fn LongBuffer::array(self : LongBuffer) -> @JniRuntime.JLongArray? {
  let value = m_long_buffer__array.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JLongArray::from_jobject(obj))
  }
}

///|
let m_long_buffer__array_offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/LongBuffer", b"arrayOffset", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/LongBuffer#arrayOffset()>
pub fn LongBuffer::array_offset(self : LongBuffer) -> Int32 {
  let value = m_long_buffer__array_offset.invoke_i32_0(self.0)
  value
}

///|
let m_long_buffer__as_read_only_buffer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/LongBuffer", b"asReadOnlyBuffer", b"()Ljava/nio/LongBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/LongBuffer#asReadOnlyBuffer()>
pub fn LongBuffer::as_read_only_buffer(self : LongBuffer) -> LongBuffer? {
  let value = m_long_buffer__as_read_only_buffer.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(LongBuffer::from_jobject(obj))
  }
}

///|
let m_long_buffer__clear : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/LongBuffer", b"clear", b"()Ljava/nio/Buffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/LongBuffer#clear()>
pub fn LongBuffer::clear(self : LongBuffer) -> Buffer? {
  let value = m_long_buffer__clear.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Buffer::from_jobject(obj))
  }
}

///|
let m_long_buffer__compact : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/LongBuffer", b"compact", b"()Ljava/nio/LongBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/LongBuffer#compact()>
pub fn LongBuffer::compact(self : LongBuffer) -> LongBuffer? {
  let value = m_long_buffer__compact.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(LongBuffer::from_jobject(obj))
  }
}

///|
let m_long_buffer__compare_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/LongBuffer", b"compareTo", b"(Ljava/nio/LongBuffer;)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/LongBuffer#compareTo(java.nio.LongBuffer)>
pub fn[T : IsLongBuffer] LongBuffer::compare_to(
  self : LongBuffer,
  that : T,
) -> Int32 {
  let value = m_long_buffer__compare_to.invoke_i32_obj(
    self.0,
    that.as_long_buffer().as_jobject(),
  )
  value
}

///|
let m_long_buffer__duplicate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/LongBuffer", b"duplicate", b"()Ljava/nio/LongBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/LongBuffer#duplicate()>
pub fn LongBuffer::duplicate(self : LongBuffer) -> LongBuffer? {
  let value = m_long_buffer__duplicate.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(LongBuffer::from_jobject(obj))
  }
}

///|
let m_long_buffer__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/LongBuffer", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/LongBuffer#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] LongBuffer::equals(
  self : LongBuffer,
  ob : T,
) -> Bool {
  let value = m_long_buffer__equals.invoke_bool_obj(
    self.0,
    ob.as_object().as_jobject(),
  )
  value
}

///|
let m_long_buffer__flip : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/LongBuffer", b"flip", b"()Ljava/nio/Buffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/LongBuffer#flip()>
pub fn LongBuffer::flip(self : LongBuffer) -> Buffer? {
  let value = m_long_buffer__flip.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Buffer::from_jobject(obj))
  }
}

///|
let m_long_buffer__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/LongBuffer", b"get", b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/LongBuffer#get()>
pub fn LongBuffer::get(self : LongBuffer) -> Int64 {
  let value = m_long_buffer__get.invoke_i64_0(self.0)
  value
}

///|
let m_long_buffer__get_array_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/LongBuffer", b"get", b"([J)Ljava/nio/LongBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/LongBuffer#get(long[])>
pub fn LongBuffer::get_array_long(
  self : LongBuffer,
  dst : @JniRuntime.JLongArray,
) -> LongBuffer? {
  let value = m_long_buffer__get_array_long.invoke_obj_obj(
    self.0,
    dst.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(LongBuffer::from_jobject(obj))
  }
}

///|
let m_long_buffer__get_array_long_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/LongBuffer", b"get", b"([JII)Ljava/nio/LongBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/LongBuffer#get(long[],%20int,%20int)>
pub fn LongBuffer::get_array_long_int_int(
  self : LongBuffer,
  dst : @JniRuntime.JLongArray,
  offset : Int32,
  length : Int32,
) -> LongBuffer? {
  let args = m_long_buffer__get_array_long_int_int.borrow_args(3)
  let held0 = dst.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  args.set_i32(2, length)
  let value = m_long_buffer__get_array_long_int_int.invoke_obj(self.0, args)
  m_long_buffer__get_array_long_int_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(LongBuffer::from_jobject(obj))
  }
}

///|
let m_long_buffer__get_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/LongBuffer", b"get", b"(I)J", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/LongBuffer#get(int)>
pub fn LongBuffer::get_int(self : LongBuffer, arg0 : Int32) -> Int64 {
  let value = m_long_buffer__get_int.invoke_i64_i32(self.0, arg0)
  value
}

///|
let m_long_buffer__get_int_array_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/LongBuffer", b"get", b"(I[J)Ljava/nio/LongBuffer;", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/nio/LongBuffer#get(int,%20long[])>
pub fn LongBuffer::get_int_array_long(
  self : LongBuffer,
  index : Int32,
  dst : @JniRuntime.JLongArray,
) -> LongBuffer? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_long_buffer__get_int_array_long.invoke_obj_i32_obj(
    self.0,
    index,
    dst.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(LongBuffer::from_jobject(obj))
  }
}

///|
pub fn LongBuffer::get_int_array_long_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_long_buffer__get_int_array_long_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/LongBuffer", b"get", b"(I[JII)Ljava/nio/LongBuffer;", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/nio/LongBuffer#get(int,%20long[],%20int,%20int)>
pub fn LongBuffer::get_int_array_long_int_int(
  self : LongBuffer,
  index : Int32,
  dst : @JniRuntime.JLongArray,
  offset : Int32,
  length : Int32,
) -> LongBuffer? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_long_buffer__get_int_array_long_int_int.borrow_args(4)
  args.set_i32(0, index)
  let held1 = dst.as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, offset)
  args.set_i32(3, length)
  let value = m_long_buffer__get_int_array_long_int_int.invoke_obj(self.0, args)
  m_long_buffer__get_int_array_long_int_int.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(LongBuffer::from_jobject(obj))
  }
}

///|
pub fn LongBuffer::get_int_array_long_int_int_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_long_buffer__has_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/LongBuffer", b"hasArray", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/LongBuffer#hasArray()>
pub fn LongBuffer::has_array(self : LongBuffer) -> Bool {
  let value = m_long_buffer__has_array.invoke_bool_0(self.0)
  value
}

///|
let m_long_buffer__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/LongBuffer", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/LongBuffer#hashCode()>
pub fn LongBuffer::hash_code(self : LongBuffer) -> Int32 {
  let value = m_long_buffer__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_long_buffer__is_direct : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/LongBuffer", b"isDirect", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/LongBuffer#isDirect()>
pub fn LongBuffer::is_direct(self : LongBuffer) -> Bool {
  let value = m_long_buffer__is_direct.invoke_bool_0(self.0)
  value
}

///|
let m_long_buffer__limit_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/LongBuffer", b"limit", b"(I)Ljava/nio/Buffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/LongBuffer#limit(int)>
pub fn LongBuffer::limit_int(self : LongBuffer, new_limit : Int32) -> Buffer? {
  let value = m_long_buffer__limit_int.invoke_obj_i32(self.0, new_limit)
  match value {
    None => None
    Some(obj) => Some(Buffer::from_jobject(obj))
  }
}

///|
let m_long_buffer__mark : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/LongBuffer", b"mark", b"()Ljava/nio/Buffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/LongBuffer#mark()>
pub fn LongBuffer::mark(self : LongBuffer) -> Buffer? {
  let value = m_long_buffer__mark.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Buffer::from_jobject(obj))
  }
}

///|
let m_long_buffer__mismatch : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/LongBuffer", b"mismatch", b"(Ljava/nio/LongBuffer;)I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/nio/LongBuffer#mismatch(java.nio.LongBuffer)>
pub fn[T : IsLongBuffer] LongBuffer::mismatch(
  self : LongBuffer,
  that : T,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_long_buffer__mismatch.invoke_i32_obj(
    self.0,
    that.as_long_buffer().as_jobject(),
  )
  value
}

///|
pub fn LongBuffer::mismatch_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_long_buffer__order : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/LongBuffer", b"order", b"()Ljava/nio/ByteOrder;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/LongBuffer#order()>
pub fn LongBuffer::order(self : LongBuffer) -> ByteOrder? {
  let value = m_long_buffer__order.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ByteOrder::from_jobject(obj))
  }
}

///|
let m_long_buffer__position_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/LongBuffer", b"position", b"(I)Ljava/nio/Buffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/LongBuffer#position(int)>
pub fn LongBuffer::position_int(
  self : LongBuffer,
  new_position : Int32,
) -> Buffer? {
  let value = m_long_buffer__position_int.invoke_obj_i32(self.0, new_position)
  match value {
    None => None
    Some(obj) => Some(Buffer::from_jobject(obj))
  }
}

///|
let m_long_buffer__put : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/LongBuffer", b"put", b"(Ljava/nio/LongBuffer;)Ljava/nio/LongBuffer;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/LongBuffer#put(java.nio.LongBuffer)>
pub fn[T : IsLongBuffer] LongBuffer::put(
  self : LongBuffer,
  src : T,
) -> LongBuffer? {
  let value = m_long_buffer__put.invoke_obj_obj(
    self.0,
    src.as_long_buffer().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(LongBuffer::from_jobject(obj))
  }
}

///|
let m_long_buffer__put_array_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/LongBuffer", b"put", b"([J)Ljava/nio/LongBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/LongBuffer#put(long[])>
pub fn LongBuffer::put_array_long(
  self : LongBuffer,
  src : @JniRuntime.JLongArray,
) -> LongBuffer? {
  let value = m_long_buffer__put_array_long.invoke_obj_obj(
    self.0,
    src.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(LongBuffer::from_jobject(obj))
  }
}

///|
let m_long_buffer__put_array_long_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/LongBuffer", b"put", b"([JII)Ljava/nio/LongBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/LongBuffer#put(long[],%20int,%20int)>
pub fn LongBuffer::put_array_long_int_int(
  self : LongBuffer,
  src : @JniRuntime.JLongArray,
  offset : Int32,
  length : Int32,
) -> LongBuffer? {
  let args = m_long_buffer__put_array_long_int_int.borrow_args(3)
  let held0 = src.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  args.set_i32(2, length)
  let value = m_long_buffer__put_array_long_int_int.invoke_obj(self.0, args)
  m_long_buffer__put_array_long_int_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(LongBuffer::from_jobject(obj))
  }
}

///|
let m_long_buffer__put_int_array_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/LongBuffer", b"put", b"(I[J)Ljava/nio/LongBuffer;", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/nio/LongBuffer#put(int,%20long[])>
pub fn LongBuffer::put_int_array_long(
  self : LongBuffer,
  index : Int32,
  src : @JniRuntime.JLongArray,
) -> LongBuffer? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_long_buffer__put_int_array_long.invoke_obj_i32_obj(
    self.0,
    index,
    src.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(LongBuffer::from_jobject(obj))
  }
}

///|
pub fn LongBuffer::put_int_array_long_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_long_buffer__put_int_array_long_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/LongBuffer", b"put", b"(I[JII)Ljava/nio/LongBuffer;", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/nio/LongBuffer#put(int,%20long[],%20int,%20int)>
pub fn LongBuffer::put_int_array_long_int_int(
  self : LongBuffer,
  index : Int32,
  src : @JniRuntime.JLongArray,
  offset : Int32,
  length : Int32,
) -> LongBuffer? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_long_buffer__put_int_array_long_int_int.borrow_args(4)
  args.set_i32(0, index)
  let held1 = src.as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, offset)
  args.set_i32(3, length)
  let value = m_long_buffer__put_int_array_long_int_int.invoke_obj(self.0, args)
  m_long_buffer__put_int_array_long_int_int.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(LongBuffer::from_jobject(obj))
  }
}

///|
pub fn LongBuffer::put_int_array_long_int_int_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_long_buffer__put_int_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/LongBuffer", b"put", b"(IJ)Ljava/nio/LongBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/LongBuffer#put(int,%20long)>
pub fn LongBuffer::put_int_long(
  self : LongBuffer,
  key : Int32,
  value : Int64,
) -> LongBuffer? {
  let args = m_long_buffer__put_int_long.borrow_args(2)
  args.set_i32(0, key)
  args.set_i64(1, value)
  let value = m_long_buffer__put_int_long.invoke_obj(self.0, args)
  m_long_buffer__put_int_long.release_args()
  match value {
    None => None
    Some(obj) => Some(LongBuffer::from_jobject(obj))
  }
}

///|
let m_long_buffer__put_int_long_buffer_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/LongBuffer", b"put", b"(ILjava/nio/LongBuffer;II)Ljava/nio/LongBuffer;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/nio/LongBuffer#put(int,%20java.nio.LongBuffer,%20int,%20int)>
pub fn[T : IsLongBuffer] LongBuffer::put_int_long_buffer_int_int(
  self : LongBuffer,
  index : Int32,
  src : T,
  offset : Int32,
  length : Int32,
) -> LongBuffer? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_long_buffer__put_int_long_buffer_int_int.borrow_args(4)
  args.set_i32(0, index)
  let held1 = src.as_long_buffer().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, offset)
  args.set_i32(3, length)
  let value = m_long_buffer__put_int_long_buffer_int_int.invoke_obj(
    self.0,
    args,
  )
  m_long_buffer__put_int_long_buffer_int_int.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(LongBuffer::from_jobject(obj))
  }
}

///|
pub fn LongBuffer::put_int_long_buffer_int_int_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_long_buffer__put_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/LongBuffer", b"put", b"(J)Ljava/nio/LongBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/LongBuffer#put(long)>
pub fn LongBuffer::put_long(self : LongBuffer, arg0 : Int64) -> LongBuffer? {
  let value = m_long_buffer__put_long.invoke_obj_i64(self.0, arg0)
  match value {
    None => None
    Some(obj) => Some(LongBuffer::from_jobject(obj))
  }
}

///|
let m_long_buffer__reset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/LongBuffer", b"reset", b"()Ljava/nio/Buffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/LongBuffer#reset()>
pub fn LongBuffer::reset(self : LongBuffer) -> Buffer? {
  let value = m_long_buffer__reset.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Buffer::from_jobject(obj))
  }
}

///|
let m_long_buffer__rewind : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/LongBuffer", b"rewind", b"()Ljava/nio/Buffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/LongBuffer#rewind()>
pub fn LongBuffer::rewind(self : LongBuffer) -> Buffer? {
  let value = m_long_buffer__rewind.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Buffer::from_jobject(obj))
  }
}

///|
let m_long_buffer__slice : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/LongBuffer", b"slice", b"()Ljava/nio/LongBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/LongBuffer#slice()>
pub fn LongBuffer::slice(self : LongBuffer) -> LongBuffer? {
  let value = m_long_buffer__slice.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(LongBuffer::from_jobject(obj))
  }
}

///|
let m_long_buffer__slice_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/LongBuffer", b"slice", b"(II)Ljava/nio/LongBuffer;", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/nio/LongBuffer#slice(int,%20int)>
pub fn LongBuffer::slice_int_int(
  self : LongBuffer,
  arg0 : Int32,
  arg1 : Int32,
) -> LongBuffer? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_long_buffer__slice_int_int.invoke_obj_i32_i32(
    self.0,
    arg0,
    arg1,
  )
  match value {
    None => None
    Some(obj) => Some(LongBuffer::from_jobject(obj))
  }
}

///|
pub fn LongBuffer::slice_int_int_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_long_buffer__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/LongBuffer", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/LongBuffer#toString()>
pub fn LongBuffer::to_string_(self : LongBuffer) -> String? {
  let value = m_long_buffer__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_long_buffer__wrap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/LongBuffer", b"wrap", b"([J)Ljava/nio/LongBuffer;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/LongBuffer#wrap(long[])>
pub fn LongBuffer::wrap(array : @JniRuntime.JLongArray) -> LongBuffer? {
  let value = m_long_buffer__wrap.invoke_static_obj_obj(array.as_jobject())
  match value {
    None => None
    Some(obj) => Some(LongBuffer::from_jobject(obj))
  }
}

///|
let m_long_buffer__wrap_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/LongBuffer", b"wrap", b"([JII)Ljava/nio/LongBuffer;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/LongBuffer#wrap(long[],%20int,%20int)>
pub fn LongBuffer::wrap_int_int(
  array : @JniRuntime.JLongArray,
  offset : Int32,
  length : Int32,
) -> LongBuffer? {
  let args = m_long_buffer__wrap_int_int.borrow_args(3)
  let held0 = array.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  args.set_i32(2, length)
  let value = m_long_buffer__wrap_int_int.invoke_static_obj(args)
  m_long_buffer__wrap_int_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(LongBuffer::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] LongBuffer::cast(obj : T) -> LongBuffer? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/Buffer#capacity()>
pub fn LongBuffer::capacity(self : LongBuffer) -> Int32 {
  self.as_buffer().capacity()
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/Buffer#position()>
pub fn LongBuffer::position(self : LongBuffer) -> Int32 {
  self.as_buffer().position()
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/Buffer#limit()>
pub fn LongBuffer::limit(self : LongBuffer) -> Int32 {
  self.as_buffer().limit()
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/Buffer#remaining()>
pub fn LongBuffer::remaining(self : LongBuffer) -> Int32 {
  self.as_buffer().remaining()
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/Buffer#hasRemaining()>
pub fn LongBuffer::has_remaining(self : LongBuffer) -> Bool {
  self.as_buffer().has_remaining()
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/Buffer#isReadOnly()>
pub fn LongBuffer::is_read_only(self : LongBuffer) -> Bool {
  self.as_buffer().is_read_only()
}
