///|
/// AndroidCharacter exposes some character properties that used to be not easily accessed from java.lang.Character, but are now available in ICU.
/// Docs: <https://developer.android.com/reference/android/text/AndroidCharacter>
/// java: android.text.AndroidCharacter
pub struct AndroidCharacter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AndroidCharacter with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AndroidCharacter with fn from_jobject(obj) {
  AndroidCharacter(obj)
}

///|
pub impl @JniRuntime.JavaObject for AndroidCharacter with fn static_class_name() {
  Some(b"android/text/AndroidCharacter")
}

///|
pub impl Eq for AndroidCharacter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AndroidCharacter with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AndroidCharacter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AndroidCharacter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AndroidCharacter with Eq::{equal, not_equal}

///|
pub extend AndroidCharacter with Hash::{hash_combine, hash}

///|
pub extend AndroidCharacter with Show::{output, to_string}

///|
pub impl @debug.Debug for AndroidCharacter with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AndroidCharacter",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AndroidCharacter with @debug.Debug::{to_repr}

///|
pub(open) trait IsAndroidCharacter {
  fn as_android_character(Self) -> AndroidCharacter
}

///|
pub impl IsAndroidCharacter for AndroidCharacter with fn as_android_character(
  self,
) {
  self
}

///|
pub extend AndroidCharacter with IsAndroidCharacter::{as_android_character}

///|
pub impl @JavaLang.IsObject for AndroidCharacter with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AndroidCharacter with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/text/AndroidCharacter#EAST_ASIAN_WIDTH_AMBIGUOUS>
pub const AndroidCharacter_EAST_ASIAN_WIDTH_AMBIGUOUS : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/text/AndroidCharacter#EAST_ASIAN_WIDTH_FULL_WIDTH>
pub const AndroidCharacter_EAST_ASIAN_WIDTH_FULL_WIDTH : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/text/AndroidCharacter#EAST_ASIAN_WIDTH_HALF_WIDTH>
pub const AndroidCharacter_EAST_ASIAN_WIDTH_HALF_WIDTH : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/text/AndroidCharacter#EAST_ASIAN_WIDTH_NARROW>
pub const AndroidCharacter_EAST_ASIAN_WIDTH_NARROW : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/text/AndroidCharacter#EAST_ASIAN_WIDTH_NEUTRAL>
pub const AndroidCharacter_EAST_ASIAN_WIDTH_NEUTRAL : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/text/AndroidCharacter#EAST_ASIAN_WIDTH_WIDE>
pub const AndroidCharacter_EAST_ASIAN_WIDTH_WIDE : Int32 = 5

///|
let m_android_character__get_directionalities : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/AndroidCharacter", b"getDirectionalities", b"([C[BI)V", true,
)

///|
/// Fill in the first count bytes of dest with the directionalities from the first count chars of src.
/// Docs: <https://developer.android.com/reference/android/text/AndroidCharacter#getDirectionalities(char[],%20byte[],%20int)>
pub fn AndroidCharacter::get_directionalities(
  src : @JniRuntime.JCharArray,
  dest : @JniRuntime.JByteArray,
  count : Int32,
) -> Unit {
  let args = m_android_character__get_directionalities.borrow_args(3)
  let held0 = src.as_jobject()
  args.set_obj(0, held0)
  let held1 = dest.as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, count)
  m_android_character__get_directionalities.invoke_static_void(args)
  m_android_character__get_directionalities.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_android_character__get_east_asian_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/AndroidCharacter", b"getEastAsianWidth", b"(C)I", true,
)

///|
/// Calculate the East Asian Width of a character according to Unicode TR#11.
/// Docs: <https://developer.android.com/reference/android/text/AndroidCharacter#getEastAsianWidth(char)>
pub fn AndroidCharacter::get_east_asian_width(input : UInt16) -> Int32 {
  let args = m_android_character__get_east_asian_width.borrow_args(1)
  args.set_u16(0, input)
  let value = m_android_character__get_east_asian_width.invoke_static_i32(args)
  m_android_character__get_east_asian_width.release_args()
  value
}

///|
let m_android_character__get_east_asian_widths : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/AndroidCharacter", b"getEastAsianWidths", b"([CII[B)V", true,
)

///|
/// Fill the first count bytes of dest with the East Asian Width from count chars of src starting at start.
/// Docs: <https://developer.android.com/reference/android/text/AndroidCharacter#getEastAsianWidths(char[],%20int,%20int,%20byte[])>
pub fn AndroidCharacter::get_east_asian_widths(
  src : @JniRuntime.JCharArray,
  start : Int32,
  count : Int32,
  dest : @JniRuntime.JByteArray,
) -> Unit {
  let args = m_android_character__get_east_asian_widths.borrow_args(4)
  let held0 = src.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, start)
  args.set_i32(2, count)
  let held3 = dest.as_jobject()
  args.set_obj(3, held3)
  m_android_character__get_east_asian_widths.invoke_static_void(args)
  m_android_character__get_east_asian_widths.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
}

///|
let m_android_character__get_mirror : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/AndroidCharacter", b"getMirror", b"(C)C", true,
)

///|
/// Return the right-to-left mirror (or the original char if none) of the specified char.
/// Docs: <https://developer.android.com/reference/android/text/AndroidCharacter#getMirror(char)>
pub fn AndroidCharacter::get_mirror(ch : UInt16) -> UInt16 {
  let args = m_android_character__get_mirror.borrow_args(1)
  args.set_u16(0, ch)
  let value = m_android_character__get_mirror.invoke_static_char(args)
  m_android_character__get_mirror.release_args()
  value
}

///|
let m_android_character__mirror : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/AndroidCharacter", b"mirror", b"([CII)Z", true,
)

///|
/// Replace the specified slice of text with the chars' right-to-left mirrors (if any), returning true if any replacements were made.
/// Docs: <https://developer.android.com/reference/android/text/AndroidCharacter#mirror(char[],%20int,%20int)>
pub fn AndroidCharacter::mirror(
  text : @JniRuntime.JCharArray,
  start : Int32,
  count : Int32,
) -> Bool {
  let args = m_android_character__mirror.borrow_args(3)
  let held0 = text.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, start)
  args.set_i32(2, count)
  let value = m_android_character__mirror.invoke_static_bool(args)
  m_android_character__mirror.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_android_character__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/AndroidCharacter", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/AndroidCharacter#AndroidCharacter()>
pub fn AndroidCharacter::new() -> AndroidCharacter {
  let made = m_android_character__new.invoke_new_0()
  match made {
    Some(obj) => AndroidCharacter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AndroidCharacter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] AndroidCharacter::cast(
  obj : T,
) -> AndroidCharacter? {
  @JniRuntime.cast(obj.as_jobject())
}
