///|
/// Docs: <https://developer.android.com/reference/android/database/CharArrayBuffer>
/// java: android.database.CharArrayBuffer
pub struct CharArrayBuffer(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CharArrayBuffer with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CharArrayBuffer with fn from_jobject(obj) {
  CharArrayBuffer(obj)
}

///|
pub impl @JniRuntime.JavaObject for CharArrayBuffer with fn static_class_name() {
  Some(b"android/database/CharArrayBuffer")
}

///|
pub impl Eq for CharArrayBuffer with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CharArrayBuffer with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CharArrayBuffer with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CharArrayBuffer with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CharArrayBuffer with Eq::{equal, not_equal}

///|
pub extend CharArrayBuffer with Hash::{hash_combine, hash}

///|
pub extend CharArrayBuffer with Show::{output, to_string}

///|
pub impl @debug.Debug for CharArrayBuffer with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CharArrayBuffer",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CharArrayBuffer with @debug.Debug::{to_repr}

///|
pub(open) trait IsCharArrayBuffer {
  fn as_char_array_buffer(Self) -> CharArrayBuffer
}

///|
pub impl IsCharArrayBuffer for CharArrayBuffer with fn as_char_array_buffer(
  self,
) {
  self
}

///|
pub extend CharArrayBuffer with IsCharArrayBuffer::{as_char_array_buffer}

///|
pub impl @JavaLang.IsObject for CharArrayBuffer with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CharArrayBuffer with @JavaLang.IsObject::{as_object}

///|
let f_char_array_buffer__data : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/database/CharArrayBuffer", b"data", b"[C", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CharArrayBuffer#data>
pub fn CharArrayBuffer::get_data(
  self : CharArrayBuffer,
) -> @JniRuntime.JCharArray? {
  match f_char_array_buffer__data.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JniRuntime.JCharArray::from_jobject(obj))
  }
}

///|
pub fn CharArrayBuffer::set_data(
  self : CharArrayBuffer,
  value : @JniRuntime.JCharArray,
) -> Unit {
  f_char_array_buffer__data.set_obj(self.0, Some(value.as_jobject()))
}

///|
let f_char_array_buffer__size_copied : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/database/CharArrayBuffer", b"sizeCopied", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CharArrayBuffer#sizeCopied>
pub fn CharArrayBuffer::get_size_copied(self : CharArrayBuffer) -> Int32 {
  f_char_array_buffer__size_copied.get_i32(self.0)
}

///|
pub fn CharArrayBuffer::set_size_copied(
  self : CharArrayBuffer,
  value : Int32,
) -> Unit {
  f_char_array_buffer__size_copied.set_i32(self.0, value)
}

///|
let m_char_array_buffer__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CharArrayBuffer", b"<init>", b"([C)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CharArrayBuffer#CharArrayBuffer(char[])>
pub fn CharArrayBuffer::new(buf : @JniRuntime.JCharArray) -> CharArrayBuffer {
  let made = m_char_array_buffer__new.invoke_new_obj(buf.as_jobject())
  match made {
    Some(obj) => CharArrayBuffer::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CharArrayBuffer::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_char_array_buffer__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CharArrayBuffer", b"<init>", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CharArrayBuffer#CharArrayBuffer(int)>
pub fn CharArrayBuffer::new_int(size : Int32) -> CharArrayBuffer {
  let made = m_char_array_buffer__new_int.invoke_new_i32(size)
  match made {
    Some(obj) => CharArrayBuffer::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CharArrayBuffer::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] CharArrayBuffer::cast(
  obj : T,
) -> CharArrayBuffer? {
  @JniRuntime.cast(obj.as_jobject())
}
