/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSetSpanner>
/// java: android.icu.text.UnicodeSetSpanner
pub struct UnicodeSetSpanner(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for UnicodeSetSpanner with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for UnicodeSetSpanner with from_jobject(obj) {
  UnicodeSetSpanner(obj)
}

pub impl @JniRuntime.JavaObject for UnicodeSetSpanner with static_class_name() {
  Some(b"android/icu/text/UnicodeSetSpanner")
}

pub impl Eq for UnicodeSetSpanner with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for UnicodeSetSpanner with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for UnicodeSetSpanner with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend UnicodeSetSpanner with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend UnicodeSetSpanner with Eq::{equal, not_equal}

pub extend UnicodeSetSpanner with Hash::{hash_combine, hash}

pub extend UnicodeSetSpanner with Show::{output, to_string}

pub impl @debug.Debug for UnicodeSetSpanner with to_repr(self) {
  @debug.Repr::opaque_("UnicodeSetSpanner", @debug.Repr::literal(self.0.to_string()))
}

pub extend UnicodeSetSpanner with @debug.Debug::{to_repr}

pub(open) trait IsUnicodeSetSpanner {
  as_unicode_set_spanner(Self) -> UnicodeSetSpanner
}

pub impl IsUnicodeSetSpanner for UnicodeSetSpanner with as_unicode_set_spanner(self) {
  self
}

pub extend UnicodeSetSpanner with IsUnicodeSetSpanner::{as_unicode_set_spanner}

pub impl @JavaLang.IsObject for UnicodeSetSpanner with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend UnicodeSetSpanner with @JavaLang.IsObject::{as_object}

let m_unicode_set_spanner__count_in : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/icu/text/UnicodeSetSpanner", b"countIn", b"(Ljava/lang/CharSequence;)I", false)
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSetSpanner#countIn(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] UnicodeSetSpanner::count_in(self : UnicodeSetSpanner, sequence : T) -> Int {
  let value = m_unicode_set_spanner__count_in.invoke_i32_obj(self.0, sequence.to_char_sequence())
  value
}

let m_unicode_set_spanner__count_in_count_method : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/icu/text/UnicodeSetSpanner", b"countIn", b"(Ljava/lang/CharSequence;Landroid/icu/text/UnicodeSetSpanner$CountMethod;)I", false)
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSetSpanner#countIn(java.lang.CharSequence,%20android.icu.text.UnicodeSetSpanner.CountMethod)>
pub fn[T0 : @JavaLang.ToCharSequence, T1 : IsUnicodeSetSpanner_CountMethod] UnicodeSetSpanner::count_in_count_method(self : UnicodeSetSpanner, sequence : T0, count_method : T1) -> Int {
  let args = m_unicode_set_spanner__count_in_count_method.borrow_args(2)
  let held0 = sequence.to_char_sequence()
  args.set_obj(0, held0)
  let held1 = count_method.as_unicode_set_spanner_count_method().as_jobject()
  args.set_obj(1, held1)
  let value = m_unicode_set_spanner__count_in_count_method.invoke_i32(self.0, args)
  m_unicode_set_spanner__count_in_count_method.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

let m_unicode_set_spanner__count_in_count_method_span_condition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/icu/text/UnicodeSetSpanner", b"countIn", b"(Ljava/lang/CharSequence;Landroid/icu/text/UnicodeSetSpanner$CountMethod;Landroid/icu/text/UnicodeSet$SpanCondition;)I", false)
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSetSpanner#countIn(java.lang.CharSequence,%20android.icu.text.UnicodeSetSpanner.CountMethod,%20android.icu.text.UnicodeSet.SpanCondition)>
pub fn[T0 : @JavaLang.ToCharSequence, T1 : IsUnicodeSetSpanner_CountMethod, T2 : IsUnicodeSet_SpanCondition] UnicodeSetSpanner::count_in_count_method_span_condition(self : UnicodeSetSpanner, sequence : T0, count_method : T1, span_condition : T2) -> Int {
  let args = m_unicode_set_spanner__count_in_count_method_span_condition.borrow_args(3)
  let held0 = sequence.to_char_sequence()
  args.set_obj(0, held0)
  let held1 = count_method.as_unicode_set_spanner_count_method().as_jobject()
  args.set_obj(1, held1)
  let held2 = span_condition.as_unicode_set_span_condition().as_jobject()
  args.set_obj(2, held2)
  let value = m_unicode_set_spanner__count_in_count_method_span_condition.invoke_i32(self.0, args)
  m_unicode_set_spanner__count_in_count_method_span_condition.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

let m_unicode_set_spanner__delete_from : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/icu/text/UnicodeSetSpanner", b"deleteFrom", b"(Ljava/lang/CharSequence;)Ljava/lang/String;", false)
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSetSpanner#deleteFrom(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] UnicodeSetSpanner::delete_from(self : UnicodeSetSpanner, sequence : T) -> String? {
  let value = m_unicode_set_spanner__delete_from.invoke_string_obj(self.0, sequence.to_char_sequence())
  value
}

let m_unicode_set_spanner__delete_from_span_condition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/icu/text/UnicodeSetSpanner", b"deleteFrom", b"(Ljava/lang/CharSequence;Landroid/icu/text/UnicodeSet$SpanCondition;)Ljava/lang/String;", false)
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSetSpanner#deleteFrom(java.lang.CharSequence,%20android.icu.text.UnicodeSet.SpanCondition)>
pub fn[T0 : @JavaLang.ToCharSequence, T1 : IsUnicodeSet_SpanCondition] UnicodeSetSpanner::delete_from_span_condition(self : UnicodeSetSpanner, sequence : T0, span_condition : T1) -> String? {
  let args = m_unicode_set_spanner__delete_from_span_condition.borrow_args(2)
  let held0 = sequence.to_char_sequence()
  args.set_obj(0, held0)
  let held1 = span_condition.as_unicode_set_span_condition().as_jobject()
  args.set_obj(1, held1)
  let value = m_unicode_set_spanner__delete_from_span_condition.invoke_string(self.0, args)
  m_unicode_set_spanner__delete_from_span_condition.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

let m_unicode_set_spanner__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/icu/text/UnicodeSetSpanner", b"equals", b"(Ljava/lang/Object;)Z", false)
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSetSpanner#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] UnicodeSetSpanner::equals(self : UnicodeSetSpanner, other : T) -> Bool {
  let value = m_unicode_set_spanner__equals.invoke_bool_obj(self.0, other.as_object().as_jobject())
  value
}

let m_unicode_set_spanner__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/icu/text/UnicodeSetSpanner", b"hashCode", b"()I", false)
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSetSpanner#hashCode()>
pub fn UnicodeSetSpanner::hash_code(self : UnicodeSetSpanner) -> Int {
  let value = m_unicode_set_spanner__hash_code.invoke_i32_0(self.0)
  value
}

let m_unicode_set_spanner__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/icu/text/UnicodeSetSpanner", b"<init>", b"(Landroid/icu/text/UnicodeSet;)V", false)
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSetSpanner#UnicodeSetSpanner(android.icu.text.UnicodeSet)>
pub fn[T : IsUnicodeSet] UnicodeSetSpanner::new(source : T) -> UnicodeSetSpanner {
  let made = m_unicode_set_spanner__new.invoke_new_obj(source.as_unicode_set().as_jobject())
  match made {
    Some(obj) => UnicodeSetSpanner::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UnicodeSetSpanner::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_unicode_set_spanner__replace_from : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/icu/text/UnicodeSetSpanner", b"replaceFrom", b"(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;", false)
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSetSpanner#replaceFrom(java.lang.CharSequence,%20java.lang.CharSequence)>
pub fn[T0 : @JavaLang.ToCharSequence, T1 : @JavaLang.ToCharSequence] UnicodeSetSpanner::replace_from(self : UnicodeSetSpanner, sequence : T0, replacement : T1) -> String? {
  let args = m_unicode_set_spanner__replace_from.borrow_args(2)
  let held0 = sequence.to_char_sequence()
  args.set_obj(0, held0)
  let held1 = replacement.to_char_sequence()
  args.set_obj(1, held1)
  let value = m_unicode_set_spanner__replace_from.invoke_string(self.0, args)
  m_unicode_set_spanner__replace_from.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

let m_unicode_set_spanner__replace_from_count_method : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/icu/text/UnicodeSetSpanner", b"replaceFrom", b"(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Landroid/icu/text/UnicodeSetSpanner$CountMethod;)Ljava/lang/String;", false)
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSetSpanner#replaceFrom(java.lang.CharSequence,%20java.lang.CharSequence,%20android.icu.text.UnicodeSetSpanner.CountMethod)>
pub fn[T0 : @JavaLang.ToCharSequence, T1 : @JavaLang.ToCharSequence, T2 : IsUnicodeSetSpanner_CountMethod] UnicodeSetSpanner::replace_from_count_method(self : UnicodeSetSpanner, sequence : T0, replacement : T1, count_method : T2) -> String? {
  let args = m_unicode_set_spanner__replace_from_count_method.borrow_args(3)
  let held0 = sequence.to_char_sequence()
  args.set_obj(0, held0)
  let held1 = replacement.to_char_sequence()
  args.set_obj(1, held1)
  let held2 = count_method.as_unicode_set_spanner_count_method().as_jobject()
  args.set_obj(2, held2)
  let value = m_unicode_set_spanner__replace_from_count_method.invoke_string(self.0, args)
  m_unicode_set_spanner__replace_from_count_method.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

let m_unicode_set_spanner__replace_from_count_method_span_condition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/icu/text/UnicodeSetSpanner", b"replaceFrom", b"(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Landroid/icu/text/UnicodeSetSpanner$CountMethod;Landroid/icu/text/UnicodeSet$SpanCondition;)Ljava/lang/String;", false)
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSetSpanner#replaceFrom(java.lang.CharSequence,%20java.lang.CharSequence,%20android.icu.text.UnicodeSetSpanner.CountMethod,%20android.icu.text.UnicodeSet.SpanCondition)>
pub fn[T0 : @JavaLang.ToCharSequence, T1 : @JavaLang.ToCharSequence, T2 : IsUnicodeSetSpanner_CountMethod, T3 : IsUnicodeSet_SpanCondition] UnicodeSetSpanner::replace_from_count_method_span_condition(self : UnicodeSetSpanner, sequence : T0, replacement : T1, count_method : T2, span_condition : T3) -> String? {
  let args = m_unicode_set_spanner__replace_from_count_method_span_condition.borrow_args(4)
  let held0 = sequence.to_char_sequence()
  args.set_obj(0, held0)
  let held1 = replacement.to_char_sequence()
  args.set_obj(1, held1)
  let held2 = count_method.as_unicode_set_spanner_count_method().as_jobject()
  args.set_obj(2, held2)
  let held3 = span_condition.as_unicode_set_span_condition().as_jobject()
  args.set_obj(3, held3)
  let value = m_unicode_set_spanner__replace_from_count_method_span_condition.invoke_string(self.0, args)
  m_unicode_set_spanner__replace_from_count_method_span_condition.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  value
}

let m_unicode_set_spanner__trim : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/icu/text/UnicodeSetSpanner", b"trim", b"(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;", false)
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSetSpanner#trim(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] UnicodeSetSpanner::trim(self : UnicodeSetSpanner, sequence : T) -> @JavaLang.CharSequence? {
  let value = m_unicode_set_spanner__trim.invoke_obj_obj(self.0, sequence.to_char_sequence())
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

let m_unicode_set_spanner__trim_trim_option : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/icu/text/UnicodeSetSpanner", b"trim", b"(Ljava/lang/CharSequence;Landroid/icu/text/UnicodeSetSpanner$TrimOption;)Ljava/lang/CharSequence;", false)
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSetSpanner#trim(java.lang.CharSequence,%20android.icu.text.UnicodeSetSpanner.TrimOption)>
pub fn[T0 : @JavaLang.ToCharSequence, T1 : IsUnicodeSetSpanner_TrimOption] UnicodeSetSpanner::trim_trim_option(self : UnicodeSetSpanner, sequence : T0, trim_option : T1) -> @JavaLang.CharSequence? {
  let args = m_unicode_set_spanner__trim_trim_option.borrow_args(2)
  let held0 = sequence.to_char_sequence()
  args.set_obj(0, held0)
  let held1 = trim_option.as_unicode_set_spanner_trim_option().as_jobject()
  args.set_obj(1, held1)
  let value = m_unicode_set_spanner__trim_trim_option.invoke_obj(self.0, args)
  m_unicode_set_spanner__trim_trim_option.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

let m_unicode_set_spanner__trim_trim_option_span_condition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/icu/text/UnicodeSetSpanner", b"trim", b"(Ljava/lang/CharSequence;Landroid/icu/text/UnicodeSetSpanner$TrimOption;Landroid/icu/text/UnicodeSet$SpanCondition;)Ljava/lang/CharSequence;", false)
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSetSpanner#trim(java.lang.CharSequence,%20android.icu.text.UnicodeSetSpanner.TrimOption,%20android.icu.text.UnicodeSet.SpanCondition)>
pub fn[T0 : @JavaLang.ToCharSequence, T1 : IsUnicodeSetSpanner_TrimOption, T2 : IsUnicodeSet_SpanCondition] UnicodeSetSpanner::trim_trim_option_span_condition(self : UnicodeSetSpanner, sequence : T0, trim_option : T1, span_condition : T2) -> @JavaLang.CharSequence? {
  let args = m_unicode_set_spanner__trim_trim_option_span_condition.borrow_args(3)
  let held0 = sequence.to_char_sequence()
  args.set_obj(0, held0)
  let held1 = trim_option.as_unicode_set_spanner_trim_option().as_jobject()
  args.set_obj(1, held1)
  let held2 = span_condition.as_unicode_set_span_condition().as_jobject()
  args.set_obj(2, held2)
  let value = m_unicode_set_spanner__trim_trim_option_span_condition.invoke_obj(self.0, args)
  m_unicode_set_spanner__trim_trim_option_span_condition.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

let m_unicode_set_spanner__unicode_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/icu/text/UnicodeSetSpanner", b"getUnicodeSet", b"()Landroid/icu/text/UnicodeSet;", false)
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSetSpanner#getUnicodeSet()>
pub fn UnicodeSetSpanner::unicode_set(self : UnicodeSetSpanner) -> UnicodeSet? {
  let value = m_unicode_set_spanner__unicode_set.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(UnicodeSet::from_jobject(obj))
  }
}

pub fn[T : @JniRuntime.JavaObject] UnicodeSetSpanner::cast(obj : T) -> UnicodeSetSpanner? {
  @JniRuntime.cast(obj.as_jobject())
}

