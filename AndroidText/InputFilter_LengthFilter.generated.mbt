///|
/// This filter will constrain edits not to make the length of the text greater than the specified length.
/// Docs: <https://developer.android.com/reference/android/text/InputFilter.LengthFilter>
/// java: android.text.InputFilter$LengthFilter
pub struct InputFilter_LengthFilter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for InputFilter_LengthFilter with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for InputFilter_LengthFilter with fn from_jobject(
  obj,
) {
  InputFilter_LengthFilter(obj)
}

///|
pub impl @JniRuntime.JavaObject for InputFilter_LengthFilter with fn static_class_name() {
  Some(b"android/text/InputFilter$LengthFilter")
}

///|
pub impl Eq for InputFilter_LengthFilter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for InputFilter_LengthFilter with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for InputFilter_LengthFilter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend InputFilter_LengthFilter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend InputFilter_LengthFilter with Eq::{equal, not_equal}

///|
pub extend InputFilter_LengthFilter with Hash::{hash_combine, hash}

///|
pub extend InputFilter_LengthFilter with Show::{output, to_string}

///|
pub impl @debug.Debug for InputFilter_LengthFilter with fn to_repr(self) {
  @debug.Repr::opaque_(
    "InputFilter_LengthFilter",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend InputFilter_LengthFilter with @debug.Debug::{to_repr}

///|
pub(open) trait IsInputFilter_LengthFilter {
  fn as_input_filter_length_filter(Self) -> InputFilter_LengthFilter
}

///|
pub impl IsInputFilter_LengthFilter for InputFilter_LengthFilter with fn as_input_filter_length_filter(
  self,
) {
  self
}

///|
pub extend InputFilter_LengthFilter with IsInputFilter_LengthFilter::{
  as_input_filter_length_filter,
}

///|
pub impl IsInputFilter for InputFilter_LengthFilter with fn as_input_filter(
  self,
) {
  InputFilter::from_jobject(self.0)
}

///|
pub extend InputFilter_LengthFilter with IsInputFilter::{as_input_filter}

///|
pub impl @JavaLang.IsObject for InputFilter_LengthFilter with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend InputFilter_LengthFilter with @JavaLang.IsObject::{as_object}

///|
let m_input_filter_length_filter__filter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/InputFilter$LengthFilter", b"filter", b"(Ljava/lang/CharSequence;IILandroid/text/Spanned;II)Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/InputFilter.LengthFilter#filter(java.lang.CharSequence,%20int,%20int,%20android.text.Spanned,%20int,%20int)>
pub fn[T0 : @JavaLang.ToCharSequence, T3 : IsSpanned] InputFilter_LengthFilter::filter(
  self : InputFilter_LengthFilter,
  source : T0,
  start : Int32,
  end : Int32,
  dest : T3,
  dstart : Int32,
  dend : Int32,
) -> @JavaLang.CharSequence? {
  let args = m_input_filter_length_filter__filter.borrow_args(6)
  let held0 = source.to_char_sequence()
  args.set_obj(0, held0)
  args.set_i32(1, start)
  args.set_i32(2, end)
  let held3 = dest.as_spanned().as_jobject()
  args.set_obj(3, held3)
  args.set_i32(4, dstart)
  args.set_i32(5, dend)
  let value = m_input_filter_length_filter__filter.invoke_obj(self.0, args)
  m_input_filter_length_filter__filter.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_input_filter_length_filter__max : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/InputFilter$LengthFilter", b"getMax", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/InputFilter.LengthFilter#getMax()>
pub fn InputFilter_LengthFilter::max(self : InputFilter_LengthFilter) -> Int32 {
  let value = m_input_filter_length_filter__max.invoke_i32_0(self.0)
  value
}

///|
let m_input_filter_length_filter__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/InputFilter$LengthFilter", b"<init>", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/InputFilter.LengthFilter#LengthFilter(int)>
pub fn InputFilter_LengthFilter::new(max : Int32) -> InputFilter_LengthFilter {
  let made = m_input_filter_length_filter__new.invoke_new_i32(max)
  match made {
    Some(obj) => InputFilter_LengthFilter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      InputFilter_LengthFilter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] InputFilter_LengthFilter::cast(
  obj : T,
) -> InputFilter_LengthFilter? {
  @JniRuntime.cast(obj.as_jobject())
}
