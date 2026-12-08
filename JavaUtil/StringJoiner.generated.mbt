///|
/// `StringJoiner` is used to construct a sequence of characters separated by a delimiter and optionally starting with a supplied prefix and ending with a supplied suffix.
/// Docs: <https://developer.android.com/reference/java/util/StringJoiner>
/// java: java.util.StringJoiner
pub struct StringJoiner(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for StringJoiner with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for StringJoiner with fn from_jobject(obj) {
  StringJoiner(obj)
}

///|
pub impl @JniRuntime.JavaObject for StringJoiner with fn static_class_name() {
  Some(b"java/util/StringJoiner")
}

///|
pub impl Eq for StringJoiner with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for StringJoiner with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for StringJoiner with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend StringJoiner with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend StringJoiner with Eq::{equal, not_equal}

///|
pub extend StringJoiner with Hash::{hash_combine, hash}

///|
pub extend StringJoiner with Show::{output, to_string}

///|
pub impl @debug.Debug for StringJoiner with fn to_repr(self) {
  @debug.Repr::opaque_("StringJoiner", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend StringJoiner with @debug.Debug::{to_repr}

///|
pub(open) trait IsStringJoiner {
  fn as_string_joiner(Self) -> StringJoiner
}

///|
pub impl IsStringJoiner for StringJoiner with fn as_string_joiner(self) {
  self
}

///|
pub extend StringJoiner with IsStringJoiner::{as_string_joiner}

///|
pub impl @JavaLang.IsObject for StringJoiner with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend StringJoiner with @JavaLang.IsObject::{as_object}

///|
let m_string_joiner__add : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/StringJoiner", b"add", b"(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;",
  false,
)

///|
/// Adds a copy of the given `CharSequence` value as the next element of the `StringJoiner` value.
/// Docs: <https://developer.android.com/reference/java/util/StringJoiner#add(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] StringJoiner::add(
  self : StringJoiner,
  new_element : T,
) -> StringJoiner? {
  let value = m_string_joiner__add.invoke_obj_obj(
    self.0,
    new_element.to_char_sequence(),
  )
  match value {
    None => None
    Some(obj) => Some(StringJoiner::from_jobject(obj))
  }
}

///|
let m_string_joiner__length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/StringJoiner", b"length", b"()I", false,
)

///|
/// Returns the length of the `String` representation of this `StringJoiner`.
/// Docs: <https://developer.android.com/reference/java/util/StringJoiner#length()>
pub fn StringJoiner::length(self : StringJoiner) -> Int32 {
  let value = m_string_joiner__length.invoke_i32_0(self.0)
  value
}

///|
let m_string_joiner__merge : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/StringJoiner", b"merge", b"(Ljava/util/StringJoiner;)Ljava/util/StringJoiner;",
  false,
)

///|
/// Adds the contents of the given `StringJoiner` without prefix and suffix as the next element if it is non-empty.
/// Docs: <https://developer.android.com/reference/java/util/StringJoiner#merge(java.util.StringJoiner)>
pub fn[T : IsStringJoiner] StringJoiner::merge(
  self : StringJoiner,
  other : T,
) -> StringJoiner? {
  let value = m_string_joiner__merge.invoke_obj_obj(
    self.0,
    other.as_string_joiner().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(StringJoiner::from_jobject(obj))
  }
}

///|
let m_string_joiner__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/StringJoiner", b"<init>", b"(Ljava/lang/CharSequence;)V", false,
)

///|
/// Constructs a `StringJoiner` with no characters in it, with no `prefix` or `suffix`, and a copy of the supplied `delimiter`.
/// Docs: <https://developer.android.com/reference/java/util/StringJoiner#StringJoiner(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] StringJoiner::new(
  delimiter : T,
) -> StringJoiner {
  let made = m_string_joiner__new.invoke_new_obj(delimiter.to_char_sequence())
  match made {
    Some(obj) => StringJoiner::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      StringJoiner::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_string_joiner__new_char_sequence_char_sequence : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/StringJoiner", b"<init>", b"(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Constructs a `StringJoiner` with no characters in it using copies of the supplied `prefix`, `delimiter` and `suffix`.
/// Docs: <https://developer.android.com/reference/java/util/StringJoiner#StringJoiner(java.lang.CharSequence,%20java.lang.CharSequence,%20java.lang.CharSequence)>
pub fn[
  T0 : @JavaLang.ToCharSequence,
  T1 : @JavaLang.ToCharSequence,
  T2 : @JavaLang.ToCharSequence,
] StringJoiner::new_char_sequence_char_sequence(
  delimiter : T0,
  prefix : T1,
  suffix : T2,
) -> StringJoiner {
  let args = m_string_joiner__new_char_sequence_char_sequence.borrow_args(3)
  let held0 = delimiter.to_char_sequence()
  args.set_obj(0, held0)
  let held1 = prefix.to_char_sequence()
  args.set_obj(1, held1)
  let held2 = suffix.to_char_sequence()
  args.set_obj(2, held2)
  let made = m_string_joiner__new_char_sequence_char_sequence.invoke_new(args)
  m_string_joiner__new_char_sequence_char_sequence.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => StringJoiner::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      StringJoiner::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_string_joiner__set_empty_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/StringJoiner", b"setEmptyValue", b"(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;",
  false,
)

///|
/// Sets the sequence of characters to be used when determining the string representation of this `StringJoiner` and no elements have been added yet, that is, when it is empty.
/// Docs: <https://developer.android.com/reference/java/util/StringJoiner#setEmptyValue(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] StringJoiner::set_empty_value(
  self : StringJoiner,
  empty_value : T,
) -> StringJoiner? {
  let value = m_string_joiner__set_empty_value.invoke_obj_obj(
    self.0,
    empty_value.to_char_sequence(),
  )
  match value {
    None => None
    Some(obj) => Some(StringJoiner::from_jobject(obj))
  }
}

///|
let m_string_joiner__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/StringJoiner", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Returns the current value, consisting of the `prefix`, the values added so far separated by the `delimiter`, and the `suffix`, unless no elements have been added in which case, the `prefix + suffix`
/// Docs: <https://developer.android.com/reference/java/util/StringJoiner#toString()>
pub fn StringJoiner::to_string_(self : StringJoiner) -> String? {
  let value = m_string_joiner__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] StringJoiner::cast(obj : T) -> StringJoiner? {
  @JniRuntime.cast(obj.as_jobject())
}
