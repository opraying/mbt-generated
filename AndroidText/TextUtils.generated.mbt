///|
/// Docs: <https://developer.android.com/reference/android/text/TextUtils>
/// java: android.text.TextUtils
pub struct TextUtils(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TextUtils with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TextUtils with fn from_jobject(obj) {
  TextUtils(obj)
}

///|
pub impl @JniRuntime.JavaObject for TextUtils with fn static_class_name() {
  Some(b"android/text/TextUtils")
}

///|
pub impl Eq for TextUtils with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TextUtils with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TextUtils with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TextUtils with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TextUtils with Eq::{equal, not_equal}

///|
pub extend TextUtils with Hash::{hash_combine, hash}

///|
pub extend TextUtils with Show::{output, to_string}

///|
pub impl @debug.Debug for TextUtils with fn to_repr(self) {
  @debug.Repr::opaque_("TextUtils", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend TextUtils with @debug.Debug::{to_repr}

///|
pub(open) trait IsTextUtils {
  fn as_text_utils(Self) -> TextUtils
}

///|
pub impl IsTextUtils for TextUtils with fn as_text_utils(self) {
  self
}

///|
pub extend TextUtils with IsTextUtils::{as_text_utils}

///|
pub impl @JavaLang.IsObject for TextUtils with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TextUtils with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/text/TextUtils#CAP_MODE_CHARACTERS>
pub const TextUtils_CAP_MODE_CHARACTERS : Int32 = 4096

///|
/// Docs: <https://developer.android.com/reference/android/text/TextUtils#CAP_MODE_SENTENCES>
pub const TextUtils_CAP_MODE_SENTENCES : Int32 = 16384

///|
/// Docs: <https://developer.android.com/reference/android/text/TextUtils#CAP_MODE_WORDS>
pub const TextUtils_CAP_MODE_WORDS : Int32 = 8192

///|
let f_text_utils__char_sequence_creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/text/TextUtils", b"CHAR_SEQUENCE_CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Ljava/lang/CharSequence;>;
/// Docs: <https://developer.android.com/reference/android/text/TextUtils#CHAR_SEQUENCE_CREATOR>
pub fn TextUtils::get_char_sequence_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
]? {
  match f_text_utils__char_sequence_creator.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidOs.Parcelable_Creator::from_jobject(obj))
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/text/TextUtils#SAFE_STRING_FLAG_FIRST_LINE>
pub const TextUtils_SAFE_STRING_FLAG_FIRST_LINE : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/text/TextUtils#SAFE_STRING_FLAG_SINGLE_LINE>
pub const TextUtils_SAFE_STRING_FLAG_SINGLE_LINE : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/text/TextUtils#SAFE_STRING_FLAG_TRIM>
pub const TextUtils_SAFE_STRING_FLAG_TRIM : Int32 = 1

///|
let m_text_utils__comma_ellipsize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/TextUtils", b"commaEllipsize", b"(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLjava/lang/String;Ljava/lang/String;)Ljava/lang/CharSequence;",
  true,
)

///|
/// Converts a CharSequence of the comma-separated form "Andy, Bob, Charles, David" that is too wide to fit into the specified width into one like "Andy, Bob, 2 more".
/// Docs: <https://developer.android.com/reference/android/text/TextUtils#commaEllipsize(java.lang.CharSequence,%20android.text.TextPaint,%20float,%20java.lang.String,%20java.lang.String)>
pub fn[T0 : @JavaLang.ToCharSequence, T1 : IsTextPaint] TextUtils::comma_ellipsize(
  text : T0,
  p : T1,
  avail : Float,
  one_more : String,
  more : String,
) -> @JavaLang.CharSequence? {
  let args = m_text_utils__comma_ellipsize.borrow_args(5)
  let held0 = text.to_char_sequence()
  args.set_obj(0, held0)
  let held1 = p.as_text_paint().as_jobject()
  args.set_obj(1, held1)
  args.set_f32(2, avail)
  args.set_string(3, one_more)
  args.set_string(4, more)
  let value = m_text_utils__comma_ellipsize.invoke_static_obj(args)
  args.drop_locals()
  m_text_utils__comma_ellipsize.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_text_utils__concat : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/TextUtils", b"concat", b"([Ljava/lang/CharSequence;)Ljava/lang/CharSequence;",
  true,
)

///|
/// Returns a CharSequence concatenating the specified CharSequences, retaining their spans if any.
/// Docs: <https://developer.android.com/reference/android/text/TextUtils#concat(java.lang.CharSequence[])>
pub fn TextUtils::concat(
  text : @JniRuntime.JObjectArray[@JavaLang.CharSequence],
) -> @JavaLang.CharSequence? {
  let value = m_text_utils__concat.invoke_static_obj_obj(text.as_jobject())
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_text_utils__copy_spans_from : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/TextUtils", b"copySpansFrom", b"(Landroid/text/Spanned;IILjava/lang/Class;Landroid/text/Spannable;I)V",
  true,
)

///|
/// Copies the spans from the region start...end in source to the region destoff...destoff+end-start in dest.
/// Docs: <https://developer.android.com/reference/android/text/TextUtils#copySpansFrom(android.text.Spanned,%20int,%20int,%20java.lang.Class,%20android.text.Spannable,%20int)>
pub fn[T0 : IsSpanned, T3 : @JavaLang.IsClass, T4 : IsSpannable] TextUtils::copy_spans_from(
  source : T0,
  start : Int32,
  end : Int32,
  kind : T3,
  dest : T4,
  destoff : Int32,
) -> Unit {
  let args = m_text_utils__copy_spans_from.borrow_args(6)
  let held0 = source.as_spanned().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, start)
  args.set_i32(2, end)
  let held3 = kind.as_class().as_jobject()
  args.set_obj(3, held3)
  let held4 = dest.as_spannable().as_jobject()
  args.set_obj(4, held4)
  args.set_i32(5, destoff)
  m_text_utils__copy_spans_from.invoke_static_void(args)
  m_text_utils__copy_spans_from.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
}

///|
let m_text_utils__dump_spans : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/TextUtils", b"dumpSpans", b"(Ljava/lang/CharSequence;Landroid/util/Printer;Ljava/lang/String;)V",
  true,
)

///|
/// Debugging tool to print the spans in a CharSequence.
/// Docs: <https://developer.android.com/reference/android/text/TextUtils#dumpSpans(java.lang.CharSequence,%20android.util.Printer,%20java.lang.String)>
pub fn[T0 : @JavaLang.ToCharSequence, T1 : @AndroidUtil.IsPrinter] TextUtils::dump_spans(
  cs : T0,
  printer : T1,
  prefix : String,
) -> Unit {
  let args = m_text_utils__dump_spans.borrow_args(3)
  let held0 = cs.to_char_sequence()
  args.set_obj(0, held0)
  let held1 = printer.as_printer().as_jobject()
  args.set_obj(1, held1)
  args.set_string(2, prefix)
  m_text_utils__dump_spans.invoke_static_void(args)
  args.drop_locals()
  m_text_utils__dump_spans.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_text_utils__ellipsize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/TextUtils", b"ellipsize", b"(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;",
  true,
)

///|
/// Returns the original text if it fits in the specified width given the properties of the specified Paint, or, if it does not fit, a truncated copy with ellipsis character added at the
/// Docs: <https://developer.android.com/reference/android/text/TextUtils#ellipsize(java.lang.CharSequence,%20android.text.TextPaint,%20float,%20android.text.TextUtils.TruncateAt)>
pub fn[
  T0 : @JavaLang.ToCharSequence,
  T1 : IsTextPaint,
  T3 : IsTextUtils_TruncateAt,
] TextUtils::ellipsize(
  text : T0,
  p : T1,
  avail : Float,
  where_ : T3,
) -> @JavaLang.CharSequence? {
  let args = m_text_utils__ellipsize.borrow_args(4)
  let held0 = text.to_char_sequence()
  args.set_obj(0, held0)
  let held1 = p.as_text_paint().as_jobject()
  args.set_obj(1, held1)
  args.set_f32(2, avail)
  let held3 = where_.as_text_utils_truncate_at().as_jobject()
  args.set_obj(3, held3)
  let value = m_text_utils__ellipsize.invoke_static_obj(args)
  m_text_utils__ellipsize.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_text_utils__ellipsize_bool_ellipsize_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/TextUtils", b"ellipsize", b"(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;ZLandroid/text/TextUtils$EllipsizeCallback;)Ljava/lang/CharSequence;",
  true,
)

///|
/// Returns the original text if it fits in the specified width given the properties of the specified Paint, or, if it does not fit, a copy with ellipsis character added at the specified
/// Docs: <https://developer.android.com/reference/android/text/TextUtils#ellipsize(java.lang.CharSequence,%20android.text.TextPaint,%20float,%20android.text.TextUtils.TruncateAt,%20boolean,%20android.text.TextUtils.EllipsizeCallback)>
pub fn[
  T0 : @JavaLang.ToCharSequence,
  T1 : IsTextPaint,
  T3 : IsTextUtils_TruncateAt,
  T5 : IsTextUtils_EllipsizeCallback,
] TextUtils::ellipsize_bool_ellipsize_callback(
  text : T0,
  paint : T1,
  avail : Float,
  where_ : T3,
  preserve_length : Bool,
  callback : T5?,
) -> @JavaLang.CharSequence? {
  let args = m_text_utils__ellipsize_bool_ellipsize_callback.borrow_args(6)
  let held0 = text.to_char_sequence()
  args.set_obj(0, held0)
  let held1 = paint.as_text_paint().as_jobject()
  args.set_obj(1, held1)
  args.set_f32(2, avail)
  let held3 = where_.as_text_utils_truncate_at().as_jobject()
  args.set_obj(3, held3)
  args.set_bool(4, preserve_length)
  let held5 = match callback {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_text_utils_ellipsize_callback().as_jobject()
  }
  args.set_obj(5, held5)
  let value = m_text_utils__ellipsize_bool_ellipsize_callback.invoke_static_obj(
    args,
  )
  m_text_utils__ellipsize_bool_ellipsize_callback.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held5)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_text_utils__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/TextUtils", b"equals", b"(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z",
  true,
)

///|
/// Returns true if a and b are equal, including if they are both null.
/// Docs: <https://developer.android.com/reference/android/text/TextUtils#equals(java.lang.CharSequence,%20java.lang.CharSequence)>
pub fn[T0 : @JavaLang.ToCharSequence, T1 : @JavaLang.ToCharSequence] TextUtils::equals(
  a : T0,
  b : T1,
) -> Bool {
  let args = m_text_utils__equals.borrow_args(2)
  let held0 = a.to_char_sequence()
  args.set_obj(0, held0)
  let held1 = b.to_char_sequence()
  args.set_obj(1, held1)
  let value = m_text_utils__equals.invoke_static_bool(args)
  m_text_utils__equals.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_text_utils__expand_template : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/TextUtils", b"expandTemplate", b"(Ljava/lang/CharSequence;[Ljava/lang/CharSequence;)Ljava/lang/CharSequence;",
  true,
)

///|
/// Replace instances of "^1", "^2", etc.
/// Docs: <https://developer.android.com/reference/android/text/TextUtils#expandTemplate(java.lang.CharSequence,%20java.lang.CharSequence[])>
pub fn[T : @JavaLang.ToCharSequence] TextUtils::expand_template(
  template : T,
  values : @JniRuntime.JObjectArray[@JavaLang.CharSequence],
) -> @JavaLang.CharSequence? {
  let args = m_text_utils__expand_template.borrow_args(2)
  let held0 = template.to_char_sequence()
  args.set_obj(0, held0)
  let held1 = values.as_jobject()
  args.set_obj(1, held1)
  let value = m_text_utils__expand_template.invoke_static_obj(args)
  m_text_utils__expand_template.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_text_utils__get_caps_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/TextUtils", b"getCapsMode", b"(Ljava/lang/CharSequence;II)I", true,
)

///|
/// Determine what caps mode should be in effect at the current offset in the text.
/// Docs: <https://developer.android.com/reference/android/text/TextUtils#getCapsMode(java.lang.CharSequence,%20int,%20int)>
pub fn[T : @JavaLang.ToCharSequence] TextUtils::get_caps_mode(
  cs : T,
  off : Int32,
  req_modes : Int32,
) -> Int32 {
  let args = m_text_utils__get_caps_mode.borrow_args(3)
  let held0 = cs.to_char_sequence()
  args.set_obj(0, held0)
  args.set_i32(1, off)
  args.set_i32(2, req_modes)
  let value = m_text_utils__get_caps_mode.invoke_static_i32(args)
  m_text_utils__get_caps_mode.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_text_utils__get_chars : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/TextUtils", b"getChars", b"(Ljava/lang/CharSequence;II[CI)V", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/TextUtils#getChars(java.lang.CharSequence,%20int,%20int,%20char[],%20int)>
pub fn[T : @JavaLang.ToCharSequence] TextUtils::get_chars(
  s : T,
  start : Int32,
  end : Int32,
  dest : @JniRuntime.JCharArray,
  destoff : Int32,
) -> Unit {
  let args = m_text_utils__get_chars.borrow_args(5)
  let held0 = s.to_char_sequence()
  args.set_obj(0, held0)
  args.set_i32(1, start)
  args.set_i32(2, end)
  let held3 = dest.as_jobject()
  args.set_obj(3, held3)
  args.set_i32(4, destoff)
  m_text_utils__get_chars.invoke_static_void(args)
  m_text_utils__get_chars.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
}

///|
let m_text_utils__get_layout_direction_from_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/TextUtils", b"getLayoutDirectionFromLocale", b"(Ljava/util/Locale;)I",
  true,
)

///|
/// Return the layout direction for a given Locale
/// Docs: <https://developer.android.com/reference/android/text/TextUtils#getLayoutDirectionFromLocale(java.util.Locale)>
pub fn[T : @JavaUtil.IsLocale] TextUtils::get_layout_direction_from_locale(
  locale : T,
) -> Int32 {
  let value = m_text_utils__get_layout_direction_from_locale.invoke_static_i32_obj(
    locale.as_locale().as_jobject(),
  )
  value
}

///|
let m_text_utils__get_offset_after : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/TextUtils", b"getOffsetAfter", b"(Ljava/lang/CharSequence;I)I",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/TextUtils#getOffsetAfter(java.lang.CharSequence,%20int)>
pub fn[T : @JavaLang.ToCharSequence] TextUtils::get_offset_after(
  text : T,
  offset : Int32,
) -> Int32 {
  let args = m_text_utils__get_offset_after.borrow_args(2)
  let held0 = text.to_char_sequence()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  let value = m_text_utils__get_offset_after.invoke_static_i32(args)
  m_text_utils__get_offset_after.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_text_utils__get_offset_before : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/TextUtils", b"getOffsetBefore", b"(Ljava/lang/CharSequence;I)I",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/TextUtils#getOffsetBefore(java.lang.CharSequence,%20int)>
pub fn[T : @JavaLang.ToCharSequence] TextUtils::get_offset_before(
  text : T,
  offset : Int32,
) -> Int32 {
  let args = m_text_utils__get_offset_before.borrow_args(2)
  let held0 = text.to_char_sequence()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  let value = m_text_utils__get_offset_before.invoke_static_i32(args)
  m_text_utils__get_offset_before.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_text_utils__get_reverse : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/TextUtils", b"getReverse", b"(Ljava/lang/CharSequence;II)Ljava/lang/CharSequence;",
  true,
)

///|
/// This function only reverses individual `char`s and not their associated spans.
/// Docs: <https://developer.android.com/reference/android/text/TextUtils#getReverse(java.lang.CharSequence,%20int,%20int)>
pub fn[T : @JavaLang.ToCharSequence] TextUtils::get_reverse(
  source : T,
  start : Int32,
  end : Int32,
) -> @JavaLang.CharSequence? {
  let args = m_text_utils__get_reverse.borrow_args(3)
  let held0 = source.to_char_sequence()
  args.set_obj(0, held0)
  args.set_i32(1, start)
  args.set_i32(2, end)
  let value = m_text_utils__get_reverse.invoke_static_obj(args)
  m_text_utils__get_reverse.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_text_utils__get_trimmed_length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/TextUtils", b"getTrimmedLength", b"(Ljava/lang/CharSequence;)I",
  true,
)

///|
/// Returns the length that the specified CharSequence would have if spaces and ASCII control characters were trimmed from the start and end, as by `String#trim`.
/// Docs: <https://developer.android.com/reference/android/text/TextUtils#getTrimmedLength(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] TextUtils::get_trimmed_length(
  s : T,
) -> Int32 {
  let value = m_text_utils__get_trimmed_length.invoke_static_i32_obj(
    s.to_char_sequence(),
  )
  value
}

///|
let m_text_utils__html_encode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/TextUtils", b"htmlEncode", b"(Ljava/lang/String;)Ljava/lang/String;",
  true,
)

///|
/// Html-encode the string.
/// Docs: <https://developer.android.com/reference/android/text/TextUtils#htmlEncode(java.lang.String)>
pub fn TextUtils::html_encode(s : String) -> String? {
  let args = m_text_utils__html_encode.borrow_args(1)
  args.set_string(0, s)
  let value = m_text_utils__html_encode.invoke_static_string(args)
  args.drop_locals()
  m_text_utils__html_encode.release_args()
  value
}

///|
let m_text_utils__index_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/TextUtils", b"indexOf", b"(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)I",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/TextUtils#indexOf(java.lang.CharSequence,%20java.lang.CharSequence)>
pub fn[T0 : @JavaLang.ToCharSequence, T1 : @JavaLang.ToCharSequence] TextUtils::index_of(
  s : T0,
  needle : T1,
) -> Int32 {
  let args = m_text_utils__index_of.borrow_args(2)
  let held0 = s.to_char_sequence()
  args.set_obj(0, held0)
  let held1 = needle.to_char_sequence()
  args.set_obj(1, held1)
  let value = m_text_utils__index_of.invoke_static_i32(args)
  m_text_utils__index_of.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_text_utils__index_of_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/TextUtils", b"indexOf", b"(Ljava/lang/CharSequence;C)I", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/TextUtils#indexOf(java.lang.CharSequence,%20char)>
pub fn[T : @JavaLang.ToCharSequence] TextUtils::index_of_char(
  s : T,
  ch : UInt16,
) -> Int32 {
  let args = m_text_utils__index_of_char.borrow_args(2)
  let held0 = s.to_char_sequence()
  args.set_obj(0, held0)
  args.set_u16(1, ch)
  let value = m_text_utils__index_of_char.invoke_static_i32(args)
  m_text_utils__index_of_char.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_text_utils__index_of_char_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/TextUtils", b"indexOf", b"(Ljava/lang/CharSequence;CI)I", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/TextUtils#indexOf(java.lang.CharSequence,%20char,%20int)>
pub fn[T : @JavaLang.ToCharSequence] TextUtils::index_of_char_int(
  s : T,
  ch : UInt16,
  start : Int32,
) -> Int32 {
  let args = m_text_utils__index_of_char_int.borrow_args(3)
  let held0 = s.to_char_sequence()
  args.set_obj(0, held0)
  args.set_u16(1, ch)
  args.set_i32(2, start)
  let value = m_text_utils__index_of_char_int.invoke_static_i32(args)
  m_text_utils__index_of_char_int.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_text_utils__index_of_char_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/TextUtils", b"indexOf", b"(Ljava/lang/CharSequence;CII)I", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/TextUtils#indexOf(java.lang.CharSequence,%20char,%20int,%20int)>
pub fn[T : @JavaLang.ToCharSequence] TextUtils::index_of_char_int_int(
  s : T,
  ch : UInt16,
  start : Int32,
  end : Int32,
) -> Int32 {
  let args = m_text_utils__index_of_char_int_int.borrow_args(4)
  let held0 = s.to_char_sequence()
  args.set_obj(0, held0)
  args.set_u16(1, ch)
  args.set_i32(2, start)
  args.set_i32(3, end)
  let value = m_text_utils__index_of_char_int_int.invoke_static_i32(args)
  m_text_utils__index_of_char_int_int.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_text_utils__index_of_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/TextUtils", b"indexOf", b"(Ljava/lang/CharSequence;Ljava/lang/CharSequence;I)I",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/TextUtils#indexOf(java.lang.CharSequence,%20java.lang.CharSequence,%20int)>
pub fn[T0 : @JavaLang.ToCharSequence, T1 : @JavaLang.ToCharSequence] TextUtils::index_of_int(
  s : T0,
  needle : T1,
  start : Int32,
) -> Int32 {
  let args = m_text_utils__index_of_int.borrow_args(3)
  let held0 = s.to_char_sequence()
  args.set_obj(0, held0)
  let held1 = needle.to_char_sequence()
  args.set_obj(1, held1)
  args.set_i32(2, start)
  let value = m_text_utils__index_of_int.invoke_static_i32(args)
  m_text_utils__index_of_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_text_utils__index_of_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/TextUtils", b"indexOf", b"(Ljava/lang/CharSequence;Ljava/lang/CharSequence;II)I",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/TextUtils#indexOf(java.lang.CharSequence,%20java.lang.CharSequence,%20int,%20int)>
pub fn[T0 : @JavaLang.ToCharSequence, T1 : @JavaLang.ToCharSequence] TextUtils::index_of_int_int(
  s : T0,
  needle : T1,
  start : Int32,
  end : Int32,
) -> Int32 {
  let args = m_text_utils__index_of_int_int.borrow_args(4)
  let held0 = s.to_char_sequence()
  args.set_obj(0, held0)
  let held1 = needle.to_char_sequence()
  args.set_obj(1, held1)
  args.set_i32(2, start)
  args.set_i32(3, end)
  let value = m_text_utils__index_of_int_int.invoke_static_i32(args)
  m_text_utils__index_of_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_text_utils__is_digits_only : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/TextUtils", b"isDigitsOnly", b"(Ljava/lang/CharSequence;)Z", true,
)

///|
/// Returns whether the given CharSequence contains only digits.
/// Docs: <https://developer.android.com/reference/android/text/TextUtils#isDigitsOnly(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] TextUtils::is_digits_only(str : T) -> Bool {
  let value = m_text_utils__is_digits_only.invoke_static_bool_obj(
    str.to_char_sequence(),
  )
  value
}

///|
let m_text_utils__is_empty : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/TextUtils", b"isEmpty", b"(Ljava/lang/CharSequence;)Z", true,
)

///|
/// Returns true if the string is null or 0-length.
/// Docs: <https://developer.android.com/reference/android/text/TextUtils#isEmpty(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] TextUtils::is_empty(str : T) -> Bool {
  let value = m_text_utils__is_empty.invoke_static_bool_obj(
    str.to_char_sequence(),
  )
  value
}

///|
let m_text_utils__is_graphic : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/TextUtils", b"isGraphic", b"(Ljava/lang/CharSequence;)Z", true,
)

///|
/// Returns whether the given CharSequence contains any printable characters.
/// Docs: <https://developer.android.com/reference/android/text/TextUtils#isGraphic(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] TextUtils::is_graphic(str : T) -> Bool {
  let value = m_text_utils__is_graphic.invoke_static_bool_obj(
    str.to_char_sequence(),
  )
  value
}

///|
let m_text_utils__is_graphic_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/TextUtils", b"isGraphic", b"(C)Z", true,
)

///|
/// Returns whether this character is a printable character.
/// Docs: <https://developer.android.com/reference/android/text/TextUtils#isGraphic(char)>
pub fn TextUtils::is_graphic_char(c : UInt16) -> Bool {
  let args = m_text_utils__is_graphic_char.borrow_args(1)
  args.set_u16(0, c)
  let value = m_text_utils__is_graphic_char.invoke_static_bool(args)
  m_text_utils__is_graphic_char.release_args()
  value
}

///|
let m_text_utils__join : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/TextUtils", b"join", b"(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;",
  true,
)

///|
/// Returns a string containing the tokens joined by delimiters.
/// Docs: <https://developer.android.com/reference/android/text/TextUtils#join(java.lang.CharSequence,%20java.lang.Iterable)>
pub fn[T0 : @JavaLang.ToCharSequence, T1 : @JavaLang.IsIterable] TextUtils::join(
  delimiter : T0,
  tokens : T1,
) -> String? {
  let args = m_text_utils__join.borrow_args(2)
  let held0 = delimiter.to_char_sequence()
  args.set_obj(0, held0)
  let held1 = tokens.as_iterable().as_jobject()
  args.set_obj(1, held1)
  let value = m_text_utils__join.invoke_static_string(args)
  m_text_utils__join.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_text_utils__join_array_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/TextUtils", b"join", b"(Ljava/lang/CharSequence;[Ljava/lang/Object;)Ljava/lang/String;",
  true,
)

///|
/// Returns a string containing the tokens joined by delimiters.
/// Docs: <https://developer.android.com/reference/android/text/TextUtils#join(java.lang.CharSequence,%20java.lang.Object[])>
pub fn[T : @JavaLang.ToCharSequence] TextUtils::join_array_object(
  delimiter : T,
  tokens : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> String? {
  let args = m_text_utils__join_array_object.borrow_args(2)
  let held0 = delimiter.to_char_sequence()
  args.set_obj(0, held0)
  let held1 = tokens.as_jobject()
  args.set_obj(1, held1)
  let value = m_text_utils__join_array_object.invoke_static_string(args)
  m_text_utils__join_array_object.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_text_utils__last_index_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/TextUtils", b"lastIndexOf", b"(Ljava/lang/CharSequence;C)I", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/TextUtils#lastIndexOf(java.lang.CharSequence,%20char)>
pub fn[T : @JavaLang.ToCharSequence] TextUtils::last_index_of(
  s : T,
  ch : UInt16,
) -> Int32 {
  let args = m_text_utils__last_index_of.borrow_args(2)
  let held0 = s.to_char_sequence()
  args.set_obj(0, held0)
  args.set_u16(1, ch)
  let value = m_text_utils__last_index_of.invoke_static_i32(args)
  m_text_utils__last_index_of.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_text_utils__last_index_of_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/TextUtils", b"lastIndexOf", b"(Ljava/lang/CharSequence;CI)I", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/TextUtils#lastIndexOf(java.lang.CharSequence,%20char,%20int)>
pub fn[T : @JavaLang.ToCharSequence] TextUtils::last_index_of_int(
  s : T,
  ch : UInt16,
  last : Int32,
) -> Int32 {
  let args = m_text_utils__last_index_of_int.borrow_args(3)
  let held0 = s.to_char_sequence()
  args.set_obj(0, held0)
  args.set_u16(1, ch)
  args.set_i32(2, last)
  let value = m_text_utils__last_index_of_int.invoke_static_i32(args)
  m_text_utils__last_index_of_int.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_text_utils__last_index_of_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/TextUtils", b"lastIndexOf", b"(Ljava/lang/CharSequence;CII)I", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/TextUtils#lastIndexOf(java.lang.CharSequence,%20char,%20int,%20int)>
pub fn[T : @JavaLang.ToCharSequence] TextUtils::last_index_of_int_int(
  s : T,
  ch : UInt16,
  start : Int32,
  last : Int32,
) -> Int32 {
  let args = m_text_utils__last_index_of_int_int.borrow_args(4)
  let held0 = s.to_char_sequence()
  args.set_obj(0, held0)
  args.set_u16(1, ch)
  args.set_i32(2, start)
  args.set_i32(3, last)
  let value = m_text_utils__last_index_of_int_int.invoke_static_i32(args)
  m_text_utils__last_index_of_int_int.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_text_utils__list_ellipsize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/TextUtils", b"listEllipsize", b"(Landroid/content/Context;Ljava/util/List;Ljava/lang/String;Landroid/text/TextPaint;FI)Ljava/lang/CharSequence;",
  true,
)

///|
/// Formats a list of CharSequences by repeatedly inserting the separator between them, but stopping when the resulting sequence is too wide for the specified width.
/// signature: (Landroid/content/Context;Ljava/util/List<Ljava/lang/CharSequence;>;Ljava/lang/String;Landroid/text/TextPaint;FI)Ljava/lang/CharSequence;
/// Docs: <https://developer.android.com/reference/android/text/TextUtils#listEllipsize(android.content.Context,%20java.util.List,%20java.lang.String,%20android.text.TextPaint,%20float,%20int)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @JavaUtil.IsList, T3 : IsTextPaint] TextUtils::list_ellipsize(
  context : T0?,
  elements : T1?,
  separator : String,
  paint : T3,
  avail : Float,
  more_id : Int32,
) -> @JavaLang.CharSequence? {
  let args = m_text_utils__list_ellipsize.borrow_args(6)
  let held0 = match context {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_context().as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = match elements {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_list().as_jobject()
  }
  args.set_obj(1, held1)
  args.set_string(2, separator)
  let held3 = paint.as_text_paint().as_jobject()
  args.set_obj(3, held3)
  args.set_f32(4, avail)
  args.set_i32(5, more_id)
  let value = m_text_utils__list_ellipsize.invoke_static_obj(args)
  args.drop_locals()
  m_text_utils__list_ellipsize.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_text_utils__make_safe_for_presentation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/TextUtils", b"makeSafeForPresentation", b"(Ljava/lang/String;IFI)Ljava/lang/CharSequence;",
  true,
)

///|
/// Remove html, remove bad characters, and truncate string.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/TextUtils#makeSafeForPresentation(java.lang.String,%20int,%20float,%20int)>
pub fn TextUtils::make_safe_for_presentation(
  unclean : String,
  max_characters_to_consider : Int32,
  ellipsize_dip : Float,
  flags : Int32,
) -> @JavaLang.CharSequence raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_text_utils__make_safe_for_presentation.borrow_args(4)
  args.set_string(0, unclean)
  args.set_i32(1, max_characters_to_consider)
  args.set_f32(2, ellipsize_dip)
  args.set_i32(3, flags)
  let value = m_text_utils__make_safe_for_presentation.invoke_static_obj(args)
  args.drop_locals()
  m_text_utils__make_safe_for_presentation.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaLang.CharSequence::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaLang.CharSequence::from_jobject(obj)
  }
}

///|
pub fn TextUtils::make_safe_for_presentation_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_text_utils__region_matches : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/TextUtils", b"regionMatches", b"(Ljava/lang/CharSequence;ILjava/lang/CharSequence;II)Z",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/TextUtils#regionMatches(java.lang.CharSequence,%20int,%20java.lang.CharSequence,%20int,%20int)>
pub fn[T0 : @JavaLang.ToCharSequence, T2 : @JavaLang.ToCharSequence] TextUtils::region_matches(
  one : T0,
  toffset : Int32,
  two : T2,
  ooffset : Int32,
  len : Int32,
) -> Bool {
  let args = m_text_utils__region_matches.borrow_args(5)
  let held0 = one.to_char_sequence()
  args.set_obj(0, held0)
  args.set_i32(1, toffset)
  let held2 = two.to_char_sequence()
  args.set_obj(2, held2)
  args.set_i32(3, ooffset)
  args.set_i32(4, len)
  let value = m_text_utils__region_matches.invoke_static_bool(args)
  m_text_utils__region_matches.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_text_utils__replace : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/TextUtils", b"replace", b"(Ljava/lang/CharSequence;[Ljava/lang/String;[Ljava/lang/CharSequence;)Ljava/lang/CharSequence;",
  true,
)

///|
/// Return a new CharSequence in which each of the source strings is replaced by the corresponding element of the destinations.
/// Docs: <https://developer.android.com/reference/android/text/TextUtils#replace(java.lang.CharSequence,%20java.lang.String[],%20java.lang.CharSequence[])>
pub fn[T : @JavaLang.ToCharSequence] TextUtils::replace(
  template : T,
  sources : @JniRuntime.JObjectArray[@JavaLang.JString],
  destinations : @JniRuntime.JObjectArray[@JavaLang.CharSequence],
) -> @JavaLang.CharSequence? {
  let args = m_text_utils__replace.borrow_args(3)
  let held0 = template.to_char_sequence()
  args.set_obj(0, held0)
  let held1 = sources.as_jobject()
  args.set_obj(1, held1)
  let held2 = destinations.as_jobject()
  args.set_obj(2, held2)
  let value = m_text_utils__replace.invoke_static_obj(args)
  m_text_utils__replace.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_text_utils__split : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/TextUtils", b"split", b"(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;",
  true,
)

///|
/// This method yields the same result as `text.split(expression, -1)` except that if `text.isEmpty()` then this method returns an empty array whereas `"".split(expression, -1)` would have
/// Docs: <https://developer.android.com/reference/android/text/TextUtils#split(java.lang.String,%20java.lang.String)>
pub fn TextUtils::split(
  text : String,
  expression : String,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let args = m_text_utils__split.borrow_args(2)
  args.set_string(0, text)
  args.set_string(1, expression)
  let value = m_text_utils__split.invoke_static_obj(args)
  args.drop_locals()
  m_text_utils__split.release_args()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_text_utils__split_pattern : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/TextUtils", b"split", b"(Ljava/lang/String;Ljava/util/regex/Pattern;)[Ljava/lang/String;",
  true,
)

///|
/// Splits a string on a pattern.
/// Docs: <https://developer.android.com/reference/android/text/TextUtils#split(java.lang.String,%20java.util.regex.Pattern)>
pub fn[T : @JavaUtilRegex.IsPattern] TextUtils::split_pattern(
  text : String,
  pattern : T,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let args = m_text_utils__split_pattern.borrow_args(2)
  args.set_string(0, text)
  let held1 = pattern.as_pattern().as_jobject()
  args.set_obj(1, held1)
  let value = m_text_utils__split_pattern.invoke_static_obj(args)
  args.drop_locals()
  m_text_utils__split_pattern.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_text_utils__string_or_spanned_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/TextUtils", b"stringOrSpannedString", b"(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/TextUtils#stringOrSpannedString(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] TextUtils::string_or_spanned_string(
  source : T,
) -> @JavaLang.CharSequence? {
  let value = m_text_utils__string_or_spanned_string.invoke_static_obj_obj(
    source.to_char_sequence(),
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_text_utils__substring : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/TextUtils", b"substring", b"(Ljava/lang/CharSequence;II)Ljava/lang/String;",
  true,
)

///|
/// Create a new String object containing the given range of characters from the source string.
/// Docs: <https://developer.android.com/reference/android/text/TextUtils#substring(java.lang.CharSequence,%20int,%20int)>
pub fn[T : @JavaLang.ToCharSequence] TextUtils::substring(
  source : T,
  start : Int32,
  end : Int32,
) -> String? {
  let args = m_text_utils__substring.borrow_args(3)
  let held0 = source.to_char_sequence()
  args.set_obj(0, held0)
  args.set_i32(1, start)
  args.set_i32(2, end)
  let value = m_text_utils__substring.invoke_static_string(args)
  m_text_utils__substring.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_text_utils__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/TextUtils", b"writeToParcel", b"(Ljava/lang/CharSequence;Landroid/os/Parcel;I)V",
  true,
)

///|
/// Flatten a CharSequence and whatever styles can be copied across processes into the parcel.
/// Docs: <https://developer.android.com/reference/android/text/TextUtils#writeToParcel(java.lang.CharSequence,%20android.os.Parcel,%20int)>
pub fn[T0 : @JavaLang.ToCharSequence, T1 : @AndroidOs.IsParcel] TextUtils::write_to_parcel(
  cs : T0,
  p : T1,
  parcelable_flags : Int32,
) -> Unit {
  let args = m_text_utils__write_to_parcel.borrow_args(3)
  let held0 = cs.to_char_sequence()
  args.set_obj(0, held0)
  let held1 = p.as_parcel().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, parcelable_flags)
  m_text_utils__write_to_parcel.invoke_static_void(args)
  m_text_utils__write_to_parcel.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
pub fn[T : @JniRuntime.JavaObject] TextUtils::cast(obj : T) -> TextUtils? {
  @JniRuntime.cast(obj.as_jobject())
}
