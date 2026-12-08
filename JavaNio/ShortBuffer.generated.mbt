///|
/// signature: Ljava/nio/Buffer;Ljava/lang/Comparable<Ljava/nio/ShortBuffer;>;
/// Docs: <https://developer.android.com/reference/java/nio/ShortBuffer>
/// java: java.nio.ShortBuffer
pub struct ShortBuffer(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ShortBuffer with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ShortBuffer with fn from_jobject(obj) {
  ShortBuffer(obj)
}

///|
pub impl @JniRuntime.JavaObject for ShortBuffer with fn static_class_name() {
  Some(b"java/nio/ShortBuffer")
}

///|
pub impl Eq for ShortBuffer with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ShortBuffer with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ShortBuffer with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ShortBuffer with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ShortBuffer with Eq::{equal, not_equal}

///|
pub extend ShortBuffer with Hash::{hash_combine, hash}

///|
pub extend ShortBuffer with Show::{output, to_string}

///|
pub impl @debug.Debug for ShortBuffer with fn to_repr(self) {
  @debug.Repr::opaque_("ShortBuffer", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend ShortBuffer with @debug.Debug::{to_repr}

///|
pub(open) trait IsShortBuffer {
  fn as_short_buffer(Self) -> ShortBuffer
}

///|
pub impl IsShortBuffer for ShortBuffer with fn as_short_buffer(self) {
  self
}

///|
pub extend ShortBuffer with IsShortBuffer::{as_short_buffer}

///|
pub impl @JavaLang.IsComparable for ShortBuffer with fn as_comparable(self) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend ShortBuffer with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsObject for ShortBuffer with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ShortBuffer with @JavaLang.IsObject::{as_object}

///|
pub impl IsBuffer for ShortBuffer with fn as_buffer(self) {
  Buffer::from_jobject(self.0)
}

///|
pub extend ShortBuffer with IsBuffer::{as_buffer}

///|
let m_short_buffer__allocate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ShortBuffer", b"allocate", b"(I)Ljava/nio/ShortBuffer;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ShortBuffer#allocate(int)>
pub fn ShortBuffer::allocate(capacity : Int32) -> ShortBuffer? {
  let value = m_short_buffer__allocate.invoke_static_obj_i32(capacity)
  match value {
    None => None
    Some(obj) => Some(ShortBuffer::from_jobject(obj))
  }
}

///|
let m_short_buffer__array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ShortBuffer", b"array", b"()[S", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ShortBuffer#array()>
pub fn ShortBuffer::array(self : ShortBuffer) -> @JniRuntime.JShortArray? {
  let value = m_short_buffer__array.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JShortArray::from_jobject(obj))
  }
}

///|
let m_short_buffer__array_offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ShortBuffer", b"arrayOffset", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ShortBuffer#arrayOffset()>
pub fn ShortBuffer::array_offset(self : ShortBuffer) -> Int32 {
  let value = m_short_buffer__array_offset.invoke_i32_0(self.0)
  value
}

///|
let m_short_buffer__as_read_only_buffer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ShortBuffer", b"asReadOnlyBuffer", b"()Ljava/nio/ShortBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ShortBuffer#asReadOnlyBuffer()>
pub fn ShortBuffer::as_read_only_buffer(self : ShortBuffer) -> ShortBuffer? {
  let value = m_short_buffer__as_read_only_buffer.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ShortBuffer::from_jobject(obj))
  }
}

///|
let m_short_buffer__clear : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ShortBuffer", b"clear", b"()Ljava/nio/Buffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ShortBuffer#clear()>
pub fn ShortBuffer::clear(self : ShortBuffer) -> Buffer? {
  let value = m_short_buffer__clear.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Buffer::from_jobject(obj))
  }
}

///|
let m_short_buffer__compact : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ShortBuffer", b"compact", b"()Ljava/nio/ShortBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ShortBuffer#compact()>
pub fn ShortBuffer::compact(self : ShortBuffer) -> ShortBuffer? {
  let value = m_short_buffer__compact.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ShortBuffer::from_jobject(obj))
  }
}

///|
let m_short_buffer__compare_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ShortBuffer", b"compareTo", b"(Ljava/nio/ShortBuffer;)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ShortBuffer#compareTo(java.nio.ShortBuffer)>
pub fn[T : IsShortBuffer] ShortBuffer::compare_to(
  self : ShortBuffer,
  that : T,
) -> Int32 {
  let value = m_short_buffer__compare_to.invoke_i32_obj(
    self.0,
    that.as_short_buffer().as_jobject(),
  )
  value
}

///|
let m_short_buffer__duplicate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ShortBuffer", b"duplicate", b"()Ljava/nio/ShortBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ShortBuffer#duplicate()>
pub fn ShortBuffer::duplicate(self : ShortBuffer) -> ShortBuffer? {
  let value = m_short_buffer__duplicate.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ShortBuffer::from_jobject(obj))
  }
}

///|
let m_short_buffer__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ShortBuffer", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ShortBuffer#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] ShortBuffer::equals(
  self : ShortBuffer,
  ob : T,
) -> Bool {
  let value = m_short_buffer__equals.invoke_bool_obj(
    self.0,
    ob.as_object().as_jobject(),
  )
  value
}

///|
let m_short_buffer__flip : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ShortBuffer", b"flip", b"()Ljava/nio/Buffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ShortBuffer#flip()>
pub fn ShortBuffer::flip(self : ShortBuffer) -> Buffer? {
  let value = m_short_buffer__flip.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Buffer::from_jobject(obj))
  }
}

///|
let m_short_buffer__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ShortBuffer", b"get", b"()S", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ShortBuffer#get()>
pub fn ShortBuffer::get(self : ShortBuffer) -> Int16 {
  let value = m_short_buffer__get.invoke_i16_0(self.0)
  value
}

///|
let m_short_buffer__get_array_short : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ShortBuffer", b"get", b"([S)Ljava/nio/ShortBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ShortBuffer#get(short[])>
pub fn ShortBuffer::get_array_short(
  self : ShortBuffer,
  dst : @JniRuntime.JShortArray,
) -> ShortBuffer? {
  let value = m_short_buffer__get_array_short.invoke_obj_obj(
    self.0,
    dst.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(ShortBuffer::from_jobject(obj))
  }
}

///|
let m_short_buffer__get_array_short_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ShortBuffer", b"get", b"([SII)Ljava/nio/ShortBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ShortBuffer#get(short[],%20int,%20int)>
pub fn ShortBuffer::get_array_short_int_int(
  self : ShortBuffer,
  dst : @JniRuntime.JShortArray,
  offset : Int32,
  length : Int32,
) -> ShortBuffer? {
  let args = m_short_buffer__get_array_short_int_int.borrow_args(3)
  let held0 = dst.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  args.set_i32(2, length)
  let value = m_short_buffer__get_array_short_int_int.invoke_obj(self.0, args)
  m_short_buffer__get_array_short_int_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(ShortBuffer::from_jobject(obj))
  }
}

///|
let m_short_buffer__get_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ShortBuffer", b"get", b"(I)S", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ShortBuffer#get(int)>
pub fn ShortBuffer::get_int(self : ShortBuffer, arg0 : Int32) -> Int16 {
  let args = m_short_buffer__get_int.borrow_args(1)
  args.set_i32(0, arg0)
  let value = m_short_buffer__get_int.invoke_i16(self.0, args)
  m_short_buffer__get_int.release_args()
  value
}

///|
let m_short_buffer__get_int_array_short : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ShortBuffer", b"get", b"(I[S)Ljava/nio/ShortBuffer;", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/nio/ShortBuffer#get(int,%20short[])>
pub fn ShortBuffer::get_int_array_short(
  self : ShortBuffer,
  index : Int32,
  dst : @JniRuntime.JShortArray,
) -> ShortBuffer? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_short_buffer__get_int_array_short.invoke_obj_i32_obj(
    self.0,
    index,
    dst.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(ShortBuffer::from_jobject(obj))
  }
}

///|
pub fn ShortBuffer::get_int_array_short_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_short_buffer__get_int_array_short_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ShortBuffer", b"get", b"(I[SII)Ljava/nio/ShortBuffer;", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/nio/ShortBuffer#get(int,%20short[],%20int,%20int)>
pub fn ShortBuffer::get_int_array_short_int_int(
  self : ShortBuffer,
  index : Int32,
  dst : @JniRuntime.JShortArray,
  offset : Int32,
  length : Int32,
) -> ShortBuffer? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_short_buffer__get_int_array_short_int_int.borrow_args(4)
  args.set_i32(0, index)
  let held1 = dst.as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, offset)
  args.set_i32(3, length)
  let value = m_short_buffer__get_int_array_short_int_int.invoke_obj(
    self.0,
    args,
  )
  m_short_buffer__get_int_array_short_int_int.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(ShortBuffer::from_jobject(obj))
  }
}

///|
pub fn ShortBuffer::get_int_array_short_int_int_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_short_buffer__has_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ShortBuffer", b"hasArray", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ShortBuffer#hasArray()>
pub fn ShortBuffer::has_array(self : ShortBuffer) -> Bool {
  let value = m_short_buffer__has_array.invoke_bool_0(self.0)
  value
}

///|
let m_short_buffer__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ShortBuffer", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ShortBuffer#hashCode()>
pub fn ShortBuffer::hash_code(self : ShortBuffer) -> Int32 {
  let value = m_short_buffer__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_short_buffer__is_direct : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ShortBuffer", b"isDirect", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ShortBuffer#isDirect()>
pub fn ShortBuffer::is_direct(self : ShortBuffer) -> Bool {
  let value = m_short_buffer__is_direct.invoke_bool_0(self.0)
  value
}

///|
let m_short_buffer__limit_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ShortBuffer", b"limit", b"(I)Ljava/nio/Buffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ShortBuffer#limit(int)>
pub fn ShortBuffer::limit_int(self : ShortBuffer, new_limit : Int32) -> Buffer? {
  let value = m_short_buffer__limit_int.invoke_obj_i32(self.0, new_limit)
  match value {
    None => None
    Some(obj) => Some(Buffer::from_jobject(obj))
  }
}

///|
let m_short_buffer__mark : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ShortBuffer", b"mark", b"()Ljava/nio/Buffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ShortBuffer#mark()>
pub fn ShortBuffer::mark(self : ShortBuffer) -> Buffer? {
  let value = m_short_buffer__mark.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Buffer::from_jobject(obj))
  }
}

///|
let m_short_buffer__mismatch : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ShortBuffer", b"mismatch", b"(Ljava/nio/ShortBuffer;)I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/nio/ShortBuffer#mismatch(java.nio.ShortBuffer)>
pub fn[T : IsShortBuffer] ShortBuffer::mismatch(
  self : ShortBuffer,
  that : T,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_short_buffer__mismatch.invoke_i32_obj(
    self.0,
    that.as_short_buffer().as_jobject(),
  )
  value
}

///|
pub fn ShortBuffer::mismatch_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_short_buffer__order : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ShortBuffer", b"order", b"()Ljava/nio/ByteOrder;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ShortBuffer#order()>
pub fn ShortBuffer::order(self : ShortBuffer) -> ByteOrder? {
  let value = m_short_buffer__order.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ByteOrder::from_jobject(obj))
  }
}

///|
let m_short_buffer__position_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ShortBuffer", b"position", b"(I)Ljava/nio/Buffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ShortBuffer#position(int)>
pub fn ShortBuffer::position_int(
  self : ShortBuffer,
  new_position : Int32,
) -> Buffer? {
  let value = m_short_buffer__position_int.invoke_obj_i32(self.0, new_position)
  match value {
    None => None
    Some(obj) => Some(Buffer::from_jobject(obj))
  }
}

///|
let m_short_buffer__put : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ShortBuffer", b"put", b"(Ljava/nio/ShortBuffer;)Ljava/nio/ShortBuffer;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ShortBuffer#put(java.nio.ShortBuffer)>
pub fn[T : IsShortBuffer] ShortBuffer::put(
  self : ShortBuffer,
  src : T,
) -> ShortBuffer? {
  let value = m_short_buffer__put.invoke_obj_obj(
    self.0,
    src.as_short_buffer().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(ShortBuffer::from_jobject(obj))
  }
}

///|
let m_short_buffer__put_array_short : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ShortBuffer", b"put", b"([S)Ljava/nio/ShortBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ShortBuffer#put(short[])>
pub fn ShortBuffer::put_array_short(
  self : ShortBuffer,
  src : @JniRuntime.JShortArray,
) -> ShortBuffer? {
  let value = m_short_buffer__put_array_short.invoke_obj_obj(
    self.0,
    src.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(ShortBuffer::from_jobject(obj))
  }
}

///|
let m_short_buffer__put_array_short_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ShortBuffer", b"put", b"([SII)Ljava/nio/ShortBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ShortBuffer#put(short[],%20int,%20int)>
pub fn ShortBuffer::put_array_short_int_int(
  self : ShortBuffer,
  src : @JniRuntime.JShortArray,
  offset : Int32,
  length : Int32,
) -> ShortBuffer? {
  let args = m_short_buffer__put_array_short_int_int.borrow_args(3)
  let held0 = src.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  args.set_i32(2, length)
  let value = m_short_buffer__put_array_short_int_int.invoke_obj(self.0, args)
  m_short_buffer__put_array_short_int_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(ShortBuffer::from_jobject(obj))
  }
}

///|
let m_short_buffer__put_int_array_short : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ShortBuffer", b"put", b"(I[S)Ljava/nio/ShortBuffer;", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/nio/ShortBuffer#put(int,%20short[])>
pub fn ShortBuffer::put_int_array_short(
  self : ShortBuffer,
  index : Int32,
  src : @JniRuntime.JShortArray,
) -> ShortBuffer? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_short_buffer__put_int_array_short.invoke_obj_i32_obj(
    self.0,
    index,
    src.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(ShortBuffer::from_jobject(obj))
  }
}

///|
pub fn ShortBuffer::put_int_array_short_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_short_buffer__put_int_array_short_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ShortBuffer", b"put", b"(I[SII)Ljava/nio/ShortBuffer;", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/nio/ShortBuffer#put(int,%20short[],%20int,%20int)>
pub fn ShortBuffer::put_int_array_short_int_int(
  self : ShortBuffer,
  index : Int32,
  src : @JniRuntime.JShortArray,
  offset : Int32,
  length : Int32,
) -> ShortBuffer? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_short_buffer__put_int_array_short_int_int.borrow_args(4)
  args.set_i32(0, index)
  let held1 = src.as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, offset)
  args.set_i32(3, length)
  let value = m_short_buffer__put_int_array_short_int_int.invoke_obj(
    self.0,
    args,
  )
  m_short_buffer__put_int_array_short_int_int.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(ShortBuffer::from_jobject(obj))
  }
}

///|
pub fn ShortBuffer::put_int_array_short_int_int_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_short_buffer__put_int_short : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ShortBuffer", b"put", b"(IS)Ljava/nio/ShortBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ShortBuffer#put(int,%20short)>
pub fn ShortBuffer::put_int_short(
  self : ShortBuffer,
  arg0 : Int32,
  arg1 : Int16,
) -> ShortBuffer? {
  let args = m_short_buffer__put_int_short.borrow_args(2)
  args.set_i32(0, arg0)
  args.set_i16(1, arg1)
  let value = m_short_buffer__put_int_short.invoke_obj(self.0, args)
  m_short_buffer__put_int_short.release_args()
  match value {
    None => None
    Some(obj) => Some(ShortBuffer::from_jobject(obj))
  }
}

///|
let m_short_buffer__put_int_short_buffer_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ShortBuffer", b"put", b"(ILjava/nio/ShortBuffer;II)Ljava/nio/ShortBuffer;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/nio/ShortBuffer#put(int,%20java.nio.ShortBuffer,%20int,%20int)>
pub fn[T : IsShortBuffer] ShortBuffer::put_int_short_buffer_int_int(
  self : ShortBuffer,
  index : Int32,
  src : T,
  offset : Int32,
  length : Int32,
) -> ShortBuffer? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_short_buffer__put_int_short_buffer_int_int.borrow_args(4)
  args.set_i32(0, index)
  let held1 = src.as_short_buffer().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, offset)
  args.set_i32(3, length)
  let value = m_short_buffer__put_int_short_buffer_int_int.invoke_obj(
    self.0,
    args,
  )
  m_short_buffer__put_int_short_buffer_int_int.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(ShortBuffer::from_jobject(obj))
  }
}

///|
pub fn ShortBuffer::put_int_short_buffer_int_int_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_short_buffer__put_short : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ShortBuffer", b"put", b"(S)Ljava/nio/ShortBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ShortBuffer#put(short)>
pub fn ShortBuffer::put_short(self : ShortBuffer, arg0 : Int16) -> ShortBuffer? {
  let args = m_short_buffer__put_short.borrow_args(1)
  args.set_i16(0, arg0)
  let value = m_short_buffer__put_short.invoke_obj(self.0, args)
  m_short_buffer__put_short.release_args()
  match value {
    None => None
    Some(obj) => Some(ShortBuffer::from_jobject(obj))
  }
}

///|
let m_short_buffer__reset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ShortBuffer", b"reset", b"()Ljava/nio/Buffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ShortBuffer#reset()>
pub fn ShortBuffer::reset(self : ShortBuffer) -> Buffer? {
  let value = m_short_buffer__reset.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Buffer::from_jobject(obj))
  }
}

///|
let m_short_buffer__rewind : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ShortBuffer", b"rewind", b"()Ljava/nio/Buffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ShortBuffer#rewind()>
pub fn ShortBuffer::rewind(self : ShortBuffer) -> Buffer? {
  let value = m_short_buffer__rewind.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Buffer::from_jobject(obj))
  }
}

///|
let m_short_buffer__slice : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ShortBuffer", b"slice", b"()Ljava/nio/ShortBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ShortBuffer#slice()>
pub fn ShortBuffer::slice(self : ShortBuffer) -> ShortBuffer? {
  let value = m_short_buffer__slice.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ShortBuffer::from_jobject(obj))
  }
}

///|
let m_short_buffer__slice_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ShortBuffer", b"slice", b"(II)Ljava/nio/ShortBuffer;", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/nio/ShortBuffer#slice(int,%20int)>
pub fn ShortBuffer::slice_int_int(
  self : ShortBuffer,
  arg0 : Int32,
  arg1 : Int32,
) -> ShortBuffer? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_short_buffer__slice_int_int.invoke_obj_i32_i32(
    self.0,
    arg0,
    arg1,
  )
  match value {
    None => None
    Some(obj) => Some(ShortBuffer::from_jobject(obj))
  }
}

///|
pub fn ShortBuffer::slice_int_int_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_short_buffer__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ShortBuffer", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ShortBuffer#toString()>
pub fn ShortBuffer::to_string_(self : ShortBuffer) -> String? {
  let value = m_short_buffer__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_short_buffer__wrap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ShortBuffer", b"wrap", b"([S)Ljava/nio/ShortBuffer;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ShortBuffer#wrap(short[])>
pub fn ShortBuffer::wrap(array : @JniRuntime.JShortArray) -> ShortBuffer? {
  let value = m_short_buffer__wrap.invoke_static_obj_obj(array.as_jobject())
  match value {
    None => None
    Some(obj) => Some(ShortBuffer::from_jobject(obj))
  }
}

///|
let m_short_buffer__wrap_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/ShortBuffer", b"wrap", b"([SII)Ljava/nio/ShortBuffer;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/ShortBuffer#wrap(short[],%20int,%20int)>
pub fn ShortBuffer::wrap_int_int(
  array : @JniRuntime.JShortArray,
  offset : Int32,
  length : Int32,
) -> ShortBuffer? {
  let args = m_short_buffer__wrap_int_int.borrow_args(3)
  let held0 = array.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  args.set_i32(2, length)
  let value = m_short_buffer__wrap_int_int.invoke_static_obj(args)
  m_short_buffer__wrap_int_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(ShortBuffer::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ShortBuffer::cast(obj : T) -> ShortBuffer? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/Buffer#capacity()>
pub fn ShortBuffer::capacity(self : ShortBuffer) -> Int32 {
  self.as_buffer().capacity()
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/Buffer#position()>
pub fn ShortBuffer::position(self : ShortBuffer) -> Int32 {
  self.as_buffer().position()
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/Buffer#limit()>
pub fn ShortBuffer::limit(self : ShortBuffer) -> Int32 {
  self.as_buffer().limit()
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/Buffer#remaining()>
pub fn ShortBuffer::remaining(self : ShortBuffer) -> Int32 {
  self.as_buffer().remaining()
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/Buffer#hasRemaining()>
pub fn ShortBuffer::has_remaining(self : ShortBuffer) -> Bool {
  self.as_buffer().has_remaining()
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/Buffer#isReadOnly()>
pub fn ShortBuffer::is_read_only(self : ShortBuffer) -> Bool {
  self.as_buffer().is_read_only()
}
