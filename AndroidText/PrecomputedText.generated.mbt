///|
/// A text which has the character metrics data.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/PrecomputedText>
/// java: android.text.PrecomputedText
pub struct PrecomputedText(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PrecomputedText with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PrecomputedText with fn from_jobject(obj) {
  PrecomputedText(obj)
}

///|
pub impl @JniRuntime.JavaObject for PrecomputedText with fn static_class_name() {
  Some(b"android/text/PrecomputedText")
}

///|
pub impl Eq for PrecomputedText with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PrecomputedText with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PrecomputedText with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PrecomputedText with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PrecomputedText with Eq::{equal, not_equal}

///|
pub extend PrecomputedText with Hash::{hash_combine, hash}

///|
pub extend PrecomputedText with Show::{output, to_string}

///|
pub impl @debug.Debug for PrecomputedText with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PrecomputedText",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PrecomputedText with @debug.Debug::{to_repr}

///|
pub(open) trait IsPrecomputedText {
  fn as_precomputed_text(Self) -> PrecomputedText
}

///|
pub impl IsPrecomputedText for PrecomputedText with fn as_precomputed_text(self) {
  self
}

///|
pub extend PrecomputedText with IsPrecomputedText::{as_precomputed_text}

///|
pub impl IsSpannable for PrecomputedText with fn as_spannable(self) {
  Spannable::from_jobject(self.0)
}

///|
pub extend PrecomputedText with IsSpannable::{as_spannable}

///|
pub impl IsSpanned for PrecomputedText with fn as_spanned(self) {
  Spanned::from_jobject(self.0)
}

///|
pub extend PrecomputedText with IsSpanned::{as_spanned}

///|
pub impl @JavaLang.IsCharSequence for PrecomputedText with fn as_char_sequence(
  self,
) {
  @JavaLang.CharSequence::from_jobject(self.0)
}

///|
pub extend PrecomputedText with @JavaLang.IsCharSequence::{as_char_sequence}

///|
pub impl @JavaLang.IsObject for PrecomputedText with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PrecomputedText with @JavaLang.IsObject::{as_object}

///|
let m_precomputed_text__char_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/PrecomputedText", b"charAt", b"(I)C", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/PrecomputedText#charAt(int)>
pub fn PrecomputedText::char_at(
  self : PrecomputedText,
  index : Int32,
) -> UInt16 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_precomputed_text__char_at.invoke_char_i32(self.0, index)
  value
}

///|
pub fn PrecomputedText::char_at_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_precomputed_text__create : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/PrecomputedText", b"create", b"(Ljava/lang/CharSequence;Landroid/text/PrecomputedText$Params;)Landroid/text/PrecomputedText;",
  true,
)

///|
/// Create a new `PrecomputedText` which will pre-compute text measurement and glyph positioning information.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/PrecomputedText#create(java.lang.CharSequence,%20android.text.PrecomputedText.Params)>
pub fn[T0 : @JavaLang.ToCharSequence, T1 : IsPrecomputedText_Params] PrecomputedText::create(
  text : T0,
  params : T1,
) -> PrecomputedText? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_precomputed_text__create.borrow_args(2)
  let held0 = text.to_char_sequence()
  args.set_obj(0, held0)
  let held1 = params.as_precomputed_text_params().as_jobject()
  args.set_obj(1, held1)
  let value = m_precomputed_text__create.invoke_static_obj(args)
  m_precomputed_text__create.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(PrecomputedText::from_jobject(obj))
  }
}

///|
pub fn PrecomputedText::create_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_precomputed_text__get_bounds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/PrecomputedText", b"getBounds", b"(IILandroid/graphics/Rect;)V",
  false,
)

///|
/// Retrieves the text bounding box for the given range.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/PrecomputedText#getBounds(int,%20int,%20android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] PrecomputedText::get_bounds(
  self : PrecomputedText,
  start : Int32,
  end : Int32,
  bounds : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_precomputed_text__get_bounds.borrow_args(3)
  args.set_i32(0, start)
  args.set_i32(1, end)
  let held2 = bounds.as_rect().as_jobject()
  args.set_obj(2, held2)
  m_precomputed_text__get_bounds.invoke_void(self.0, args)
  m_precomputed_text__get_bounds.release_args()
  @JniRuntime.keepalive(held2)
}

///|
pub fn PrecomputedText::get_bounds_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_precomputed_text__get_font_metrics_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/PrecomputedText", b"getFontMetricsInt", b"(IILandroid/graphics/Paint$FontMetricsInt;)V",
  false,
)

///|
/// Retrieves the text font metrics for the given range.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/PrecomputedText#getFontMetricsInt(int,%20int,%20android.graphics.Paint.FontMetricsInt)>
pub fn[T : @AndroidGraphics.IsPaint_FontMetricsInt] PrecomputedText::get_font_metrics_int(
  self : PrecomputedText,
  start : Int32,
  end : Int32,
  out_metrics : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_precomputed_text__get_font_metrics_int.borrow_args(3)
  args.set_i32(0, start)
  args.set_i32(1, end)
  let held2 = out_metrics.as_paint_font_metrics_int().as_jobject()
  args.set_obj(2, held2)
  m_precomputed_text__get_font_metrics_int.invoke_void(self.0, args)
  m_precomputed_text__get_font_metrics_int.release_args()
  @JniRuntime.keepalive(held2)
}

///|
pub fn PrecomputedText::get_font_metrics_int_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_precomputed_text__get_paragraph_end : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/PrecomputedText", b"getParagraphEnd", b"(I)I", false,
)

///|
/// Returns the paragraph end offset of the text.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/PrecomputedText#getParagraphEnd(int)>
pub fn PrecomputedText::get_paragraph_end(
  self : PrecomputedText,
  para_index : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_precomputed_text__get_paragraph_end.invoke_i32_i32(
    self.0,
    para_index,
  )
  value
}

///|
pub fn PrecomputedText::get_paragraph_end_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_precomputed_text__get_paragraph_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/PrecomputedText", b"getParagraphStart", b"(I)I", false,
)

///|
/// Returns the paragraph start offset of the text.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/PrecomputedText#getParagraphStart(int)>
pub fn PrecomputedText::get_paragraph_start(
  self : PrecomputedText,
  para_index : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_precomputed_text__get_paragraph_start.invoke_i32_i32(
    self.0,
    para_index,
  )
  value
}

///|
pub fn PrecomputedText::get_paragraph_start_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_precomputed_text__get_span_end : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/PrecomputedText", b"getSpanEnd", b"(Ljava/lang/Object;)I", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/PrecomputedText#getSpanEnd(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] PrecomputedText::get_span_end(
  self : PrecomputedText,
  tag : T,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_precomputed_text__get_span_end.invoke_i32_obj(
    self.0,
    tag.as_object().as_jobject(),
  )
  value
}

///|
pub fn PrecomputedText::get_span_end_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_precomputed_text__get_span_flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/PrecomputedText", b"getSpanFlags", b"(Ljava/lang/Object;)I", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/PrecomputedText#getSpanFlags(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] PrecomputedText::get_span_flags(
  self : PrecomputedText,
  tag : T,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_precomputed_text__get_span_flags.invoke_i32_obj(
    self.0,
    tag.as_object().as_jobject(),
  )
  value
}

///|
pub fn PrecomputedText::get_span_flags_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_precomputed_text__get_span_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/PrecomputedText", b"getSpanStart", b"(Ljava/lang/Object;)I", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/PrecomputedText#getSpanStart(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] PrecomputedText::get_span_start(
  self : PrecomputedText,
  tag : T,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_precomputed_text__get_span_start.invoke_i32_obj(
    self.0,
    tag.as_object().as_jobject(),
  )
  value
}

///|
pub fn PrecomputedText::get_span_start_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_precomputed_text__get_spans : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/PrecomputedText", b"getSpans", b"(IILjava/lang/Class;)[Ljava/lang/Object;",
  false,
)

///|
/// signature: <T:Ljava/lang/Object;>(IILjava/lang/Class<TT;>;)[TT;
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/PrecomputedText#getSpans(int,%20int,%20java.lang.Class)>
pub fn[T] PrecomputedText::get_spans(
  self : PrecomputedText,
  start : Int32,
  end : Int32,
  type_ : @JavaLang.Class[T],
) -> @JniRuntime.JObjectArray[T]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_precomputed_text__get_spans.borrow_args(3)
  args.set_i32(0, start)
  args.set_i32(1, end)
  let held2 = type_.as_jobject()
  args.set_obj(2, held2)
  let value = m_precomputed_text__get_spans.invoke_obj(self.0, args)
  m_precomputed_text__get_spans.release_args()
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn PrecomputedText::get_spans_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_precomputed_text__get_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/PrecomputedText", b"getWidth", b"(II)F", false,
)

///|
/// Returns text width for the given range.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/PrecomputedText#getWidth(int,%20int)>
pub fn PrecomputedText::get_width(
  self : PrecomputedText,
  start : Int32,
  end : Int32,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_precomputed_text__get_width.borrow_args(2)
  args.set_i32(0, start)
  args.set_i32(1, end)
  let value = m_precomputed_text__get_width.invoke_f32(self.0, args)
  m_precomputed_text__get_width.release_args()
  value
}

///|
pub fn PrecomputedText::get_width_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_precomputed_text__length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/PrecomputedText", b"length", b"()I", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/PrecomputedText#length()>
pub fn PrecomputedText::length(
  self : PrecomputedText,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_precomputed_text__length.invoke_i32_0(self.0)
  value
}

///|
pub fn PrecomputedText::length_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_precomputed_text__next_span_transition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/PrecomputedText", b"nextSpanTransition", b"(IILjava/lang/Class;)I",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/PrecomputedText#nextSpanTransition(int,%20int,%20java.lang.Class)>
pub fn[T : @JavaLang.IsClass] PrecomputedText::next_span_transition(
  self : PrecomputedText,
  start : Int32,
  limit : Int32,
  type_ : T,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_precomputed_text__next_span_transition.borrow_args(3)
  args.set_i32(0, start)
  args.set_i32(1, limit)
  let held2 = type_.as_class().as_jobject()
  args.set_obj(2, held2)
  let value = m_precomputed_text__next_span_transition.invoke_i32(self.0, args)
  m_precomputed_text__next_span_transition.release_args()
  @JniRuntime.keepalive(held2)
  value
}

///|
pub fn PrecomputedText::next_span_transition_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_precomputed_text__paragraph_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/PrecomputedText", b"getParagraphCount", b"()I", false,
)

///|
/// Returns the count of paragraphs.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/PrecomputedText#getParagraphCount()>
pub fn PrecomputedText::paragraph_count(
  self : PrecomputedText,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_precomputed_text__paragraph_count.invoke_i32_0(self.0)
  value
}

///|
pub fn PrecomputedText::paragraph_count_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_precomputed_text__params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/PrecomputedText", b"getParams", b"()Landroid/text/PrecomputedText$Params;",
  false,
)

///|
/// Returns the layout parameters used to measure this text.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/PrecomputedText#getParams()>
pub fn PrecomputedText::params(
  self : PrecomputedText,
) -> PrecomputedText_Params raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_precomputed_text__params.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      PrecomputedText_Params::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PrecomputedText_Params::from_jobject(obj)
  }
}

///|
pub fn PrecomputedText::params_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_precomputed_text__remove_span : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/PrecomputedText", b"removeSpan", b"(Ljava/lang/Object;)V", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/PrecomputedText#removeSpan(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] PrecomputedText::remove_span(
  self : PrecomputedText,
  what : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_precomputed_text__remove_span.invoke_void_obj(
    self.0,
    what.as_object().as_jobject(),
  )
}

///|
pub fn PrecomputedText::remove_span_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_precomputed_text__set_span : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/PrecomputedText", b"setSpan", b"(Ljava/lang/Object;III)V", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/PrecomputedText#setSpan(java.lang.Object,%20int,%20int,%20int)>
pub fn[T : @JavaLang.IsObject] PrecomputedText::set_span(
  self : PrecomputedText,
  what : T,
  start : Int32,
  end : Int32,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_precomputed_text__set_span.borrow_args(4)
  let held0 = what.as_object().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, start)
  args.set_i32(2, end)
  args.set_i32(3, flags)
  m_precomputed_text__set_span.invoke_void(self.0, args)
  m_precomputed_text__set_span.release_args()
  @JniRuntime.keepalive(held0)
}

///|
pub fn PrecomputedText::set_span_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_precomputed_text__sub_sequence : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/PrecomputedText", b"subSequence", b"(II)Ljava/lang/CharSequence;",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/PrecomputedText#subSequence(int,%20int)>
pub fn PrecomputedText::sub_sequence(
  self : PrecomputedText,
  start : Int32,
  end : Int32,
) -> @JavaLang.CharSequence? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_precomputed_text__sub_sequence.invoke_obj_i32_i32(
    self.0,
    start,
    end,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
pub fn PrecomputedText::sub_sequence_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_precomputed_text__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/PrecomputedText", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/PrecomputedText#toString()>
pub fn PrecomputedText::to_string_(
  self : PrecomputedText,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_precomputed_text__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn PrecomputedText::to_string__available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
pub fn[T : @JniRuntime.JavaObject] PrecomputedText::cast(
  obj : T,
) -> PrecomputedText? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns `true` if this character sequence is empty.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/CharSequence#isEmpty()>
pub fn PrecomputedText::is_empty(
  self : PrecomputedText,
) -> Bool raise @JniRuntime.JniError {
  self.as_char_sequence().is_empty()
}

///|
/// Returns a stream of `int` zero-extending the `char` values from this sequence.
/// Docs: <https://developer.android.com/reference/java/lang/CharSequence#chars()>
pub fn PrecomputedText::chars(
  self : PrecomputedText,
) -> @JavaUtilStream.IntStream {
  self.as_char_sequence().chars()
}

///|
/// Returns a stream of code point values from this sequence.
/// Docs: <https://developer.android.com/reference/java/lang/CharSequence#codePoints()>
pub fn PrecomputedText::code_points(
  self : PrecomputedText,
) -> @JavaUtilStream.IntStream {
  self.as_char_sequence().code_points()
}
