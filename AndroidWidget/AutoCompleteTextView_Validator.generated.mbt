///|
/// This interface is used to make sure that the text entered in this TextView complies to a certain format.
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView.Validator>
/// java: android.widget.AutoCompleteTextView$Validator
pub struct AutoCompleteTextView_Validator(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AutoCompleteTextView_Validator with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AutoCompleteTextView_Validator with fn from_jobject(
  obj,
) {
  AutoCompleteTextView_Validator(obj)
}

///|
pub impl @JniRuntime.JavaObject for AutoCompleteTextView_Validator with fn static_class_name() {
  Some(b"android/widget/AutoCompleteTextView$Validator")
}

///|
pub impl Eq for AutoCompleteTextView_Validator with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AutoCompleteTextView_Validator with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AutoCompleteTextView_Validator with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AutoCompleteTextView_Validator with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AutoCompleteTextView_Validator with Eq::{equal, not_equal}

///|
pub extend AutoCompleteTextView_Validator with Hash::{hash_combine, hash}

///|
pub extend AutoCompleteTextView_Validator with Show::{output, to_string}

///|
pub impl @debug.Debug for AutoCompleteTextView_Validator with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AutoCompleteTextView_Validator",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AutoCompleteTextView_Validator with @debug.Debug::{to_repr}

///|
pub(open) trait IsAutoCompleteTextView_Validator {
  fn as_auto_complete_text_view_validator(Self) -> AutoCompleteTextView_Validator
}

///|
pub impl IsAutoCompleteTextView_Validator for AutoCompleteTextView_Validator with fn as_auto_complete_text_view_validator(
  self,
) {
  self
}

///|
pub extend AutoCompleteTextView_Validator with IsAutoCompleteTextView_Validator::{
  as_auto_complete_text_view_validator,
}

///|
pub impl @JavaLang.IsObject for AutoCompleteTextView_Validator with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AutoCompleteTextView_Validator with @JavaLang.IsObject::{as_object}

///|
let m_auto_complete_text_view_validator__fix_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/AutoCompleteTextView$Validator", b"fixText", b"(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;",
  false,
)

///|
/// Corrects the specified text to make it valid.
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView.Validator#fixText(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] AutoCompleteTextView_Validator::fix_text(
  self : AutoCompleteTextView_Validator,
  invalid_text : T,
) -> @JavaLang.CharSequence? {
  let value = m_auto_complete_text_view_validator__fix_text.invoke_obj_obj(
    self.0,
    invalid_text.to_char_sequence(),
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_auto_complete_text_view_validator__is_valid : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/AutoCompleteTextView$Validator", b"isValid", b"(Ljava/lang/CharSequence;)Z",
  false,
)

///|
/// Validates the specified text.
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView.Validator#isValid(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] AutoCompleteTextView_Validator::is_valid(
  self : AutoCompleteTextView_Validator,
  text : T,
) -> Bool {
  let value = m_auto_complete_text_view_validator__is_valid.invoke_bool_obj(
    self.0,
    text.to_char_sequence(),
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] AutoCompleteTextView_Validator::cast(
  obj : T,
) -> AutoCompleteTextView_Validator? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.widget.AutoCompleteTextView$Validator`.
pub fn AutoCompleteTextView_Validator::implement(
  is_valid? : (@JavaLang.CharSequence?) -> Bool raise?,
  fix_text? : (@JavaLang.CharSequence?) -> @JavaLang.CharSequence? raise?,
) -> AutoCompleteTextView_Validator raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/widget/AutoCompleteTextView$Validator"],
    (__sig, __args) => {
      if __sig == "isValid(Ljava/lang/CharSequence;)Z" && __args.length() >= 1 {
        match is_valid {
          None => Some(@JniRuntime.box_bool(false))
          Some(__cb) => {
            let __a0 : @JavaLang.CharSequence? = match __args[0] {
              None => None
              Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
            }
            Some(@JniRuntime.box_bool(__cb(__a0)))
          }
        }
      } else if __sig ==
        "fixText(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;" &&
        __args.length() >= 1 {
        match fix_text {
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
  AutoCompleteTextView_Validator::from_jobject(__proxy)
}
