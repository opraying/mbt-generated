///|
/// This filter will capitalize all the lowercase and titlecase letters that are added through edits.
/// Docs: <https://developer.android.com/reference/android/text/InputFilter.AllCaps>
/// java: android.text.InputFilter$AllCaps
pub struct InputFilter_AllCaps(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for InputFilter_AllCaps with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for InputFilter_AllCaps with fn from_jobject(
  obj,
) {
  InputFilter_AllCaps(obj)
}

///|
pub impl @JniRuntime.JavaObject for InputFilter_AllCaps with fn static_class_name() {
  Some(b"android/text/InputFilter$AllCaps")
}

///|
pub impl Eq for InputFilter_AllCaps with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for InputFilter_AllCaps with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for InputFilter_AllCaps with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend InputFilter_AllCaps with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend InputFilter_AllCaps with Eq::{equal, not_equal}

///|
pub extend InputFilter_AllCaps with Hash::{hash_combine, hash}

///|
pub extend InputFilter_AllCaps with Show::{output, to_string}

///|
pub impl @debug.Debug for InputFilter_AllCaps with fn to_repr(self) {
  @debug.Repr::opaque_(
    "InputFilter_AllCaps",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend InputFilter_AllCaps with @debug.Debug::{to_repr}

///|
pub(open) trait IsInputFilter_AllCaps {
  fn as_input_filter_all_caps(Self) -> InputFilter_AllCaps
}

///|
pub impl IsInputFilter_AllCaps for InputFilter_AllCaps with fn as_input_filter_all_caps(
  self,
) {
  self
}

///|
pub extend InputFilter_AllCaps with IsInputFilter_AllCaps::{
  as_input_filter_all_caps,
}

///|
pub impl IsInputFilter for InputFilter_AllCaps with fn as_input_filter(self) {
  InputFilter::from_jobject(self.0)
}

///|
pub extend InputFilter_AllCaps with IsInputFilter::{as_input_filter}

///|
pub impl @JavaLang.IsObject for InputFilter_AllCaps with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend InputFilter_AllCaps with @JavaLang.IsObject::{as_object}

///|
let m_input_filter_all_caps__filter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/InputFilter$AllCaps", b"filter", b"(Ljava/lang/CharSequence;IILandroid/text/Spanned;II)Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/InputFilter.AllCaps#filter(java.lang.CharSequence,%20int,%20int,%20android.text.Spanned,%20int,%20int)>
pub fn[T0 : @JavaLang.ToCharSequence, T3 : IsSpanned] InputFilter_AllCaps::filter(
  self : InputFilter_AllCaps,
  source : T0,
  start : Int32,
  end : Int32,
  dest : T3,
  dstart : Int32,
  dend : Int32,
) -> @JavaLang.CharSequence? {
  let args = m_input_filter_all_caps__filter.borrow_args(6)
  let held0 = source.to_char_sequence()
  args.set_obj(0, held0)
  args.set_i32(1, start)
  args.set_i32(2, end)
  let held3 = dest.as_spanned().as_jobject()
  args.set_obj(3, held3)
  args.set_i32(4, dstart)
  args.set_i32(5, dend)
  let value = m_input_filter_all_caps__filter.invoke_obj(self.0, args)
  m_input_filter_all_caps__filter.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_input_filter_all_caps__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/InputFilter$AllCaps", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/InputFilter.AllCaps#AllCaps()>
pub fn InputFilter_AllCaps::new() -> InputFilter_AllCaps {
  let made = m_input_filter_all_caps__new.invoke_new_0()
  match made {
    Some(obj) => InputFilter_AllCaps::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      InputFilter_AllCaps::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_input_filter_all_caps__new_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/InputFilter$AllCaps", b"<init>", b"(Ljava/util/Locale;)V", false,
)

///|
/// Constructs a locale-specific AllCaps filter, to make sure capitalization rules of that locale are used for transforming the sequence.
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/InputFilter.AllCaps#AllCaps(java.util.Locale)>
pub fn[T : @JavaUtil.IsLocale] InputFilter_AllCaps::new_locale(
  locale : T,
) -> InputFilter_AllCaps raise @JniRuntime.JniError {
  @JniRuntime.require_api(27)
  let made = m_input_filter_all_caps__new_locale.invoke_new_obj(
    locale.as_locale().as_jobject(),
  )
  match made {
    Some(obj) => InputFilter_AllCaps::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      InputFilter_AllCaps::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn InputFilter_AllCaps::new_locale_available() -> Bool {
  @JniRuntime.api_available(27)
}

///|
pub fn[T : @JniRuntime.JavaObject] InputFilter_AllCaps::cast(
  obj : T,
) -> InputFilter_AllCaps? {
  @JniRuntime.cast(obj.as_jobject())
}
