///|
/// A mutable sequence of characters.
/// signature: Ljava/lang/Object;Ljava/lang/Appendable;Ljava/lang/CharSequence;Ljava/io/Serializable;Ljava/lang/Comparable<Ljava/lang/StringBuilder;>;
/// Docs: <https://developer.android.com/reference/java/lang/StringBuilder>
/// java: java.lang.StringBuilder
pub struct StringBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for StringBuilder with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for StringBuilder with fn from_jobject(obj) {
  StringBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for StringBuilder with fn static_class_name() {
  Some(b"java/lang/StringBuilder")
}

///|
pub impl Eq for StringBuilder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for StringBuilder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for StringBuilder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend StringBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend StringBuilder with Eq::{equal, not_equal}

///|
pub extend StringBuilder with Hash::{hash_combine, hash}

///|
pub extend StringBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for StringBuilder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "StringBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend StringBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsStringBuilder {
  fn as_string_builder(Self) -> StringBuilder
}

///|
pub impl IsStringBuilder for StringBuilder with fn as_string_builder(self) {
  self
}

///|
pub extend StringBuilder with IsStringBuilder::{as_string_builder}

///|
pub fn StringBuilder::as_serializable(
  self : StringBuilder,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl IsAppendable for StringBuilder with fn as_appendable(self) {
  Appendable::from_jobject(self.0)
}

///|
pub extend StringBuilder with IsAppendable::{as_appendable}

///|
pub impl IsCharSequence for StringBuilder with fn as_char_sequence(self) {
  CharSequence::from_jobject(self.0)
}

///|
pub extend StringBuilder with IsCharSequence::{as_char_sequence}

///|
pub impl IsComparable for StringBuilder with fn as_comparable(self) {
  Comparable::from_jobject(self.0)
}

///|
pub extend StringBuilder with IsComparable::{as_comparable}

///|
pub impl IsObject for StringBuilder with fn as_object(self) {
  Object::from_jobject(self.0)
}

///|
pub extend StringBuilder with IsObject::{as_object}

///|
let m_string_builder__append : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuilder", b"append", b"(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuilder#append(java.lang.CharSequence)>
pub fn[T : ToCharSequence] StringBuilder::append(
  self : StringBuilder,
  s : T,
) -> StringBuilder {
  let value = m_string_builder__append.invoke_obj_obj(
    self.0,
    s.to_char_sequence(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      StringBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StringBuilder::from_jobject(obj)
  }
}

///|
let m_string_builder__append_array_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuilder", b"append", b"([C)Ljava/lang/StringBuilder;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuilder#append(char[])>
pub fn StringBuilder::append_array_char(
  self : StringBuilder,
  str : @JniRuntime.JCharArray,
) -> StringBuilder {
  let value = m_string_builder__append_array_char.invoke_obj_obj(
    self.0,
    str.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      StringBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StringBuilder::from_jobject(obj)
  }
}

///|
let m_string_builder__append_array_char_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuilder", b"append", b"([CII)Ljava/lang/StringBuilder;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuilder#append(char[],%20int,%20int)>
pub fn StringBuilder::append_array_char_int_int(
  self : StringBuilder,
  str : @JniRuntime.JCharArray,
  offset : Int32,
  len : Int32,
) -> StringBuilder {
  let args = m_string_builder__append_array_char_int_int.borrow_args(3)
  let held0 = str.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  args.set_i32(2, len)
  let value = m_string_builder__append_array_char_int_int.invoke_obj(
    self.0,
    args,
  )
  m_string_builder__append_array_char_int_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      StringBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StringBuilder::from_jobject(obj)
  }
}

///|
let m_string_builder__append_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuilder", b"append", b"(Z)Ljava/lang/StringBuilder;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuilder#append(boolean)>
pub fn StringBuilder::append_bool(
  self : StringBuilder,
  b : Bool,
) -> StringBuilder {
  let args = m_string_builder__append_bool.borrow_args(1)
  args.set_bool(0, b)
  let value = m_string_builder__append_bool.invoke_obj(self.0, args)
  m_string_builder__append_bool.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      StringBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StringBuilder::from_jobject(obj)
  }
}

///|
let m_string_builder__append_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuilder", b"append", b"(C)Ljava/lang/StringBuilder;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuilder#append(char)>
pub fn StringBuilder::append_char(
  self : StringBuilder,
  c : UInt16,
) -> StringBuilder {
  let args = m_string_builder__append_char.borrow_args(1)
  args.set_u16(0, c)
  let value = m_string_builder__append_char.invoke_obj(self.0, args)
  m_string_builder__append_char.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      StringBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StringBuilder::from_jobject(obj)
  }
}

///|
let m_string_builder__append_code_point : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuilder", b"appendCodePoint", b"(I)Ljava/lang/StringBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuilder#appendCodePoint(int)>
pub fn StringBuilder::append_code_point(
  self : StringBuilder,
  code_point : Int32,
) -> StringBuilder {
  let value = m_string_builder__append_code_point.invoke_obj_i32(
    self.0,
    code_point,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      StringBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StringBuilder::from_jobject(obj)
  }
}

///|
let m_string_builder__append_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuilder", b"append", b"(D)Ljava/lang/StringBuilder;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuilder#append(double)>
pub fn StringBuilder::append_double(
  self : StringBuilder,
  d : Double,
) -> StringBuilder {
  let args = m_string_builder__append_double.borrow_args(1)
  args.set_f64(0, d)
  let value = m_string_builder__append_double.invoke_obj(self.0, args)
  m_string_builder__append_double.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      StringBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StringBuilder::from_jobject(obj)
  }
}

///|
let m_string_builder__append_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuilder", b"append", b"(F)Ljava/lang/StringBuilder;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuilder#append(float)>
pub fn StringBuilder::append_float(
  self : StringBuilder,
  f : Float,
) -> StringBuilder {
  let args = m_string_builder__append_float.borrow_args(1)
  args.set_f32(0, f)
  let value = m_string_builder__append_float.invoke_obj(self.0, args)
  m_string_builder__append_float.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      StringBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StringBuilder::from_jobject(obj)
  }
}

///|
let m_string_builder__append_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuilder", b"append", b"(I)Ljava/lang/StringBuilder;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuilder#append(int)>
pub fn StringBuilder::append_int(
  self : StringBuilder,
  i : Int32,
) -> StringBuilder {
  let value = m_string_builder__append_int.invoke_obj_i32(self.0, i)
  match value {
    None => {
      @JniRuntime.abort_null()
      StringBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StringBuilder::from_jobject(obj)
  }
}

///|
let m_string_builder__append_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuilder", b"append", b"(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuilder#append(java.lang.CharSequence,%20int,%20int)>
pub fn[T : ToCharSequence] StringBuilder::append_int_int(
  self : StringBuilder,
  s : T,
  start : Int32,
  end : Int32,
) -> StringBuilder {
  let args = m_string_builder__append_int_int.borrow_args(3)
  let held0 = s.to_char_sequence()
  args.set_obj(0, held0)
  args.set_i32(1, start)
  args.set_i32(2, end)
  let value = m_string_builder__append_int_int.invoke_obj(self.0, args)
  m_string_builder__append_int_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      StringBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StringBuilder::from_jobject(obj)
  }
}

///|
let m_string_builder__append_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuilder", b"append", b"(J)Ljava/lang/StringBuilder;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuilder#append(long)>
pub fn StringBuilder::append_long(
  self : StringBuilder,
  lng : Int64,
) -> StringBuilder {
  let value = m_string_builder__append_long.invoke_obj_i64(self.0, lng)
  match value {
    None => {
      @JniRuntime.abort_null()
      StringBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StringBuilder::from_jobject(obj)
  }
}

///|
let m_string_builder__append_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuilder", b"append", b"(Ljava/lang/Object;)Ljava/lang/StringBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuilder#append(java.lang.Object)>
pub fn[T : IsObject] StringBuilder::append_object(
  self : StringBuilder,
  obj : T?,
) -> StringBuilder {
  let held0 = match obj {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_string_builder__append_object.invoke_obj_obj(self.0, held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      StringBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StringBuilder::from_jobject(obj)
  }
}

///|
let m_string_builder__append_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuilder", b"append", b"(Ljava/lang/String;)Ljava/lang/StringBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuilder#append(java.lang.String)>
pub fn StringBuilder::append_string(
  self : StringBuilder,
  str : String?,
) -> StringBuilder {
  let args = m_string_builder__append_string.borrow_args(1)
  args.set_string_opt(0, str)
  let value = m_string_builder__append_string.invoke_obj(self.0, args)
  args.drop_locals()
  m_string_builder__append_string.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      StringBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StringBuilder::from_jobject(obj)
  }
}

///|
let m_string_builder__append_string_buffer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuilder", b"append", b"(Ljava/lang/StringBuffer;)Ljava/lang/StringBuilder;",
  false,
)

///|
/// Appends the specified `StringBuffer` to this sequence.
/// Docs: <https://developer.android.com/reference/java/lang/StringBuilder#append(java.lang.StringBuffer)>
pub fn[T : IsStringBuffer] StringBuilder::append_string_buffer(
  self : StringBuilder,
  sb : T?,
) -> StringBuilder {
  let held0 = match sb {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_string_buffer().as_jobject()
  }
  let value = m_string_builder__append_string_buffer.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      StringBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StringBuilder::from_jobject(obj)
  }
}

///|
let m_string_builder__capacity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuilder", b"capacity", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuilder#capacity()>
pub fn StringBuilder::capacity(self : StringBuilder) -> Int32 {
  let value = m_string_builder__capacity.invoke_i32_0(self.0)
  value
}

///|
let m_string_builder__char_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuilder", b"charAt", b"(I)C", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuilder#charAt(int)>
pub fn StringBuilder::char_at(self : StringBuilder, index : Int32) -> UInt16 {
  let value = m_string_builder__char_at.invoke_char_i32(self.0, index)
  value
}

///|
let m_string_builder__chars : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuilder", b"chars", b"()Ljava/util/stream/IntStream;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuilder#chars()>
pub fn StringBuilder::chars(self : StringBuilder) -> @JavaUtilStream.IntStream {
  let value = m_string_builder__chars.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtilStream.IntStream::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtilStream.IntStream::from_jobject(obj)
  }
}

///|
let m_string_builder__code_point_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuilder", b"codePointAt", b"(I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuilder#codePointAt(int)>
pub fn StringBuilder::code_point_at(
  self : StringBuilder,
  index : Int32,
) -> Int32 {
  let value = m_string_builder__code_point_at.invoke_i32_i32(self.0, index)
  value
}

///|
let m_string_builder__code_point_before : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuilder", b"codePointBefore", b"(I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuilder#codePointBefore(int)>
pub fn StringBuilder::code_point_before(
  self : StringBuilder,
  index : Int32,
) -> Int32 {
  let value = m_string_builder__code_point_before.invoke_i32_i32(self.0, index)
  value
}

///|
let m_string_builder__code_point_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuilder", b"codePointCount", b"(II)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuilder#codePointCount(int,%20int)>
pub fn StringBuilder::code_point_count(
  self : StringBuilder,
  begin_index : Int32,
  end_index : Int32,
) -> Int32 {
  let value = m_string_builder__code_point_count.invoke_i32_i32_i32(
    self.0,
    begin_index,
    end_index,
  )
  value
}

///|
let m_string_builder__code_points : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuilder", b"codePoints", b"()Ljava/util/stream/IntStream;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuilder#codePoints()>
pub fn StringBuilder::code_points(
  self : StringBuilder,
) -> @JavaUtilStream.IntStream {
  let value = m_string_builder__code_points.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtilStream.IntStream::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtilStream.IntStream::from_jobject(obj)
  }
}

///|
let m_string_builder__compare_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuilder", b"compareTo", b"(Ljava/lang/StringBuilder;)I", false,
)

///|
/// Compares two `StringBuilder` instances lexicographically.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/StringBuilder#compareTo(java.lang.StringBuilder)>
pub fn[T : IsStringBuilder] StringBuilder::compare_to(
  self : StringBuilder,
  another : T,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_string_builder__compare_to.invoke_i32_obj(
    self.0,
    another.as_string_builder().as_jobject(),
  )
  value
}

///|
pub fn StringBuilder::compare_to_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_string_builder__delete : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuilder", b"delete", b"(II)Ljava/lang/StringBuilder;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuilder#delete(int,%20int)>
pub fn StringBuilder::delete(
  self : StringBuilder,
  start : Int32,
  end : Int32,
) -> StringBuilder {
  let value = m_string_builder__delete.invoke_obj_i32_i32(self.0, start, end)
  match value {
    None => {
      @JniRuntime.abort_null()
      StringBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StringBuilder::from_jobject(obj)
  }
}

///|
let m_string_builder__delete_char_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuilder", b"deleteCharAt", b"(I)Ljava/lang/StringBuilder;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuilder#deleteCharAt(int)>
pub fn StringBuilder::delete_char_at(
  self : StringBuilder,
  index : Int32,
) -> StringBuilder {
  let value = m_string_builder__delete_char_at.invoke_obj_i32(self.0, index)
  match value {
    None => {
      @JniRuntime.abort_null()
      StringBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StringBuilder::from_jobject(obj)
  }
}

///|
let m_string_builder__ensure_capacity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuilder", b"ensureCapacity", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuilder#ensureCapacity(int)>
pub fn StringBuilder::ensure_capacity(
  self : StringBuilder,
  minimum_capacity : Int32,
) -> Unit {
  m_string_builder__ensure_capacity.invoke_void_i32(self.0, minimum_capacity)
}

///|
let m_string_builder__get_chars : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuilder", b"getChars", b"(II[CI)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuilder#getChars(int,%20int,%20char[],%20int)>
pub fn StringBuilder::get_chars(
  self : StringBuilder,
  src_begin : Int32,
  src_end : Int32,
  dst : @JniRuntime.JCharArray,
  dst_begin : Int32,
) -> Unit {
  let args = m_string_builder__get_chars.borrow_args(4)
  args.set_i32(0, src_begin)
  args.set_i32(1, src_end)
  let held2 = dst.as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, dst_begin)
  m_string_builder__get_chars.invoke_void(self.0, args)
  m_string_builder__get_chars.release_args()
  @JniRuntime.keepalive(held2)
}

///|
let m_string_builder__index_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuilder", b"indexOf", b"(Ljava/lang/String;)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuilder#indexOf(java.lang.String)>
pub fn StringBuilder::index_of(self : StringBuilder, str : String) -> Int32 {
  let args = m_string_builder__index_of.borrow_args(1)
  args.set_string(0, str)
  let value = m_string_builder__index_of.invoke_i32(self.0, args)
  args.drop_locals()
  m_string_builder__index_of.release_args()
  value
}

///|
let m_string_builder__index_of_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuilder", b"indexOf", b"(Ljava/lang/String;I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuilder#indexOf(java.lang.String,%20int)>
pub fn StringBuilder::index_of_int(
  self : StringBuilder,
  str : String,
  from_index : Int32,
) -> Int32 {
  let args = m_string_builder__index_of_int.borrow_args(2)
  args.set_string(0, str)
  args.set_i32(1, from_index)
  let value = m_string_builder__index_of_int.invoke_i32(self.0, args)
  args.drop_locals()
  m_string_builder__index_of_int.release_args()
  value
}

///|
let m_string_builder__insert : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuilder", b"insert", b"(ILjava/lang/CharSequence;)Ljava/lang/StringBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuilder#insert(int,%20java.lang.CharSequence)>
pub fn[T : ToCharSequence] StringBuilder::insert(
  self : StringBuilder,
  dst_offset : Int32,
  s : T,
) -> StringBuilder {
  let value = m_string_builder__insert.invoke_obj_i32_obj(
    self.0,
    dst_offset,
    s.to_char_sequence(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      StringBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StringBuilder::from_jobject(obj)
  }
}

///|
let m_string_builder__insert_array_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuilder", b"insert", b"(I[C)Ljava/lang/StringBuilder;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuilder#insert(int,%20char[])>
pub fn StringBuilder::insert_array_char(
  self : StringBuilder,
  offset : Int32,
  str : @JniRuntime.JCharArray,
) -> StringBuilder {
  let value = m_string_builder__insert_array_char.invoke_obj_i32_obj(
    self.0,
    offset,
    str.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      StringBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StringBuilder::from_jobject(obj)
  }
}

///|
let m_string_builder__insert_array_char_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuilder", b"insert", b"(I[CII)Ljava/lang/StringBuilder;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuilder#insert(int,%20char[],%20int,%20int)>
pub fn StringBuilder::insert_array_char_int_int(
  self : StringBuilder,
  index : Int32,
  str : @JniRuntime.JCharArray,
  offset : Int32,
  len : Int32,
) -> StringBuilder {
  let args = m_string_builder__insert_array_char_int_int.borrow_args(4)
  args.set_i32(0, index)
  let held1 = str.as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, offset)
  args.set_i32(3, len)
  let value = m_string_builder__insert_array_char_int_int.invoke_obj(
    self.0,
    args,
  )
  m_string_builder__insert_array_char_int_int.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      StringBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StringBuilder::from_jobject(obj)
  }
}

///|
let m_string_builder__insert_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuilder", b"insert", b"(IZ)Ljava/lang/StringBuilder;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuilder#insert(int,%20boolean)>
pub fn StringBuilder::insert_bool(
  self : StringBuilder,
  offset : Int32,
  b : Bool,
) -> StringBuilder {
  let args = m_string_builder__insert_bool.borrow_args(2)
  args.set_i32(0, offset)
  args.set_bool(1, b)
  let value = m_string_builder__insert_bool.invoke_obj(self.0, args)
  m_string_builder__insert_bool.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      StringBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StringBuilder::from_jobject(obj)
  }
}

///|
let m_string_builder__insert_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuilder", b"insert", b"(IC)Ljava/lang/StringBuilder;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuilder#insert(int,%20char)>
pub fn StringBuilder::insert_char(
  self : StringBuilder,
  offset : Int32,
  c : UInt16,
) -> StringBuilder {
  let args = m_string_builder__insert_char.borrow_args(2)
  args.set_i32(0, offset)
  args.set_u16(1, c)
  let value = m_string_builder__insert_char.invoke_obj(self.0, args)
  m_string_builder__insert_char.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      StringBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StringBuilder::from_jobject(obj)
  }
}

///|
let m_string_builder__insert_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuilder", b"insert", b"(ID)Ljava/lang/StringBuilder;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuilder#insert(int,%20double)>
pub fn StringBuilder::insert_double(
  self : StringBuilder,
  offset : Int32,
  d : Double,
) -> StringBuilder {
  let args = m_string_builder__insert_double.borrow_args(2)
  args.set_i32(0, offset)
  args.set_f64(1, d)
  let value = m_string_builder__insert_double.invoke_obj(self.0, args)
  m_string_builder__insert_double.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      StringBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StringBuilder::from_jobject(obj)
  }
}

///|
let m_string_builder__insert_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuilder", b"insert", b"(IF)Ljava/lang/StringBuilder;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuilder#insert(int,%20float)>
pub fn StringBuilder::insert_float(
  self : StringBuilder,
  offset : Int32,
  f : Float,
) -> StringBuilder {
  let args = m_string_builder__insert_float.borrow_args(2)
  args.set_i32(0, offset)
  args.set_f32(1, f)
  let value = m_string_builder__insert_float.invoke_obj(self.0, args)
  m_string_builder__insert_float.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      StringBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StringBuilder::from_jobject(obj)
  }
}

///|
let m_string_builder__insert_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuilder", b"insert", b"(II)Ljava/lang/StringBuilder;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuilder#insert(int,%20int)>
pub fn StringBuilder::insert_int(
  self : StringBuilder,
  offset : Int32,
  i : Int32,
) -> StringBuilder {
  let value = m_string_builder__insert_int.invoke_obj_i32_i32(self.0, offset, i)
  match value {
    None => {
      @JniRuntime.abort_null()
      StringBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StringBuilder::from_jobject(obj)
  }
}

///|
let m_string_builder__insert_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuilder", b"insert", b"(ILjava/lang/CharSequence;II)Ljava/lang/StringBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuilder#insert(int,%20java.lang.CharSequence,%20int,%20int)>
pub fn[T : ToCharSequence] StringBuilder::insert_int_int(
  self : StringBuilder,
  dst_offset : Int32,
  s : T,
  start : Int32,
  end : Int32,
) -> StringBuilder {
  let args = m_string_builder__insert_int_int.borrow_args(4)
  args.set_i32(0, dst_offset)
  let held1 = s.to_char_sequence()
  args.set_obj(1, held1)
  args.set_i32(2, start)
  args.set_i32(3, end)
  let value = m_string_builder__insert_int_int.invoke_obj(self.0, args)
  m_string_builder__insert_int_int.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      StringBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StringBuilder::from_jobject(obj)
  }
}

///|
let m_string_builder__insert_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuilder", b"insert", b"(IJ)Ljava/lang/StringBuilder;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuilder#insert(int,%20long)>
pub fn StringBuilder::insert_long(
  self : StringBuilder,
  offset : Int32,
  l : Int64,
) -> StringBuilder {
  let args = m_string_builder__insert_long.borrow_args(2)
  args.set_i32(0, offset)
  args.set_i64(1, l)
  let value = m_string_builder__insert_long.invoke_obj(self.0, args)
  m_string_builder__insert_long.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      StringBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StringBuilder::from_jobject(obj)
  }
}

///|
let m_string_builder__insert_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuilder", b"insert", b"(ILjava/lang/Object;)Ljava/lang/StringBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuilder#insert(int,%20java.lang.Object)>
pub fn[T : IsObject] StringBuilder::insert_object(
  self : StringBuilder,
  offset : Int32,
  obj : T?,
) -> StringBuilder {
  let held1 = match obj {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_string_builder__insert_object.invoke_obj_i32_obj(
    self.0,
    offset,
    held1,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      StringBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StringBuilder::from_jobject(obj)
  }
}

///|
let m_string_builder__insert_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuilder", b"insert", b"(ILjava/lang/String;)Ljava/lang/StringBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuilder#insert(int,%20java.lang.String)>
pub fn StringBuilder::insert_string(
  self : StringBuilder,
  offset : Int32,
  str : String?,
) -> StringBuilder {
  let args = m_string_builder__insert_string.borrow_args(2)
  args.set_i32(0, offset)
  args.set_string_opt(1, str)
  let value = m_string_builder__insert_string.invoke_obj(self.0, args)
  args.drop_locals()
  m_string_builder__insert_string.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      StringBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StringBuilder::from_jobject(obj)
  }
}

///|
let m_string_builder__last_index_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuilder", b"lastIndexOf", b"(Ljava/lang/String;)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuilder#lastIndexOf(java.lang.String)>
pub fn StringBuilder::last_index_of(
  self : StringBuilder,
  str : String,
) -> Int32 {
  let args = m_string_builder__last_index_of.borrow_args(1)
  args.set_string(0, str)
  let value = m_string_builder__last_index_of.invoke_i32(self.0, args)
  args.drop_locals()
  m_string_builder__last_index_of.release_args()
  value
}

///|
let m_string_builder__last_index_of_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuilder", b"lastIndexOf", b"(Ljava/lang/String;I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuilder#lastIndexOf(java.lang.String,%20int)>
pub fn StringBuilder::last_index_of_int(
  self : StringBuilder,
  str : String,
  from_index : Int32,
) -> Int32 {
  let args = m_string_builder__last_index_of_int.borrow_args(2)
  args.set_string(0, str)
  args.set_i32(1, from_index)
  let value = m_string_builder__last_index_of_int.invoke_i32(self.0, args)
  args.drop_locals()
  m_string_builder__last_index_of_int.release_args()
  value
}

///|
let m_string_builder__length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuilder", b"length", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuilder#length()>
pub fn StringBuilder::length(self : StringBuilder) -> Int32 {
  let value = m_string_builder__length.invoke_i32_0(self.0)
  value
}

///|
let m_string_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuilder", b"<init>", b"()V", false,
)

///|
/// Constructs a string builder with no characters in it and an initial capacity of 16 characters.
/// Docs: <https://developer.android.com/reference/java/lang/StringBuilder#StringBuilder()>
pub fn StringBuilder::new() -> StringBuilder {
  let made = m_string_builder__new.invoke_new_0()
  match made {
    Some(obj) => StringBuilder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      StringBuilder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_string_builder__new_char_sequence : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuilder", b"<init>", b"(Ljava/lang/CharSequence;)V", false,
)

///|
/// Constructs a string builder that contains the same characters as the specified `CharSequence`.
/// Docs: <https://developer.android.com/reference/java/lang/StringBuilder#StringBuilder(java.lang.CharSequence)>
pub fn[T : ToCharSequence] StringBuilder::new_char_sequence(
  seq : T,
) -> StringBuilder {
  let made = m_string_builder__new_char_sequence.invoke_new_obj(
    seq.to_char_sequence(),
  )
  match made {
    Some(obj) => StringBuilder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      StringBuilder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_string_builder__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuilder", b"<init>", b"(I)V", false,
)

///|
/// Constructs a string builder with no characters in it and an initial capacity specified by the `capacity` argument.
/// Docs: <https://developer.android.com/reference/java/lang/StringBuilder#StringBuilder(int)>
pub fn StringBuilder::new_int(capacity : Int32) -> StringBuilder {
  let made = m_string_builder__new_int.invoke_new_i32(capacity)
  match made {
    Some(obj) => StringBuilder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      StringBuilder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_string_builder__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuilder", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Constructs a string builder initialized to the contents of the specified string.
/// Docs: <https://developer.android.com/reference/java/lang/StringBuilder#StringBuilder(java.lang.String)>
pub fn StringBuilder::new_string(str : String) -> StringBuilder {
  let args = m_string_builder__new_string.borrow_args(1)
  args.set_string(0, str)
  let made = m_string_builder__new_string.invoke_new(args)
  args.drop_locals()
  m_string_builder__new_string.release_args()
  match made {
    Some(obj) => StringBuilder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      StringBuilder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_string_builder__offset_by_code_points : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuilder", b"offsetByCodePoints", b"(II)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuilder#offsetByCodePoints(int,%20int)>
pub fn StringBuilder::offset_by_code_points(
  self : StringBuilder,
  index : Int32,
  code_point_offset : Int32,
) -> Int32 {
  let value = m_string_builder__offset_by_code_points.invoke_i32_i32_i32(
    self.0,
    index,
    code_point_offset,
  )
  value
}

///|
let m_string_builder__replace : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuilder", b"replace", b"(IILjava/lang/String;)Ljava/lang/StringBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuilder#replace(int,%20int,%20java.lang.String)>
pub fn StringBuilder::replace(
  self : StringBuilder,
  start : Int32,
  end : Int32,
  str : String,
) -> StringBuilder {
  let args = m_string_builder__replace.borrow_args(3)
  args.set_i32(0, start)
  args.set_i32(1, end)
  args.set_string(2, str)
  let value = m_string_builder__replace.invoke_obj(self.0, args)
  args.drop_locals()
  m_string_builder__replace.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      StringBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StringBuilder::from_jobject(obj)
  }
}

///|
let m_string_builder__reverse : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuilder", b"reverse", b"()Ljava/lang/StringBuilder;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuilder#reverse()>
pub fn StringBuilder::reverse(self : StringBuilder) -> StringBuilder {
  let value = m_string_builder__reverse.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      StringBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StringBuilder::from_jobject(obj)
  }
}

///|
let m_string_builder__set_char_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuilder", b"setCharAt", b"(IC)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuilder#setCharAt(int,%20char)>
pub fn StringBuilder::set_char_at(
  self : StringBuilder,
  index : Int32,
  ch : UInt16,
) -> Unit {
  let args = m_string_builder__set_char_at.borrow_args(2)
  args.set_i32(0, index)
  args.set_u16(1, ch)
  m_string_builder__set_char_at.invoke_void(self.0, args)
  m_string_builder__set_char_at.release_args()
}

///|
let m_string_builder__set_length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuilder", b"setLength", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuilder#setLength(int)>
pub fn StringBuilder::set_length(
  self : StringBuilder,
  new_length : Int32,
) -> Unit {
  m_string_builder__set_length.invoke_void_i32(self.0, new_length)
}

///|
let m_string_builder__sub_sequence : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuilder", b"subSequence", b"(II)Ljava/lang/CharSequence;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuilder#subSequence(int,%20int)>
pub fn StringBuilder::sub_sequence(
  self : StringBuilder,
  start : Int32,
  end : Int32,
) -> CharSequence {
  let value = m_string_builder__sub_sequence.invoke_obj_i32_i32(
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
let m_string_builder__substring : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuilder", b"substring", b"(I)Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuilder#substring(int)>
pub fn StringBuilder::substring(self : StringBuilder, start : Int32) -> String {
  let value = m_string_builder__substring.invoke_string_i32(self.0, start)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_string_builder__substring_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuilder", b"substring", b"(II)Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuilder#substring(int,%20int)>
pub fn StringBuilder::substring_int(
  self : StringBuilder,
  start : Int32,
  end : Int32,
) -> String {
  let value = m_string_builder__substring_int.invoke_string_i32_i32(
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
let m_string_builder__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuilder", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuilder#toString()>
pub fn StringBuilder::to_string_(self : StringBuilder) -> String {
  let value = m_string_builder__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_string_builder__trim_to_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringBuilder", b"trimToSize", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/StringBuilder#trimToSize()>
pub fn StringBuilder::trim_to_size(self : StringBuilder) -> Unit {
  m_string_builder__trim_to_size.invoke_void_0(self.0)
}

///|
pub fn[T : @JniRuntime.JavaObject] StringBuilder::cast(
  obj : T,
) -> StringBuilder? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns `true` if this character sequence is empty.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/CharSequence#isEmpty()>
pub fn StringBuilder::is_empty(
  self : StringBuilder,
) -> Bool raise @JniRuntime.JniError {
  self.as_char_sequence().is_empty()
}
