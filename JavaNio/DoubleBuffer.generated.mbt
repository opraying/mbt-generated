///|
/// signature: Ljava/nio/Buffer;Ljava/lang/Comparable<Ljava/nio/DoubleBuffer;>;
/// Docs: <https://developer.android.com/reference/java/nio/DoubleBuffer>
/// java: java.nio.DoubleBuffer
pub struct DoubleBuffer(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DoubleBuffer with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DoubleBuffer with fn from_jobject(obj) {
  DoubleBuffer(obj)
}

///|
pub impl @JniRuntime.JavaObject for DoubleBuffer with fn static_class_name() {
  Some(b"java/nio/DoubleBuffer")
}

///|
pub impl Eq for DoubleBuffer with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DoubleBuffer with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DoubleBuffer with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DoubleBuffer with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DoubleBuffer with Eq::{equal, not_equal}

///|
pub extend DoubleBuffer with Hash::{hash_combine, hash}

///|
pub extend DoubleBuffer with Show::{output, to_string}

///|
pub impl @debug.Debug for DoubleBuffer with fn to_repr(self) {
  @debug.Repr::opaque_("DoubleBuffer", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend DoubleBuffer with @debug.Debug::{to_repr}

///|
pub(open) trait IsDoubleBuffer {
  fn as_double_buffer(Self) -> DoubleBuffer
}

///|
pub impl IsDoubleBuffer for DoubleBuffer with fn as_double_buffer(self) {
  self
}

///|
pub extend DoubleBuffer with IsDoubleBuffer::{as_double_buffer}

///|
pub impl @JavaLang.IsComparable for DoubleBuffer with fn as_comparable(self) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend DoubleBuffer with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsObject for DoubleBuffer with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DoubleBuffer with @JavaLang.IsObject::{as_object}

///|
pub impl IsBuffer for DoubleBuffer with fn as_buffer(self) {
  Buffer::from_jobject(self.0)
}

///|
pub extend DoubleBuffer with IsBuffer::{as_buffer}

///|
let m_double_buffer__allocate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/DoubleBuffer", b"allocate", b"(I)Ljava/nio/DoubleBuffer;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/DoubleBuffer#allocate(int)>
pub fn DoubleBuffer::allocate(capacity : Int32) -> DoubleBuffer? {
  let value = m_double_buffer__allocate.invoke_static_obj_i32(capacity)
  match value {
    None => None
    Some(obj) => Some(DoubleBuffer::from_jobject(obj))
  }
}

///|
let m_double_buffer__array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/DoubleBuffer", b"array", b"()[D", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/DoubleBuffer#array()>
pub fn DoubleBuffer::array(self : DoubleBuffer) -> @JniRuntime.JDoubleArray? {
  let value = m_double_buffer__array.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JDoubleArray::from_jobject(obj))
  }
}

///|
let m_double_buffer__array_offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/DoubleBuffer", b"arrayOffset", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/DoubleBuffer#arrayOffset()>
pub fn DoubleBuffer::array_offset(self : DoubleBuffer) -> Int32 {
  let value = m_double_buffer__array_offset.invoke_i32_0(self.0)
  value
}

///|
let m_double_buffer__as_read_only_buffer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/DoubleBuffer", b"asReadOnlyBuffer", b"()Ljava/nio/DoubleBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/DoubleBuffer#asReadOnlyBuffer()>
pub fn DoubleBuffer::as_read_only_buffer(self : DoubleBuffer) -> DoubleBuffer? {
  let value = m_double_buffer__as_read_only_buffer.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(DoubleBuffer::from_jobject(obj))
  }
}

///|
let m_double_buffer__clear : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/DoubleBuffer", b"clear", b"()Ljava/nio/Buffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/DoubleBuffer#clear()>
pub fn DoubleBuffer::clear(self : DoubleBuffer) -> Buffer? {
  let value = m_double_buffer__clear.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Buffer::from_jobject(obj))
  }
}

///|
let m_double_buffer__compact : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/DoubleBuffer", b"compact", b"()Ljava/nio/DoubleBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/DoubleBuffer#compact()>
pub fn DoubleBuffer::compact(self : DoubleBuffer) -> DoubleBuffer? {
  let value = m_double_buffer__compact.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(DoubleBuffer::from_jobject(obj))
  }
}

///|
let m_double_buffer__compare_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/DoubleBuffer", b"compareTo", b"(Ljava/nio/DoubleBuffer;)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/DoubleBuffer#compareTo(java.nio.DoubleBuffer)>
pub fn[T : IsDoubleBuffer] DoubleBuffer::compare_to(
  self : DoubleBuffer,
  that : T,
) -> Int32 {
  let value = m_double_buffer__compare_to.invoke_i32_obj(
    self.0,
    that.as_double_buffer().as_jobject(),
  )
  value
}

///|
let m_double_buffer__duplicate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/DoubleBuffer", b"duplicate", b"()Ljava/nio/DoubleBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/DoubleBuffer#duplicate()>
pub fn DoubleBuffer::duplicate(self : DoubleBuffer) -> DoubleBuffer? {
  let value = m_double_buffer__duplicate.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(DoubleBuffer::from_jobject(obj))
  }
}

///|
let m_double_buffer__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/DoubleBuffer", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/DoubleBuffer#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] DoubleBuffer::equals(
  self : DoubleBuffer,
  ob : T,
) -> Bool {
  let value = m_double_buffer__equals.invoke_bool_obj(
    self.0,
    ob.as_object().as_jobject(),
  )
  value
}

///|
let m_double_buffer__flip : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/DoubleBuffer", b"flip", b"()Ljava/nio/Buffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/DoubleBuffer#flip()>
pub fn DoubleBuffer::flip(self : DoubleBuffer) -> Buffer? {
  let value = m_double_buffer__flip.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Buffer::from_jobject(obj))
  }
}

///|
let m_double_buffer__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/DoubleBuffer", b"get", b"()D", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/DoubleBuffer#get()>
pub fn DoubleBuffer::get(self : DoubleBuffer) -> Double {
  let value = m_double_buffer__get.invoke_f64_0(self.0)
  value
}

///|
let m_double_buffer__get_array_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/DoubleBuffer", b"get", b"([D)Ljava/nio/DoubleBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/DoubleBuffer#get(double[])>
pub fn DoubleBuffer::get_array_double(
  self : DoubleBuffer,
  dst : @JniRuntime.JDoubleArray,
) -> DoubleBuffer? {
  let value = m_double_buffer__get_array_double.invoke_obj_obj(
    self.0,
    dst.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(DoubleBuffer::from_jobject(obj))
  }
}

///|
let m_double_buffer__get_array_double_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/DoubleBuffer", b"get", b"([DII)Ljava/nio/DoubleBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/DoubleBuffer#get(double[],%20int,%20int)>
pub fn DoubleBuffer::get_array_double_int_int(
  self : DoubleBuffer,
  dst : @JniRuntime.JDoubleArray,
  offset : Int32,
  length : Int32,
) -> DoubleBuffer? {
  let args = m_double_buffer__get_array_double_int_int.borrow_args(3)
  let held0 = dst.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  args.set_i32(2, length)
  let value = m_double_buffer__get_array_double_int_int.invoke_obj(self.0, args)
  m_double_buffer__get_array_double_int_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(DoubleBuffer::from_jobject(obj))
  }
}

///|
let m_double_buffer__get_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/DoubleBuffer", b"get", b"(I)D", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/DoubleBuffer#get(int)>
pub fn DoubleBuffer::get_int(self : DoubleBuffer, arg0 : Int32) -> Double {
  let value = m_double_buffer__get_int.invoke_f64_i32(self.0, arg0)
  value
}

///|
let m_double_buffer__get_int_array_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/DoubleBuffer", b"get", b"(I[D)Ljava/nio/DoubleBuffer;", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/nio/DoubleBuffer#get(int,%20double[])>
pub fn DoubleBuffer::get_int_array_double(
  self : DoubleBuffer,
  index : Int32,
  dst : @JniRuntime.JDoubleArray,
) -> DoubleBuffer? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_double_buffer__get_int_array_double.invoke_obj_i32_obj(
    self.0,
    index,
    dst.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(DoubleBuffer::from_jobject(obj))
  }
}

///|
pub fn DoubleBuffer::get_int_array_double_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_double_buffer__get_int_array_double_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/DoubleBuffer", b"get", b"(I[DII)Ljava/nio/DoubleBuffer;", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/nio/DoubleBuffer#get(int,%20double[],%20int,%20int)>
pub fn DoubleBuffer::get_int_array_double_int_int(
  self : DoubleBuffer,
  index : Int32,
  dst : @JniRuntime.JDoubleArray,
  offset : Int32,
  length : Int32,
) -> DoubleBuffer? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_double_buffer__get_int_array_double_int_int.borrow_args(4)
  args.set_i32(0, index)
  let held1 = dst.as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, offset)
  args.set_i32(3, length)
  let value = m_double_buffer__get_int_array_double_int_int.invoke_obj(
    self.0,
    args,
  )
  m_double_buffer__get_int_array_double_int_int.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(DoubleBuffer::from_jobject(obj))
  }
}

///|
pub fn DoubleBuffer::get_int_array_double_int_int_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_double_buffer__has_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/DoubleBuffer", b"hasArray", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/DoubleBuffer#hasArray()>
pub fn DoubleBuffer::has_array(self : DoubleBuffer) -> Bool {
  let value = m_double_buffer__has_array.invoke_bool_0(self.0)
  value
}

///|
let m_double_buffer__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/DoubleBuffer", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/DoubleBuffer#hashCode()>
pub fn DoubleBuffer::hash_code(self : DoubleBuffer) -> Int32 {
  let value = m_double_buffer__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_double_buffer__is_direct : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/DoubleBuffer", b"isDirect", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/DoubleBuffer#isDirect()>
pub fn DoubleBuffer::is_direct(self : DoubleBuffer) -> Bool {
  let value = m_double_buffer__is_direct.invoke_bool_0(self.0)
  value
}

///|
let m_double_buffer__limit_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/DoubleBuffer", b"limit", b"(I)Ljava/nio/Buffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/DoubleBuffer#limit(int)>
pub fn DoubleBuffer::limit_int(
  self : DoubleBuffer,
  new_limit : Int32,
) -> Buffer? {
  let value = m_double_buffer__limit_int.invoke_obj_i32(self.0, new_limit)
  match value {
    None => None
    Some(obj) => Some(Buffer::from_jobject(obj))
  }
}

///|
let m_double_buffer__mark : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/DoubleBuffer", b"mark", b"()Ljava/nio/Buffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/DoubleBuffer#mark()>
pub fn DoubleBuffer::mark(self : DoubleBuffer) -> Buffer? {
  let value = m_double_buffer__mark.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Buffer::from_jobject(obj))
  }
}

///|
let m_double_buffer__mismatch : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/DoubleBuffer", b"mismatch", b"(Ljava/nio/DoubleBuffer;)I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/nio/DoubleBuffer#mismatch(java.nio.DoubleBuffer)>
pub fn[T : IsDoubleBuffer] DoubleBuffer::mismatch(
  self : DoubleBuffer,
  that : T,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_double_buffer__mismatch.invoke_i32_obj(
    self.0,
    that.as_double_buffer().as_jobject(),
  )
  value
}

///|
pub fn DoubleBuffer::mismatch_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_double_buffer__order : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/DoubleBuffer", b"order", b"()Ljava/nio/ByteOrder;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/DoubleBuffer#order()>
pub fn DoubleBuffer::order(self : DoubleBuffer) -> ByteOrder? {
  let value = m_double_buffer__order.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ByteOrder::from_jobject(obj))
  }
}

///|
let m_double_buffer__position_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/DoubleBuffer", b"position", b"(I)Ljava/nio/Buffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/DoubleBuffer#position(int)>
pub fn DoubleBuffer::position_int(
  self : DoubleBuffer,
  new_position : Int32,
) -> Buffer? {
  let value = m_double_buffer__position_int.invoke_obj_i32(self.0, new_position)
  match value {
    None => None
    Some(obj) => Some(Buffer::from_jobject(obj))
  }
}

///|
let m_double_buffer__put : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/DoubleBuffer", b"put", b"(Ljava/nio/DoubleBuffer;)Ljava/nio/DoubleBuffer;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/DoubleBuffer#put(java.nio.DoubleBuffer)>
pub fn[T : IsDoubleBuffer] DoubleBuffer::put(
  self : DoubleBuffer,
  src : T,
) -> DoubleBuffer? {
  let value = m_double_buffer__put.invoke_obj_obj(
    self.0,
    src.as_double_buffer().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(DoubleBuffer::from_jobject(obj))
  }
}

///|
let m_double_buffer__put_array_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/DoubleBuffer", b"put", b"([D)Ljava/nio/DoubleBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/DoubleBuffer#put(double[])>
pub fn DoubleBuffer::put_array_double(
  self : DoubleBuffer,
  src : @JniRuntime.JDoubleArray,
) -> DoubleBuffer? {
  let value = m_double_buffer__put_array_double.invoke_obj_obj(
    self.0,
    src.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(DoubleBuffer::from_jobject(obj))
  }
}

///|
let m_double_buffer__put_array_double_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/DoubleBuffer", b"put", b"([DII)Ljava/nio/DoubleBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/DoubleBuffer#put(double[],%20int,%20int)>
pub fn DoubleBuffer::put_array_double_int_int(
  self : DoubleBuffer,
  src : @JniRuntime.JDoubleArray,
  offset : Int32,
  length : Int32,
) -> DoubleBuffer? {
  let args = m_double_buffer__put_array_double_int_int.borrow_args(3)
  let held0 = src.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  args.set_i32(2, length)
  let value = m_double_buffer__put_array_double_int_int.invoke_obj(self.0, args)
  m_double_buffer__put_array_double_int_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(DoubleBuffer::from_jobject(obj))
  }
}

///|
let m_double_buffer__put_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/DoubleBuffer", b"put", b"(D)Ljava/nio/DoubleBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/DoubleBuffer#put(double)>
pub fn DoubleBuffer::put_double(
  self : DoubleBuffer,
  arg0 : Double,
) -> DoubleBuffer? {
  let args = m_double_buffer__put_double.borrow_args(1)
  args.set_f64(0, arg0)
  let value = m_double_buffer__put_double.invoke_obj(self.0, args)
  m_double_buffer__put_double.release_args()
  match value {
    None => None
    Some(obj) => Some(DoubleBuffer::from_jobject(obj))
  }
}

///|
let m_double_buffer__put_int_array_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/DoubleBuffer", b"put", b"(I[D)Ljava/nio/DoubleBuffer;", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/nio/DoubleBuffer#put(int,%20double[])>
pub fn DoubleBuffer::put_int_array_double(
  self : DoubleBuffer,
  index : Int32,
  src : @JniRuntime.JDoubleArray,
) -> DoubleBuffer? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_double_buffer__put_int_array_double.invoke_obj_i32_obj(
    self.0,
    index,
    src.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(DoubleBuffer::from_jobject(obj))
  }
}

///|
pub fn DoubleBuffer::put_int_array_double_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_double_buffer__put_int_array_double_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/DoubleBuffer", b"put", b"(I[DII)Ljava/nio/DoubleBuffer;", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/nio/DoubleBuffer#put(int,%20double[],%20int,%20int)>
pub fn DoubleBuffer::put_int_array_double_int_int(
  self : DoubleBuffer,
  index : Int32,
  src : @JniRuntime.JDoubleArray,
  offset : Int32,
  length : Int32,
) -> DoubleBuffer? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_double_buffer__put_int_array_double_int_int.borrow_args(4)
  args.set_i32(0, index)
  let held1 = src.as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, offset)
  args.set_i32(3, length)
  let value = m_double_buffer__put_int_array_double_int_int.invoke_obj(
    self.0,
    args,
  )
  m_double_buffer__put_int_array_double_int_int.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(DoubleBuffer::from_jobject(obj))
  }
}

///|
pub fn DoubleBuffer::put_int_array_double_int_int_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_double_buffer__put_int_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/DoubleBuffer", b"put", b"(ID)Ljava/nio/DoubleBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/DoubleBuffer#put(int,%20double)>
pub fn DoubleBuffer::put_int_double(
  self : DoubleBuffer,
  arg0 : Int32,
  arg1 : Double,
) -> DoubleBuffer? {
  let args = m_double_buffer__put_int_double.borrow_args(2)
  args.set_i32(0, arg0)
  args.set_f64(1, arg1)
  let value = m_double_buffer__put_int_double.invoke_obj(self.0, args)
  m_double_buffer__put_int_double.release_args()
  match value {
    None => None
    Some(obj) => Some(DoubleBuffer::from_jobject(obj))
  }
}

///|
let m_double_buffer__put_int_double_buffer_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/DoubleBuffer", b"put", b"(ILjava/nio/DoubleBuffer;II)Ljava/nio/DoubleBuffer;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/nio/DoubleBuffer#put(int,%20java.nio.DoubleBuffer,%20int,%20int)>
pub fn[T : IsDoubleBuffer] DoubleBuffer::put_int_double_buffer_int_int(
  self : DoubleBuffer,
  index : Int32,
  src : T,
  offset : Int32,
  length : Int32,
) -> DoubleBuffer? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_double_buffer__put_int_double_buffer_int_int.borrow_args(4)
  args.set_i32(0, index)
  let held1 = src.as_double_buffer().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, offset)
  args.set_i32(3, length)
  let value = m_double_buffer__put_int_double_buffer_int_int.invoke_obj(
    self.0,
    args,
  )
  m_double_buffer__put_int_double_buffer_int_int.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(DoubleBuffer::from_jobject(obj))
  }
}

///|
pub fn DoubleBuffer::put_int_double_buffer_int_int_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_double_buffer__reset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/DoubleBuffer", b"reset", b"()Ljava/nio/Buffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/DoubleBuffer#reset()>
pub fn DoubleBuffer::reset(self : DoubleBuffer) -> Buffer? {
  let value = m_double_buffer__reset.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Buffer::from_jobject(obj))
  }
}

///|
let m_double_buffer__rewind : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/DoubleBuffer", b"rewind", b"()Ljava/nio/Buffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/DoubleBuffer#rewind()>
pub fn DoubleBuffer::rewind(self : DoubleBuffer) -> Buffer? {
  let value = m_double_buffer__rewind.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Buffer::from_jobject(obj))
  }
}

///|
let m_double_buffer__slice : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/DoubleBuffer", b"slice", b"()Ljava/nio/DoubleBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/DoubleBuffer#slice()>
pub fn DoubleBuffer::slice(self : DoubleBuffer) -> DoubleBuffer? {
  let value = m_double_buffer__slice.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(DoubleBuffer::from_jobject(obj))
  }
}

///|
let m_double_buffer__slice_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/DoubleBuffer", b"slice", b"(II)Ljava/nio/DoubleBuffer;", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/nio/DoubleBuffer#slice(int,%20int)>
pub fn DoubleBuffer::slice_int_int(
  self : DoubleBuffer,
  arg0 : Int32,
  arg1 : Int32,
) -> DoubleBuffer? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_double_buffer__slice_int_int.invoke_obj_i32_i32(
    self.0,
    arg0,
    arg1,
  )
  match value {
    None => None
    Some(obj) => Some(DoubleBuffer::from_jobject(obj))
  }
}

///|
pub fn DoubleBuffer::slice_int_int_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_double_buffer__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/DoubleBuffer", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/DoubleBuffer#toString()>
pub fn DoubleBuffer::to_string_(self : DoubleBuffer) -> String? {
  let value = m_double_buffer__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_double_buffer__wrap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/DoubleBuffer", b"wrap", b"([D)Ljava/nio/DoubleBuffer;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/DoubleBuffer#wrap(double[])>
pub fn DoubleBuffer::wrap(array : @JniRuntime.JDoubleArray) -> DoubleBuffer? {
  let value = m_double_buffer__wrap.invoke_static_obj_obj(array.as_jobject())
  match value {
    None => None
    Some(obj) => Some(DoubleBuffer::from_jobject(obj))
  }
}

///|
let m_double_buffer__wrap_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/DoubleBuffer", b"wrap", b"([DII)Ljava/nio/DoubleBuffer;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/DoubleBuffer#wrap(double[],%20int,%20int)>
pub fn DoubleBuffer::wrap_int_int(
  array : @JniRuntime.JDoubleArray,
  offset : Int32,
  length : Int32,
) -> DoubleBuffer? {
  let args = m_double_buffer__wrap_int_int.borrow_args(3)
  let held0 = array.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  args.set_i32(2, length)
  let value = m_double_buffer__wrap_int_int.invoke_static_obj(args)
  m_double_buffer__wrap_int_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(DoubleBuffer::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DoubleBuffer::cast(obj : T) -> DoubleBuffer? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/Buffer#capacity()>
pub fn DoubleBuffer::capacity(self : DoubleBuffer) -> Int32 {
  self.as_buffer().capacity()
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/Buffer#position()>
pub fn DoubleBuffer::position(self : DoubleBuffer) -> Int32 {
  self.as_buffer().position()
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/Buffer#limit()>
pub fn DoubleBuffer::limit(self : DoubleBuffer) -> Int32 {
  self.as_buffer().limit()
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/Buffer#remaining()>
pub fn DoubleBuffer::remaining(self : DoubleBuffer) -> Int32 {
  self.as_buffer().remaining()
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/Buffer#hasRemaining()>
pub fn DoubleBuffer::has_remaining(self : DoubleBuffer) -> Bool {
  self.as_buffer().has_remaining()
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/Buffer#isReadOnly()>
pub fn DoubleBuffer::is_read_only(self : DoubleBuffer) -> Bool {
  self.as_buffer().is_read_only()
}
