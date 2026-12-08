///|
/// signature: Ljava/nio/Buffer;Ljava/lang/Comparable<Ljava/nio/IntBuffer;>;
/// Docs: <https://developer.android.com/reference/java/nio/IntBuffer>
/// java: java.nio.IntBuffer
pub struct IntBuffer(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for IntBuffer with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for IntBuffer with fn from_jobject(obj) {
  IntBuffer(obj)
}

///|
pub impl @JniRuntime.JavaObject for IntBuffer with fn static_class_name() {
  Some(b"java/nio/IntBuffer")
}

///|
pub impl Eq for IntBuffer with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for IntBuffer with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for IntBuffer with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend IntBuffer with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend IntBuffer with Eq::{equal, not_equal}

///|
pub extend IntBuffer with Hash::{hash_combine, hash}

///|
pub extend IntBuffer with Show::{output, to_string}

///|
pub impl @debug.Debug for IntBuffer with fn to_repr(self) {
  @debug.Repr::opaque_("IntBuffer", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend IntBuffer with @debug.Debug::{to_repr}

///|
pub(open) trait IsIntBuffer {
  fn as_int_buffer(Self) -> IntBuffer
}

///|
pub impl IsIntBuffer for IntBuffer with fn as_int_buffer(self) {
  self
}

///|
pub extend IntBuffer with IsIntBuffer::{as_int_buffer}

///|
pub impl @JavaLang.IsComparable for IntBuffer with fn as_comparable(self) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend IntBuffer with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsObject for IntBuffer with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend IntBuffer with @JavaLang.IsObject::{as_object}

///|
pub impl IsBuffer for IntBuffer with fn as_buffer(self) {
  Buffer::from_jobject(self.0)
}

///|
pub extend IntBuffer with IsBuffer::{as_buffer}

///|
let m_int_buffer__allocate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/IntBuffer", b"allocate", b"(I)Ljava/nio/IntBuffer;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/IntBuffer#allocate(int)>
pub fn IntBuffer::allocate(capacity : Int32) -> IntBuffer? {
  let value = m_int_buffer__allocate.invoke_static_obj_i32(capacity)
  match value {
    None => None
    Some(obj) => Some(IntBuffer::from_jobject(obj))
  }
}

///|
let m_int_buffer__array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/IntBuffer", b"array", b"()[I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/IntBuffer#array()>
pub fn IntBuffer::array(self : IntBuffer) -> @JniRuntime.JIntArray? {
  let value = m_int_buffer__array.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

///|
let m_int_buffer__array_offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/IntBuffer", b"arrayOffset", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/IntBuffer#arrayOffset()>
pub fn IntBuffer::array_offset(self : IntBuffer) -> Int32 {
  let value = m_int_buffer__array_offset.invoke_i32_0(self.0)
  value
}

///|
let m_int_buffer__as_read_only_buffer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/IntBuffer", b"asReadOnlyBuffer", b"()Ljava/nio/IntBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/IntBuffer#asReadOnlyBuffer()>
pub fn IntBuffer::as_read_only_buffer(self : IntBuffer) -> IntBuffer? {
  let value = m_int_buffer__as_read_only_buffer.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(IntBuffer::from_jobject(obj))
  }
}

///|
let m_int_buffer__clear : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/IntBuffer", b"clear", b"()Ljava/nio/Buffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/IntBuffer#clear()>
pub fn IntBuffer::clear(self : IntBuffer) -> Buffer? {
  let value = m_int_buffer__clear.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Buffer::from_jobject(obj))
  }
}

///|
let m_int_buffer__compact : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/IntBuffer", b"compact", b"()Ljava/nio/IntBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/IntBuffer#compact()>
pub fn IntBuffer::compact(self : IntBuffer) -> IntBuffer? {
  let value = m_int_buffer__compact.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(IntBuffer::from_jobject(obj))
  }
}

///|
let m_int_buffer__compare_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/IntBuffer", b"compareTo", b"(Ljava/nio/IntBuffer;)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/IntBuffer#compareTo(java.nio.IntBuffer)>
pub fn[T : IsIntBuffer] IntBuffer::compare_to(
  self : IntBuffer,
  that : T,
) -> Int32 {
  let value = m_int_buffer__compare_to.invoke_i32_obj(
    self.0,
    that.as_int_buffer().as_jobject(),
  )
  value
}

///|
let m_int_buffer__duplicate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/IntBuffer", b"duplicate", b"()Ljava/nio/IntBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/IntBuffer#duplicate()>
pub fn IntBuffer::duplicate(self : IntBuffer) -> IntBuffer? {
  let value = m_int_buffer__duplicate.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(IntBuffer::from_jobject(obj))
  }
}

///|
let m_int_buffer__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/IntBuffer", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/IntBuffer#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] IntBuffer::equals(
  self : IntBuffer,
  ob : T,
) -> Bool {
  let value = m_int_buffer__equals.invoke_bool_obj(
    self.0,
    ob.as_object().as_jobject(),
  )
  value
}

///|
let m_int_buffer__flip : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/IntBuffer", b"flip", b"()Ljava/nio/Buffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/IntBuffer#flip()>
pub fn IntBuffer::flip(self : IntBuffer) -> Buffer? {
  let value = m_int_buffer__flip.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Buffer::from_jobject(obj))
  }
}

///|
let m_int_buffer__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/IntBuffer", b"get", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/IntBuffer#get()>
pub fn IntBuffer::get(self : IntBuffer) -> Int32 {
  let value = m_int_buffer__get.invoke_i32_0(self.0)
  value
}

///|
let m_int_buffer__get_array_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/IntBuffer", b"get", b"([I)Ljava/nio/IntBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/IntBuffer#get(int[])>
pub fn IntBuffer::get_array_int(
  self : IntBuffer,
  dst : @JniRuntime.JIntArray,
) -> IntBuffer? {
  let value = m_int_buffer__get_array_int.invoke_obj_obj(
    self.0,
    dst.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(IntBuffer::from_jobject(obj))
  }
}

///|
let m_int_buffer__get_array_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/IntBuffer", b"get", b"([III)Ljava/nio/IntBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/IntBuffer#get(int[],%20int,%20int)>
pub fn IntBuffer::get_array_int_int_int(
  self : IntBuffer,
  dst : @JniRuntime.JIntArray,
  offset : Int32,
  length : Int32,
) -> IntBuffer? {
  let args = m_int_buffer__get_array_int_int_int.borrow_args(3)
  let held0 = dst.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  args.set_i32(2, length)
  let value = m_int_buffer__get_array_int_int_int.invoke_obj(self.0, args)
  m_int_buffer__get_array_int_int_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(IntBuffer::from_jobject(obj))
  }
}

///|
let m_int_buffer__get_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/IntBuffer", b"get", b"(I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/IntBuffer#get(int)>
pub fn IntBuffer::get_int(self : IntBuffer, arg0 : Int32) -> Int32 {
  let value = m_int_buffer__get_int.invoke_i32_i32(self.0, arg0)
  value
}

///|
let m_int_buffer__get_int_array_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/IntBuffer", b"get", b"(I[I)Ljava/nio/IntBuffer;", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/nio/IntBuffer#get(int,%20int[])>
pub fn IntBuffer::get_int_array_int(
  self : IntBuffer,
  index : Int32,
  dst : @JniRuntime.JIntArray,
) -> IntBuffer? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_int_buffer__get_int_array_int.invoke_obj_i32_obj(
    self.0,
    index,
    dst.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(IntBuffer::from_jobject(obj))
  }
}

///|
pub fn IntBuffer::get_int_array_int_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_int_buffer__get_int_array_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/IntBuffer", b"get", b"(I[III)Ljava/nio/IntBuffer;", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/nio/IntBuffer#get(int,%20int[],%20int,%20int)>
pub fn IntBuffer::get_int_array_int_int_int(
  self : IntBuffer,
  index : Int32,
  dst : @JniRuntime.JIntArray,
  offset : Int32,
  length : Int32,
) -> IntBuffer? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_int_buffer__get_int_array_int_int_int.borrow_args(4)
  args.set_i32(0, index)
  let held1 = dst.as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, offset)
  args.set_i32(3, length)
  let value = m_int_buffer__get_int_array_int_int_int.invoke_obj(self.0, args)
  m_int_buffer__get_int_array_int_int_int.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(IntBuffer::from_jobject(obj))
  }
}

///|
pub fn IntBuffer::get_int_array_int_int_int_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_int_buffer__has_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/IntBuffer", b"hasArray", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/IntBuffer#hasArray()>
pub fn IntBuffer::has_array(self : IntBuffer) -> Bool {
  let value = m_int_buffer__has_array.invoke_bool_0(self.0)
  value
}

///|
let m_int_buffer__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/IntBuffer", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/IntBuffer#hashCode()>
pub fn IntBuffer::hash_code(self : IntBuffer) -> Int32 {
  let value = m_int_buffer__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_int_buffer__is_direct : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/IntBuffer", b"isDirect", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/IntBuffer#isDirect()>
pub fn IntBuffer::is_direct(self : IntBuffer) -> Bool {
  let value = m_int_buffer__is_direct.invoke_bool_0(self.0)
  value
}

///|
let m_int_buffer__limit_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/IntBuffer", b"limit", b"(I)Ljava/nio/Buffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/IntBuffer#limit(int)>
pub fn IntBuffer::limit_int(self : IntBuffer, new_limit : Int32) -> Buffer? {
  let value = m_int_buffer__limit_int.invoke_obj_i32(self.0, new_limit)
  match value {
    None => None
    Some(obj) => Some(Buffer::from_jobject(obj))
  }
}

///|
let m_int_buffer__mark : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/IntBuffer", b"mark", b"()Ljava/nio/Buffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/IntBuffer#mark()>
pub fn IntBuffer::mark(self : IntBuffer) -> Buffer? {
  let value = m_int_buffer__mark.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Buffer::from_jobject(obj))
  }
}

///|
let m_int_buffer__mismatch : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/IntBuffer", b"mismatch", b"(Ljava/nio/IntBuffer;)I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/nio/IntBuffer#mismatch(java.nio.IntBuffer)>
pub fn[T : IsIntBuffer] IntBuffer::mismatch(
  self : IntBuffer,
  that : T,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_int_buffer__mismatch.invoke_i32_obj(
    self.0,
    that.as_int_buffer().as_jobject(),
  )
  value
}

///|
pub fn IntBuffer::mismatch_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_int_buffer__order : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/IntBuffer", b"order", b"()Ljava/nio/ByteOrder;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/IntBuffer#order()>
pub fn IntBuffer::order(self : IntBuffer) -> ByteOrder? {
  let value = m_int_buffer__order.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ByteOrder::from_jobject(obj))
  }
}

///|
let m_int_buffer__position_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/IntBuffer", b"position", b"(I)Ljava/nio/Buffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/IntBuffer#position(int)>
pub fn IntBuffer::position_int(
  self : IntBuffer,
  new_position : Int32,
) -> Buffer? {
  let value = m_int_buffer__position_int.invoke_obj_i32(self.0, new_position)
  match value {
    None => None
    Some(obj) => Some(Buffer::from_jobject(obj))
  }
}

///|
let m_int_buffer__put : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/IntBuffer", b"put", b"(Ljava/nio/IntBuffer;)Ljava/nio/IntBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/IntBuffer#put(java.nio.IntBuffer)>
pub fn[T : IsIntBuffer] IntBuffer::put(self : IntBuffer, src : T) -> IntBuffer? {
  let value = m_int_buffer__put.invoke_obj_obj(
    self.0,
    src.as_int_buffer().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(IntBuffer::from_jobject(obj))
  }
}

///|
let m_int_buffer__put_array_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/IntBuffer", b"put", b"([I)Ljava/nio/IntBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/IntBuffer#put(int[])>
pub fn IntBuffer::put_array_int(
  self : IntBuffer,
  src : @JniRuntime.JIntArray,
) -> IntBuffer? {
  let value = m_int_buffer__put_array_int.invoke_obj_obj(
    self.0,
    src.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(IntBuffer::from_jobject(obj))
  }
}

///|
let m_int_buffer__put_array_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/IntBuffer", b"put", b"([III)Ljava/nio/IntBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/IntBuffer#put(int[],%20int,%20int)>
pub fn IntBuffer::put_array_int_int_int(
  self : IntBuffer,
  src : @JniRuntime.JIntArray,
  offset : Int32,
  length : Int32,
) -> IntBuffer? {
  let args = m_int_buffer__put_array_int_int_int.borrow_args(3)
  let held0 = src.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  args.set_i32(2, length)
  let value = m_int_buffer__put_array_int_int_int.invoke_obj(self.0, args)
  m_int_buffer__put_array_int_int_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(IntBuffer::from_jobject(obj))
  }
}

///|
let m_int_buffer__put_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/IntBuffer", b"put", b"(I)Ljava/nio/IntBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/IntBuffer#put(int)>
pub fn IntBuffer::put_int(self : IntBuffer, arg0 : Int32) -> IntBuffer? {
  let value = m_int_buffer__put_int.invoke_obj_i32(self.0, arg0)
  match value {
    None => None
    Some(obj) => Some(IntBuffer::from_jobject(obj))
  }
}

///|
let m_int_buffer__put_int_array_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/IntBuffer", b"put", b"(I[I)Ljava/nio/IntBuffer;", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/nio/IntBuffer#put(int,%20int[])>
pub fn IntBuffer::put_int_array_int(
  self : IntBuffer,
  index : Int32,
  src : @JniRuntime.JIntArray,
) -> IntBuffer? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_int_buffer__put_int_array_int.invoke_obj_i32_obj(
    self.0,
    index,
    src.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(IntBuffer::from_jobject(obj))
  }
}

///|
pub fn IntBuffer::put_int_array_int_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_int_buffer__put_int_array_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/IntBuffer", b"put", b"(I[III)Ljava/nio/IntBuffer;", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/nio/IntBuffer#put(int,%20int[],%20int,%20int)>
pub fn IntBuffer::put_int_array_int_int_int(
  self : IntBuffer,
  index : Int32,
  src : @JniRuntime.JIntArray,
  offset : Int32,
  length : Int32,
) -> IntBuffer? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_int_buffer__put_int_array_int_int_int.borrow_args(4)
  args.set_i32(0, index)
  let held1 = src.as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, offset)
  args.set_i32(3, length)
  let value = m_int_buffer__put_int_array_int_int_int.invoke_obj(self.0, args)
  m_int_buffer__put_int_array_int_int_int.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(IntBuffer::from_jobject(obj))
  }
}

///|
pub fn IntBuffer::put_int_array_int_int_int_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_int_buffer__put_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/IntBuffer", b"put", b"(II)Ljava/nio/IntBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/IntBuffer#put(int,%20int)>
pub fn IntBuffer::put_int_int(
  self : IntBuffer,
  key : Int32,
  value : Int32,
) -> IntBuffer? {
  let value = m_int_buffer__put_int_int.invoke_obj_i32_i32(self.0, key, value)
  match value {
    None => None
    Some(obj) => Some(IntBuffer::from_jobject(obj))
  }
}

///|
let m_int_buffer__put_int_int_buffer_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/IntBuffer", b"put", b"(ILjava/nio/IntBuffer;II)Ljava/nio/IntBuffer;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/nio/IntBuffer#put(int,%20java.nio.IntBuffer,%20int,%20int)>
pub fn[T : IsIntBuffer] IntBuffer::put_int_int_buffer_int_int(
  self : IntBuffer,
  index : Int32,
  src : T,
  offset : Int32,
  length : Int32,
) -> IntBuffer? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_int_buffer__put_int_int_buffer_int_int.borrow_args(4)
  args.set_i32(0, index)
  let held1 = src.as_int_buffer().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, offset)
  args.set_i32(3, length)
  let value = m_int_buffer__put_int_int_buffer_int_int.invoke_obj(self.0, args)
  m_int_buffer__put_int_int_buffer_int_int.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(IntBuffer::from_jobject(obj))
  }
}

///|
pub fn IntBuffer::put_int_int_buffer_int_int_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_int_buffer__reset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/IntBuffer", b"reset", b"()Ljava/nio/Buffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/IntBuffer#reset()>
pub fn IntBuffer::reset(self : IntBuffer) -> Buffer? {
  let value = m_int_buffer__reset.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Buffer::from_jobject(obj))
  }
}

///|
let m_int_buffer__rewind : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/IntBuffer", b"rewind", b"()Ljava/nio/Buffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/IntBuffer#rewind()>
pub fn IntBuffer::rewind(self : IntBuffer) -> Buffer? {
  let value = m_int_buffer__rewind.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Buffer::from_jobject(obj))
  }
}

///|
let m_int_buffer__slice : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/IntBuffer", b"slice", b"()Ljava/nio/IntBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/IntBuffer#slice()>
pub fn IntBuffer::slice(self : IntBuffer) -> IntBuffer? {
  let value = m_int_buffer__slice.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(IntBuffer::from_jobject(obj))
  }
}

///|
let m_int_buffer__slice_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/IntBuffer", b"slice", b"(II)Ljava/nio/IntBuffer;", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/nio/IntBuffer#slice(int,%20int)>
pub fn IntBuffer::slice_int_int(
  self : IntBuffer,
  arg0 : Int32,
  arg1 : Int32,
) -> IntBuffer? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_int_buffer__slice_int_int.invoke_obj_i32_i32(self.0, arg0, arg1)
  match value {
    None => None
    Some(obj) => Some(IntBuffer::from_jobject(obj))
  }
}

///|
pub fn IntBuffer::slice_int_int_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_int_buffer__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/IntBuffer", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/IntBuffer#toString()>
pub fn IntBuffer::to_string_(self : IntBuffer) -> String? {
  let value = m_int_buffer__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_int_buffer__wrap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/IntBuffer", b"wrap", b"([I)Ljava/nio/IntBuffer;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/IntBuffer#wrap(int[])>
pub fn IntBuffer::wrap(array : @JniRuntime.JIntArray) -> IntBuffer? {
  let value = m_int_buffer__wrap.invoke_static_obj_obj(array.as_jobject())
  match value {
    None => None
    Some(obj) => Some(IntBuffer::from_jobject(obj))
  }
}

///|
let m_int_buffer__wrap_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/IntBuffer", b"wrap", b"([III)Ljava/nio/IntBuffer;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/IntBuffer#wrap(int[],%20int,%20int)>
pub fn IntBuffer::wrap_int_int(
  array : @JniRuntime.JIntArray,
  offset : Int32,
  length : Int32,
) -> IntBuffer? {
  let args = m_int_buffer__wrap_int_int.borrow_args(3)
  let held0 = array.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  args.set_i32(2, length)
  let value = m_int_buffer__wrap_int_int.invoke_static_obj(args)
  m_int_buffer__wrap_int_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(IntBuffer::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] IntBuffer::cast(obj : T) -> IntBuffer? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/Buffer#capacity()>
pub fn IntBuffer::capacity(self : IntBuffer) -> Int32 {
  self.as_buffer().capacity()
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/Buffer#position()>
pub fn IntBuffer::position(self : IntBuffer) -> Int32 {
  self.as_buffer().position()
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/Buffer#limit()>
pub fn IntBuffer::limit(self : IntBuffer) -> Int32 {
  self.as_buffer().limit()
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/Buffer#remaining()>
pub fn IntBuffer::remaining(self : IntBuffer) -> Int32 {
  self.as_buffer().remaining()
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/Buffer#hasRemaining()>
pub fn IntBuffer::has_remaining(self : IntBuffer) -> Bool {
  self.as_buffer().has_remaining()
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/Buffer#isReadOnly()>
pub fn IntBuffer::is_read_only(self : IntBuffer) -> Bool {
  self.as_buffer().is_read_only()
}
