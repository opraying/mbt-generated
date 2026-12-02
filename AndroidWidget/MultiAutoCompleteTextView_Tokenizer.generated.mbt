/// Docs: <https://developer.android.com/reference/android/widget/MultiAutoCompleteTextView.Tokenizer>
/// java: android.widget.MultiAutoCompleteTextView$Tokenizer
pub struct MultiAutoCompleteTextView_Tokenizer(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for MultiAutoCompleteTextView_Tokenizer with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for MultiAutoCompleteTextView_Tokenizer with from_jobject(obj) {
  MultiAutoCompleteTextView_Tokenizer(obj)
}

pub impl @JniRuntime.JavaObject for MultiAutoCompleteTextView_Tokenizer with static_class_name() {
  Some(b"android/widget/MultiAutoCompleteTextView$Tokenizer")
}

pub impl Eq for MultiAutoCompleteTextView_Tokenizer with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for MultiAutoCompleteTextView_Tokenizer with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for MultiAutoCompleteTextView_Tokenizer with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend MultiAutoCompleteTextView_Tokenizer with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend MultiAutoCompleteTextView_Tokenizer with Eq::{equal, not_equal}

pub extend MultiAutoCompleteTextView_Tokenizer with Hash::{hash_combine, hash}

pub extend MultiAutoCompleteTextView_Tokenizer with Show::{output, to_string}

pub impl @debug.Debug for MultiAutoCompleteTextView_Tokenizer with to_repr(self) {
  @debug.Repr::opaque_("MultiAutoCompleteTextView_Tokenizer", @debug.Repr::literal(self.0.to_string()))
}

pub extend MultiAutoCompleteTextView_Tokenizer with @debug.Debug::{to_repr}

pub(open) trait IsMultiAutoCompleteTextView_Tokenizer {
  as_multi_auto_complete_text_view_tokenizer(Self) -> MultiAutoCompleteTextView_Tokenizer
}

pub impl IsMultiAutoCompleteTextView_Tokenizer for MultiAutoCompleteTextView_Tokenizer with as_multi_auto_complete_text_view_tokenizer(self) {
  self
}

pub extend MultiAutoCompleteTextView_Tokenizer with IsMultiAutoCompleteTextView_Tokenizer::{as_multi_auto_complete_text_view_tokenizer}

pub impl @JavaLang.IsObject for MultiAutoCompleteTextView_Tokenizer with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend MultiAutoCompleteTextView_Tokenizer with @JavaLang.IsObject::{as_object}

let m_multi_auto_complete_text_view_tokenizer__find_token_end : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/MultiAutoCompleteTextView$Tokenizer", b"findTokenEnd", b"(Ljava/lang/CharSequence;I)I", false)
/// Returns the end of the token (minus trailing punctuation) that begins at offset cursor within text.
/// Docs: <https://developer.android.com/reference/android/widget/MultiAutoCompleteTextView.Tokenizer#findTokenEnd(java.lang.CharSequence,%20int)>
pub fn[T : @JavaLang.ToCharSequence] MultiAutoCompleteTextView_Tokenizer::find_token_end(self : MultiAutoCompleteTextView_Tokenizer, text : T, cursor : Int) -> Int {
  let args = m_multi_auto_complete_text_view_tokenizer__find_token_end.borrow_args(2)
  let held0 = text.to_char_sequence()
  args.set_obj(0, held0)
  args.set_i32(1, cursor)
  let value = m_multi_auto_complete_text_view_tokenizer__find_token_end.invoke_i32(self.0, args)
  m_multi_auto_complete_text_view_tokenizer__find_token_end.release_args()
  @JniRuntime.keepalive(held0)
  value
}

let m_multi_auto_complete_text_view_tokenizer__find_token_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/MultiAutoCompleteTextView$Tokenizer", b"findTokenStart", b"(Ljava/lang/CharSequence;I)I", false)
/// Returns the start of the token that ends at offset cursor within text.
/// Docs: <https://developer.android.com/reference/android/widget/MultiAutoCompleteTextView.Tokenizer#findTokenStart(java.lang.CharSequence,%20int)>
pub fn[T : @JavaLang.ToCharSequence] MultiAutoCompleteTextView_Tokenizer::find_token_start(self : MultiAutoCompleteTextView_Tokenizer, text : T, cursor : Int) -> Int {
  let args = m_multi_auto_complete_text_view_tokenizer__find_token_start.borrow_args(2)
  let held0 = text.to_char_sequence()
  args.set_obj(0, held0)
  args.set_i32(1, cursor)
  let value = m_multi_auto_complete_text_view_tokenizer__find_token_start.invoke_i32(self.0, args)
  m_multi_auto_complete_text_view_tokenizer__find_token_start.release_args()
  @JniRuntime.keepalive(held0)
  value
}

let m_multi_auto_complete_text_view_tokenizer__terminate_token : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/MultiAutoCompleteTextView$Tokenizer", b"terminateToken", b"(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;", false)
/// Returns text, modified, if necessary, to ensure that it ends with a token terminator (for example a space or comma).
/// Docs: <https://developer.android.com/reference/android/widget/MultiAutoCompleteTextView.Tokenizer#terminateToken(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] MultiAutoCompleteTextView_Tokenizer::terminate_token(self : MultiAutoCompleteTextView_Tokenizer, text : T) -> @JavaLang.CharSequence? {
  let value = m_multi_auto_complete_text_view_tokenizer__terminate_token.invoke_obj_obj(self.0, text.to_char_sequence())
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

pub fn[T : @JniRuntime.JavaObject] MultiAutoCompleteTextView_Tokenizer::cast(obj : T) -> MultiAutoCompleteTextView_Tokenizer? {
  @JniRuntime.cast(obj.as_jobject())
}

