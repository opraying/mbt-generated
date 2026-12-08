///|
/// This is the class for text whose content and markup can both be changed.
/// Docs: <https://developer.android.com/reference/android/text/SpannableStringBuilder>
/// java: android.text.SpannableStringBuilder
pub struct SpannableStringBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SpannableStringBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SpannableStringBuilder with fn from_jobject(
  obj,
) {
  SpannableStringBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for SpannableStringBuilder with fn static_class_name() {
  Some(b"android/text/SpannableStringBuilder")
}

///|
pub impl Eq for SpannableStringBuilder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SpannableStringBuilder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SpannableStringBuilder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SpannableStringBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SpannableStringBuilder with Eq::{equal, not_equal}

///|
pub extend SpannableStringBuilder with Hash::{hash_combine, hash}

///|
pub extend SpannableStringBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for SpannableStringBuilder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SpannableStringBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SpannableStringBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsSpannableStringBuilder {
  fn as_spannable_string_builder(Self) -> SpannableStringBuilder
}

///|
pub impl IsSpannableStringBuilder for SpannableStringBuilder with fn as_spannable_string_builder(
  self,
) {
  self
}

///|
pub extend SpannableStringBuilder with IsSpannableStringBuilder::{
  as_spannable_string_builder,
}

///|
pub impl IsEditable for SpannableStringBuilder with fn as_editable(self) {
  Editable::from_jobject(self.0)
}

///|
pub extend SpannableStringBuilder with IsEditable::{as_editable}

///|
pub impl IsGetChars for SpannableStringBuilder with fn as_get_chars(self) {
  GetChars::from_jobject(self.0)
}

///|
pub extend SpannableStringBuilder with IsGetChars::{as_get_chars}

///|
pub impl IsSpannable for SpannableStringBuilder with fn as_spannable(self) {
  Spannable::from_jobject(self.0)
}

///|
pub extend SpannableStringBuilder with IsSpannable::{as_spannable}

///|
pub impl IsSpanned for SpannableStringBuilder with fn as_spanned(self) {
  Spanned::from_jobject(self.0)
}

///|
pub extend SpannableStringBuilder with IsSpanned::{as_spanned}

///|
pub impl @JavaLang.IsAppendable for SpannableStringBuilder with fn as_appendable(
  self,
) {
  @JavaLang.Appendable::from_jobject(self.0)
}

///|
pub extend SpannableStringBuilder with @JavaLang.IsAppendable::{as_appendable}

///|
pub impl @JavaLang.IsCharSequence for SpannableStringBuilder with fn as_char_sequence(
  self,
) {
  @JavaLang.CharSequence::from_jobject(self.0)
}

///|
pub extend SpannableStringBuilder with @JavaLang.IsCharSequence::{
  as_char_sequence,
}

///|
pub impl @JavaLang.IsObject for SpannableStringBuilder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SpannableStringBuilder with @JavaLang.IsObject::{as_object}

///|
let m_spannable_string_builder__append : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/SpannableStringBuilder", b"append", b"(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/SpannableStringBuilder#append(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] SpannableStringBuilder::append(
  self : SpannableStringBuilder,
  text : T,
) -> SpannableStringBuilder {
  let value = m_spannable_string_builder__append.invoke_obj_obj(
    self.0,
    text.to_char_sequence(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      SpannableStringBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SpannableStringBuilder::from_jobject(obj)
  }
}

///|
let m_spannable_string_builder__append_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/SpannableStringBuilder", b"append", b"(C)Landroid/text/SpannableStringBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/SpannableStringBuilder#append(char)>
pub fn SpannableStringBuilder::append_char(
  self : SpannableStringBuilder,
  text : UInt16,
) -> SpannableStringBuilder {
  let args = m_spannable_string_builder__append_char.borrow_args(1)
  args.set_u16(0, text)
  let value = m_spannable_string_builder__append_char.invoke_obj(self.0, args)
  m_spannable_string_builder__append_char.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      SpannableStringBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SpannableStringBuilder::from_jobject(obj)
  }
}

///|
let m_spannable_string_builder__append_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/SpannableStringBuilder", b"append", b"(Ljava/lang/CharSequence;II)Landroid/text/SpannableStringBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/SpannableStringBuilder#append(java.lang.CharSequence,%20int,%20int)>
pub fn[T : @JavaLang.ToCharSequence] SpannableStringBuilder::append_int_int(
  self : SpannableStringBuilder,
  text : T,
  start : Int32,
  end : Int32,
) -> SpannableStringBuilder {
  let args = m_spannable_string_builder__append_int_int.borrow_args(3)
  let held0 = text.to_char_sequence()
  args.set_obj(0, held0)
  args.set_i32(1, start)
  args.set_i32(2, end)
  let value = m_spannable_string_builder__append_int_int.invoke_obj(
    self.0,
    args,
  )
  m_spannable_string_builder__append_int_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      SpannableStringBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SpannableStringBuilder::from_jobject(obj)
  }
}

///|
let m_spannable_string_builder__append_object_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/SpannableStringBuilder", b"append", b"(Ljava/lang/CharSequence;Ljava/lang/Object;I)Landroid/text/SpannableStringBuilder;",
  false,
)

///|
/// Appends the character sequence `text` and spans `what` over the appended part.
/// Docs: <https://developer.android.com/reference/android/text/SpannableStringBuilder#append(java.lang.CharSequence,%20java.lang.Object,%20int)>
pub fn[T0 : @JavaLang.ToCharSequence, T1 : @JavaLang.IsObject] SpannableStringBuilder::append_object_int(
  self : SpannableStringBuilder,
  text : T0,
  what : T1,
  flags : Int32,
) -> SpannableStringBuilder {
  let args = m_spannable_string_builder__append_object_int.borrow_args(3)
  let held0 = text.to_char_sequence()
  args.set_obj(0, held0)
  let held1 = what.as_object().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, flags)
  let value = m_spannable_string_builder__append_object_int.invoke_obj(
    self.0,
    args,
  )
  m_spannable_string_builder__append_object_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      SpannableStringBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SpannableStringBuilder::from_jobject(obj)
  }
}

///|
let m_spannable_string_builder__char_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/SpannableStringBuilder", b"charAt", b"(I)C", false,
)

///|
/// Return the char at the specified offset within the buffer.
/// Docs: <https://developer.android.com/reference/android/text/SpannableStringBuilder#charAt(int)>
pub fn SpannableStringBuilder::char_at(
  self : SpannableStringBuilder,
  where_ : Int32,
) -> UInt16 {
  let value = m_spannable_string_builder__char_at.invoke_char_i32(
    self.0,
    where_,
  )
  value
}

///|
let m_spannable_string_builder__clear : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/SpannableStringBuilder", b"clear", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/SpannableStringBuilder#clear()>
pub fn SpannableStringBuilder::clear(self : SpannableStringBuilder) -> Unit {
  m_spannable_string_builder__clear.invoke_void_0(self.0)
}

///|
let m_spannable_string_builder__clear_spans : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/SpannableStringBuilder", b"clearSpans", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/SpannableStringBuilder#clearSpans()>
pub fn SpannableStringBuilder::clear_spans(
  self : SpannableStringBuilder,
) -> Unit {
  m_spannable_string_builder__clear_spans.invoke_void_0(self.0)
}

///|
let m_spannable_string_builder__delete : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/SpannableStringBuilder", b"delete", b"(II)Landroid/text/SpannableStringBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/SpannableStringBuilder#delete(int,%20int)>
pub fn SpannableStringBuilder::delete(
  self : SpannableStringBuilder,
  start : Int32,
  end : Int32,
) -> SpannableStringBuilder {
  let value = m_spannable_string_builder__delete.invoke_obj_i32_i32(
    self.0,
    start,
    end,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      SpannableStringBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SpannableStringBuilder::from_jobject(obj)
  }
}

///|
let m_spannable_string_builder__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/SpannableStringBuilder", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/SpannableStringBuilder#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] SpannableStringBuilder::equals(
  self : SpannableStringBuilder,
  o : T?,
) -> Bool {
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_spannable_string_builder__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_spannable_string_builder__filters : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/SpannableStringBuilder", b"getFilters", b"()[Landroid/text/InputFilter;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/SpannableStringBuilder#getFilters()>
pub fn SpannableStringBuilder::filters(
  self : SpannableStringBuilder,
) -> @JniRuntime.JObjectArray[InputFilter]? {
  let value = m_spannable_string_builder__filters.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_spannable_string_builder__get_chars : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/SpannableStringBuilder", b"getChars", b"(II[CI)V", false,
)

///|
/// Copy the specified range of chars from this buffer into the specified array, beginning at the specified offset.
/// Docs: <https://developer.android.com/reference/android/text/SpannableStringBuilder#getChars(int,%20int,%20char[],%20int)>
pub fn SpannableStringBuilder::get_chars(
  self : SpannableStringBuilder,
  start : Int32,
  end : Int32,
  dest : @JniRuntime.JCharArray,
  destoff : Int32,
) -> Unit {
  let args = m_spannable_string_builder__get_chars.borrow_args(4)
  args.set_i32(0, start)
  args.set_i32(1, end)
  let held2 = dest.as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, destoff)
  m_spannable_string_builder__get_chars.invoke_void(self.0, args)
  m_spannable_string_builder__get_chars.release_args()
  @JniRuntime.keepalive(held2)
}

///|
let m_spannable_string_builder__get_span_end : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/SpannableStringBuilder", b"getSpanEnd", b"(Ljava/lang/Object;)I",
  false,
)

///|
/// Return the buffer offset of the end of the specified markup object, or -1 if it is not attached to this buffer.
/// Docs: <https://developer.android.com/reference/android/text/SpannableStringBuilder#getSpanEnd(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] SpannableStringBuilder::get_span_end(
  self : SpannableStringBuilder,
  what : T,
) -> Int32 {
  let value = m_spannable_string_builder__get_span_end.invoke_i32_obj(
    self.0,
    what.as_object().as_jobject(),
  )
  value
}

///|
let m_spannable_string_builder__get_span_flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/SpannableStringBuilder", b"getSpanFlags", b"(Ljava/lang/Object;)I",
  false,
)

///|
/// Return the flags of the end of the specified markup object, or 0 if it is not attached to this buffer.
/// Docs: <https://developer.android.com/reference/android/text/SpannableStringBuilder#getSpanFlags(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] SpannableStringBuilder::get_span_flags(
  self : SpannableStringBuilder,
  what : T,
) -> Int32 {
  let value = m_spannable_string_builder__get_span_flags.invoke_i32_obj(
    self.0,
    what.as_object().as_jobject(),
  )
  value
}

///|
let m_spannable_string_builder__get_span_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/SpannableStringBuilder", b"getSpanStart", b"(Ljava/lang/Object;)I",
  false,
)

///|
/// Return the buffer offset of the beginning of the specified markup object, or -1 if it is not attached to this buffer.
/// Docs: <https://developer.android.com/reference/android/text/SpannableStringBuilder#getSpanStart(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] SpannableStringBuilder::get_span_start(
  self : SpannableStringBuilder,
  what : T,
) -> Int32 {
  let value = m_spannable_string_builder__get_span_start.invoke_i32_obj(
    self.0,
    what.as_object().as_jobject(),
  )
  value
}

///|
let m_spannable_string_builder__get_spans : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/SpannableStringBuilder", b"getSpans", b"(IILjava/lang/Class;)[Ljava/lang/Object;",
  false,
)

///|
/// Return an array of the spans of the specified type that overlap the specified range of the buffer.
/// signature: <T:Ljava/lang/Object;>(IILjava/lang/Class<TT;>;)[TT;
/// Docs: <https://developer.android.com/reference/android/text/SpannableStringBuilder#getSpans(int,%20int,%20java.lang.Class)>
pub fn[T] SpannableStringBuilder::get_spans(
  self : SpannableStringBuilder,
  query_start : Int32,
  query_end : Int32,
  kind : @JavaLang.Class[T]?,
) -> @JniRuntime.JObjectArray[T]? {
  let args = m_spannable_string_builder__get_spans.borrow_args(3)
  args.set_i32(0, query_start)
  args.set_i32(1, query_end)
  let held2 = match kind {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_spannable_string_builder__get_spans.invoke_obj(self.0, args)
  m_spannable_string_builder__get_spans.release_args()
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_spannable_string_builder__get_text_run_cursor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/SpannableStringBuilder", b"getTextRunCursor", b"(IIIIILandroid/graphics/Paint;)I",
  false,
)

///|
/// Returns the next cursor position in the run.
/// Docs: <https://developer.android.com/reference/android/text/SpannableStringBuilder#getTextRunCursor(int,%20int,%20int,%20int,%20int,%20android.graphics.Paint)>
pub fn[T : @AndroidGraphics.IsPaint] SpannableStringBuilder::get_text_run_cursor(
  self : SpannableStringBuilder,
  context_start : Int32,
  context_end : Int32,
  dir : Int32,
  offset : Int32,
  cursor_opt : Int32,
  p : T,
) -> Int32 {
  let args = m_spannable_string_builder__get_text_run_cursor.borrow_args(6)
  args.set_i32(0, context_start)
  args.set_i32(1, context_end)
  args.set_i32(2, dir)
  args.set_i32(3, offset)
  args.set_i32(4, cursor_opt)
  let held5 = p.as_paint().as_jobject()
  args.set_obj(5, held5)
  let value = m_spannable_string_builder__get_text_run_cursor.invoke_i32(
    self.0,
    args,
  )
  m_spannable_string_builder__get_text_run_cursor.release_args()
  @JniRuntime.keepalive(held5)
  value
}

///|
let m_spannable_string_builder__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/SpannableStringBuilder", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/SpannableStringBuilder#hashCode()>
pub fn SpannableStringBuilder::hash_code(
  self : SpannableStringBuilder,
) -> Int32 {
  let value = m_spannable_string_builder__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_spannable_string_builder__insert : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/SpannableStringBuilder", b"insert", b"(ILjava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/SpannableStringBuilder#insert(int,%20java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] SpannableStringBuilder::insert(
  self : SpannableStringBuilder,
  where_ : Int32,
  tb : T,
) -> SpannableStringBuilder {
  let value = m_spannable_string_builder__insert.invoke_obj_i32_obj(
    self.0,
    where_,
    tb.to_char_sequence(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      SpannableStringBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SpannableStringBuilder::from_jobject(obj)
  }
}

///|
let m_spannable_string_builder__insert_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/SpannableStringBuilder", b"insert", b"(ILjava/lang/CharSequence;II)Landroid/text/SpannableStringBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/SpannableStringBuilder#insert(int,%20java.lang.CharSequence,%20int,%20int)>
pub fn[T : @JavaLang.ToCharSequence] SpannableStringBuilder::insert_int_int(
  self : SpannableStringBuilder,
  where_ : Int32,
  tb : T,
  start : Int32,
  end : Int32,
) -> SpannableStringBuilder {
  let args = m_spannable_string_builder__insert_int_int.borrow_args(4)
  args.set_i32(0, where_)
  let held1 = tb.to_char_sequence()
  args.set_obj(1, held1)
  args.set_i32(2, start)
  args.set_i32(3, end)
  let value = m_spannable_string_builder__insert_int_int.invoke_obj(
    self.0,
    args,
  )
  m_spannable_string_builder__insert_int_int.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      SpannableStringBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SpannableStringBuilder::from_jobject(obj)
  }
}

///|
let m_spannable_string_builder__length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/SpannableStringBuilder", b"length", b"()I", false,
)

///|
/// Return the number of chars in the buffer.
/// Docs: <https://developer.android.com/reference/android/text/SpannableStringBuilder#length()>
pub fn SpannableStringBuilder::length(self : SpannableStringBuilder) -> Int32 {
  let value = m_spannable_string_builder__length.invoke_i32_0(self.0)
  value
}

///|
let m_spannable_string_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/SpannableStringBuilder", b"<init>", b"()V", false,
)

///|
/// Create a new SpannableStringBuilder with empty contents
/// Docs: <https://developer.android.com/reference/android/text/SpannableStringBuilder#SpannableStringBuilder()>
pub fn SpannableStringBuilder::new() -> SpannableStringBuilder {
  let made = m_spannable_string_builder__new.invoke_new_0()
  match made {
    Some(obj) => SpannableStringBuilder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SpannableStringBuilder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_spannable_string_builder__new_char_sequence : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/SpannableStringBuilder", b"<init>", b"(Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Create a new SpannableStringBuilder containing a copy of the specified text, including its spans if any.
/// Docs: <https://developer.android.com/reference/android/text/SpannableStringBuilder#SpannableStringBuilder(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] SpannableStringBuilder::new_char_sequence(
  text : T,
) -> SpannableStringBuilder {
  let made = m_spannable_string_builder__new_char_sequence.invoke_new_obj(
    text.to_char_sequence(),
  )
  match made {
    Some(obj) => SpannableStringBuilder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SpannableStringBuilder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_spannable_string_builder__new_char_sequence_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/SpannableStringBuilder", b"<init>", b"(Ljava/lang/CharSequence;II)V",
  false,
)

///|
/// Create a new SpannableStringBuilder containing a copy of the specified slice of the specified text, including its spans if any.
/// Docs: <https://developer.android.com/reference/android/text/SpannableStringBuilder#SpannableStringBuilder(java.lang.CharSequence,%20int,%20int)>
pub fn[T : @JavaLang.ToCharSequence] SpannableStringBuilder::new_char_sequence_int_int(
  text : T,
  start : Int32,
  end : Int32,
) -> SpannableStringBuilder {
  let args = m_spannable_string_builder__new_char_sequence_int_int.borrow_args(
    3,
  )
  let held0 = text.to_char_sequence()
  args.set_obj(0, held0)
  args.set_i32(1, start)
  args.set_i32(2, end)
  let made = m_spannable_string_builder__new_char_sequence_int_int.invoke_new(
    args,
  )
  m_spannable_string_builder__new_char_sequence_int_int.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => SpannableStringBuilder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SpannableStringBuilder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_spannable_string_builder__next_span_transition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/SpannableStringBuilder", b"nextSpanTransition", b"(IILjava/lang/Class;)I",
  false,
)

///|
/// Return the next offset after start but less than or equal to limit where a span of the specified type begins or ends.
/// Docs: <https://developer.android.com/reference/android/text/SpannableStringBuilder#nextSpanTransition(int,%20int,%20java.lang.Class)>
pub fn[T : @JavaLang.IsClass] SpannableStringBuilder::next_span_transition(
  self : SpannableStringBuilder,
  start : Int32,
  limit : Int32,
  kind : T,
) -> Int32 {
  let args = m_spannable_string_builder__next_span_transition.borrow_args(3)
  args.set_i32(0, start)
  args.set_i32(1, limit)
  let held2 = kind.as_class().as_jobject()
  args.set_obj(2, held2)
  let value = m_spannable_string_builder__next_span_transition.invoke_i32(
    self.0,
    args,
  )
  m_spannable_string_builder__next_span_transition.release_args()
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_spannable_string_builder__remove_span : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/SpannableStringBuilder", b"removeSpan", b"(Ljava/lang/Object;)V",
  false,
)

///|
/// Remove the specified markup object from the buffer.
/// Docs: <https://developer.android.com/reference/android/text/SpannableStringBuilder#removeSpan(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] SpannableStringBuilder::remove_span(
  self : SpannableStringBuilder,
  what : T,
) -> Unit {
  m_spannable_string_builder__remove_span.invoke_void_obj(
    self.0,
    what.as_object().as_jobject(),
  )
}

///|
let m_spannable_string_builder__replace : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/SpannableStringBuilder", b"replace", b"(IILjava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/SpannableStringBuilder#replace(int,%20int,%20java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] SpannableStringBuilder::replace(
  self : SpannableStringBuilder,
  start : Int32,
  end : Int32,
  tb : T,
) -> SpannableStringBuilder {
  let args = m_spannable_string_builder__replace.borrow_args(3)
  args.set_i32(0, start)
  args.set_i32(1, end)
  let held2 = tb.to_char_sequence()
  args.set_obj(2, held2)
  let value = m_spannable_string_builder__replace.invoke_obj(self.0, args)
  m_spannable_string_builder__replace.release_args()
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      SpannableStringBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SpannableStringBuilder::from_jobject(obj)
  }
}

///|
let m_spannable_string_builder__replace_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/SpannableStringBuilder", b"replace", b"(IILjava/lang/CharSequence;II)Landroid/text/SpannableStringBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/SpannableStringBuilder#replace(int,%20int,%20java.lang.CharSequence,%20int,%20int)>
pub fn[T : @JavaLang.ToCharSequence] SpannableStringBuilder::replace_int_int(
  self : SpannableStringBuilder,
  start : Int32,
  end : Int32,
  tb : T,
  tbstart : Int32,
  tbend : Int32,
) -> SpannableStringBuilder {
  let args = m_spannable_string_builder__replace_int_int.borrow_args(5)
  args.set_i32(0, start)
  args.set_i32(1, end)
  let held2 = tb.to_char_sequence()
  args.set_obj(2, held2)
  args.set_i32(3, tbstart)
  args.set_i32(4, tbend)
  let value = m_spannable_string_builder__replace_int_int.invoke_obj(
    self.0,
    args,
  )
  m_spannable_string_builder__replace_int_int.release_args()
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      SpannableStringBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SpannableStringBuilder::from_jobject(obj)
  }
}

///|
let m_spannable_string_builder__set_filters : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/SpannableStringBuilder", b"setFilters", b"([Landroid/text/InputFilter;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/SpannableStringBuilder#setFilters(android.text.InputFilter[])>
pub fn SpannableStringBuilder::set_filters(
  self : SpannableStringBuilder,
  filters : @JniRuntime.JObjectArray[InputFilter],
) -> Unit {
  m_spannable_string_builder__set_filters.invoke_void_obj(
    self.0,
    filters.as_jobject(),
  )
}

///|
let m_spannable_string_builder__set_span : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/SpannableStringBuilder", b"setSpan", b"(Ljava/lang/Object;III)V",
  false,
)

///|
/// Mark the specified range of text with the specified object.
/// Docs: <https://developer.android.com/reference/android/text/SpannableStringBuilder#setSpan(java.lang.Object,%20int,%20int,%20int)>
pub fn[T : @JavaLang.IsObject] SpannableStringBuilder::set_span(
  self : SpannableStringBuilder,
  what : T,
  start : Int32,
  end : Int32,
  flags : Int32,
) -> Unit {
  let args = m_spannable_string_builder__set_span.borrow_args(4)
  let held0 = what.as_object().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, start)
  args.set_i32(2, end)
  args.set_i32(3, flags)
  m_spannable_string_builder__set_span.invoke_void(self.0, args)
  m_spannable_string_builder__set_span.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_spannable_string_builder__sub_sequence : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/SpannableStringBuilder", b"subSequence", b"(II)Ljava/lang/CharSequence;",
  false,
)

///|
/// Return a new CharSequence containing a copy of the specified range of this buffer, including the overlapping spans.
/// Docs: <https://developer.android.com/reference/android/text/SpannableStringBuilder#subSequence(int,%20int)>
pub fn SpannableStringBuilder::sub_sequence(
  self : SpannableStringBuilder,
  start : Int32,
  end : Int32,
) -> @JavaLang.CharSequence? {
  let value = m_spannable_string_builder__sub_sequence.invoke_obj_i32_i32(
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
let m_spannable_string_builder__text_watcher_depth : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/SpannableStringBuilder", b"getTextWatcherDepth", b"()I", false,
)

///|
/// Returns the depth of TextWatcher callbacks.
/// Docs: <https://developer.android.com/reference/android/text/SpannableStringBuilder#getTextWatcherDepth()>
pub fn SpannableStringBuilder::text_watcher_depth(
  self : SpannableStringBuilder,
) -> Int32 {
  let value = m_spannable_string_builder__text_watcher_depth.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_spannable_string_builder__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/SpannableStringBuilder", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Return a String containing a copy of the chars in this buffer.
/// Docs: <https://developer.android.com/reference/android/text/SpannableStringBuilder#toString()>
pub fn SpannableStringBuilder::to_string_(
  self : SpannableStringBuilder,
) -> String? {
  let value = m_spannable_string_builder__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_spannable_string_builder__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/SpannableStringBuilder", b"valueOf", b"(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/SpannableStringBuilder#valueOf(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] SpannableStringBuilder::value_of(
  source : T,
) -> SpannableStringBuilder? {
  let value = m_spannable_string_builder__value_of.invoke_static_obj_obj(
    source.to_char_sequence(),
  )
  match value {
    None => None
    Some(obj) => Some(SpannableStringBuilder::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] SpannableStringBuilder::cast(
  obj : T,
) -> SpannableStringBuilder? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns `true` if this character sequence is empty.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/CharSequence#isEmpty()>
pub fn SpannableStringBuilder::is_empty(
  self : SpannableStringBuilder,
) -> Bool raise @JniRuntime.JniError {
  self.as_char_sequence().is_empty()
}

///|
/// Returns a stream of `int` zero-extending the `char` values from this sequence.
/// Docs: <https://developer.android.com/reference/java/lang/CharSequence#chars()>
pub fn SpannableStringBuilder::chars(
  self : SpannableStringBuilder,
) -> @JavaUtilStream.IntStream {
  self.as_char_sequence().chars()
}

///|
/// Returns a stream of code point values from this sequence.
/// Docs: <https://developer.android.com/reference/java/lang/CharSequence#codePoints()>
pub fn SpannableStringBuilder::code_points(
  self : SpannableStringBuilder,
) -> @JavaUtilStream.IntStream {
  self.as_char_sequence().code_points()
}
