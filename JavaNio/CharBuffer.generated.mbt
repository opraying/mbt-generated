///|
/// signature: Ljava/nio/Buffer;Ljava/lang/Comparable<Ljava/nio/CharBuffer;>;Ljava/lang/Appendable;Ljava/lang/CharSequence;Ljava/lang/Readable;
/// Docs: <https://developer.android.com/reference/java/nio/CharBuffer>
/// java: java.nio.CharBuffer
pub struct CharBuffer(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CharBuffer with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CharBuffer with fn from_jobject(obj) {
  CharBuffer(obj)
}

///|
pub impl @JniRuntime.JavaObject for CharBuffer with fn static_class_name() {
  Some(b"java/nio/CharBuffer")
}

///|
pub impl Eq for CharBuffer with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CharBuffer with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CharBuffer with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CharBuffer with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CharBuffer with Eq::{equal, not_equal}

///|
pub extend CharBuffer with Hash::{hash_combine, hash}

///|
pub extend CharBuffer with Show::{output, to_string}

///|
pub impl @debug.Debug for CharBuffer with fn to_repr(self) {
  @debug.Repr::opaque_("CharBuffer", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend CharBuffer with @debug.Debug::{to_repr}

///|
pub(open) trait IsCharBuffer {
  fn as_char_buffer(Self) -> CharBuffer
}

///|
pub impl IsCharBuffer for CharBuffer with fn as_char_buffer(self) {
  self
}

///|
pub extend CharBuffer with IsCharBuffer::{as_char_buffer}

///|
pub impl @JavaLang.IsAppendable for CharBuffer with fn as_appendable(self) {
  @JavaLang.Appendable::from_jobject(self.0)
}

///|
pub extend CharBuffer with @JavaLang.IsAppendable::{as_appendable}

///|
pub impl @JavaLang.IsCharSequence for CharBuffer with fn as_char_sequence(self) {
  @JavaLang.CharSequence::from_jobject(self.0)
}

///|
pub extend CharBuffer with @JavaLang.IsCharSequence::{as_char_sequence}

///|
pub impl @JavaLang.IsComparable for CharBuffer with fn as_comparable(self) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend CharBuffer with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsObject for CharBuffer with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CharBuffer with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsReadable for CharBuffer with fn as_readable(self) {
  @JavaLang.Readable::from_jobject(self.0)
}

///|
pub extend CharBuffer with @JavaLang.IsReadable::{as_readable}

///|
pub impl IsBuffer for CharBuffer with fn as_buffer(self) {
  Buffer::from_jobject(self.0)
}

///|
pub extend CharBuffer with IsBuffer::{as_buffer}

///|
let m_char_buffer__allocate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/CharBuffer", b"allocate", b"(I)Ljava/nio/CharBuffer;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/CharBuffer#allocate(int)>
pub fn CharBuffer::allocate(capacity : Int32) -> CharBuffer? {
  let value = m_char_buffer__allocate.invoke_static_obj_i32(capacity)
  match value {
    None => None
    Some(obj) => Some(CharBuffer::from_jobject(obj))
  }
}

///|
let m_char_buffer__append : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/CharBuffer", b"append", b"(Ljava/lang/CharSequence;)Ljava/nio/CharBuffer;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/CharBuffer#append(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] CharBuffer::append(
  self : CharBuffer,
  csq : T,
) -> CharBuffer? {
  let value = m_char_buffer__append.invoke_obj_obj(
    self.0,
    csq.to_char_sequence(),
  )
  match value {
    None => None
    Some(obj) => Some(CharBuffer::from_jobject(obj))
  }
}

///|
let m_char_buffer__append_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/CharBuffer", b"append", b"(C)Ljava/nio/CharBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/CharBuffer#append(char)>
pub fn CharBuffer::append_char(self : CharBuffer, c : UInt16) -> CharBuffer? {
  let args = m_char_buffer__append_char.borrow_args(1)
  args.set_u16(0, c)
  let value = m_char_buffer__append_char.invoke_obj(self.0, args)
  m_char_buffer__append_char.release_args()
  match value {
    None => None
    Some(obj) => Some(CharBuffer::from_jobject(obj))
  }
}

///|
let m_char_buffer__append_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/CharBuffer", b"append", b"(Ljava/lang/CharSequence;II)Ljava/nio/CharBuffer;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/CharBuffer#append(java.lang.CharSequence,%20int,%20int)>
pub fn[T : @JavaLang.ToCharSequence] CharBuffer::append_int_int(
  self : CharBuffer,
  csq : T,
  start : Int32,
  end : Int32,
) -> CharBuffer? {
  let args = m_char_buffer__append_int_int.borrow_args(3)
  let held0 = csq.to_char_sequence()
  args.set_obj(0, held0)
  args.set_i32(1, start)
  args.set_i32(2, end)
  let value = m_char_buffer__append_int_int.invoke_obj(self.0, args)
  m_char_buffer__append_int_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(CharBuffer::from_jobject(obj))
  }
}

///|
let m_char_buffer__array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/CharBuffer", b"array", b"()[C", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/CharBuffer#array()>
pub fn CharBuffer::array(self : CharBuffer) -> @JniRuntime.JCharArray? {
  let value = m_char_buffer__array.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JCharArray::from_jobject(obj))
  }
}

///|
let m_char_buffer__array_offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/CharBuffer", b"arrayOffset", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/CharBuffer#arrayOffset()>
pub fn CharBuffer::array_offset(self : CharBuffer) -> Int32 {
  let value = m_char_buffer__array_offset.invoke_i32_0(self.0)
  value
}

///|
let m_char_buffer__as_read_only_buffer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/CharBuffer", b"asReadOnlyBuffer", b"()Ljava/nio/CharBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/CharBuffer#asReadOnlyBuffer()>
pub fn CharBuffer::as_read_only_buffer(self : CharBuffer) -> CharBuffer? {
  let value = m_char_buffer__as_read_only_buffer.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(CharBuffer::from_jobject(obj))
  }
}

///|
let m_char_buffer__char_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/CharBuffer", b"charAt", b"(I)C", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/CharBuffer#charAt(int)>
pub fn CharBuffer::char_at(self : CharBuffer, index : Int32) -> UInt16 {
  let value = m_char_buffer__char_at.invoke_char_i32(self.0, index)
  value
}

///|
let m_char_buffer__chars : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/CharBuffer", b"chars", b"()Ljava/util/stream/IntStream;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/CharBuffer#chars()>
pub fn CharBuffer::chars(self : CharBuffer) -> @JavaUtilStream.IntStream? {
  let value = m_char_buffer__chars.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtilStream.IntStream::from_jobject(obj))
  }
}

///|
let m_char_buffer__clear : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/CharBuffer", b"clear", b"()Ljava/nio/Buffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/CharBuffer#clear()>
pub fn CharBuffer::clear(self : CharBuffer) -> Buffer? {
  let value = m_char_buffer__clear.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Buffer::from_jobject(obj))
  }
}

///|
let m_char_buffer__compact : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/CharBuffer", b"compact", b"()Ljava/nio/CharBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/CharBuffer#compact()>
pub fn CharBuffer::compact(self : CharBuffer) -> CharBuffer? {
  let value = m_char_buffer__compact.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(CharBuffer::from_jobject(obj))
  }
}

///|
let m_char_buffer__compare_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/CharBuffer", b"compareTo", b"(Ljava/nio/CharBuffer;)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/CharBuffer#compareTo(java.nio.CharBuffer)>
pub fn[T : IsCharBuffer] CharBuffer::compare_to(
  self : CharBuffer,
  that : T,
) -> Int32 {
  let value = m_char_buffer__compare_to.invoke_i32_obj(
    self.0,
    that.as_char_buffer().as_jobject(),
  )
  value
}

///|
let m_char_buffer__duplicate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/CharBuffer", b"duplicate", b"()Ljava/nio/CharBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/CharBuffer#duplicate()>
pub fn CharBuffer::duplicate(self : CharBuffer) -> CharBuffer? {
  let value = m_char_buffer__duplicate.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(CharBuffer::from_jobject(obj))
  }
}

///|
let m_char_buffer__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/CharBuffer", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/CharBuffer#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] CharBuffer::equals(
  self : CharBuffer,
  ob : T,
) -> Bool {
  let value = m_char_buffer__equals.invoke_bool_obj(
    self.0,
    ob.as_object().as_jobject(),
  )
  value
}

///|
let m_char_buffer__flip : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/CharBuffer", b"flip", b"()Ljava/nio/Buffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/CharBuffer#flip()>
pub fn CharBuffer::flip(self : CharBuffer) -> Buffer? {
  let value = m_char_buffer__flip.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Buffer::from_jobject(obj))
  }
}

///|
let m_char_buffer__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/CharBuffer", b"get", b"()C", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/CharBuffer#get()>
pub fn CharBuffer::get(self : CharBuffer) -> UInt16 {
  let value = m_char_buffer__get.invoke_char_0(self.0)
  value
}

///|
let m_char_buffer__get_array_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/CharBuffer", b"get", b"([C)Ljava/nio/CharBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/CharBuffer#get(char[])>
pub fn CharBuffer::get_array_char(
  self : CharBuffer,
  dst : @JniRuntime.JCharArray,
) -> CharBuffer? {
  let value = m_char_buffer__get_array_char.invoke_obj_obj(
    self.0,
    dst.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(CharBuffer::from_jobject(obj))
  }
}

///|
let m_char_buffer__get_array_char_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/CharBuffer", b"get", b"([CII)Ljava/nio/CharBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/CharBuffer#get(char[],%20int,%20int)>
pub fn CharBuffer::get_array_char_int_int(
  self : CharBuffer,
  dst : @JniRuntime.JCharArray,
  offset : Int32,
  length : Int32,
) -> CharBuffer? {
  let args = m_char_buffer__get_array_char_int_int.borrow_args(3)
  let held0 = dst.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  args.set_i32(2, length)
  let value = m_char_buffer__get_array_char_int_int.invoke_obj(self.0, args)
  m_char_buffer__get_array_char_int_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(CharBuffer::from_jobject(obj))
  }
}

///|
let m_char_buffer__get_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/CharBuffer", b"get", b"(I)C", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/CharBuffer#get(int)>
pub fn CharBuffer::get_int(self : CharBuffer, arg0 : Int32) -> UInt16 {
  let value = m_char_buffer__get_int.invoke_char_i32(self.0, arg0)
  value
}

///|
let m_char_buffer__get_int_array_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/CharBuffer", b"get", b"(I[C)Ljava/nio/CharBuffer;", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/nio/CharBuffer#get(int,%20char[])>
pub fn CharBuffer::get_int_array_char(
  self : CharBuffer,
  index : Int32,
  dst : @JniRuntime.JCharArray,
) -> CharBuffer? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_char_buffer__get_int_array_char.invoke_obj_i32_obj(
    self.0,
    index,
    dst.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(CharBuffer::from_jobject(obj))
  }
}

///|
pub fn CharBuffer::get_int_array_char_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_char_buffer__get_int_array_char_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/CharBuffer", b"get", b"(I[CII)Ljava/nio/CharBuffer;", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/nio/CharBuffer#get(int,%20char[],%20int,%20int)>
pub fn CharBuffer::get_int_array_char_int_int(
  self : CharBuffer,
  index : Int32,
  dst : @JniRuntime.JCharArray,
  offset : Int32,
  length : Int32,
) -> CharBuffer? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_char_buffer__get_int_array_char_int_int.borrow_args(4)
  args.set_i32(0, index)
  let held1 = dst.as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, offset)
  args.set_i32(3, length)
  let value = m_char_buffer__get_int_array_char_int_int.invoke_obj(self.0, args)
  m_char_buffer__get_int_array_char_int_int.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(CharBuffer::from_jobject(obj))
  }
}

///|
pub fn CharBuffer::get_int_array_char_int_int_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_char_buffer__has_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/CharBuffer", b"hasArray", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/CharBuffer#hasArray()>
pub fn CharBuffer::has_array(self : CharBuffer) -> Bool {
  let value = m_char_buffer__has_array.invoke_bool_0(self.0)
  value
}

///|
let m_char_buffer__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/CharBuffer", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/CharBuffer#hashCode()>
pub fn CharBuffer::hash_code(self : CharBuffer) -> Int32 {
  let value = m_char_buffer__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_char_buffer__is_direct : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/CharBuffer", b"isDirect", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/CharBuffer#isDirect()>
pub fn CharBuffer::is_direct(self : CharBuffer) -> Bool {
  let value = m_char_buffer__is_direct.invoke_bool_0(self.0)
  value
}

///|
let m_char_buffer__is_empty : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/CharBuffer", b"isEmpty", b"()Z", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/nio/CharBuffer#isEmpty()>
pub fn CharBuffer::is_empty(
  self : CharBuffer,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_char_buffer__is_empty.invoke_bool_0(self.0)
  value
}

///|
pub fn CharBuffer::is_empty_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_char_buffer__length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/CharBuffer", b"length", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/CharBuffer#length()>
pub fn CharBuffer::length(self : CharBuffer) -> Int32 {
  let value = m_char_buffer__length.invoke_i32_0(self.0)
  value
}

///|
let m_char_buffer__limit_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/CharBuffer", b"limit", b"(I)Ljava/nio/Buffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/CharBuffer#limit(int)>
pub fn CharBuffer::limit_int(self : CharBuffer, new_limit : Int32) -> Buffer? {
  let value = m_char_buffer__limit_int.invoke_obj_i32(self.0, new_limit)
  match value {
    None => None
    Some(obj) => Some(Buffer::from_jobject(obj))
  }
}

///|
let m_char_buffer__mark : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/CharBuffer", b"mark", b"()Ljava/nio/Buffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/CharBuffer#mark()>
pub fn CharBuffer::mark(self : CharBuffer) -> Buffer? {
  let value = m_char_buffer__mark.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Buffer::from_jobject(obj))
  }
}

///|
let m_char_buffer__mismatch : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/CharBuffer", b"mismatch", b"(Ljava/nio/CharBuffer;)I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/nio/CharBuffer#mismatch(java.nio.CharBuffer)>
pub fn[T : IsCharBuffer] CharBuffer::mismatch(
  self : CharBuffer,
  that : T,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_char_buffer__mismatch.invoke_i32_obj(
    self.0,
    that.as_char_buffer().as_jobject(),
  )
  value
}

///|
pub fn CharBuffer::mismatch_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_char_buffer__order : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/CharBuffer", b"order", b"()Ljava/nio/ByteOrder;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/CharBuffer#order()>
pub fn CharBuffer::order(self : CharBuffer) -> ByteOrder? {
  let value = m_char_buffer__order.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ByteOrder::from_jobject(obj))
  }
}

///|
let m_char_buffer__position_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/CharBuffer", b"position", b"(I)Ljava/nio/Buffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/CharBuffer#position(int)>
pub fn CharBuffer::position_int(
  self : CharBuffer,
  new_position : Int32,
) -> Buffer? {
  let value = m_char_buffer__position_int.invoke_obj_i32(self.0, new_position)
  match value {
    None => None
    Some(obj) => Some(Buffer::from_jobject(obj))
  }
}

///|
let m_char_buffer__put : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/CharBuffer", b"put", b"(Ljava/lang/String;)Ljava/nio/CharBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/CharBuffer#put(java.lang.String)>
pub fn CharBuffer::put(self : CharBuffer, src : String) -> CharBuffer? {
  let args = m_char_buffer__put.borrow_args(1)
  args.set_string(0, src)
  let value = m_char_buffer__put.invoke_obj(self.0, args)
  args.drop_locals()
  m_char_buffer__put.release_args()
  match value {
    None => None
    Some(obj) => Some(CharBuffer::from_jobject(obj))
  }
}

///|
let m_char_buffer__put_array_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/CharBuffer", b"put", b"([C)Ljava/nio/CharBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/CharBuffer#put(char[])>
pub fn CharBuffer::put_array_char(
  self : CharBuffer,
  src : @JniRuntime.JCharArray,
) -> CharBuffer? {
  let value = m_char_buffer__put_array_char.invoke_obj_obj(
    self.0,
    src.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(CharBuffer::from_jobject(obj))
  }
}

///|
let m_char_buffer__put_array_char_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/CharBuffer", b"put", b"([CII)Ljava/nio/CharBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/CharBuffer#put(char[],%20int,%20int)>
pub fn CharBuffer::put_array_char_int_int(
  self : CharBuffer,
  src : @JniRuntime.JCharArray,
  offset : Int32,
  length : Int32,
) -> CharBuffer? {
  let args = m_char_buffer__put_array_char_int_int.borrow_args(3)
  let held0 = src.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  args.set_i32(2, length)
  let value = m_char_buffer__put_array_char_int_int.invoke_obj(self.0, args)
  m_char_buffer__put_array_char_int_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(CharBuffer::from_jobject(obj))
  }
}

///|
let m_char_buffer__put_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/CharBuffer", b"put", b"(C)Ljava/nio/CharBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/CharBuffer#put(char)>
pub fn CharBuffer::put_char(self : CharBuffer, arg0 : UInt16) -> CharBuffer? {
  let args = m_char_buffer__put_char.borrow_args(1)
  args.set_u16(0, arg0)
  let value = m_char_buffer__put_char.invoke_obj(self.0, args)
  m_char_buffer__put_char.release_args()
  match value {
    None => None
    Some(obj) => Some(CharBuffer::from_jobject(obj))
  }
}

///|
let m_char_buffer__put_char_buffer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/CharBuffer", b"put", b"(Ljava/nio/CharBuffer;)Ljava/nio/CharBuffer;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/CharBuffer#put(java.nio.CharBuffer)>
pub fn[T : IsCharBuffer] CharBuffer::put_char_buffer(
  self : CharBuffer,
  src : T,
) -> CharBuffer? {
  let value = m_char_buffer__put_char_buffer.invoke_obj_obj(
    self.0,
    src.as_char_buffer().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(CharBuffer::from_jobject(obj))
  }
}

///|
let m_char_buffer__put_int_array_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/CharBuffer", b"put", b"(I[C)Ljava/nio/CharBuffer;", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/nio/CharBuffer#put(int,%20char[])>
pub fn CharBuffer::put_int_array_char(
  self : CharBuffer,
  index : Int32,
  src : @JniRuntime.JCharArray,
) -> CharBuffer? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_char_buffer__put_int_array_char.invoke_obj_i32_obj(
    self.0,
    index,
    src.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(CharBuffer::from_jobject(obj))
  }
}

///|
pub fn CharBuffer::put_int_array_char_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_char_buffer__put_int_array_char_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/CharBuffer", b"put", b"(I[CII)Ljava/nio/CharBuffer;", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/nio/CharBuffer#put(int,%20char[],%20int,%20int)>
pub fn CharBuffer::put_int_array_char_int_int(
  self : CharBuffer,
  index : Int32,
  src : @JniRuntime.JCharArray,
  offset : Int32,
  length : Int32,
) -> CharBuffer? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_char_buffer__put_int_array_char_int_int.borrow_args(4)
  args.set_i32(0, index)
  let held1 = src.as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, offset)
  args.set_i32(3, length)
  let value = m_char_buffer__put_int_array_char_int_int.invoke_obj(self.0, args)
  m_char_buffer__put_int_array_char_int_int.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(CharBuffer::from_jobject(obj))
  }
}

///|
pub fn CharBuffer::put_int_array_char_int_int_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_char_buffer__put_int_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/CharBuffer", b"put", b"(IC)Ljava/nio/CharBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/CharBuffer#put(int,%20char)>
pub fn CharBuffer::put_int_char(
  self : CharBuffer,
  arg0 : Int32,
  arg1 : UInt16,
) -> CharBuffer? {
  let args = m_char_buffer__put_int_char.borrow_args(2)
  args.set_i32(0, arg0)
  args.set_u16(1, arg1)
  let value = m_char_buffer__put_int_char.invoke_obj(self.0, args)
  m_char_buffer__put_int_char.release_args()
  match value {
    None => None
    Some(obj) => Some(CharBuffer::from_jobject(obj))
  }
}

///|
let m_char_buffer__put_int_char_buffer_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/CharBuffer", b"put", b"(ILjava/nio/CharBuffer;II)Ljava/nio/CharBuffer;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/nio/CharBuffer#put(int,%20java.nio.CharBuffer,%20int,%20int)>
pub fn[T : IsCharBuffer] CharBuffer::put_int_char_buffer_int_int(
  self : CharBuffer,
  index : Int32,
  src : T,
  offset : Int32,
  length : Int32,
) -> CharBuffer? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_char_buffer__put_int_char_buffer_int_int.borrow_args(4)
  args.set_i32(0, index)
  let held1 = src.as_char_buffer().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, offset)
  args.set_i32(3, length)
  let value = m_char_buffer__put_int_char_buffer_int_int.invoke_obj(
    self.0,
    args,
  )
  m_char_buffer__put_int_char_buffer_int_int.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(CharBuffer::from_jobject(obj))
  }
}

///|
pub fn CharBuffer::put_int_char_buffer_int_int_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_char_buffer__put_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/CharBuffer", b"put", b"(Ljava/lang/String;II)Ljava/nio/CharBuffer;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/CharBuffer#put(java.lang.String,%20int,%20int)>
pub fn CharBuffer::put_int_int(
  self : CharBuffer,
  src : String,
  start : Int32,
  end : Int32,
) -> CharBuffer? {
  let args = m_char_buffer__put_int_int.borrow_args(3)
  args.set_string(0, src)
  args.set_i32(1, start)
  args.set_i32(2, end)
  let value = m_char_buffer__put_int_int.invoke_obj(self.0, args)
  args.drop_locals()
  m_char_buffer__put_int_int.release_args()
  match value {
    None => None
    Some(obj) => Some(CharBuffer::from_jobject(obj))
  }
}

///|
let m_char_buffer__read : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/CharBuffer", b"read", b"(Ljava/nio/CharBuffer;)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/CharBuffer#read(java.nio.CharBuffer)>
pub fn[T : IsCharBuffer] CharBuffer::read(
  self : CharBuffer,
  target : T,
) -> Int32 raise @JniRuntime.JniError {
  let value = m_char_buffer__read.invoke_i32_obj(
    self.0,
    target.as_char_buffer().as_jobject(),
  )
  @JniRuntime.check_jni()
  value
}

///|
let m_char_buffer__reset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/CharBuffer", b"reset", b"()Ljava/nio/Buffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/CharBuffer#reset()>
pub fn CharBuffer::reset(self : CharBuffer) -> Buffer? {
  let value = m_char_buffer__reset.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Buffer::from_jobject(obj))
  }
}

///|
let m_char_buffer__rewind : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/CharBuffer", b"rewind", b"()Ljava/nio/Buffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/CharBuffer#rewind()>
pub fn CharBuffer::rewind(self : CharBuffer) -> Buffer? {
  let value = m_char_buffer__rewind.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Buffer::from_jobject(obj))
  }
}

///|
let m_char_buffer__slice : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/CharBuffer", b"slice", b"()Ljava/nio/CharBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/CharBuffer#slice()>
pub fn CharBuffer::slice(self : CharBuffer) -> CharBuffer? {
  let value = m_char_buffer__slice.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(CharBuffer::from_jobject(obj))
  }
}

///|
let m_char_buffer__slice_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/CharBuffer", b"slice", b"(II)Ljava/nio/CharBuffer;", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/nio/CharBuffer#slice(int,%20int)>
pub fn CharBuffer::slice_int_int(
  self : CharBuffer,
  arg0 : Int32,
  arg1 : Int32,
) -> CharBuffer? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_char_buffer__slice_int_int.invoke_obj_i32_i32(
    self.0,
    arg0,
    arg1,
  )
  match value {
    None => None
    Some(obj) => Some(CharBuffer::from_jobject(obj))
  }
}

///|
pub fn CharBuffer::slice_int_int_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_char_buffer__sub_sequence : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/CharBuffer", b"subSequence", b"(II)Ljava/nio/CharBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/CharBuffer#subSequence(int,%20int)>
pub fn CharBuffer::sub_sequence(
  self : CharBuffer,
  arg0 : Int32,
  arg1 : Int32,
) -> CharBuffer? {
  let value = m_char_buffer__sub_sequence.invoke_obj_i32_i32(self.0, arg0, arg1)
  match value {
    None => None
    Some(obj) => Some(CharBuffer::from_jobject(obj))
  }
}

///|
let m_char_buffer__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/CharBuffer", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/CharBuffer#toString()>
pub fn CharBuffer::to_string_(self : CharBuffer) -> String? {
  let value = m_char_buffer__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_char_buffer__wrap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/CharBuffer", b"wrap", b"(Ljava/lang/CharSequence;)Ljava/nio/CharBuffer;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/CharBuffer#wrap(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] CharBuffer::wrap(csq : T) -> CharBuffer? {
  let value = m_char_buffer__wrap.invoke_static_obj_obj(csq.to_char_sequence())
  match value {
    None => None
    Some(obj) => Some(CharBuffer::from_jobject(obj))
  }
}

///|
let m_char_buffer__wrap_array_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/CharBuffer", b"wrap", b"([C)Ljava/nio/CharBuffer;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/CharBuffer#wrap(char[])>
pub fn CharBuffer::wrap_array_char(
  array : @JniRuntime.JCharArray,
) -> CharBuffer? {
  let value = m_char_buffer__wrap_array_char.invoke_static_obj_obj(
    array.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(CharBuffer::from_jobject(obj))
  }
}

///|
let m_char_buffer__wrap_array_char_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/CharBuffer", b"wrap", b"([CII)Ljava/nio/CharBuffer;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/CharBuffer#wrap(char[],%20int,%20int)>
pub fn CharBuffer::wrap_array_char_int_int(
  array : @JniRuntime.JCharArray,
  offset : Int32,
  length : Int32,
) -> CharBuffer? {
  let args = m_char_buffer__wrap_array_char_int_int.borrow_args(3)
  let held0 = array.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  args.set_i32(2, length)
  let value = m_char_buffer__wrap_array_char_int_int.invoke_static_obj(args)
  m_char_buffer__wrap_array_char_int_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(CharBuffer::from_jobject(obj))
  }
}

///|
let m_char_buffer__wrap_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/CharBuffer", b"wrap", b"(Ljava/lang/CharSequence;II)Ljava/nio/CharBuffer;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/CharBuffer#wrap(java.lang.CharSequence,%20int,%20int)>
pub fn[T : @JavaLang.ToCharSequence] CharBuffer::wrap_int_int(
  csq : T,
  start : Int32,
  end : Int32,
) -> CharBuffer? {
  let args = m_char_buffer__wrap_int_int.borrow_args(3)
  let held0 = csq.to_char_sequence()
  args.set_obj(0, held0)
  args.set_i32(1, start)
  args.set_i32(2, end)
  let value = m_char_buffer__wrap_int_int.invoke_static_obj(args)
  m_char_buffer__wrap_int_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(CharBuffer::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] CharBuffer::cast(obj : T) -> CharBuffer? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/Buffer#capacity()>
pub fn CharBuffer::capacity(self : CharBuffer) -> Int32 {
  self.as_buffer().capacity()
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/Buffer#position()>
pub fn CharBuffer::position(self : CharBuffer) -> Int32 {
  self.as_buffer().position()
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/Buffer#limit()>
pub fn CharBuffer::limit(self : CharBuffer) -> Int32 {
  self.as_buffer().limit()
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/Buffer#remaining()>
pub fn CharBuffer::remaining(self : CharBuffer) -> Int32 {
  self.as_buffer().remaining()
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/Buffer#hasRemaining()>
pub fn CharBuffer::has_remaining(self : CharBuffer) -> Bool {
  self.as_buffer().has_remaining()
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/Buffer#isReadOnly()>
pub fn CharBuffer::is_read_only(self : CharBuffer) -> Bool {
  self.as_buffer().is_read_only()
}

///|
/// Returns a stream of code point values from this sequence.
/// Docs: <https://developer.android.com/reference/java/lang/CharSequence#codePoints()>
pub fn CharBuffer::code_points(self : CharBuffer) -> @JavaUtilStream.IntStream {
  self.as_char_sequence().code_points()
}
