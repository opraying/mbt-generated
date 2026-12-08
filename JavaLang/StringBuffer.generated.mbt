///|
/// A thread-safe, mutable sequence of characters.
/// signature: Ljava/lang/Object;Ljava/lang/Appendable;Ljava/lang/CharSequence;Ljava/io/Serializable;Ljava/lang/Comparable<Ljava/lang/StringBuffer;>;
/// Docs: <https://developer.android.com/reference/java/lang/StringBuffer>
/// java: java.lang.StringBuffer
pub struct StringBuffer(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for StringBuffer with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for StringBuffer with fn from_jobject(obj) {
  StringBuffer(obj)
}

///|
pub impl @JniRuntime.JavaObject for StringBuffer with fn static_class_name() {
  Some(b"java/lang/StringBuffer")
}

///|
pub impl Eq for StringBuffer with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for StringBuffer with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for StringBuffer with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend StringBuffer with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend StringBuffer with Eq::{equal, not_equal}

///|
pub extend StringBuffer with Hash::{hash_combine, hash}

///|
pub extend StringBuffer with Show::{output, to_string}

///|
pub impl @debug.Debug for StringBuffer with fn to_repr(self) {
  @debug.Repr::opaque_("StringBuffer", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend StringBuffer with @debug.Debug::{to_repr}

///|
pub(open) trait IsStringBuffer {
  fn as_string_buffer(Self) -> StringBuffer
}

///|
pub impl IsStringBuffer for StringBuffer with fn as_string_buffer(self) {
  self
}

///|
pub extend StringBuffer with IsStringBuffer::{as_string_buffer}

///|
pub fn StringBuffer::as_serializable(
  self : StringBuffer,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl IsAppendable for StringBuffer with fn as_appendable(self) {
  Appendable::from_jobject(self.0)
}

///|
pub extend StringBuffer with IsAppendable::{as_appendable}

///|
pub impl IsCharSequence for StringBuffer with fn as_char_sequence(self) {
  CharSequence::from_jobject(self.0)
}

///|
pub extend StringBuffer with IsCharSequence::{as_char_sequence}

///|
pub impl IsComparable for StringBuffer with fn as_comparable(self) {
  Comparable::from_jobject(self.0)
}

///|
pub extend StringBuffer with IsComparable::{as_comparable}

///|
pub impl IsObject for StringBuffer with fn as_object(self) {
  Object::from_jobject(self.0)
}

///|
pub extend StringBuffer with IsObject::{as_object}

///|
let m_string_buffer__append : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuffer", b"append", b"(Ljava/lang/CharSequence;)Ljava/lang/StringBuffer;",
  false,
)

///|
/// Appends the specified `CharSequence` to this sequence.
/// Docs: <https://developer.android.com/reference/java/lang/StringBuffer#append(java.lang.CharSequence)>
pub fn[T : ToCharSequence] StringBuffer::append(
  self : StringBuffer,
  s : T,
) -> StringBuffer {
  let value = m_string_buffer__append.invoke_obj_obj(
    self.0,
    s.to_char_sequence(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      StringBuffer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StringBuffer::from_jobject(obj)
  }
}

///|
let m_string_buffer__append_array_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuffer", b"append", b"([C)Ljava/lang/StringBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuffer#append(char[])>
pub fn StringBuffer::append_array_char(
  self : StringBuffer,
  str : @JniRuntime.JCharArray,
) -> StringBuffer {
  let value = m_string_buffer__append_array_char.invoke_obj_obj(
    self.0,
    str.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      StringBuffer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StringBuffer::from_jobject(obj)
  }
}

///|
let m_string_buffer__append_array_char_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuffer", b"append", b"([CII)Ljava/lang/StringBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuffer#append(char[],%20int,%20int)>
pub fn StringBuffer::append_array_char_int_int(
  self : StringBuffer,
  str : @JniRuntime.JCharArray,
  offset : Int32,
  len : Int32,
) -> StringBuffer {
  let args = m_string_buffer__append_array_char_int_int.borrow_args(3)
  let held0 = str.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  args.set_i32(2, len)
  let value = m_string_buffer__append_array_char_int_int.invoke_obj(
    self.0,
    args,
  )
  m_string_buffer__append_array_char_int_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      StringBuffer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StringBuffer::from_jobject(obj)
  }
}

///|
let m_string_buffer__append_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuffer", b"append", b"(Z)Ljava/lang/StringBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuffer#append(boolean)>
pub fn StringBuffer::append_bool(self : StringBuffer, b : Bool) -> StringBuffer {
  let args = m_string_buffer__append_bool.borrow_args(1)
  args.set_bool(0, b)
  let value = m_string_buffer__append_bool.invoke_obj(self.0, args)
  m_string_buffer__append_bool.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      StringBuffer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StringBuffer::from_jobject(obj)
  }
}

///|
let m_string_buffer__append_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuffer", b"append", b"(C)Ljava/lang/StringBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuffer#append(char)>
pub fn StringBuffer::append_char(
  self : StringBuffer,
  c : UInt16,
) -> StringBuffer {
  let args = m_string_buffer__append_char.borrow_args(1)
  args.set_u16(0, c)
  let value = m_string_buffer__append_char.invoke_obj(self.0, args)
  m_string_buffer__append_char.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      StringBuffer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StringBuffer::from_jobject(obj)
  }
}

///|
let m_string_buffer__append_code_point : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuffer", b"appendCodePoint", b"(I)Ljava/lang/StringBuffer;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuffer#appendCodePoint(int)>
pub fn StringBuffer::append_code_point(
  self : StringBuffer,
  code_point : Int32,
) -> StringBuffer {
  let value = m_string_buffer__append_code_point.invoke_obj_i32(
    self.0,
    code_point,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      StringBuffer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StringBuffer::from_jobject(obj)
  }
}

///|
let m_string_buffer__append_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuffer", b"append", b"(D)Ljava/lang/StringBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuffer#append(double)>
pub fn StringBuffer::append_double(
  self : StringBuffer,
  d : Double,
) -> StringBuffer {
  let args = m_string_buffer__append_double.borrow_args(1)
  args.set_f64(0, d)
  let value = m_string_buffer__append_double.invoke_obj(self.0, args)
  m_string_buffer__append_double.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      StringBuffer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StringBuffer::from_jobject(obj)
  }
}

///|
let m_string_buffer__append_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuffer", b"append", b"(F)Ljava/lang/StringBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuffer#append(float)>
pub fn StringBuffer::append_float(
  self : StringBuffer,
  f : Float,
) -> StringBuffer {
  let args = m_string_buffer__append_float.borrow_args(1)
  args.set_f32(0, f)
  let value = m_string_buffer__append_float.invoke_obj(self.0, args)
  m_string_buffer__append_float.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      StringBuffer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StringBuffer::from_jobject(obj)
  }
}

///|
let m_string_buffer__append_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuffer", b"append", b"(I)Ljava/lang/StringBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuffer#append(int)>
pub fn StringBuffer::append_int(self : StringBuffer, i : Int32) -> StringBuffer {
  let value = m_string_buffer__append_int.invoke_obj_i32(self.0, i)
  match value {
    None => {
      @JniRuntime.abort_null()
      StringBuffer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StringBuffer::from_jobject(obj)
  }
}

///|
let m_string_buffer__append_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuffer", b"append", b"(Ljava/lang/CharSequence;II)Ljava/lang/StringBuffer;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuffer#append(java.lang.CharSequence,%20int,%20int)>
pub fn[T : ToCharSequence] StringBuffer::append_int_int(
  self : StringBuffer,
  s : T,
  start : Int32,
  end : Int32,
) -> StringBuffer {
  let args = m_string_buffer__append_int_int.borrow_args(3)
  let held0 = s.to_char_sequence()
  args.set_obj(0, held0)
  args.set_i32(1, start)
  args.set_i32(2, end)
  let value = m_string_buffer__append_int_int.invoke_obj(self.0, args)
  m_string_buffer__append_int_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      StringBuffer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StringBuffer::from_jobject(obj)
  }
}

///|
let m_string_buffer__append_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuffer", b"append", b"(J)Ljava/lang/StringBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuffer#append(long)>
pub fn StringBuffer::append_long(
  self : StringBuffer,
  lng : Int64,
) -> StringBuffer {
  let value = m_string_buffer__append_long.invoke_obj_i64(self.0, lng)
  match value {
    None => {
      @JniRuntime.abort_null()
      StringBuffer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StringBuffer::from_jobject(obj)
  }
}

///|
let m_string_buffer__append_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuffer", b"append", b"(Ljava/lang/Object;)Ljava/lang/StringBuffer;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuffer#append(java.lang.Object)>
pub fn[T : IsObject] StringBuffer::append_object(
  self : StringBuffer,
  obj : T?,
) -> StringBuffer {
  let held0 = match obj {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_string_buffer__append_object.invoke_obj_obj(self.0, held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      StringBuffer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StringBuffer::from_jobject(obj)
  }
}

///|
let m_string_buffer__append_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuffer", b"append", b"(Ljava/lang/String;)Ljava/lang/StringBuffer;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuffer#append(java.lang.String)>
pub fn StringBuffer::append_string(
  self : StringBuffer,
  str : String?,
) -> StringBuffer {
  let args = m_string_buffer__append_string.borrow_args(1)
  args.set_string_opt(0, str)
  let value = m_string_buffer__append_string.invoke_obj(self.0, args)
  args.drop_locals()
  m_string_buffer__append_string.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      StringBuffer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StringBuffer::from_jobject(obj)
  }
}

///|
let m_string_buffer__append_string_buffer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuffer", b"append", b"(Ljava/lang/StringBuffer;)Ljava/lang/StringBuffer;",
  false,
)

///|
/// Appends the specified `StringBuffer` to this sequence.
/// Docs: <https://developer.android.com/reference/java/lang/StringBuffer#append(java.lang.StringBuffer)>
pub fn[T : IsStringBuffer] StringBuffer::append_string_buffer(
  self : StringBuffer,
  sb : T?,
) -> StringBuffer {
  let held0 = match sb {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_string_buffer().as_jobject()
  }
  let value = m_string_buffer__append_string_buffer.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      StringBuffer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StringBuffer::from_jobject(obj)
  }
}

///|
let m_string_buffer__capacity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuffer", b"capacity", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuffer#capacity()>
pub fn StringBuffer::capacity(self : StringBuffer) -> Int32 {
  let value = m_string_buffer__capacity.invoke_i32_0(self.0)
  value
}

///|
let m_string_buffer__char_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuffer", b"charAt", b"(I)C", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuffer#charAt(int)>
pub fn StringBuffer::char_at(self : StringBuffer, index : Int32) -> UInt16 {
  let value = m_string_buffer__char_at.invoke_char_i32(self.0, index)
  value
}

///|
let m_string_buffer__chars : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuffer", b"chars", b"()Ljava/util/stream/IntStream;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuffer#chars()>
pub fn StringBuffer::chars(self : StringBuffer) -> @JavaUtilStream.IntStream {
  let value = m_string_buffer__chars.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtilStream.IntStream::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtilStream.IntStream::from_jobject(obj)
  }
}

///|
let m_string_buffer__code_point_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuffer", b"codePointAt", b"(I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuffer#codePointAt(int)>
pub fn StringBuffer::code_point_at(self : StringBuffer, index : Int32) -> Int32 {
  let value = m_string_buffer__code_point_at.invoke_i32_i32(self.0, index)
  value
}

///|
let m_string_buffer__code_point_before : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuffer", b"codePointBefore", b"(I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuffer#codePointBefore(int)>
pub fn StringBuffer::code_point_before(
  self : StringBuffer,
  index : Int32,
) -> Int32 {
  let value = m_string_buffer__code_point_before.invoke_i32_i32(self.0, index)
  value
}

///|
let m_string_buffer__code_point_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuffer", b"codePointCount", b"(II)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuffer#codePointCount(int,%20int)>
pub fn StringBuffer::code_point_count(
  self : StringBuffer,
  begin_index : Int32,
  end_index : Int32,
) -> Int32 {
  let value = m_string_buffer__code_point_count.invoke_i32_i32_i32(
    self.0,
    begin_index,
    end_index,
  )
  value
}

///|
let m_string_buffer__code_points : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuffer", b"codePoints", b"()Ljava/util/stream/IntStream;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuffer#codePoints()>
pub fn StringBuffer::code_points(
  self : StringBuffer,
) -> @JavaUtilStream.IntStream {
  let value = m_string_buffer__code_points.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtilStream.IntStream::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtilStream.IntStream::from_jobject(obj)
  }
}

///|
let m_string_buffer__compare_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuffer", b"compareTo", b"(Ljava/lang/StringBuffer;)I", false,
)

///|
/// Compares two `StringBuffer` instances lexicographically.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/StringBuffer#compareTo(java.lang.StringBuffer)>
pub fn[T : IsStringBuffer] StringBuffer::compare_to(
  self : StringBuffer,
  another : T,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_string_buffer__compare_to.invoke_i32_obj(
    self.0,
    another.as_string_buffer().as_jobject(),
  )
  value
}

///|
pub fn StringBuffer::compare_to_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_string_buffer__delete : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuffer", b"delete", b"(II)Ljava/lang/StringBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuffer#delete(int,%20int)>
pub fn StringBuffer::delete(
  self : StringBuffer,
  start : Int32,
  end : Int32,
) -> StringBuffer {
  let value = m_string_buffer__delete.invoke_obj_i32_i32(self.0, start, end)
  match value {
    None => {
      @JniRuntime.abort_null()
      StringBuffer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StringBuffer::from_jobject(obj)
  }
}

///|
let m_string_buffer__delete_char_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuffer", b"deleteCharAt", b"(I)Ljava/lang/StringBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuffer#deleteCharAt(int)>
pub fn StringBuffer::delete_char_at(
  self : StringBuffer,
  index : Int32,
) -> StringBuffer {
  let value = m_string_buffer__delete_char_at.invoke_obj_i32(self.0, index)
  match value {
    None => {
      @JniRuntime.abort_null()
      StringBuffer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StringBuffer::from_jobject(obj)
  }
}

///|
let m_string_buffer__ensure_capacity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuffer", b"ensureCapacity", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuffer#ensureCapacity(int)>
pub fn StringBuffer::ensure_capacity(
  self : StringBuffer,
  minimum_capacity : Int32,
) -> Unit {
  m_string_buffer__ensure_capacity.invoke_void_i32(self.0, minimum_capacity)
}

///|
let m_string_buffer__get_chars : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuffer", b"getChars", b"(II[CI)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuffer#getChars(int,%20int,%20char[],%20int)>
pub fn StringBuffer::get_chars(
  self : StringBuffer,
  src_begin : Int32,
  src_end : Int32,
  dst : @JniRuntime.JCharArray,
  dst_begin : Int32,
) -> Unit {
  let args = m_string_buffer__get_chars.borrow_args(4)
  args.set_i32(0, src_begin)
  args.set_i32(1, src_end)
  let held2 = dst.as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, dst_begin)
  m_string_buffer__get_chars.invoke_void(self.0, args)
  m_string_buffer__get_chars.release_args()
  @JniRuntime.keepalive(held2)
}

///|
let m_string_buffer__index_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuffer", b"indexOf", b"(Ljava/lang/String;)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuffer#indexOf(java.lang.String)>
pub fn StringBuffer::index_of(self : StringBuffer, str : String) -> Int32 {
  let args = m_string_buffer__index_of.borrow_args(1)
  args.set_string(0, str)
  let value = m_string_buffer__index_of.invoke_i32(self.0, args)
  args.drop_locals()
  m_string_buffer__index_of.release_args()
  value
}

///|
let m_string_buffer__index_of_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuffer", b"indexOf", b"(Ljava/lang/String;I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuffer#indexOf(java.lang.String,%20int)>
pub fn StringBuffer::index_of_int(
  self : StringBuffer,
  str : String,
  from_index : Int32,
) -> Int32 {
  let args = m_string_buffer__index_of_int.borrow_args(2)
  args.set_string(0, str)
  args.set_i32(1, from_index)
  let value = m_string_buffer__index_of_int.invoke_i32(self.0, args)
  args.drop_locals()
  m_string_buffer__index_of_int.release_args()
  value
}

///|
let m_string_buffer__insert : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuffer", b"insert", b"(ILjava/lang/CharSequence;)Ljava/lang/StringBuffer;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuffer#insert(int,%20java.lang.CharSequence)>
pub fn[T : ToCharSequence] StringBuffer::insert(
  self : StringBuffer,
  dst_offset : Int32,
  s : T,
) -> StringBuffer {
  let value = m_string_buffer__insert.invoke_obj_i32_obj(
    self.0,
    dst_offset,
    s.to_char_sequence(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      StringBuffer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StringBuffer::from_jobject(obj)
  }
}

///|
let m_string_buffer__insert_array_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuffer", b"insert", b"(I[C)Ljava/lang/StringBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuffer#insert(int,%20char[])>
pub fn StringBuffer::insert_array_char(
  self : StringBuffer,
  offset : Int32,
  str : @JniRuntime.JCharArray,
) -> StringBuffer {
  let value = m_string_buffer__insert_array_char.invoke_obj_i32_obj(
    self.0,
    offset,
    str.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      StringBuffer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StringBuffer::from_jobject(obj)
  }
}

///|
let m_string_buffer__insert_array_char_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuffer", b"insert", b"(I[CII)Ljava/lang/StringBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuffer#insert(int,%20char[],%20int,%20int)>
pub fn StringBuffer::insert_array_char_int_int(
  self : StringBuffer,
  index : Int32,
  str : @JniRuntime.JCharArray,
  offset : Int32,
  len : Int32,
) -> StringBuffer {
  let args = m_string_buffer__insert_array_char_int_int.borrow_args(4)
  args.set_i32(0, index)
  let held1 = str.as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, offset)
  args.set_i32(3, len)
  let value = m_string_buffer__insert_array_char_int_int.invoke_obj(
    self.0,
    args,
  )
  m_string_buffer__insert_array_char_int_int.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      StringBuffer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StringBuffer::from_jobject(obj)
  }
}

///|
let m_string_buffer__insert_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuffer", b"insert", b"(IZ)Ljava/lang/StringBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuffer#insert(int,%20boolean)>
pub fn StringBuffer::insert_bool(
  self : StringBuffer,
  offset : Int32,
  b : Bool,
) -> StringBuffer {
  let args = m_string_buffer__insert_bool.borrow_args(2)
  args.set_i32(0, offset)
  args.set_bool(1, b)
  let value = m_string_buffer__insert_bool.invoke_obj(self.0, args)
  m_string_buffer__insert_bool.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      StringBuffer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StringBuffer::from_jobject(obj)
  }
}

///|
let m_string_buffer__insert_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuffer", b"insert", b"(IC)Ljava/lang/StringBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuffer#insert(int,%20char)>
pub fn StringBuffer::insert_char(
  self : StringBuffer,
  offset : Int32,
  c : UInt16,
) -> StringBuffer {
  let args = m_string_buffer__insert_char.borrow_args(2)
  args.set_i32(0, offset)
  args.set_u16(1, c)
  let value = m_string_buffer__insert_char.invoke_obj(self.0, args)
  m_string_buffer__insert_char.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      StringBuffer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StringBuffer::from_jobject(obj)
  }
}

///|
let m_string_buffer__insert_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuffer", b"insert", b"(ID)Ljava/lang/StringBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuffer#insert(int,%20double)>
pub fn StringBuffer::insert_double(
  self : StringBuffer,
  offset : Int32,
  d : Double,
) -> StringBuffer {
  let args = m_string_buffer__insert_double.borrow_args(2)
  args.set_i32(0, offset)
  args.set_f64(1, d)
  let value = m_string_buffer__insert_double.invoke_obj(self.0, args)
  m_string_buffer__insert_double.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      StringBuffer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StringBuffer::from_jobject(obj)
  }
}

///|
let m_string_buffer__insert_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuffer", b"insert", b"(IF)Ljava/lang/StringBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuffer#insert(int,%20float)>
pub fn StringBuffer::insert_float(
  self : StringBuffer,
  offset : Int32,
  f : Float,
) -> StringBuffer {
  let args = m_string_buffer__insert_float.borrow_args(2)
  args.set_i32(0, offset)
  args.set_f32(1, f)
  let value = m_string_buffer__insert_float.invoke_obj(self.0, args)
  m_string_buffer__insert_float.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      StringBuffer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StringBuffer::from_jobject(obj)
  }
}

///|
let m_string_buffer__insert_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuffer", b"insert", b"(II)Ljava/lang/StringBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuffer#insert(int,%20int)>
pub fn StringBuffer::insert_int(
  self : StringBuffer,
  offset : Int32,
  i : Int32,
) -> StringBuffer {
  let value = m_string_buffer__insert_int.invoke_obj_i32_i32(self.0, offset, i)
  match value {
    None => {
      @JniRuntime.abort_null()
      StringBuffer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StringBuffer::from_jobject(obj)
  }
}

///|
let m_string_buffer__insert_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuffer", b"insert", b"(ILjava/lang/CharSequence;II)Ljava/lang/StringBuffer;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuffer#insert(int,%20java.lang.CharSequence,%20int,%20int)>
pub fn[T : ToCharSequence] StringBuffer::insert_int_int(
  self : StringBuffer,
  dst_offset : Int32,
  s : T,
  start : Int32,
  end : Int32,
) -> StringBuffer {
  let args = m_string_buffer__insert_int_int.borrow_args(4)
  args.set_i32(0, dst_offset)
  let held1 = s.to_char_sequence()
  args.set_obj(1, held1)
  args.set_i32(2, start)
  args.set_i32(3, end)
  let value = m_string_buffer__insert_int_int.invoke_obj(self.0, args)
  m_string_buffer__insert_int_int.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      StringBuffer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StringBuffer::from_jobject(obj)
  }
}

///|
let m_string_buffer__insert_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuffer", b"insert", b"(IJ)Ljava/lang/StringBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuffer#insert(int,%20long)>
pub fn StringBuffer::insert_long(
  self : StringBuffer,
  offset : Int32,
  l : Int64,
) -> StringBuffer {
  let args = m_string_buffer__insert_long.borrow_args(2)
  args.set_i32(0, offset)
  args.set_i64(1, l)
  let value = m_string_buffer__insert_long.invoke_obj(self.0, args)
  m_string_buffer__insert_long.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      StringBuffer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StringBuffer::from_jobject(obj)
  }
}

///|
let m_string_buffer__insert_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuffer", b"insert", b"(ILjava/lang/Object;)Ljava/lang/StringBuffer;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuffer#insert(int,%20java.lang.Object)>
pub fn[T : IsObject] StringBuffer::insert_object(
  self : StringBuffer,
  offset : Int32,
  obj : T?,
) -> StringBuffer {
  let held1 = match obj {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_string_buffer__insert_object.invoke_obj_i32_obj(
    self.0,
    offset,
    held1,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      StringBuffer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StringBuffer::from_jobject(obj)
  }
}

///|
let m_string_buffer__insert_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuffer", b"insert", b"(ILjava/lang/String;)Ljava/lang/StringBuffer;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuffer#insert(int,%20java.lang.String)>
pub fn StringBuffer::insert_string(
  self : StringBuffer,
  offset : Int32,
  str : String?,
) -> StringBuffer {
  let args = m_string_buffer__insert_string.borrow_args(2)
  args.set_i32(0, offset)
  args.set_string_opt(1, str)
  let value = m_string_buffer__insert_string.invoke_obj(self.0, args)
  args.drop_locals()
  m_string_buffer__insert_string.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      StringBuffer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StringBuffer::from_jobject(obj)
  }
}

///|
let m_string_buffer__last_index_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuffer", b"lastIndexOf", b"(Ljava/lang/String;)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuffer#lastIndexOf(java.lang.String)>
pub fn StringBuffer::last_index_of(self : StringBuffer, str : String) -> Int32 {
  let args = m_string_buffer__last_index_of.borrow_args(1)
  args.set_string(0, str)
  let value = m_string_buffer__last_index_of.invoke_i32(self.0, args)
  args.drop_locals()
  m_string_buffer__last_index_of.release_args()
  value
}

///|
let m_string_buffer__last_index_of_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuffer", b"lastIndexOf", b"(Ljava/lang/String;I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuffer#lastIndexOf(java.lang.String,%20int)>
pub fn StringBuffer::last_index_of_int(
  self : StringBuffer,
  str : String,
  from_index : Int32,
) -> Int32 {
  let args = m_string_buffer__last_index_of_int.borrow_args(2)
  args.set_string(0, str)
  args.set_i32(1, from_index)
  let value = m_string_buffer__last_index_of_int.invoke_i32(self.0, args)
  args.drop_locals()
  m_string_buffer__last_index_of_int.release_args()
  value
}

///|
let m_string_buffer__length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuffer", b"length", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuffer#length()>
pub fn StringBuffer::length(self : StringBuffer) -> Int32 {
  let value = m_string_buffer__length.invoke_i32_0(self.0)
  value
}

///|
let m_string_buffer__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuffer", b"<init>", b"()V", false,
)

///|
/// Constructs a string buffer with no characters in it and an initial capacity of 16 characters.
/// Docs: <https://developer.android.com/reference/java/lang/StringBuffer#StringBuffer()>
pub fn StringBuffer::new() -> StringBuffer {
  let made = m_string_buffer__new.invoke_new_0()
  match made {
    Some(obj) => StringBuffer::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      StringBuffer::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_string_buffer__new_char_sequence : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuffer", b"<init>", b"(Ljava/lang/CharSequence;)V", false,
)

///|
/// Constructs a string buffer that contains the same characters as the specified `CharSequence`.
/// Docs: <https://developer.android.com/reference/java/lang/StringBuffer#StringBuffer(java.lang.CharSequence)>
pub fn[T : ToCharSequence] StringBuffer::new_char_sequence(
  seq : T,
) -> StringBuffer {
  let made = m_string_buffer__new_char_sequence.invoke_new_obj(
    seq.to_char_sequence(),
  )
  match made {
    Some(obj) => StringBuffer::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      StringBuffer::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_string_buffer__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuffer", b"<init>", b"(I)V", false,
)

///|
/// Constructs a string buffer with no characters in it and the specified initial capacity.
/// Docs: <https://developer.android.com/reference/java/lang/StringBuffer#StringBuffer(int)>
pub fn StringBuffer::new_int(capacity : Int32) -> StringBuffer {
  let made = m_string_buffer__new_int.invoke_new_i32(capacity)
  match made {
    Some(obj) => StringBuffer::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      StringBuffer::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_string_buffer__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuffer", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Constructs a string buffer initialized to the contents of the specified string.
/// Docs: <https://developer.android.com/reference/java/lang/StringBuffer#StringBuffer(java.lang.String)>
pub fn StringBuffer::new_string(str : String) -> StringBuffer {
  let args = m_string_buffer__new_string.borrow_args(1)
  args.set_string(0, str)
  let made = m_string_buffer__new_string.invoke_new(args)
  args.drop_locals()
  m_string_buffer__new_string.release_args()
  match made {
    Some(obj) => StringBuffer::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      StringBuffer::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_string_buffer__offset_by_code_points : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuffer", b"offsetByCodePoints", b"(II)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuffer#offsetByCodePoints(int,%20int)>
pub fn StringBuffer::offset_by_code_points(
  self : StringBuffer,
  index : Int32,
  code_point_offset : Int32,
) -> Int32 {
  let value = m_string_buffer__offset_by_code_points.invoke_i32_i32_i32(
    self.0,
    index,
    code_point_offset,
  )
  value
}

///|
let m_string_buffer__replace : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuffer", b"replace", b"(IILjava/lang/String;)Ljava/lang/StringBuffer;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuffer#replace(int,%20int,%20java.lang.String)>
pub fn StringBuffer::replace(
  self : StringBuffer,
  start : Int32,
  end : Int32,
  str : String,
) -> StringBuffer {
  let args = m_string_buffer__replace.borrow_args(3)
  args.set_i32(0, start)
  args.set_i32(1, end)
  args.set_string(2, str)
  let value = m_string_buffer__replace.invoke_obj(self.0, args)
  args.drop_locals()
  m_string_buffer__replace.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      StringBuffer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StringBuffer::from_jobject(obj)
  }
}

///|
let m_string_buffer__reverse : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuffer", b"reverse", b"()Ljava/lang/StringBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuffer#reverse()>
pub fn StringBuffer::reverse(self : StringBuffer) -> StringBuffer {
  let value = m_string_buffer__reverse.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      StringBuffer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StringBuffer::from_jobject(obj)
  }
}

///|
let m_string_buffer__set_char_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuffer", b"setCharAt", b"(IC)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuffer#setCharAt(int,%20char)>
pub fn StringBuffer::set_char_at(
  self : StringBuffer,
  index : Int32,
  ch : UInt16,
) -> Unit {
  let args = m_string_buffer__set_char_at.borrow_args(2)
  args.set_i32(0, index)
  args.set_u16(1, ch)
  m_string_buffer__set_char_at.invoke_void(self.0, args)
  m_string_buffer__set_char_at.release_args()
}

///|
let m_string_buffer__set_length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuffer", b"setLength", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuffer#setLength(int)>
pub fn StringBuffer::set_length(
  self : StringBuffer,
  new_length : Int32,
) -> Unit {
  m_string_buffer__set_length.invoke_void_i32(self.0, new_length)
}

///|
let m_string_buffer__sub_sequence : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuffer", b"subSequence", b"(II)Ljava/lang/CharSequence;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuffer#subSequence(int,%20int)>
pub fn StringBuffer::sub_sequence(
  self : StringBuffer,
  start : Int32,
  end : Int32,
) -> CharSequence {
  let value = m_string_buffer__sub_sequence.invoke_obj_i32_i32(
    self.0,
    start,
    end,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      CharSequence::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CharSequence::from_jobject(obj)
  }
}

///|
let m_string_buffer__substring : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuffer", b"substring", b"(I)Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuffer#substring(int)>
pub fn StringBuffer::substring(self : StringBuffer, start : Int32) -> String {
  let value = m_string_buffer__substring.invoke_string_i32(self.0, start)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_string_buffer__substring_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuffer", b"substring", b"(II)Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuffer#substring(int,%20int)>
pub fn StringBuffer::substring_int(
  self : StringBuffer,
  start : Int32,
  end : Int32,
) -> String {
  let value = m_string_buffer__substring_int.invoke_string_i32_i32(
    self.0,
    start,
    end,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_string_buffer__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuffer", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuffer#toString()>
pub fn StringBuffer::to_string_(self : StringBuffer) -> String {
  let value = m_string_buffer__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_string_buffer__trim_to_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuffer", b"trimToSize", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuffer#trimToSize()>
pub fn StringBuffer::trim_to_size(self : StringBuffer) -> Unit {
  m_string_buffer__trim_to_size.invoke_void_0(self.0)
}

///|
pub fn[T : @JniRuntime.JavaObject] StringBuffer::cast(obj : T) -> StringBuffer? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns `true` if this character sequence is empty.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/CharSequence#isEmpty()>
pub fn StringBuffer::is_empty(
  self : StringBuffer,
) -> Bool raise @JniRuntime.JniError {
  self.as_char_sequence().is_empty()
}
