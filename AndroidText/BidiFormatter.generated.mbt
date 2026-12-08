///|
/// Utility class for formatting text for display in a potentially opposite-directionality context without garbling.
/// Docs: <https://developer.android.com/reference/android/text/BidiFormatter>
/// java: android.text.BidiFormatter
pub struct BidiFormatter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BidiFormatter with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BidiFormatter with fn from_jobject(obj) {
  BidiFormatter(obj)
}

///|
pub impl @JniRuntime.JavaObject for BidiFormatter with fn static_class_name() {
  Some(b"android/text/BidiFormatter")
}

///|
pub impl Eq for BidiFormatter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BidiFormatter with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BidiFormatter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BidiFormatter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BidiFormatter with Eq::{equal, not_equal}

///|
pub extend BidiFormatter with Hash::{hash_combine, hash}

///|
pub extend BidiFormatter with Show::{output, to_string}

///|
pub impl @debug.Debug for BidiFormatter with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BidiFormatter",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BidiFormatter with @debug.Debug::{to_repr}

///|
pub(open) trait IsBidiFormatter {
  fn as_bidi_formatter(Self) -> BidiFormatter
}

///|
pub impl IsBidiFormatter for BidiFormatter with fn as_bidi_formatter(self) {
  self
}

///|
pub extend BidiFormatter with IsBidiFormatter::{as_bidi_formatter}

///|
pub impl @JavaLang.IsObject for BidiFormatter with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BidiFormatter with @JavaLang.IsObject::{as_object}

///|
let m_bidi_formatter__get_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/BidiFormatter", b"getInstance", b"(Ljava/util/Locale;)Landroid/text/BidiFormatter;",
  true,
)

///|
/// Factory for creating an instance of BidiFormatter given the context locale.
/// Docs: <https://developer.android.com/reference/android/text/BidiFormatter#getInstance(java.util.Locale)>
pub fn[T : @JavaUtil.IsLocale] BidiFormatter::get_instance(
  locale : T,
) -> BidiFormatter? {
  let value = m_bidi_formatter__get_instance.invoke_static_obj_obj(
    locale.as_locale().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(BidiFormatter::from_jobject(obj))
  }
}

///|
let m_bidi_formatter__get_instance_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/BidiFormatter", b"getInstance", b"(Z)Landroid/text/BidiFormatter;",
  true,
)

///|
/// Factory for creating an instance of BidiFormatter given the context directionality.
/// Docs: <https://developer.android.com/reference/android/text/BidiFormatter#getInstance(boolean)>
pub fn BidiFormatter::get_instance_bool(rtl_context : Bool) -> BidiFormatter? {
  let args = m_bidi_formatter__get_instance_bool.borrow_args(1)
  args.set_bool(0, rtl_context)
  let value = m_bidi_formatter__get_instance_bool.invoke_static_obj(args)
  m_bidi_formatter__get_instance_bool.release_args()
  match value {
    None => None
    Some(obj) => Some(BidiFormatter::from_jobject(obj))
  }
}

///|
let m_bidi_formatter__instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/BidiFormatter", b"getInstance", b"()Landroid/text/BidiFormatter;",
  true,
)

///|
/// Factory for creating an instance of BidiFormatter for the default locale directionality.
/// Docs: <https://developer.android.com/reference/android/text/BidiFormatter#getInstance()>
pub fn BidiFormatter::instance() -> BidiFormatter? {
  let value = m_bidi_formatter__instance.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(BidiFormatter::from_jobject(obj))
  }
}

///|
let m_bidi_formatter__is_rtl : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/BidiFormatter", b"isRtl", b"(Ljava/lang/String;)Z", false,
)

///|
/// Estimates the directionality of a string using the default text direction heuristic.
/// Docs: <https://developer.android.com/reference/android/text/BidiFormatter#isRtl(java.lang.String)>
pub fn BidiFormatter::is_rtl(self : BidiFormatter, str : String) -> Bool {
  let args = m_bidi_formatter__is_rtl.borrow_args(1)
  args.set_string(0, str)
  let value = m_bidi_formatter__is_rtl.invoke_bool(self.0, args)
  args.drop_locals()
  m_bidi_formatter__is_rtl.release_args()
  value
}

///|
let m_bidi_formatter__is_rtl_char_sequence : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/BidiFormatter", b"isRtl", b"(Ljava/lang/CharSequence;)Z", false,
)

///|
/// Operates like `#isRtl(String)`, but takes a CharSequence instead of a string
/// Docs: <https://developer.android.com/reference/android/text/BidiFormatter#isRtl(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] BidiFormatter::is_rtl_char_sequence(
  self : BidiFormatter,
  str : T,
) -> Bool {
  let value = m_bidi_formatter__is_rtl_char_sequence.invoke_bool_obj(
    self.0,
    str.to_char_sequence(),
  )
  value
}

///|
let m_bidi_formatter__is_rtl_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/BidiFormatter", b"isRtlContext", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/BidiFormatter#isRtlContext()>
pub fn BidiFormatter::is_rtl_context(self : BidiFormatter) -> Bool {
  let value = m_bidi_formatter__is_rtl_context.invoke_bool_0(self.0)
  value
}

///|
let m_bidi_formatter__stereo_reset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/BidiFormatter", b"getStereoReset", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/BidiFormatter#getStereoReset()>
pub fn BidiFormatter::stereo_reset(self : BidiFormatter) -> Bool {
  let value = m_bidi_formatter__stereo_reset.invoke_bool_0(self.0)
  value
}

///|
let m_bidi_formatter__unicode_wrap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/BidiFormatter", b"unicodeWrap", b"(Ljava/lang/String;)Ljava/lang/String;",
  false,
)

///|
/// Operates like `#unicodeWrap(String, TextDirectionHeuristic, boolean)`, but uses the formatter's default direction estimation algorithm and assumes `isolate` is true.
/// Docs: <https://developer.android.com/reference/android/text/BidiFormatter#unicodeWrap(java.lang.String)>
pub fn BidiFormatter::unicode_wrap(
  self : BidiFormatter,
  str : String,
) -> String? {
  let args = m_bidi_formatter__unicode_wrap.borrow_args(1)
  args.set_string(0, str)
  let value = m_bidi_formatter__unicode_wrap.invoke_string(self.0, args)
  args.drop_locals()
  m_bidi_formatter__unicode_wrap.release_args()
  value
}

///|
let m_bidi_formatter__unicode_wrap_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/BidiFormatter", b"unicodeWrap", b"(Ljava/lang/String;Z)Ljava/lang/String;",
  false,
)

///|
/// Operates like `#unicodeWrap(String, TextDirectionHeuristic, boolean)`, but uses the formatter's default direction estimation algorithm.
/// Docs: <https://developer.android.com/reference/android/text/BidiFormatter#unicodeWrap(java.lang.String,%20boolean)>
pub fn BidiFormatter::unicode_wrap_bool(
  self : BidiFormatter,
  str : String,
  isolate : Bool,
) -> String? {
  let args = m_bidi_formatter__unicode_wrap_bool.borrow_args(2)
  args.set_string(0, str)
  args.set_bool(1, isolate)
  let value = m_bidi_formatter__unicode_wrap_bool.invoke_string(self.0, args)
  args.drop_locals()
  m_bidi_formatter__unicode_wrap_bool.release_args()
  value
}

///|
let m_bidi_formatter__unicode_wrap_char_sequence : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/BidiFormatter", b"unicodeWrap", b"(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;",
  false,
)

///|
/// Operates like `#unicodeWrap(CharSequence, TextDirectionHeuristic, boolean)`, but uses the formatter's default direction estimation algorithm and assumes `isolate` is true.
/// Docs: <https://developer.android.com/reference/android/text/BidiFormatter#unicodeWrap(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] BidiFormatter::unicode_wrap_char_sequence(
  self : BidiFormatter,
  str : T,
) -> @JavaLang.CharSequence? {
  let value = m_bidi_formatter__unicode_wrap_char_sequence.invoke_obj_obj(
    self.0,
    str.to_char_sequence(),
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_bidi_formatter__unicode_wrap_char_sequence_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/BidiFormatter", b"unicodeWrap", b"(Ljava/lang/CharSequence;Z)Ljava/lang/CharSequence;",
  false,
)

///|
/// Operates like `#unicodeWrap(CharSequence, TextDirectionHeuristic, boolean)`, but uses the formatter's default direction estimation algorithm.
/// Docs: <https://developer.android.com/reference/android/text/BidiFormatter#unicodeWrap(java.lang.CharSequence,%20boolean)>
pub fn[T : @JavaLang.ToCharSequence] BidiFormatter::unicode_wrap_char_sequence_bool(
  self : BidiFormatter,
  str : T,
  isolate : Bool,
) -> @JavaLang.CharSequence? {
  let args = m_bidi_formatter__unicode_wrap_char_sequence_bool.borrow_args(2)
  let held0 = str.to_char_sequence()
  args.set_obj(0, held0)
  args.set_bool(1, isolate)
  let value = m_bidi_formatter__unicode_wrap_char_sequence_bool.invoke_obj(
    self.0,
    args,
  )
  m_bidi_formatter__unicode_wrap_char_sequence_bool.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_bidi_formatter__unicode_wrap_char_sequence_text_direction_heuristic : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/BidiFormatter", b"unicodeWrap", b"(Ljava/lang/CharSequence;Landroid/text/TextDirectionHeuristic;)Ljava/lang/CharSequence;",
  false,
)

///|
/// Operates like `#unicodeWrap(CharSequence, TextDirectionHeuristic, boolean)`, but assumes `isolate` is true.
/// Docs: <https://developer.android.com/reference/android/text/BidiFormatter#unicodeWrap(java.lang.CharSequence,%20android.text.TextDirectionHeuristic)>
pub fn[T0 : @JavaLang.ToCharSequence, T1 : IsTextDirectionHeuristic] BidiFormatter::unicode_wrap_char_sequence_text_direction_heuristic(
  self : BidiFormatter,
  str : T0,
  heuristic : T1,
) -> @JavaLang.CharSequence? {
  let value = m_bidi_formatter__unicode_wrap_char_sequence_text_direction_heuristic.invoke_obj_obj_obj(
    self.0,
    str.to_char_sequence(),
    heuristic.as_text_direction_heuristic().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_bidi_formatter__unicode_wrap_char_sequence_text_direction_heuristic_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/BidiFormatter", b"unicodeWrap", b"(Ljava/lang/CharSequence;Landroid/text/TextDirectionHeuristic;Z)Ljava/lang/CharSequence;",
  false,
)

///|
/// Operates like `#unicodeWrap(String, TextDirectionHeuristic, boolean)`, but takes a CharSequence instead of a string
/// Docs: <https://developer.android.com/reference/android/text/BidiFormatter#unicodeWrap(java.lang.CharSequence,%20android.text.TextDirectionHeuristic,%20boolean)>
pub fn[T0 : @JavaLang.ToCharSequence, T1 : IsTextDirectionHeuristic] BidiFormatter::unicode_wrap_char_sequence_text_direction_heuristic_bool(
  self : BidiFormatter,
  str : T0,
  heuristic : T1,
  isolate : Bool,
) -> @JavaLang.CharSequence? {
  let args = m_bidi_formatter__unicode_wrap_char_sequence_text_direction_heuristic_bool.borrow_args(
    3,
  )
  let held0 = str.to_char_sequence()
  args.set_obj(0, held0)
  let held1 = heuristic.as_text_direction_heuristic().as_jobject()
  args.set_obj(1, held1)
  args.set_bool(2, isolate)
  let value = m_bidi_formatter__unicode_wrap_char_sequence_text_direction_heuristic_bool.invoke_obj(
    self.0,
    args,
  )
  m_bidi_formatter__unicode_wrap_char_sequence_text_direction_heuristic_bool.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_bidi_formatter__unicode_wrap_text_direction_heuristic : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/BidiFormatter", b"unicodeWrap", b"(Ljava/lang/String;Landroid/text/TextDirectionHeuristic;)Ljava/lang/String;",
  false,
)

///|
/// Operates like `#unicodeWrap(String, TextDirectionHeuristic, boolean)`, but assumes `isolate` is true.
/// Docs: <https://developer.android.com/reference/android/text/BidiFormatter#unicodeWrap(java.lang.String,%20android.text.TextDirectionHeuristic)>
pub fn[T : IsTextDirectionHeuristic] BidiFormatter::unicode_wrap_text_direction_heuristic(
  self : BidiFormatter,
  str : String,
  heuristic : T,
) -> String? {
  let args = m_bidi_formatter__unicode_wrap_text_direction_heuristic.borrow_args(
    2,
  )
  args.set_string(0, str)
  let held1 = heuristic.as_text_direction_heuristic().as_jobject()
  args.set_obj(1, held1)
  let value = m_bidi_formatter__unicode_wrap_text_direction_heuristic.invoke_string(
    self.0,
    args,
  )
  args.drop_locals()
  m_bidi_formatter__unicode_wrap_text_direction_heuristic.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_bidi_formatter__unicode_wrap_text_direction_heuristic_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/BidiFormatter", b"unicodeWrap", b"(Ljava/lang/String;Landroid/text/TextDirectionHeuristic;Z)Ljava/lang/String;",
  false,
)

///|
/// Formats a string of given directionality for use in plain-text output of the context directionality, so an opposite-directionality string is neither garbled nor garbles its surroundings.
/// Docs: <https://developer.android.com/reference/android/text/BidiFormatter#unicodeWrap(java.lang.String,%20android.text.TextDirectionHeuristic,%20boolean)>
pub fn[T : IsTextDirectionHeuristic] BidiFormatter::unicode_wrap_text_direction_heuristic_bool(
  self : BidiFormatter,
  str : String?,
  heuristic : T,
  isolate : Bool,
) -> String? {
  let args = m_bidi_formatter__unicode_wrap_text_direction_heuristic_bool.borrow_args(
    3,
  )
  args.set_string_opt(0, str)
  let held1 = heuristic.as_text_direction_heuristic().as_jobject()
  args.set_obj(1, held1)
  args.set_bool(2, isolate)
  let value = m_bidi_formatter__unicode_wrap_text_direction_heuristic_bool.invoke_string(
    self.0,
    args,
  )
  args.drop_locals()
  m_bidi_formatter__unicode_wrap_text_direction_heuristic_bool.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] BidiFormatter::cast(
  obj : T,
) -> BidiFormatter? {
  @JniRuntime.cast(obj.as_jobject())
}
