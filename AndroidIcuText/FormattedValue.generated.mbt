///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/FormattedValue>
/// java: android.icu.text.FormattedValue
pub struct FormattedValue(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FormattedValue with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FormattedValue with fn from_jobject(obj) {
  FormattedValue(obj)
}

///|
pub impl @JniRuntime.JavaObject for FormattedValue with fn static_class_name() {
  Some(b"android/icu/text/FormattedValue")
}

///|
pub impl Eq for FormattedValue with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FormattedValue with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FormattedValue with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FormattedValue with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FormattedValue with Eq::{equal, not_equal}

///|
pub extend FormattedValue with Hash::{hash_combine, hash}

///|
pub extend FormattedValue with Show::{output, to_string}

///|
pub impl @debug.Debug for FormattedValue with fn to_repr(self) {
  @debug.Repr::opaque_(
    "FormattedValue",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend FormattedValue with @debug.Debug::{to_repr}

///|
pub(open) trait IsFormattedValue {
  fn as_formatted_value(Self) -> FormattedValue
}

///|
pub impl IsFormattedValue for FormattedValue with fn as_formatted_value(self) {
  self
}

///|
pub extend FormattedValue with IsFormattedValue::{as_formatted_value}

///|
pub impl @JavaLang.IsCharSequence for FormattedValue with fn as_char_sequence(
  self,
) {
  @JavaLang.CharSequence::from_jobject(self.0)
}

///|
pub extend FormattedValue with @JavaLang.IsCharSequence::{as_char_sequence}

///|
pub impl @JavaLang.IsObject for FormattedValue with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FormattedValue with @JavaLang.IsObject::{as_object}

///|
let m_formatted_value__append_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/FormattedValue", b"appendTo", b"(Ljava/lang/Appendable;)Ljava/lang/Appendable;",
  false,
)

///|
/// signature: <A::Ljava/lang/Appendable;>(TA;)TA;
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/FormattedValue#appendTo(java.lang.Appendable)>
pub fn[A : @JniRuntime.JavaObject] FormattedValue::append_to(
  self : FormattedValue,
  arg0 : A,
) -> A? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_formatted_value__append_to.invoke_obj_obj(
    self.0,
    arg0.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(A::from_jobject(obj))
  }
}

///|
pub fn FormattedValue::append_to_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_formatted_value__next_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/FormattedValue", b"nextPosition", b"(Landroid/icu/text/ConstrainedFieldPosition;)Z",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/FormattedValue#nextPosition(android.icu.text.ConstrainedFieldPosition)>
pub fn[T : IsConstrainedFieldPosition] FormattedValue::next_position(
  self : FormattedValue,
  arg0 : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_formatted_value__next_position.invoke_bool_obj(
    self.0,
    arg0.as_constrained_field_position().as_jobject(),
  )
  value
}

///|
pub fn FormattedValue::next_position_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_formatted_value__to_character_iterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/FormattedValue", b"toCharacterIterator", b"()Ljava/text/AttributedCharacterIterator;",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/FormattedValue#toCharacterIterator()>
pub fn FormattedValue::to_character_iterator(
  self : FormattedValue,
) -> @JavaText.AttributedCharacterIterator? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_formatted_value__to_character_iterator.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaText.AttributedCharacterIterator::from_jobject(obj))
  }
}

///|
pub fn FormattedValue::to_character_iterator_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_formatted_value__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/FormattedValue", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/FormattedValue#toString()>
pub fn FormattedValue::to_string_(
  self : FormattedValue,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_formatted_value__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn FormattedValue::to_string__available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
pub fn[T : @JniRuntime.JavaObject] FormattedValue::cast(
  obj : T,
) -> FormattedValue? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the length of this character sequence.
/// Docs: <https://developer.android.com/reference/java/lang/CharSequence#length()>
pub fn FormattedValue::length(self : FormattedValue) -> Int32 {
  self.as_char_sequence().length()
}

///|
/// Returns the `char` value at the specified index.
/// Docs: <https://developer.android.com/reference/java/lang/CharSequence#charAt(int)>
pub fn FormattedValue::char_at(self : FormattedValue, index : Int32) -> UInt16 {
  self.as_char_sequence().char_at(index)
}

///|
/// Returns `true` if this character sequence is empty.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/CharSequence#isEmpty()>
pub fn FormattedValue::is_empty(
  self : FormattedValue,
) -> Bool raise @JniRuntime.JniError {
  self.as_char_sequence().is_empty()
}

///|
/// Returns a `CharSequence` that is a subsequence of this sequence.
/// Docs: <https://developer.android.com/reference/java/lang/CharSequence#subSequence(int,%20int)>
pub fn FormattedValue::sub_sequence(
  self : FormattedValue,
  start : Int32,
  end : Int32,
) -> @JavaLang.CharSequence {
  self.as_char_sequence().sub_sequence(start, end)
}

///|
/// Returns a stream of `int` zero-extending the `char` values from this sequence.
/// Docs: <https://developer.android.com/reference/java/lang/CharSequence#chars()>
pub fn FormattedValue::chars(
  self : FormattedValue,
) -> @JavaUtilStream.IntStream {
  self.as_char_sequence().chars()
}

///|
/// Returns a stream of code point values from this sequence.
/// Docs: <https://developer.android.com/reference/java/lang/CharSequence#codePoints()>
pub fn FormattedValue::code_points(
  self : FormattedValue,
) -> @JavaUtilStream.IntStream {
  self.as_char_sequence().code_points()
}

///|
/// Proxy implementing `android.icu.text.FormattedValue`.
pub fn FormattedValue::implement(
  append_to? : (@JavaLang.Appendable?) -> @JavaLang.Appendable? raise?,
  next_position? : (ConstrainedFieldPosition?) -> Bool raise?,
  to_character_iterator? : () -> @JavaText.AttributedCharacterIterator? raise?,
  length? : () -> Int32 raise?,
  char_at? : (Int32) -> UInt16 raise?,
  sub_sequence~ : (Int32, Int32) -> @JavaLang.CharSequence raise?,
) -> FormattedValue raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/icu/text/FormattedValue"],
    (__sig, __args) => {
      if __sig == "appendTo(Ljava/lang/Appendable;)Ljava/lang/Appendable;" &&
        __args.length() >= 1 {
        match append_to {
          None => None
          Some(__cb) => {
            let __a0 : @JavaLang.Appendable? = match __args[0] {
              None => None
              Some(obj) => Some(@JavaLang.Appendable::from_jobject(obj))
            }
            match __cb(__a0) {
              None => None
              Some(__v) => Some(__v.as_jobject())
            }
          }
        }
      } else if __sig ==
        "nextPosition(Landroid/icu/text/ConstrainedFieldPosition;)Z" &&
        __args.length() >= 1 {
        match next_position {
          None => Some(@JniRuntime.box_bool(false))
          Some(__cb) => {
            let __a0 : ConstrainedFieldPosition? = match __args[0] {
              None => None
              Some(obj) => Some(ConstrainedFieldPosition::from_jobject(obj))
            }
            Some(@JniRuntime.box_bool(__cb(__a0)))
          }
        }
      } else if __sig ==
        "toCharacterIterator()Ljava/text/AttributedCharacterIterator;" {
        match to_character_iterator {
          None => None
          Some(__cb) =>
            match __cb() {
              None => None
              Some(__v) => Some(__v.as_jobject())
            }
        }
      } else if __sig == "length()I" {
        match length {
          None => Some(@JniRuntime.box_int(0))
          Some(__cb) => Some(@JniRuntime.box_int(__cb()))
        }
      } else if __sig == "charAt(I)C" && __args.length() >= 1 {
        match char_at {
          None => Some(@JniRuntime.box_char((0 : UInt16)))
          Some(__cb) => {
            let __a0 = @JniRuntime.unbox_int(__args[0])
            Some(@JniRuntime.box_char(__cb(__a0)))
          }
        }
      } else if __sig == "subSequence(II)Ljava/lang/CharSequence;" &&
        __args.length() >= 2 {
        let __a0 = @JniRuntime.unbox_int(__args[0])
        let __a1 = @JniRuntime.unbox_int(__args[1])
        Some(sub_sequence(__a0, __a1).as_jobject())
      } else {
        None
      }
    },
  )
  FormattedValue::from_jobject(__proxy)
}
