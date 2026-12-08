///|
/// Docs: <https://developer.android.com/reference/java/nio/Buffer>
/// java: java.nio.Buffer
pub struct Buffer(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Buffer with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Buffer with fn from_jobject(obj) {
  Buffer(obj)
}

///|
pub impl @JniRuntime.JavaObject for Buffer with fn static_class_name() {
  Some(b"java/nio/Buffer")
}

///|
pub impl Eq for Buffer with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Buffer with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Buffer with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Buffer with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Buffer with Eq::{equal, not_equal}

///|
pub extend Buffer with Hash::{hash_combine, hash}

///|
pub extend Buffer with Show::{output, to_string}

///|
pub impl @debug.Debug for Buffer with fn to_repr(self) {
  @debug.Repr::opaque_("Buffer", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Buffer with @debug.Debug::{to_repr}

///|
pub(open) trait IsBuffer {
  fn as_buffer(Self) -> Buffer
}

///|
pub impl IsBuffer for Buffer with fn as_buffer(self) {
  self
}

///|
pub extend Buffer with IsBuffer::{as_buffer}

///|
pub impl @JavaLang.IsObject for Buffer with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Buffer with @JavaLang.IsObject::{as_object}

///|
let m_buffer__array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/Buffer", b"array", b"()Ljava/lang/Object;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/Buffer#array()>
pub fn Buffer::array(self : Buffer) -> @JavaLang.Object? {
  let value = m_buffer__array.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_buffer__array_offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/Buffer", b"arrayOffset", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/Buffer#arrayOffset()>
pub fn Buffer::array_offset(self : Buffer) -> Int32 {
  let value = m_buffer__array_offset.invoke_i32_0(self.0)
  value
}

///|
let m_buffer__capacity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/Buffer", b"capacity", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/Buffer#capacity()>
pub fn Buffer::capacity(self : Buffer) -> Int32 {
  let value = m_buffer__capacity.invoke_i32_0(self.0)
  value
}

///|
let m_buffer__clear : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/Buffer", b"clear", b"()Ljava/nio/Buffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/Buffer#clear()>
pub fn Buffer::clear(self : Buffer) -> Buffer? {
  let value = m_buffer__clear.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Buffer::from_jobject(obj))
  }
}

///|
let m_buffer__duplicate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/Buffer", b"duplicate", b"()Ljava/nio/Buffer;", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/nio/Buffer#duplicate()>
pub fn Buffer::duplicate(self : Buffer) -> Buffer? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_buffer__duplicate.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Buffer::from_jobject(obj))
  }
}

///|
pub fn Buffer::duplicate_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_buffer__flip : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/Buffer", b"flip", b"()Ljava/nio/Buffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/Buffer#flip()>
pub fn Buffer::flip(self : Buffer) -> Buffer? {
  let value = m_buffer__flip.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Buffer::from_jobject(obj))
  }
}

///|
let m_buffer__has_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/Buffer", b"hasArray", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/Buffer#hasArray()>
pub fn Buffer::has_array(self : Buffer) -> Bool {
  let value = m_buffer__has_array.invoke_bool_0(self.0)
  value
}

///|
let m_buffer__has_remaining : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/Buffer", b"hasRemaining", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/Buffer#hasRemaining()>
pub fn Buffer::has_remaining(self : Buffer) -> Bool {
  let value = m_buffer__has_remaining.invoke_bool_0(self.0)
  value
}

///|
let m_buffer__is_direct : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/Buffer", b"isDirect", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/Buffer#isDirect()>
pub fn Buffer::is_direct(self : Buffer) -> Bool {
  let value = m_buffer__is_direct.invoke_bool_0(self.0)
  value
}

///|
let m_buffer__is_read_only : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/Buffer", b"isReadOnly", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/Buffer#isReadOnly()>
pub fn Buffer::is_read_only(self : Buffer) -> Bool {
  let value = m_buffer__is_read_only.invoke_bool_0(self.0)
  value
}

///|
let m_buffer__limit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/Buffer", b"limit", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/Buffer#limit()>
pub fn Buffer::limit(self : Buffer) -> Int32 {
  let value = m_buffer__limit.invoke_i32_0(self.0)
  value
}

///|
let m_buffer__limit_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/Buffer", b"limit", b"(I)Ljava/nio/Buffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/Buffer#limit(int)>
pub fn Buffer::limit_int(self : Buffer, new_limit : Int32) -> Buffer? {
  let value = m_buffer__limit_int.invoke_obj_i32(self.0, new_limit)
  match value {
    None => None
    Some(obj) => Some(Buffer::from_jobject(obj))
  }
}

///|
let m_buffer__mark : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/Buffer", b"mark", b"()Ljava/nio/Buffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/Buffer#mark()>
pub fn Buffer::mark(self : Buffer) -> Buffer? {
  let value = m_buffer__mark.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Buffer::from_jobject(obj))
  }
}

///|
let m_buffer__position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/Buffer", b"position", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/Buffer#position()>
pub fn Buffer::position(self : Buffer) -> Int32 {
  let value = m_buffer__position.invoke_i32_0(self.0)
  value
}

///|
let m_buffer__position_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/Buffer", b"position", b"(I)Ljava/nio/Buffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/Buffer#position(int)>
pub fn Buffer::position_int(self : Buffer, new_position : Int32) -> Buffer? {
  let value = m_buffer__position_int.invoke_obj_i32(self.0, new_position)
  match value {
    None => None
    Some(obj) => Some(Buffer::from_jobject(obj))
  }
}

///|
let m_buffer__remaining : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/Buffer", b"remaining", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/Buffer#remaining()>
pub fn Buffer::remaining(self : Buffer) -> Int32 {
  let value = m_buffer__remaining.invoke_i32_0(self.0)
  value
}

///|
let m_buffer__reset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/Buffer", b"reset", b"()Ljava/nio/Buffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/Buffer#reset()>
pub fn Buffer::reset(self : Buffer) -> Buffer? {
  let value = m_buffer__reset.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Buffer::from_jobject(obj))
  }
}

///|
let m_buffer__rewind : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/Buffer", b"rewind", b"()Ljava/nio/Buffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/Buffer#rewind()>
pub fn Buffer::rewind(self : Buffer) -> Buffer? {
  let value = m_buffer__rewind.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Buffer::from_jobject(obj))
  }
}

///|
let m_buffer__slice : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/Buffer", b"slice", b"()Ljava/nio/Buffer;", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/nio/Buffer#slice()>
pub fn Buffer::slice(self : Buffer) -> Buffer? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_buffer__slice.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Buffer::from_jobject(obj))
  }
}

///|
pub fn Buffer::slice_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_buffer__slice_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/Buffer", b"slice", b"(II)Ljava/nio/Buffer;", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/nio/Buffer#slice(int,%20int)>
pub fn Buffer::slice_int_int(
  self : Buffer,
  arg0 : Int32,
  arg1 : Int32,
) -> Buffer? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_buffer__slice_int_int.invoke_obj_i32_i32(self.0, arg0, arg1)
  match value {
    None => None
    Some(obj) => Some(Buffer::from_jobject(obj))
  }
}

///|
pub fn Buffer::slice_int_int_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] Buffer::cast(obj : T) -> Buffer? {
  @JniRuntime.cast(obj.as_jobject())
}
