///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Bidi>
/// java: android.icu.text.Bidi
pub struct Bidi(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Bidi with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Bidi with fn from_jobject(obj) {
  Bidi(obj)
}

///|
pub impl @JniRuntime.JavaObject for Bidi with fn static_class_name() {
  Some(b"android/icu/text/Bidi")
}

///|
pub impl Eq for Bidi with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Bidi with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Bidi with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Bidi with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Bidi with Eq::{equal, not_equal}

///|
pub extend Bidi with Hash::{hash_combine, hash}

///|
pub extend Bidi with Show::{output, to_string}

///|
pub impl @debug.Debug for Bidi with fn to_repr(self) {
  @debug.Repr::opaque_("Bidi", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Bidi with @debug.Debug::{to_repr}

///|
pub(open) trait IsBidi {
  fn as_bidi(Self) -> Bidi
}

///|
pub impl IsBidi for Bidi with fn as_bidi(self) {
  self
}

///|
pub extend Bidi with IsBidi::{as_bidi}

///|
pub impl @JavaLang.IsObject for Bidi with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Bidi with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Bidi#DIRECTION_DEFAULT_LEFT_TO_RIGHT>
pub const Bidi_DIRECTION_DEFAULT_LEFT_TO_RIGHT : Int32 = 126

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Bidi#DIRECTION_DEFAULT_RIGHT_TO_LEFT>
pub const Bidi_DIRECTION_DEFAULT_RIGHT_TO_LEFT : Int32 = 127

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Bidi#DIRECTION_LEFT_TO_RIGHT>
pub const Bidi_DIRECTION_LEFT_TO_RIGHT : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Bidi#DIRECTION_RIGHT_TO_LEFT>
pub const Bidi_DIRECTION_RIGHT_TO_LEFT : Int32 = 1

///|
let f_bidi__do_mirroring : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/Bidi", b"DO_MIRRORING", b"S", true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Bidi#DO_MIRRORING>
pub fn Bidi::get_do_mirroring() -> Int16 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  f_bidi__do_mirroring.get_static_i16()
}

///|
pub fn Bidi::do_mirroring_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let f_bidi__insert_lrm_for_numeric : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/Bidi", b"INSERT_LRM_FOR_NUMERIC", b"S", true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Bidi#INSERT_LRM_FOR_NUMERIC>
pub fn Bidi::get_insert_lrm_for_numeric() -> Int16 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  f_bidi__insert_lrm_for_numeric.get_static_i16()
}

///|
pub fn Bidi::insert_lrm_for_numeric_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let f_bidi__keep_base_combining : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/Bidi", b"KEEP_BASE_COMBINING", b"S", true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Bidi#KEEP_BASE_COMBINING>
pub fn Bidi::get_keep_base_combining() -> Int16 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  f_bidi__keep_base_combining.get_static_i16()
}

///|
pub fn Bidi::keep_base_combining_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let f_bidi__level_default_ltr : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/Bidi", b"LEVEL_DEFAULT_LTR", b"B", true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Bidi#LEVEL_DEFAULT_LTR>
pub fn Bidi::get_level_default_ltr() -> Byte raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  f_bidi__level_default_ltr.get_static_byte()
}

///|
pub fn Bidi::level_default_ltr_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let f_bidi__level_default_rtl : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/Bidi", b"LEVEL_DEFAULT_RTL", b"B", true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Bidi#LEVEL_DEFAULT_RTL>
pub fn Bidi::get_level_default_rtl() -> Byte raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  f_bidi__level_default_rtl.get_static_byte()
}

///|
pub fn Bidi::level_default_rtl_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let f_bidi__level_override : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/Bidi", b"LEVEL_OVERRIDE", b"B", true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Bidi#LEVEL_OVERRIDE>
pub fn Bidi::get_level_override() -> Byte raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  f_bidi__level_override.get_static_byte()
}

///|
pub fn Bidi::level_override_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let f_bidi__ltr : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/Bidi", b"LTR", b"B", true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Bidi#LTR>
pub fn Bidi::get_ltr() -> Byte raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  f_bidi__ltr.get_static_byte()
}

///|
pub fn Bidi::ltr_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Bidi#MAP_NOWHERE>
pub const Bidi_MAP_NOWHERE : Int32 = -1

///|
let f_bidi__max_explicit_level : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/Bidi", b"MAX_EXPLICIT_LEVEL", b"B", true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Bidi#MAX_EXPLICIT_LEVEL>
pub fn Bidi::get_max_explicit_level() -> Byte raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  f_bidi__max_explicit_level.get_static_byte()
}

///|
pub fn Bidi::max_explicit_level_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let f_bidi__mixed : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/Bidi", b"MIXED", b"B", true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Bidi#MIXED>
pub fn Bidi::get_mixed() -> Byte raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  f_bidi__mixed.get_static_byte()
}

///|
pub fn Bidi::mixed_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let f_bidi__neutral : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/Bidi", b"NEUTRAL", b"B", true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Bidi#NEUTRAL>
pub fn Bidi::get_neutral() -> Byte raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  f_bidi__neutral.get_static_byte()
}

///|
pub fn Bidi::neutral_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Bidi#OPTION_DEFAULT>
pub const Bidi_OPTION_DEFAULT : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Bidi#OPTION_INSERT_MARKS>
pub const Bidi_OPTION_INSERT_MARKS : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Bidi#OPTION_REMOVE_CONTROLS>
pub const Bidi_OPTION_REMOVE_CONTROLS : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Bidi#OPTION_STREAMING>
pub const Bidi_OPTION_STREAMING : Int32 = 4

///|
let f_bidi__output_reverse : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/Bidi", b"OUTPUT_REVERSE", b"S", true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Bidi#OUTPUT_REVERSE>
pub fn Bidi::get_output_reverse() -> Int16 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  f_bidi__output_reverse.get_static_i16()
}

///|
pub fn Bidi::output_reverse_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let f_bidi__remove_bidi_controls : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/Bidi", b"REMOVE_BIDI_CONTROLS", b"S", true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Bidi#REMOVE_BIDI_CONTROLS>
pub fn Bidi::get_remove_bidi_controls() -> Int16 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  f_bidi__remove_bidi_controls.get_static_i16()
}

///|
pub fn Bidi::remove_bidi_controls_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let f_bidi__reorder_default : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/Bidi", b"REORDER_DEFAULT", b"S", true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Bidi#REORDER_DEFAULT>
pub fn Bidi::get_reorder_default() -> Int16 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  f_bidi__reorder_default.get_static_i16()
}

///|
pub fn Bidi::reorder_default_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let f_bidi__reorder_group_numbers_with_r : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/Bidi", b"REORDER_GROUP_NUMBERS_WITH_R", b"S", true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Bidi#REORDER_GROUP_NUMBERS_WITH_R>
pub fn Bidi::get_reorder_group_numbers_with_r() -> Int16 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  f_bidi__reorder_group_numbers_with_r.get_static_i16()
}

///|
pub fn Bidi::reorder_group_numbers_with_r_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let f_bidi__reorder_inverse_for_numbers_special : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/Bidi", b"REORDER_INVERSE_FOR_NUMBERS_SPECIAL", b"S", true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Bidi#REORDER_INVERSE_FOR_NUMBERS_SPECIAL>
pub fn Bidi::get_reorder_inverse_for_numbers_special() -> Int16 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  f_bidi__reorder_inverse_for_numbers_special.get_static_i16()
}

///|
pub fn Bidi::reorder_inverse_for_numbers_special_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let f_bidi__reorder_inverse_like_direct : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/Bidi", b"REORDER_INVERSE_LIKE_DIRECT", b"S", true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Bidi#REORDER_INVERSE_LIKE_DIRECT>
pub fn Bidi::get_reorder_inverse_like_direct() -> Int16 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  f_bidi__reorder_inverse_like_direct.get_static_i16()
}

///|
pub fn Bidi::reorder_inverse_like_direct_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let f_bidi__reorder_inverse_numbers_as_l : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/Bidi", b"REORDER_INVERSE_NUMBERS_AS_L", b"S", true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Bidi#REORDER_INVERSE_NUMBERS_AS_L>
pub fn Bidi::get_reorder_inverse_numbers_as_l() -> Int16 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  f_bidi__reorder_inverse_numbers_as_l.get_static_i16()
}

///|
pub fn Bidi::reorder_inverse_numbers_as_l_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let f_bidi__reorder_numbers_special : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/Bidi", b"REORDER_NUMBERS_SPECIAL", b"S", true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Bidi#REORDER_NUMBERS_SPECIAL>
pub fn Bidi::get_reorder_numbers_special() -> Int16 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  f_bidi__reorder_numbers_special.get_static_i16()
}

///|
pub fn Bidi::reorder_numbers_special_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let f_bidi__reorder_runs_only : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/Bidi", b"REORDER_RUNS_ONLY", b"S", true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Bidi#REORDER_RUNS_ONLY>
pub fn Bidi::get_reorder_runs_only() -> Int16 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  f_bidi__reorder_runs_only.get_static_i16()
}

///|
pub fn Bidi::reorder_runs_only_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let f_bidi__rtl : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/Bidi", b"RTL", b"B", true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Bidi#RTL>
pub fn Bidi::get_rtl() -> Byte raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  f_bidi__rtl.get_static_byte()
}

///|
pub fn Bidi::rtl_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_bidi__base_is_left_to_right : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Bidi", b"baseIsLeftToRight", b"()Z", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Bidi#baseIsLeftToRight()>
pub fn Bidi::base_is_left_to_right(
  self : Bidi,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_bidi__base_is_left_to_right.invoke_bool_0(self.0)
  value
}

///|
pub fn Bidi::base_is_left_to_right_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_bidi__base_level : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Bidi", b"getBaseLevel", b"()I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Bidi#getBaseLevel()>
pub fn Bidi::base_level(self : Bidi) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_bidi__base_level.invoke_i32_0(self.0)
  value
}

///|
pub fn Bidi::base_level_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_bidi__count_paragraphs : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Bidi", b"countParagraphs", b"()I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Bidi#countParagraphs()>
pub fn Bidi::count_paragraphs(self : Bidi) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_bidi__count_paragraphs.invoke_i32_0(self.0)
  value
}

///|
pub fn Bidi::count_paragraphs_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_bidi__count_runs : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Bidi", b"countRuns", b"()I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Bidi#countRuns()>
pub fn Bidi::count_runs(self : Bidi) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_bidi__count_runs.invoke_i32_0(self.0)
  value
}

///|
pub fn Bidi::count_runs_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_bidi__create_line_bidi : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Bidi", b"createLineBidi", b"(II)Landroid/icu/text/Bidi;", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Bidi#createLineBidi(int,%20int)>
pub fn Bidi::create_line_bidi(
  self : Bidi,
  line_start : Int32,
  line_limit : Int32,
) -> Bidi? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_bidi__create_line_bidi.invoke_obj_i32_i32(
    self.0,
    line_start,
    line_limit,
  )
  match value {
    None => None
    Some(obj) => Some(Bidi::from_jobject(obj))
  }
}

///|
pub fn Bidi::create_line_bidi_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_bidi__custom_classifier : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Bidi", b"getCustomClassifier", b"()Landroid/icu/text/BidiClassifier;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Bidi#getCustomClassifier()>
pub fn Bidi::custom_classifier(
  self : Bidi,
) -> BidiClassifier? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_bidi__custom_classifier.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(BidiClassifier::from_jobject(obj))
  }
}

///|
pub fn Bidi::custom_classifier_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_bidi__direction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Bidi", b"getDirection", b"()B", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Bidi#getDirection()>
pub fn Bidi::direction(self : Bidi) -> Byte raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_bidi__direction.invoke_byte_0(self.0)
  value
}

///|
pub fn Bidi::direction_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_bidi__get_base_direction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Bidi", b"getBaseDirection", b"(Ljava/lang/CharSequence;)B",
  true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Bidi#getBaseDirection(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] Bidi::get_base_direction(
  paragraph : T,
) -> Byte raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_bidi__get_base_direction.borrow_args(1)
  let held0 = paragraph.to_char_sequence()
  args.set_obj(0, held0)
  let value = m_bidi__get_base_direction.invoke_static_byte(args)
  m_bidi__get_base_direction.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
pub fn Bidi::get_base_direction_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_bidi__get_customized_class : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Bidi", b"getCustomizedClass", b"(I)I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Bidi#getCustomizedClass(int)>
pub fn Bidi::get_customized_class(
  self : Bidi,
  c : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_bidi__get_customized_class.invoke_i32_i32(self.0, c)
  value
}

///|
pub fn Bidi::get_customized_class_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_bidi__get_level_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Bidi", b"getLevelAt", b"(I)B", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Bidi#getLevelAt(int)>
pub fn Bidi::get_level_at(
  self : Bidi,
  char_index : Int32,
) -> Byte raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_bidi__get_level_at.borrow_args(1)
  args.set_i32(0, char_index)
  let value = m_bidi__get_level_at.invoke_byte(self.0, args)
  m_bidi__get_level_at.release_args()
  value
}

///|
pub fn Bidi::get_level_at_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_bidi__get_logical_index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Bidi", b"getLogicalIndex", b"(I)I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Bidi#getLogicalIndex(int)>
pub fn Bidi::get_logical_index(
  self : Bidi,
  visual_index : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_bidi__get_logical_index.invoke_i32_i32(self.0, visual_index)
  value
}

///|
pub fn Bidi::get_logical_index_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_bidi__get_logical_run : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Bidi", b"getLogicalRun", b"(I)Landroid/icu/text/BidiRun;", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Bidi#getLogicalRun(int)>
pub fn Bidi::get_logical_run(
  self : Bidi,
  logical_position : Int32,
) -> BidiRun? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_bidi__get_logical_run.invoke_obj_i32(self.0, logical_position)
  match value {
    None => None
    Some(obj) => Some(BidiRun::from_jobject(obj))
  }
}

///|
pub fn Bidi::get_logical_run_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_bidi__get_paragraph : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Bidi", b"getParagraph", b"(I)Landroid/icu/text/BidiRun;", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Bidi#getParagraph(int)>
pub fn Bidi::get_paragraph(
  self : Bidi,
  char_index : Int32,
) -> BidiRun? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_bidi__get_paragraph.invoke_obj_i32(self.0, char_index)
  match value {
    None => None
    Some(obj) => Some(BidiRun::from_jobject(obj))
  }
}

///|
pub fn Bidi::get_paragraph_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_bidi__get_paragraph_by_index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Bidi", b"getParagraphByIndex", b"(I)Landroid/icu/text/BidiRun;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Bidi#getParagraphByIndex(int)>
pub fn Bidi::get_paragraph_by_index(
  self : Bidi,
  para_index : Int32,
) -> BidiRun? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_bidi__get_paragraph_by_index.invoke_obj_i32(self.0, para_index)
  match value {
    None => None
    Some(obj) => Some(BidiRun::from_jobject(obj))
  }
}

///|
pub fn Bidi::get_paragraph_by_index_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_bidi__get_paragraph_index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Bidi", b"getParagraphIndex", b"(I)I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Bidi#getParagraphIndex(int)>
pub fn Bidi::get_paragraph_index(
  self : Bidi,
  char_index : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_bidi__get_paragraph_index.invoke_i32_i32(self.0, char_index)
  value
}

///|
pub fn Bidi::get_paragraph_index_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_bidi__get_run_level : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Bidi", b"getRunLevel", b"(I)I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Bidi#getRunLevel(int)>
pub fn Bidi::get_run_level(
  self : Bidi,
  run : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_bidi__get_run_level.invoke_i32_i32(self.0, run)
  value
}

///|
pub fn Bidi::get_run_level_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_bidi__get_run_limit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Bidi", b"getRunLimit", b"(I)I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Bidi#getRunLimit(int)>
pub fn Bidi::get_run_limit(
  self : Bidi,
  run : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_bidi__get_run_limit.invoke_i32_i32(self.0, run)
  value
}

///|
pub fn Bidi::get_run_limit_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_bidi__get_run_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Bidi", b"getRunStart", b"(I)I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Bidi#getRunStart(int)>
pub fn Bidi::get_run_start(
  self : Bidi,
  run : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_bidi__get_run_start.invoke_i32_i32(self.0, run)
  value
}

///|
pub fn Bidi::get_run_start_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_bidi__get_visual_index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Bidi", b"getVisualIndex", b"(I)I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Bidi#getVisualIndex(int)>
pub fn Bidi::get_visual_index(
  self : Bidi,
  logical_index : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_bidi__get_visual_index.invoke_i32_i32(self.0, logical_index)
  value
}

///|
pub fn Bidi::get_visual_index_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_bidi__get_visual_run : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Bidi", b"getVisualRun", b"(I)Landroid/icu/text/BidiRun;", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Bidi#getVisualRun(int)>
pub fn Bidi::get_visual_run(
  self : Bidi,
  run_index : Int32,
) -> BidiRun? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_bidi__get_visual_run.invoke_obj_i32(self.0, run_index)
  match value {
    None => None
    Some(obj) => Some(BidiRun::from_jobject(obj))
  }
}

///|
pub fn Bidi::get_visual_run_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_bidi__invert_map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Bidi", b"invertMap", b"([I)[I", true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Bidi#invertMap(int[])>
pub fn Bidi::invert_map(
  src_map : @JniRuntime.JIntArray,
) -> @JniRuntime.JIntArray? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_bidi__invert_map.invoke_static_obj_obj(src_map.as_jobject())
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

///|
pub fn Bidi::invert_map_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_bidi__is_inverse : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Bidi", b"isInverse", b"()Z", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Bidi#isInverse()>
pub fn Bidi::is_inverse(self : Bidi) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_bidi__is_inverse.invoke_bool_0(self.0)
  value
}

///|
pub fn Bidi::is_inverse_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_bidi__is_left_to_right : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Bidi", b"isLeftToRight", b"()Z", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Bidi#isLeftToRight()>
pub fn Bidi::is_left_to_right(self : Bidi) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_bidi__is_left_to_right.invoke_bool_0(self.0)
  value
}

///|
pub fn Bidi::is_left_to_right_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_bidi__is_mixed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Bidi", b"isMixed", b"()Z", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Bidi#isMixed()>
pub fn Bidi::is_mixed(self : Bidi) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_bidi__is_mixed.invoke_bool_0(self.0)
  value
}

///|
pub fn Bidi::is_mixed_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_bidi__is_order_paragraphs_ltr : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Bidi", b"isOrderParagraphsLTR", b"()Z", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Bidi#isOrderParagraphsLTR()>
pub fn Bidi::is_order_paragraphs_ltr(
  self : Bidi,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_bidi__is_order_paragraphs_ltr.invoke_bool_0(self.0)
  value
}

///|
pub fn Bidi::is_order_paragraphs_ltr_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_bidi__is_right_to_left : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Bidi", b"isRightToLeft", b"()Z", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Bidi#isRightToLeft()>
pub fn Bidi::is_right_to_left(self : Bidi) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_bidi__is_right_to_left.invoke_bool_0(self.0)
  value
}

///|
pub fn Bidi::is_right_to_left_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_bidi__length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Bidi", b"getLength", b"()I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Bidi#getLength()>
pub fn Bidi::length(self : Bidi) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_bidi__length.invoke_i32_0(self.0)
  value
}

///|
pub fn Bidi::length_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_bidi__levels : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Bidi", b"getLevels", b"()[B", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Bidi#getLevels()>
pub fn Bidi::levels(
  self : Bidi,
) -> @JniRuntime.JByteArray? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_bidi__levels.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
pub fn Bidi::levels_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_bidi__logical_map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Bidi", b"getLogicalMap", b"()[I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Bidi#getLogicalMap()>
pub fn Bidi::logical_map(
  self : Bidi,
) -> @JniRuntime.JIntArray? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_bidi__logical_map.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

///|
pub fn Bidi::logical_map_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_bidi__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Bidi", b"<init>", b"()V", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Bidi#Bidi()>
pub fn Bidi::new() -> Bidi raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let made = m_bidi__new.invoke_new_0()
  match made {
    Some(obj) => Bidi::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Bidi::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn Bidi::new_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_bidi__new_array_char_int_array_byte_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Bidi", b"<init>", b"([CI[BIII)V", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Bidi#Bidi(char[],%20int,%20byte[],%20int,%20int,%20int)>
pub fn Bidi::new_array_char_int_array_byte_int_int_int(
  text : @JniRuntime.JCharArray,
  text_start : Int32,
  embeddings : @JniRuntime.JByteArray,
  emb_start : Int32,
  paragraph_length : Int32,
  flags : Int32,
) -> Bidi raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_bidi__new_array_char_int_array_byte_int_int_int.borrow_args(6)
  let held0 = text.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, text_start)
  let held2 = embeddings.as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, emb_start)
  args.set_i32(4, paragraph_length)
  args.set_i32(5, flags)
  let made = m_bidi__new_array_char_int_array_byte_int_int_int.invoke_new(args)
  m_bidi__new_array_char_int_array_byte_int_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => Bidi::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Bidi::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn Bidi::new_array_char_int_array_byte_int_int_int_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_bidi__new_attributed_character_iterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Bidi", b"<init>", b"(Ljava/text/AttributedCharacterIterator;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Bidi#Bidi(java.text.AttributedCharacterIterator)>
pub fn[T : @JavaText.IsAttributedCharacterIterator] Bidi::new_attributed_character_iterator(
  paragraph : T,
) -> Bidi raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let made = m_bidi__new_attributed_character_iterator.invoke_new_obj(
    paragraph.as_attributed_character_iterator().as_jobject(),
  )
  match made {
    Some(obj) => Bidi::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Bidi::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn Bidi::new_attributed_character_iterator_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_bidi__new_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Bidi", b"<init>", b"(II)V", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Bidi#Bidi(int,%20int)>
pub fn Bidi::new_int_int(
  max_length : Int32,
  max_run_count : Int32,
) -> Bidi raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_bidi__new_int_int.borrow_args(2)
  args.set_i32(0, max_length)
  args.set_i32(1, max_run_count)
  let made = m_bidi__new_int_int.invoke_new(args)
  m_bidi__new_int_int.release_args()
  match made {
    Some(obj) => Bidi::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Bidi::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn Bidi::new_int_int_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_bidi__new_string_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Bidi", b"<init>", b"(Ljava/lang/String;I)V", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Bidi#Bidi(java.lang.String,%20int)>
pub fn Bidi::new_string_int(
  paragraph : String,
  flags : Int32,
) -> Bidi raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_bidi__new_string_int.borrow_args(2)
  args.set_string(0, paragraph)
  args.set_i32(1, flags)
  let made = m_bidi__new_string_int.invoke_new(args)
  args.drop_locals()
  m_bidi__new_string_int.release_args()
  match made {
    Some(obj) => Bidi::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Bidi::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn Bidi::new_string_int_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_bidi__order_paragraphs_ltr : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Bidi", b"orderParagraphsLTR", b"(Z)V", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Bidi#orderParagraphsLTR(boolean)>
pub fn Bidi::order_paragraphs_ltr(
  self : Bidi,
  ordar_para_ltr : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_bidi__order_paragraphs_ltr.invoke_void_bool(self.0, ordar_para_ltr)
}

///|
pub fn Bidi::order_paragraphs_ltr_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_bidi__para_level : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Bidi", b"getParaLevel", b"()B", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Bidi#getParaLevel()>
pub fn Bidi::para_level(self : Bidi) -> Byte raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_bidi__para_level.invoke_byte_0(self.0)
  value
}

///|
pub fn Bidi::para_level_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_bidi__processed_length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Bidi", b"getProcessedLength", b"()I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Bidi#getProcessedLength()>
pub fn Bidi::processed_length(self : Bidi) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_bidi__processed_length.invoke_i32_0(self.0)
  value
}

///|
pub fn Bidi::processed_length_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_bidi__reorder_logical : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Bidi", b"reorderLogical", b"([B)[I", true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Bidi#reorderLogical(byte[])>
pub fn Bidi::reorder_logical(
  levels : @JniRuntime.JByteArray,
) -> @JniRuntime.JIntArray? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_bidi__reorder_logical.invoke_static_obj_obj(levels.as_jobject())
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

///|
pub fn Bidi::reorder_logical_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_bidi__reorder_visual : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Bidi", b"reorderVisual", b"([B)[I", true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Bidi#reorderVisual(byte[])>
pub fn Bidi::reorder_visual(
  levels : @JniRuntime.JByteArray,
) -> @JniRuntime.JIntArray? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_bidi__reorder_visual.invoke_static_obj_obj(levels.as_jobject())
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

///|
pub fn Bidi::reorder_visual_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_bidi__reorder_visually : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Bidi", b"reorderVisually", b"([BI[Ljava/lang/Object;II)V", true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Bidi#reorderVisually(byte[],%20int,%20java.lang.Object[],%20int,%20int)>
pub fn Bidi::reorder_visually(
  levels : @JniRuntime.JByteArray,
  level_start : Int32,
  objects : @JniRuntime.JObjectArray[@JavaLang.Object],
  object_start : Int32,
  count : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_bidi__reorder_visually.borrow_args(5)
  let held0 = levels.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, level_start)
  let held2 = objects.as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, object_start)
  args.set_i32(4, count)
  m_bidi__reorder_visually.invoke_static_void(args)
  m_bidi__reorder_visually.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
}

///|
pub fn Bidi::reorder_visually_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_bidi__reordering_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Bidi", b"getReorderingMode", b"()I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Bidi#getReorderingMode()>
pub fn Bidi::reordering_mode(self : Bidi) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_bidi__reordering_mode.invoke_i32_0(self.0)
  value
}

///|
pub fn Bidi::reordering_mode_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_bidi__reordering_options : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Bidi", b"getReorderingOptions", b"()I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Bidi#getReorderingOptions()>
pub fn Bidi::reordering_options(
  self : Bidi,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_bidi__reordering_options.invoke_i32_0(self.0)
  value
}

///|
pub fn Bidi::reordering_options_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_bidi__requires_bidi : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Bidi", b"requiresBidi", b"([CII)Z", true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Bidi#requiresBidi(char[],%20int,%20int)>
pub fn Bidi::requires_bidi(
  text : @JniRuntime.JCharArray,
  start : Int32,
  limit : Int32,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_bidi__requires_bidi.borrow_args(3)
  let held0 = text.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, start)
  args.set_i32(2, limit)
  let value = m_bidi__requires_bidi.invoke_static_bool(args)
  m_bidi__requires_bidi.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
pub fn Bidi::requires_bidi_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_bidi__result_length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Bidi", b"getResultLength", b"()I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Bidi#getResultLength()>
pub fn Bidi::result_length(self : Bidi) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_bidi__result_length.invoke_i32_0(self.0)
  value
}

///|
pub fn Bidi::result_length_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_bidi__run_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Bidi", b"getRunCount", b"()I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Bidi#getRunCount()>
pub fn Bidi::run_count(self : Bidi) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_bidi__run_count.invoke_i32_0(self.0)
  value
}

///|
pub fn Bidi::run_count_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_bidi__set_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Bidi", b"setContext", b"(Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Bidi#setContext(java.lang.String,%20java.lang.String)>
pub fn Bidi::set_context(
  self : Bidi,
  prologue : String,
  epilogue : String,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_bidi__set_context.borrow_args(2)
  args.set_string(0, prologue)
  args.set_string(1, epilogue)
  m_bidi__set_context.invoke_void(self.0, args)
  args.drop_locals()
  m_bidi__set_context.release_args()
}

///|
pub fn Bidi::set_context_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_bidi__set_custom_classifier : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Bidi", b"setCustomClassifier", b"(Landroid/icu/text/BidiClassifier;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Bidi#setCustomClassifier(android.icu.text.BidiClassifier)>
pub fn[T : IsBidiClassifier] Bidi::set_custom_classifier(
  self : Bidi,
  classifier : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_bidi__set_custom_classifier.invoke_void_obj(
    self.0,
    classifier.as_bidi_classifier().as_jobject(),
  )
}

///|
pub fn Bidi::set_custom_classifier_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_bidi__set_inverse : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Bidi", b"setInverse", b"(Z)V", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Bidi#setInverse(boolean)>
pub fn Bidi::set_inverse(
  self : Bidi,
  is_inverse : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_bidi__set_inverse.invoke_void_bool(self.0, is_inverse)
}

///|
pub fn Bidi::set_inverse_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_bidi__set_line : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Bidi", b"setLine", b"(II)Landroid/icu/text/Bidi;", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Bidi#setLine(int,%20int)>
pub fn Bidi::set_line(
  self : Bidi,
  start : Int32,
  limit : Int32,
) -> Bidi? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_bidi__set_line.invoke_obj_i32_i32(self.0, start, limit)
  match value {
    None => None
    Some(obj) => Some(Bidi::from_jobject(obj))
  }
}

///|
pub fn Bidi::set_line_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_bidi__set_para : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Bidi", b"setPara", b"(Ljava/text/AttributedCharacterIterator;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Bidi#setPara(java.text.AttributedCharacterIterator)>
pub fn[T : @JavaText.IsAttributedCharacterIterator] Bidi::set_para(
  self : Bidi,
  paragraph : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_bidi__set_para.invoke_void_obj(
    self.0,
    paragraph.as_attributed_character_iterator().as_jobject(),
  )
}

///|
pub fn Bidi::set_para_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_bidi__set_para_array_char_byte_array_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Bidi", b"setPara", b"([CB[B)V", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Bidi#setPara(char[],%20byte,%20byte[])>
pub fn Bidi::set_para_array_char_byte_array_byte(
  self : Bidi,
  chars : @JniRuntime.JCharArray,
  para_level : Byte,
  embedding_levels : @JniRuntime.JByteArray,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_bidi__set_para_array_char_byte_array_byte.borrow_args(3)
  let held0 = chars.as_jobject()
  args.set_obj(0, held0)
  args.set_byte(1, para_level)
  let held2 = embedding_levels.as_jobject()
  args.set_obj(2, held2)
  m_bidi__set_para_array_char_byte_array_byte.invoke_void(self.0, args)
  m_bidi__set_para_array_char_byte_array_byte.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
}

///|
pub fn Bidi::set_para_array_char_byte_array_byte_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_bidi__set_para_string_byte_array_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Bidi", b"setPara", b"(Ljava/lang/String;B[B)V", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Bidi#setPara(java.lang.String,%20byte,%20byte[])>
pub fn Bidi::set_para_string_byte_array_byte(
  self : Bidi,
  text : String,
  para_level : Byte,
  embedding_levels : @JniRuntime.JByteArray,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_bidi__set_para_string_byte_array_byte.borrow_args(3)
  args.set_string(0, text)
  args.set_byte(1, para_level)
  let held2 = embedding_levels.as_jobject()
  args.set_obj(2, held2)
  m_bidi__set_para_string_byte_array_byte.invoke_void(self.0, args)
  args.drop_locals()
  m_bidi__set_para_string_byte_array_byte.release_args()
  @JniRuntime.keepalive(held2)
}

///|
pub fn Bidi::set_para_string_byte_array_byte_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_bidi__set_reordering_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Bidi", b"setReorderingMode", b"(I)V", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Bidi#setReorderingMode(int)>
pub fn Bidi::set_reordering_mode(
  self : Bidi,
  reordering_mode : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_bidi__set_reordering_mode.invoke_void_i32(self.0, reordering_mode)
}

///|
pub fn Bidi::set_reordering_mode_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_bidi__set_reordering_options : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Bidi", b"setReorderingOptions", b"(I)V", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Bidi#setReorderingOptions(int)>
pub fn Bidi::set_reordering_options(
  self : Bidi,
  options : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_bidi__set_reordering_options.invoke_void_i32(self.0, options)
}

///|
pub fn Bidi::set_reordering_options_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_bidi__text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Bidi", b"getText", b"()[C", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Bidi#getText()>
pub fn Bidi::text(
  self : Bidi,
) -> @JniRuntime.JCharArray? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_bidi__text.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JCharArray::from_jobject(obj))
  }
}

///|
pub fn Bidi::text_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_bidi__text_as_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Bidi", b"getTextAsString", b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Bidi#getTextAsString()>
pub fn Bidi::text_as_string(self : Bidi) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_bidi__text_as_string.invoke_string_0(self.0)
  value
}

///|
pub fn Bidi::text_as_string_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_bidi__visual_map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Bidi", b"getVisualMap", b"()[I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Bidi#getVisualMap()>
pub fn Bidi::visual_map(
  self : Bidi,
) -> @JniRuntime.JIntArray? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_bidi__visual_map.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

///|
pub fn Bidi::visual_map_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_bidi__write_reordered : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Bidi", b"writeReordered", b"(I)Ljava/lang/String;", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Bidi#writeReordered(int)>
pub fn Bidi::write_reordered(
  self : Bidi,
  options : Int32,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_bidi__write_reordered.invoke_string_i32(self.0, options)
  value
}

///|
pub fn Bidi::write_reordered_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_bidi__write_reverse : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Bidi", b"writeReverse", b"(Ljava/lang/String;I)Ljava/lang/String;",
  true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Bidi#writeReverse(java.lang.String,%20int)>
pub fn Bidi::write_reverse(
  src : String,
  options : Int32,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_bidi__write_reverse.borrow_args(2)
  args.set_string(0, src)
  args.set_i32(1, options)
  let value = m_bidi__write_reverse.invoke_static_string(args)
  args.drop_locals()
  m_bidi__write_reverse.release_args()
  value
}

///|
pub fn Bidi::write_reverse_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] Bidi::cast(obj : T) -> Bidi? {
  @JniRuntime.cast(obj.as_jobject())
}
