///|
/// Docs: <https://developer.android.com/reference/android/widget/MultiAutoCompleteTextView.Tokenizer>
/// java: android.widget.MultiAutoCompleteTextView$Tokenizer
pub struct MultiAutoCompleteTextView_Tokenizer(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MultiAutoCompleteTextView_Tokenizer with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MultiAutoCompleteTextView_Tokenizer with fn from_jobject(
  obj,
) {
  MultiAutoCompleteTextView_Tokenizer(obj)
}

///|
pub impl @JniRuntime.JavaObject for MultiAutoCompleteTextView_Tokenizer with fn static_class_name() {
  Some(b"android/widget/MultiAutoCompleteTextView$Tokenizer")
}

///|
pub impl Eq for MultiAutoCompleteTextView_Tokenizer with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MultiAutoCompleteTextView_Tokenizer with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MultiAutoCompleteTextView_Tokenizer with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MultiAutoCompleteTextView_Tokenizer with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MultiAutoCompleteTextView_Tokenizer with Eq::{equal, not_equal}

///|
pub extend MultiAutoCompleteTextView_Tokenizer with Hash::{hash_combine, hash}

///|
pub extend MultiAutoCompleteTextView_Tokenizer with Show::{output, to_string}

///|
pub impl @debug.Debug for MultiAutoCompleteTextView_Tokenizer with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "MultiAutoCompleteTextView_Tokenizer",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MultiAutoCompleteTextView_Tokenizer with @debug.Debug::{to_repr}

///|
pub(open) trait IsMultiAutoCompleteTextView_Tokenizer {
  fn as_multi_auto_complete_text_view_tokenizer(Self) -> MultiAutoCompleteTextView_Tokenizer
}

///|
pub impl IsMultiAutoCompleteTextView_Tokenizer for MultiAutoCompleteTextView_Tokenizer with fn as_multi_auto_complete_text_view_tokenizer(
  self,
) {
  self
}

///|
pub extend MultiAutoCompleteTextView_Tokenizer with IsMultiAutoCompleteTextView_Tokenizer::{
  as_multi_auto_complete_text_view_tokenizer,
}

///|
pub impl @JavaLang.IsObject for MultiAutoCompleteTextView_Tokenizer with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MultiAutoCompleteTextView_Tokenizer with @JavaLang.IsObject::{
  as_object,
}

///|
let m_multi_auto_complete_text_view_tokenizer__find_token_end : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/MultiAutoCompleteTextView$Tokenizer", b"findTokenEnd", b"(Ljava/lang/CharSequence;I)I",
  false,
)

///|
/// Returns the end of the token (minus trailing punctuation) that begins at offset cursor within text.
/// Docs: <https://developer.android.com/reference/android/widget/MultiAutoCompleteTextView.Tokenizer#findTokenEnd(java.lang.CharSequence,%20int)>
pub fn[T : @JavaLang.ToCharSequence] MultiAutoCompleteTextView_Tokenizer::find_token_end(
  self : MultiAutoCompleteTextView_Tokenizer,
  text : T,
  cursor : Int32,
) -> Int32 {
  let value = m_multi_auto_complete_text_view_tokenizer__find_token_end.invoke_i32_obj_i32(
    self.0,
    text.to_char_sequence(),
    cursor,
  )
  value
}

///|
let m_multi_auto_complete_text_view_tokenizer__find_token_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/MultiAutoCompleteTextView$Tokenizer", b"findTokenStart", b"(Ljava/lang/CharSequence;I)I",
  false,
)

///|
/// Returns the start of the token that ends at offset cursor within text.
/// Docs: <https://developer.android.com/reference/android/widget/MultiAutoCompleteTextView.Tokenizer#findTokenStart(java.lang.CharSequence,%20int)>
pub fn[T : @JavaLang.ToCharSequence] MultiAutoCompleteTextView_Tokenizer::find_token_start(
  self : MultiAutoCompleteTextView_Tokenizer,
  text : T,
  cursor : Int32,
) -> Int32 {
  let value = m_multi_auto_complete_text_view_tokenizer__find_token_start.invoke_i32_obj_i32(
    self.0,
    text.to_char_sequence(),
    cursor,
  )
  value
}

///|
let m_multi_auto_complete_text_view_tokenizer__terminate_token : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/MultiAutoCompleteTextView$Tokenizer", b"terminateToken", b"(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;",
  false,
)

///|
/// Returns text, modified, if necessary, to ensure that it ends with a token terminator (for example a space or comma).
/// Docs: <https://developer.android.com/reference/android/widget/MultiAutoCompleteTextView.Tokenizer#terminateToken(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] MultiAutoCompleteTextView_Tokenizer::terminate_token(
  self : MultiAutoCompleteTextView_Tokenizer,
  text : T,
) -> @JavaLang.CharSequence? {
  let value = m_multi_auto_complete_text_view_tokenizer__terminate_token.invoke_obj_obj(
    self.0,
    text.to_char_sequence(),
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] MultiAutoCompleteTextView_Tokenizer::cast(
  obj : T,
) -> MultiAutoCompleteTextView_Tokenizer? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.widget.MultiAutoCompleteTextView$Tokenizer`.
pub fn MultiAutoCompleteTextView_Tokenizer::implement(
  find_token_start? : (@JavaLang.CharSequence?, Int32) -> Int32 raise?,
  find_token_end? : (@JavaLang.CharSequence?, Int32) -> Int32 raise?,
  terminate_token? : (@JavaLang.CharSequence?) -> @JavaLang.CharSequence? raise?,
) -> MultiAutoCompleteTextView_Tokenizer raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/widget/MultiAutoCompleteTextView$Tokenizer"],
    (__sig, __args) => {
      if __sig == "findTokenStart(Ljava/lang/CharSequence;I)I" &&
        __args.length() >= 2 {
        match find_token_start {
          None => Some(@JniRuntime.box_int(0))
          Some(__cb) => {
            let __a0 : @JavaLang.CharSequence? = match __args[0] {
              None => None
              Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
            }
            let __a1 = @JniRuntime.unbox_int(__args[1])
            Some(@JniRuntime.box_int(__cb(__a0, __a1)))
          }
        }
      } else if __sig == "findTokenEnd(Ljava/lang/CharSequence;I)I" &&
        __args.length() >= 2 {
        match find_token_end {
          None => Some(@JniRuntime.box_int(0))
          Some(__cb) => {
            let __a0 : @JavaLang.CharSequence? = match __args[0] {
              None => None
              Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
            }
            let __a1 = @JniRuntime.unbox_int(__args[1])
            Some(@JniRuntime.box_int(__cb(__a0, __a1)))
          }
        }
      } else if __sig ==
        "terminateToken(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;" &&
        __args.length() >= 1 {
        match terminate_token {
          None => None
          Some(__cb) => {
            let __a0 : @JavaLang.CharSequence? = match __args[0] {
              None => None
              Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
            }
            match __cb(__a0) {
              None => None
              Some(__v) => Some(__v.as_jobject())
            }
          }
        }
      } else {
        None
      }
    },
  )
  MultiAutoCompleteTextView_Tokenizer::from_jobject(__proxy)
}
