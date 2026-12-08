///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/BlackLevelPattern>
/// java: android.hardware.camera2.params.BlackLevelPattern
pub struct BlackLevelPattern(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BlackLevelPattern with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BlackLevelPattern with fn from_jobject(obj) {
  BlackLevelPattern(obj)
}

///|
pub impl @JniRuntime.JavaObject for BlackLevelPattern with fn static_class_name() {
  Some(b"android/hardware/camera2/params/BlackLevelPattern")
}

///|
pub impl Eq for BlackLevelPattern with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BlackLevelPattern with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BlackLevelPattern with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BlackLevelPattern with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BlackLevelPattern with Eq::{equal, not_equal}

///|
pub extend BlackLevelPattern with Hash::{hash_combine, hash}

///|
pub extend BlackLevelPattern with Show::{output, to_string}

///|
pub impl @debug.Debug for BlackLevelPattern with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BlackLevelPattern",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BlackLevelPattern with @debug.Debug::{to_repr}

///|
pub(open) trait IsBlackLevelPattern {
  fn as_black_level_pattern(Self) -> BlackLevelPattern
}

///|
pub impl IsBlackLevelPattern for BlackLevelPattern with fn as_black_level_pattern(
  self,
) {
  self
}

///|
pub extend BlackLevelPattern with IsBlackLevelPattern::{as_black_level_pattern}

///|
pub impl @JavaLang.IsObject for BlackLevelPattern with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BlackLevelPattern with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/BlackLevelPattern#COUNT>
pub const BlackLevelPattern_COUNT : Int32 = 4

///|
let m_black_level_pattern__copy_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/BlackLevelPattern", b"copyTo", b"([II)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/BlackLevelPattern#copyTo(int[],%20int)>
pub fn BlackLevelPattern::copy_to(
  self : BlackLevelPattern,
  destination : @JniRuntime.JIntArray,
  offset : Int32,
) -> Unit {
  m_black_level_pattern__copy_to.invoke_void_obj_i32(
    self.0,
    destination.as_jobject(),
    offset,
  )
}

///|
let m_black_level_pattern__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/BlackLevelPattern", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/BlackLevelPattern#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] BlackLevelPattern::equals(
  self : BlackLevelPattern,
  obj : T?,
) -> Bool {
  let held0 = match obj {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_black_level_pattern__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_black_level_pattern__get_offset_for_index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/BlackLevelPattern", b"getOffsetForIndex", b"(II)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/BlackLevelPattern#getOffsetForIndex(int,%20int)>
pub fn BlackLevelPattern::get_offset_for_index(
  self : BlackLevelPattern,
  column : Int32,
  row : Int32,
) -> Int32 {
  let value = m_black_level_pattern__get_offset_for_index.invoke_i32_i32_i32(
    self.0,
    column,
    row,
  )
  value
}

///|
let m_black_level_pattern__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/BlackLevelPattern", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/BlackLevelPattern#hashCode()>
pub fn BlackLevelPattern::hash_code(self : BlackLevelPattern) -> Int32 {
  let value = m_black_level_pattern__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_black_level_pattern__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/BlackLevelPattern", b"<init>", b"([I)V", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/BlackLevelPattern#BlackLevelPattern(int[])>
pub fn BlackLevelPattern::new(
  offsets : @JniRuntime.JIntArray,
) -> BlackLevelPattern raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let made = m_black_level_pattern__new.invoke_new_obj(offsets.as_jobject())
  match made {
    Some(obj) => BlackLevelPattern::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BlackLevelPattern::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn BlackLevelPattern::new_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_black_level_pattern__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/BlackLevelPattern", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/BlackLevelPattern#toString()>
pub fn BlackLevelPattern::to_string_(self : BlackLevelPattern) -> String? {
  let value = m_black_level_pattern__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] BlackLevelPattern::cast(
  obj : T,
) -> BlackLevelPattern? {
  @JniRuntime.cast(obj.as_jobject())
}
