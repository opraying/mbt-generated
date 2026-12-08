///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Normalizer>
/// java: android.icu.text.Normalizer
pub struct Normalizer(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Normalizer with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Normalizer with fn from_jobject(obj) {
  Normalizer(obj)
}

///|
pub impl @JniRuntime.JavaObject for Normalizer with fn static_class_name() {
  Some(b"android/icu/text/Normalizer")
}

///|
pub impl Eq for Normalizer with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Normalizer with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Normalizer with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Normalizer with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Normalizer with Eq::{equal, not_equal}

///|
pub extend Normalizer with Hash::{hash_combine, hash}

///|
pub extend Normalizer with Show::{output, to_string}

///|
pub impl @debug.Debug for Normalizer with fn to_repr(self) {
  @debug.Repr::opaque_("Normalizer", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Normalizer with @debug.Debug::{to_repr}

///|
pub(open) trait IsNormalizer {
  fn as_normalizer(Self) -> Normalizer
}

///|
pub impl IsNormalizer for Normalizer with fn as_normalizer(self) {
  self
}

///|
pub extend Normalizer with IsNormalizer::{as_normalizer}

///|
pub impl @JavaLang.IsCloneable for Normalizer with fn as_cloneable(self) {
  @JavaLang.Cloneable::from_jobject(self.0)
}

///|
pub extend Normalizer with @JavaLang.IsCloneable::{as_cloneable}

///|
pub impl @JavaLang.IsObject for Normalizer with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Normalizer with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Normalizer#COMPARE_CODE_POINT_ORDER>
pub const Normalizer_COMPARE_CODE_POINT_ORDER : Int32 = 32768

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Normalizer#COMPARE_IGNORE_CASE>
pub const Normalizer_COMPARE_IGNORE_CASE : Int32 = 65536

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Normalizer#FOLD_CASE_DEFAULT>
pub const Normalizer_FOLD_CASE_DEFAULT : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Normalizer#FOLD_CASE_EXCLUDE_SPECIAL_I>
pub const Normalizer_FOLD_CASE_EXCLUDE_SPECIAL_I : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Normalizer#INPUT_IS_FCD>
pub const Normalizer_INPUT_IS_FCD : Int32 = 131072

///|
let f_normalizer__maybe : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/Normalizer", b"MAYBE", b"Landroid/icu/text/Normalizer$QuickCheckResult;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Normalizer#MAYBE>
pub fn Normalizer::get_maybe() -> Normalizer_QuickCheckResult? {
  match f_normalizer__maybe.get_static_obj() {
    None => None
    Some(obj) => Some(Normalizer_QuickCheckResult::from_jobject(obj))
  }
}

///|
let f_normalizer__no : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/Normalizer", b"NO", b"Landroid/icu/text/Normalizer$QuickCheckResult;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Normalizer#NO>
pub fn Normalizer::get_no() -> Normalizer_QuickCheckResult? {
  match f_normalizer__no.get_static_obj() {
    None => None
    Some(obj) => Some(Normalizer_QuickCheckResult::from_jobject(obj))
  }
}

///|
let f_normalizer__yes : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/Normalizer", b"YES", b"Landroid/icu/text/Normalizer$QuickCheckResult;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Normalizer#YES>
pub fn Normalizer::get_yes() -> Normalizer_QuickCheckResult? {
  match f_normalizer__yes.get_static_obj() {
    None => None
    Some(obj) => Some(Normalizer_QuickCheckResult::from_jobject(obj))
  }
}

///|
let m_normalizer__clone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Normalizer", b"clone", b"()Ljava/lang/Object;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Normalizer#clone()>
pub fn Normalizer::clone(self : Normalizer) -> @JavaLang.Object? {
  let value = m_normalizer__clone.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_normalizer__compare : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Normalizer", b"compare", b"(Ljava/lang/String;Ljava/lang/String;I)I",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Normalizer#compare(java.lang.String,%20java.lang.String,%20int)>
pub fn Normalizer::compare(s1 : String, s2 : String, options : Int32) -> Int32 {
  let args = m_normalizer__compare.borrow_args(3)
  args.set_string(0, s1)
  args.set_string(1, s2)
  args.set_i32(2, options)
  let value = m_normalizer__compare.invoke_static_i32(args)
  args.drop_locals()
  m_normalizer__compare.release_args()
  value
}

///|
let m_normalizer__compare_array_char_array_char_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Normalizer", b"compare", b"([C[CI)I", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Normalizer#compare(char[],%20char[],%20int)>
pub fn Normalizer::compare_array_char_array_char_int(
  s1 : @JniRuntime.JCharArray,
  s2 : @JniRuntime.JCharArray,
  options : Int32,
) -> Int32 {
  let args = m_normalizer__compare_array_char_array_char_int.borrow_args(3)
  let held0 = s1.as_jobject()
  args.set_obj(0, held0)
  let held1 = s2.as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, options)
  let value = m_normalizer__compare_array_char_array_char_int.invoke_static_i32(
    args,
  )
  m_normalizer__compare_array_char_array_char_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_normalizer__compare_array_char_int_int_array_char_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Normalizer", b"compare", b"([CII[CIII)I", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Normalizer#compare(char[],%20int,%20int,%20char[],%20int,%20int,%20int)>
pub fn Normalizer::compare_array_char_int_int_array_char_int_int_int(
  s1 : @JniRuntime.JCharArray,
  s1start : Int32,
  s1limit : Int32,
  s2 : @JniRuntime.JCharArray,
  s2start : Int32,
  s2limit : Int32,
  options : Int32,
) -> Int32 {
  let args = m_normalizer__compare_array_char_int_int_array_char_int_int_int.borrow_args(
    7,
  )
  let held0 = s1.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, s1start)
  args.set_i32(2, s1limit)
  let held3 = s2.as_jobject()
  args.set_obj(3, held3)
  args.set_i32(4, s2start)
  args.set_i32(5, s2limit)
  args.set_i32(6, options)
  let value = m_normalizer__compare_array_char_int_int_array_char_int_int_int.invoke_static_i32(
    args,
  )
  m_normalizer__compare_array_char_int_int_array_char_int_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  value
}

///|
let m_normalizer__compare_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Normalizer", b"compare", b"(III)I", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Normalizer#compare(int,%20int,%20int)>
pub fn Normalizer::compare_int_int_int(
  char32a : Int32,
  char32b : Int32,
  options : Int32,
) -> Int32 {
  let args = m_normalizer__compare_int_int_int.borrow_args(3)
  args.set_i32(0, char32a)
  args.set_i32(1, char32b)
  args.set_i32(2, options)
  let value = m_normalizer__compare_int_int_int.invoke_static_i32(args)
  m_normalizer__compare_int_int_int.release_args()
  value
}

///|
let m_normalizer__compare_int_string_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Normalizer", b"compare", b"(ILjava/lang/String;I)I", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Normalizer#compare(int,%20java.lang.String,%20int)>
pub fn Normalizer::compare_int_string_int(
  char32a : Int32,
  str2 : String,
  options : Int32,
) -> Int32 {
  let args = m_normalizer__compare_int_string_int.borrow_args(3)
  args.set_i32(0, char32a)
  args.set_string(1, str2)
  args.set_i32(2, options)
  let value = m_normalizer__compare_int_string_int.invoke_static_i32(args)
  args.drop_locals()
  m_normalizer__compare_int_string_int.release_args()
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] Normalizer::cast(obj : T) -> Normalizer? {
  @JniRuntime.cast(obj.as_jobject())
}
