///|
/// signature: Ljava/nio/Buffer;Ljava/lang/Comparable<Ljava/nio/FloatBuffer;>;
/// Docs: <https://developer.android.com/reference/java/nio/FloatBuffer>
/// java: java.nio.FloatBuffer
pub struct FloatBuffer(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FloatBuffer with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FloatBuffer with fn from_jobject(obj) {
  FloatBuffer(obj)
}

///|
pub impl @JniRuntime.JavaObject for FloatBuffer with fn static_class_name() {
  Some(b"java/nio/FloatBuffer")
}

///|
pub impl Eq for FloatBuffer with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FloatBuffer with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FloatBuffer with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FloatBuffer with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FloatBuffer with Eq::{equal, not_equal}

///|
pub extend FloatBuffer with Hash::{hash_combine, hash}

///|
pub extend FloatBuffer with Show::{output, to_string}

///|
pub impl @debug.Debug for FloatBuffer with fn to_repr(self) {
  @debug.Repr::opaque_("FloatBuffer", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend FloatBuffer with @debug.Debug::{to_repr}

///|
pub(open) trait IsFloatBuffer {
  fn as_float_buffer(Self) -> FloatBuffer
}

///|
pub impl IsFloatBuffer for FloatBuffer with fn as_float_buffer(self) {
  self
}

///|
pub extend FloatBuffer with IsFloatBuffer::{as_float_buffer}

///|
pub impl @JavaLang.IsComparable for FloatBuffer with fn as_comparable(self) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend FloatBuffer with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsObject for FloatBuffer with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FloatBuffer with @JavaLang.IsObject::{as_object}

///|
pub impl IsBuffer for FloatBuffer with fn as_buffer(self) {
  Buffer::from_jobject(self.0)
}

///|
pub extend FloatBuffer with IsBuffer::{as_buffer}

///|
let m_float_buffer__allocate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/FloatBuffer", b"allocate", b"(I)Ljava/nio/FloatBuffer;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/FloatBuffer#allocate(int)>
pub fn FloatBuffer::allocate(capacity : Int32) -> FloatBuffer? {
  let value = m_float_buffer__allocate.invoke_static_obj_i32(capacity)
  match value {
    None => None
    Some(obj) => Some(FloatBuffer::from_jobject(obj))
  }
}

///|
let m_float_buffer__array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/FloatBuffer", b"array", b"()[F", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/FloatBuffer#array()>
pub fn FloatBuffer::array(self : FloatBuffer) -> @JniRuntime.JFloatArray? {
  let value = m_float_buffer__array.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JFloatArray::from_jobject(obj))
  }
}

///|
let m_float_buffer__array_offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/FloatBuffer", b"arrayOffset", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/FloatBuffer#arrayOffset()>
pub fn FloatBuffer::array_offset(self : FloatBuffer) -> Int32 {
  let value = m_float_buffer__array_offset.invoke_i32_0(self.0)
  value
}

///|
let m_float_buffer__as_read_only_buffer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/FloatBuffer", b"asReadOnlyBuffer", b"()Ljava/nio/FloatBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/FloatBuffer#asReadOnlyBuffer()>
pub fn FloatBuffer::as_read_only_buffer(self : FloatBuffer) -> FloatBuffer? {
  let value = m_float_buffer__as_read_only_buffer.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(FloatBuffer::from_jobject(obj))
  }
}

///|
let m_float_buffer__clear : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/FloatBuffer", b"clear", b"()Ljava/nio/Buffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/FloatBuffer#clear()>
pub fn FloatBuffer::clear(self : FloatBuffer) -> Buffer? {
  let value = m_float_buffer__clear.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Buffer::from_jobject(obj))
  }
}

///|
let m_float_buffer__compact : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/FloatBuffer", b"compact", b"()Ljava/nio/FloatBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/FloatBuffer#compact()>
pub fn FloatBuffer::compact(self : FloatBuffer) -> FloatBuffer? {
  let value = m_float_buffer__compact.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(FloatBuffer::from_jobject(obj))
  }
}

///|
let m_float_buffer__compare_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/FloatBuffer", b"compareTo", b"(Ljava/nio/FloatBuffer;)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/FloatBuffer#compareTo(java.nio.FloatBuffer)>
pub fn[T : IsFloatBuffer] FloatBuffer::compare_to(
  self : FloatBuffer,
  that : T,
) -> Int32 {
  let value = m_float_buffer__compare_to.invoke_i32_obj(
    self.0,
    that.as_float_buffer().as_jobject(),
  )
  value
}

///|
let m_float_buffer__duplicate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/FloatBuffer", b"duplicate", b"()Ljava/nio/FloatBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/FloatBuffer#duplicate()>
pub fn FloatBuffer::duplicate(self : FloatBuffer) -> FloatBuffer? {
  let value = m_float_buffer__duplicate.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(FloatBuffer::from_jobject(obj))
  }
}

///|
let m_float_buffer__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/FloatBuffer", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/FloatBuffer#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] FloatBuffer::equals(
  self : FloatBuffer,
  ob : T,
) -> Bool {
  let value = m_float_buffer__equals.invoke_bool_obj(
    self.0,
    ob.as_object().as_jobject(),
  )
  value
}

///|
let m_float_buffer__flip : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/FloatBuffer", b"flip", b"()Ljava/nio/Buffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/FloatBuffer#flip()>
pub fn FloatBuffer::flip(self : FloatBuffer) -> Buffer? {
  let value = m_float_buffer__flip.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Buffer::from_jobject(obj))
  }
}

///|
let m_float_buffer__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/FloatBuffer", b"get", b"()F", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/FloatBuffer#get()>
pub fn FloatBuffer::get(self : FloatBuffer) -> Float {
  let value = m_float_buffer__get.invoke_f32_0(self.0)
  value
}

///|
let m_float_buffer__get_array_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/FloatBuffer", b"get", b"([F)Ljava/nio/FloatBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/FloatBuffer#get(float[])>
pub fn FloatBuffer::get_array_float(
  self : FloatBuffer,
  dst : @JniRuntime.JFloatArray,
) -> FloatBuffer? {
  let value = m_float_buffer__get_array_float.invoke_obj_obj(
    self.0,
    dst.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(FloatBuffer::from_jobject(obj))
  }
}

///|
let m_float_buffer__get_array_float_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/FloatBuffer", b"get", b"([FII)Ljava/nio/FloatBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/FloatBuffer#get(float[],%20int,%20int)>
pub fn FloatBuffer::get_array_float_int_int(
  self : FloatBuffer,
  dst : @JniRuntime.JFloatArray,
  offset : Int32,
  length : Int32,
) -> FloatBuffer? {
  let args = m_float_buffer__get_array_float_int_int.borrow_args(3)
  let held0 = dst.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  args.set_i32(2, length)
  let value = m_float_buffer__get_array_float_int_int.invoke_obj(self.0, args)
  m_float_buffer__get_array_float_int_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(FloatBuffer::from_jobject(obj))
  }
}

///|
let m_float_buffer__get_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/FloatBuffer", b"get", b"(I)F", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/FloatBuffer#get(int)>
pub fn FloatBuffer::get_int(self : FloatBuffer, arg0 : Int32) -> Float {
  let value = m_float_buffer__get_int.invoke_f32_i32(self.0, arg0)
  value
}

///|
let m_float_buffer__get_int_array_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/FloatBuffer", b"get", b"(I[F)Ljava/nio/FloatBuffer;", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/nio/FloatBuffer#get(int,%20float[])>
pub fn FloatBuffer::get_int_array_float(
  self : FloatBuffer,
  index : Int32,
  dst : @JniRuntime.JFloatArray,
) -> FloatBuffer? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_float_buffer__get_int_array_float.invoke_obj_i32_obj(
    self.0,
    index,
    dst.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(FloatBuffer::from_jobject(obj))
  }
}

///|
pub fn FloatBuffer::get_int_array_float_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_float_buffer__get_int_array_float_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/FloatBuffer", b"get", b"(I[FII)Ljava/nio/FloatBuffer;", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/nio/FloatBuffer#get(int,%20float[],%20int,%20int)>
pub fn FloatBuffer::get_int_array_float_int_int(
  self : FloatBuffer,
  index : Int32,
  dst : @JniRuntime.JFloatArray,
  offset : Int32,
  length : Int32,
) -> FloatBuffer? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_float_buffer__get_int_array_float_int_int.borrow_args(4)
  args.set_i32(0, index)
  let held1 = dst.as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, offset)
  args.set_i32(3, length)
  let value = m_float_buffer__get_int_array_float_int_int.invoke_obj(
    self.0,
    args,
  )
  m_float_buffer__get_int_array_float_int_int.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(FloatBuffer::from_jobject(obj))
  }
}

///|
pub fn FloatBuffer::get_int_array_float_int_int_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_float_buffer__has_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/FloatBuffer", b"hasArray", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/FloatBuffer#hasArray()>
pub fn FloatBuffer::has_array(self : FloatBuffer) -> Bool {
  let value = m_float_buffer__has_array.invoke_bool_0(self.0)
  value
}

///|
let m_float_buffer__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/FloatBuffer", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/FloatBuffer#hashCode()>
pub fn FloatBuffer::hash_code(self : FloatBuffer) -> Int32 {
  let value = m_float_buffer__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_float_buffer__is_direct : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/FloatBuffer", b"isDirect", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/FloatBuffer#isDirect()>
pub fn FloatBuffer::is_direct(self : FloatBuffer) -> Bool {
  let value = m_float_buffer__is_direct.invoke_bool_0(self.0)
  value
}

///|
let m_float_buffer__limit_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/FloatBuffer", b"limit", b"(I)Ljava/nio/Buffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/FloatBuffer#limit(int)>
pub fn FloatBuffer::limit_int(self : FloatBuffer, new_limit : Int32) -> Buffer? {
  let value = m_float_buffer__limit_int.invoke_obj_i32(self.0, new_limit)
  match value {
    None => None
    Some(obj) => Some(Buffer::from_jobject(obj))
  }
}

///|
let m_float_buffer__mark : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/FloatBuffer", b"mark", b"()Ljava/nio/Buffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/FloatBuffer#mark()>
pub fn FloatBuffer::mark(self : FloatBuffer) -> Buffer? {
  let value = m_float_buffer__mark.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Buffer::from_jobject(obj))
  }
}

///|
let m_float_buffer__mismatch : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/FloatBuffer", b"mismatch", b"(Ljava/nio/FloatBuffer;)I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/nio/FloatBuffer#mismatch(java.nio.FloatBuffer)>
pub fn[T : IsFloatBuffer] FloatBuffer::mismatch(
  self : FloatBuffer,
  that : T,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_float_buffer__mismatch.invoke_i32_obj(
    self.0,
    that.as_float_buffer().as_jobject(),
  )
  value
}

///|
pub fn FloatBuffer::mismatch_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_float_buffer__order : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/FloatBuffer", b"order", b"()Ljava/nio/ByteOrder;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/FloatBuffer#order()>
pub fn FloatBuffer::order(self : FloatBuffer) -> ByteOrder? {
  let value = m_float_buffer__order.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ByteOrder::from_jobject(obj))
  }
}

///|
let m_float_buffer__position_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/FloatBuffer", b"position", b"(I)Ljava/nio/Buffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/FloatBuffer#position(int)>
pub fn FloatBuffer::position_int(
  self : FloatBuffer,
  new_position : Int32,
) -> Buffer? {
  let value = m_float_buffer__position_int.invoke_obj_i32(self.0, new_position)
  match value {
    None => None
    Some(obj) => Some(Buffer::from_jobject(obj))
  }
}

///|
let m_float_buffer__put : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/FloatBuffer", b"put", b"(Ljava/nio/FloatBuffer;)Ljava/nio/FloatBuffer;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/FloatBuffer#put(java.nio.FloatBuffer)>
pub fn[T : IsFloatBuffer] FloatBuffer::put(
  self : FloatBuffer,
  src : T,
) -> FloatBuffer? {
  let value = m_float_buffer__put.invoke_obj_obj(
    self.0,
    src.as_float_buffer().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(FloatBuffer::from_jobject(obj))
  }
}

///|
let m_float_buffer__put_array_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/FloatBuffer", b"put", b"([F)Ljava/nio/FloatBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/FloatBuffer#put(float[])>
pub fn FloatBuffer::put_array_float(
  self : FloatBuffer,
  src : @JniRuntime.JFloatArray,
) -> FloatBuffer? {
  let value = m_float_buffer__put_array_float.invoke_obj_obj(
    self.0,
    src.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(FloatBuffer::from_jobject(obj))
  }
}

///|
let m_float_buffer__put_array_float_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/FloatBuffer", b"put", b"([FII)Ljava/nio/FloatBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/FloatBuffer#put(float[],%20int,%20int)>
pub fn FloatBuffer::put_array_float_int_int(
  self : FloatBuffer,
  src : @JniRuntime.JFloatArray,
  offset : Int32,
  length : Int32,
) -> FloatBuffer? {
  let args = m_float_buffer__put_array_float_int_int.borrow_args(3)
  let held0 = src.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  args.set_i32(2, length)
  let value = m_float_buffer__put_array_float_int_int.invoke_obj(self.0, args)
  m_float_buffer__put_array_float_int_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(FloatBuffer::from_jobject(obj))
  }
}

///|
let m_float_buffer__put_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/FloatBuffer", b"put", b"(F)Ljava/nio/FloatBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/FloatBuffer#put(float)>
pub fn FloatBuffer::put_float(self : FloatBuffer, arg0 : Float) -> FloatBuffer? {
  let args = m_float_buffer__put_float.borrow_args(1)
  args.set_f32(0, arg0)
  let value = m_float_buffer__put_float.invoke_obj(self.0, args)
  m_float_buffer__put_float.release_args()
  match value {
    None => None
    Some(obj) => Some(FloatBuffer::from_jobject(obj))
  }
}

///|
let m_float_buffer__put_int_array_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/FloatBuffer", b"put", b"(I[F)Ljava/nio/FloatBuffer;", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/nio/FloatBuffer#put(int,%20float[])>
pub fn FloatBuffer::put_int_array_float(
  self : FloatBuffer,
  index : Int32,
  src : @JniRuntime.JFloatArray,
) -> FloatBuffer? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_float_buffer__put_int_array_float.invoke_obj_i32_obj(
    self.0,
    index,
    src.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(FloatBuffer::from_jobject(obj))
  }
}

///|
pub fn FloatBuffer::put_int_array_float_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_float_buffer__put_int_array_float_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/FloatBuffer", b"put", b"(I[FII)Ljava/nio/FloatBuffer;", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/nio/FloatBuffer#put(int,%20float[],%20int,%20int)>
pub fn FloatBuffer::put_int_array_float_int_int(
  self : FloatBuffer,
  index : Int32,
  src : @JniRuntime.JFloatArray,
  offset : Int32,
  length : Int32,
) -> FloatBuffer? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_float_buffer__put_int_array_float_int_int.borrow_args(4)
  args.set_i32(0, index)
  let held1 = src.as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, offset)
  args.set_i32(3, length)
  let value = m_float_buffer__put_int_array_float_int_int.invoke_obj(
    self.0,
    args,
  )
  m_float_buffer__put_int_array_float_int_int.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(FloatBuffer::from_jobject(obj))
  }
}

///|
pub fn FloatBuffer::put_int_array_float_int_int_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_float_buffer__put_int_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/FloatBuffer", b"put", b"(IF)Ljava/nio/FloatBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/FloatBuffer#put(int,%20float)>
pub fn FloatBuffer::put_int_float(
  self : FloatBuffer,
  arg0 : Int32,
  arg1 : Float,
) -> FloatBuffer? {
  let args = m_float_buffer__put_int_float.borrow_args(2)
  args.set_i32(0, arg0)
  args.set_f32(1, arg1)
  let value = m_float_buffer__put_int_float.invoke_obj(self.0, args)
  m_float_buffer__put_int_float.release_args()
  match value {
    None => None
    Some(obj) => Some(FloatBuffer::from_jobject(obj))
  }
}

///|
let m_float_buffer__put_int_float_buffer_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/FloatBuffer", b"put", b"(ILjava/nio/FloatBuffer;II)Ljava/nio/FloatBuffer;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/nio/FloatBuffer#put(int,%20java.nio.FloatBuffer,%20int,%20int)>
pub fn[T : IsFloatBuffer] FloatBuffer::put_int_float_buffer_int_int(
  self : FloatBuffer,
  index : Int32,
  src : T,
  offset : Int32,
  length : Int32,
) -> FloatBuffer? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_float_buffer__put_int_float_buffer_int_int.borrow_args(4)
  args.set_i32(0, index)
  let held1 = src.as_float_buffer().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, offset)
  args.set_i32(3, length)
  let value = m_float_buffer__put_int_float_buffer_int_int.invoke_obj(
    self.0,
    args,
  )
  m_float_buffer__put_int_float_buffer_int_int.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(FloatBuffer::from_jobject(obj))
  }
}

///|
pub fn FloatBuffer::put_int_float_buffer_int_int_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_float_buffer__reset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/FloatBuffer", b"reset", b"()Ljava/nio/Buffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/FloatBuffer#reset()>
pub fn FloatBuffer::reset(self : FloatBuffer) -> Buffer? {
  let value = m_float_buffer__reset.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Buffer::from_jobject(obj))
  }
}

///|
let m_float_buffer__rewind : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/FloatBuffer", b"rewind", b"()Ljava/nio/Buffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/FloatBuffer#rewind()>
pub fn FloatBuffer::rewind(self : FloatBuffer) -> Buffer? {
  let value = m_float_buffer__rewind.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Buffer::from_jobject(obj))
  }
}

///|
let m_float_buffer__slice : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/FloatBuffer", b"slice", b"()Ljava/nio/FloatBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/FloatBuffer#slice()>
pub fn FloatBuffer::slice(self : FloatBuffer) -> FloatBuffer? {
  let value = m_float_buffer__slice.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(FloatBuffer::from_jobject(obj))
  }
}

///|
let m_float_buffer__slice_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/FloatBuffer", b"slice", b"(II)Ljava/nio/FloatBuffer;", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/nio/FloatBuffer#slice(int,%20int)>
pub fn FloatBuffer::slice_int_int(
  self : FloatBuffer,
  arg0 : Int32,
  arg1 : Int32,
) -> FloatBuffer? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_float_buffer__slice_int_int.invoke_obj_i32_i32(
    self.0,
    arg0,
    arg1,
  )
  match value {
    None => None
    Some(obj) => Some(FloatBuffer::from_jobject(obj))
  }
}

///|
pub fn FloatBuffer::slice_int_int_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_float_buffer__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/FloatBuffer", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/FloatBuffer#toString()>
pub fn FloatBuffer::to_string_(self : FloatBuffer) -> String? {
  let value = m_float_buffer__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_float_buffer__wrap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/FloatBuffer", b"wrap", b"([F)Ljava/nio/FloatBuffer;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/FloatBuffer#wrap(float[])>
pub fn FloatBuffer::wrap(array : @JniRuntime.JFloatArray) -> FloatBuffer? {
  let value = m_float_buffer__wrap.invoke_static_obj_obj(array.as_jobject())
  match value {
    None => None
    Some(obj) => Some(FloatBuffer::from_jobject(obj))
  }
}

///|
let m_float_buffer__wrap_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/FloatBuffer", b"wrap", b"([FII)Ljava/nio/FloatBuffer;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/FloatBuffer#wrap(float[],%20int,%20int)>
pub fn FloatBuffer::wrap_int_int(
  array : @JniRuntime.JFloatArray,
  offset : Int32,
  length : Int32,
) -> FloatBuffer? {
  let args = m_float_buffer__wrap_int_int.borrow_args(3)
  let held0 = array.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  args.set_i32(2, length)
  let value = m_float_buffer__wrap_int_int.invoke_static_obj(args)
  m_float_buffer__wrap_int_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(FloatBuffer::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] FloatBuffer::cast(obj : T) -> FloatBuffer? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/Buffer#capacity()>
pub fn FloatBuffer::capacity(self : FloatBuffer) -> Int32 {
  self.as_buffer().capacity()
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/Buffer#position()>
pub fn FloatBuffer::position(self : FloatBuffer) -> Int32 {
  self.as_buffer().position()
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/Buffer#limit()>
pub fn FloatBuffer::limit(self : FloatBuffer) -> Int32 {
  self.as_buffer().limit()
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/Buffer#remaining()>
pub fn FloatBuffer::remaining(self : FloatBuffer) -> Int32 {
  self.as_buffer().remaining()
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/Buffer#hasRemaining()>
pub fn FloatBuffer::has_remaining(self : FloatBuffer) -> Bool {
  self.as_buffer().has_remaining()
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/Buffer#isReadOnly()>
pub fn FloatBuffer::is_read_only(self : FloatBuffer) -> Bool {
  self.as_buffer().is_read_only()
}
