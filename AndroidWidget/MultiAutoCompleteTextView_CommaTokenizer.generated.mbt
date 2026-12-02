/// This simple Tokenizer can be used for lists where the items are separated by a comma and one or more spaces.
/// Docs: <https://developer.android.com/reference/android/widget/MultiAutoCompleteTextView.CommaTokenizer>
/// java: android.widget.MultiAutoCompleteTextView$CommaTokenizer
pub struct MultiAutoCompleteTextView_CommaTokenizer(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for MultiAutoCompleteTextView_CommaTokenizer with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for MultiAutoCompleteTextView_CommaTokenizer with from_jobject(obj) {
  MultiAutoCompleteTextView_CommaTokenizer(obj)
}

pub impl @JniRuntime.JavaObject for MultiAutoCompleteTextView_CommaTokenizer with static_class_name() {
  Some(b"android/widget/MultiAutoCompleteTextView$CommaTokenizer")
}

pub impl Eq for MultiAutoCompleteTextView_CommaTokenizer with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for MultiAutoCompleteTextView_CommaTokenizer with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for MultiAutoCompleteTextView_CommaTokenizer with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend MultiAutoCompleteTextView_CommaTokenizer with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend MultiAutoCompleteTextView_CommaTokenizer with Eq::{equal, not_equal}

pub extend MultiAutoCompleteTextView_CommaTokenizer with Hash::{hash_combine, hash}

pub extend MultiAutoCompleteTextView_CommaTokenizer with Show::{output, to_string}

pub impl @debug.Debug for MultiAutoCompleteTextView_CommaTokenizer with to_repr(self) {
  @debug.Repr::opaque_("MultiAutoCompleteTextView_CommaTokenizer", @debug.Repr::literal(self.0.to_string()))
}

pub extend MultiAutoCompleteTextView_CommaTokenizer with @debug.Debug::{to_repr}

pub(open) trait IsMultiAutoCompleteTextView_CommaTokenizer {
  as_multi_auto_complete_text_view_comma_tokenizer(Self) -> MultiAutoCompleteTextView_CommaTokenizer
}

pub impl IsMultiAutoCompleteTextView_CommaTokenizer for MultiAutoCompleteTextView_CommaTokenizer with as_multi_auto_complete_text_view_comma_tokenizer(self) {
  self
}

pub extend MultiAutoCompleteTextView_CommaTokenizer with IsMultiAutoCompleteTextView_CommaTokenizer::{as_multi_auto_complete_text_view_comma_tokenizer}

pub impl IsMultiAutoCompleteTextView_Tokenizer for MultiAutoCompleteTextView_CommaTokenizer with as_multi_auto_complete_text_view_tokenizer(self) {
  MultiAutoCompleteTextView_Tokenizer::from_jobject(self.0)
}

pub extend MultiAutoCompleteTextView_CommaTokenizer with IsMultiAutoCompleteTextView_Tokenizer::{as_multi_auto_complete_text_view_tokenizer}

pub impl @JavaLang.IsObject for MultiAutoCompleteTextView_CommaTokenizer with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend MultiAutoCompleteTextView_CommaTokenizer with @JavaLang.IsObject::{as_object}

let m_multi_auto_complete_text_view_comma_tokenizer__find_token_end : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/MultiAutoCompleteTextView$CommaTokenizer", b"findTokenEnd", b"(Ljava/lang/CharSequence;I)I", false)
/// Docs: <https://developer.android.com/reference/android/widget/MultiAutoCompleteTextView.CommaTokenizer#findTokenEnd(java.lang.CharSequence,%20int)>
pub fn[T : @JavaLang.ToCharSequence] MultiAutoCompleteTextView_CommaTokenizer::find_token_end(self : MultiAutoCompleteTextView_CommaTokenizer, text : T, cursor : Int) -> Int {
  let args = m_multi_auto_complete_text_view_comma_tokenizer__find_token_end.borrow_args(2)
  let held0 = text.to_char_sequence()
  args.set_obj(0, held0)
  args.set_i32(1, cursor)
  let value = m_multi_auto_complete_text_view_comma_tokenizer__find_token_end.invoke_i32(self.0, args)
  m_multi_auto_complete_text_view_comma_tokenizer__find_token_end.release_args()
  @JniRuntime.keepalive(held0)
  value
}

let m_multi_auto_complete_text_view_comma_tokenizer__find_token_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/MultiAutoCompleteTextView$CommaTokenizer", b"findTokenStart", b"(Ljava/lang/CharSequence;I)I", false)
/// Docs: <https://developer.android.com/reference/android/widget/MultiAutoCompleteTextView.CommaTokenizer#findTokenStart(java.lang.CharSequence,%20int)>
pub fn[T : @JavaLang.ToCharSequence] MultiAutoCompleteTextView_CommaTokenizer::find_token_start(self : MultiAutoCompleteTextView_CommaTokenizer, text : T, cursor : Int) -> Int {
  let args = m_multi_auto_complete_text_view_comma_tokenizer__find_token_start.borrow_args(2)
  let held0 = text.to_char_sequence()
  args.set_obj(0, held0)
  args.set_i32(1, cursor)
  let value = m_multi_auto_complete_text_view_comma_tokenizer__find_token_start.invoke_i32(self.0, args)
  m_multi_auto_complete_text_view_comma_tokenizer__find_token_start.release_args()
  @JniRuntime.keepalive(held0)
  value
}

let m_multi_auto_complete_text_view_comma_tokenizer__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/MultiAutoCompleteTextView$CommaTokenizer", b"<init>", b"()V", false)
/// Docs: <https://developer.android.com/reference/android/widget/MultiAutoCompleteTextView.CommaTokenizer#CommaTokenizer()>
pub fn MultiAutoCompleteTextView_CommaTokenizer::new() -> MultiAutoCompleteTextView_CommaTokenizer {
  let made = m_multi_auto_complete_text_view_comma_tokenizer__new.invoke_new_0()
  match made {
    Some(obj) => MultiAutoCompleteTextView_CommaTokenizer::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MultiAutoCompleteTextView_CommaTokenizer::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_multi_auto_complete_text_view_comma_tokenizer__terminate_token : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/MultiAutoCompleteTextView$CommaTokenizer", b"terminateToken", b"(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;", false)
/// Docs: <https://developer.android.com/reference/android/widget/MultiAutoCompleteTextView.CommaTokenizer#terminateToken(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] MultiAutoCompleteTextView_CommaTokenizer::terminate_token(self : MultiAutoCompleteTextView_CommaTokenizer, text : T) -> @JavaLang.CharSequence? {
  let value = m_multi_auto_complete_text_view_comma_tokenizer__terminate_token.invoke_obj_obj(self.0, text.to_char_sequence())
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

pub fn[T : @JniRuntime.JavaObject] MultiAutoCompleteTextView_CommaTokenizer::cast(obj : T) -> MultiAutoCompleteTextView_CommaTokenizer? {
  @JniRuntime.cast(obj.as_jobject())
}

