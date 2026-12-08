///|
/// InputFilters can be attached to `Editable`s to constrain the changes that can be made to them.
/// Docs: <https://developer.android.com/reference/android/text/InputFilter>
/// java: android.text.InputFilter
pub struct InputFilter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for InputFilter with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for InputFilter with fn from_jobject(obj) {
  InputFilter(obj)
}

///|
pub impl @JniRuntime.JavaObject for InputFilter with fn static_class_name() {
  Some(b"android/text/InputFilter")
}

///|
pub impl Eq for InputFilter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for InputFilter with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for InputFilter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend InputFilter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend InputFilter with Eq::{equal, not_equal}

///|
pub extend InputFilter with Hash::{hash_combine, hash}

///|
pub extend InputFilter with Show::{output, to_string}

///|
pub impl @debug.Debug for InputFilter with fn to_repr(self) {
  @debug.Repr::opaque_("InputFilter", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend InputFilter with @debug.Debug::{to_repr}

///|
pub(open) trait IsInputFilter {
  fn as_input_filter(Self) -> InputFilter
}

///|
pub impl IsInputFilter for InputFilter with fn as_input_filter(self) {
  self
}

///|
pub extend InputFilter with IsInputFilter::{as_input_filter}

///|
pub impl @JavaLang.IsObject for InputFilter with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend InputFilter with @JavaLang.IsObject::{as_object}

///|
let m_input_filter__filter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/InputFilter", b"filter", b"(Ljava/lang/CharSequence;IILandroid/text/Spanned;II)Ljava/lang/CharSequence;",
  false,
)

///|
/// This method is called when the buffer is going to replace the range dstart &hellip; dend of dest with the new text from the range start &hellip; end of source.
/// Docs: <https://developer.android.com/reference/android/text/InputFilter#filter(java.lang.CharSequence,%20int,%20int,%20android.text.Spanned,%20int,%20int)>
pub fn[T0 : @JavaLang.ToCharSequence, T3 : IsSpanned] InputFilter::filter(
  self : InputFilter,
  source : T0,
  start : Int32,
  end : Int32,
  dest : T3,
  dstart : Int32,
  dend : Int32,
) -> @JavaLang.CharSequence? {
  let args = m_input_filter__filter.borrow_args(6)
  let held0 = source.to_char_sequence()
  args.set_obj(0, held0)
  args.set_i32(1, start)
  args.set_i32(2, end)
  let held3 = dest.as_spanned().as_jobject()
  args.set_obj(3, held3)
  args.set_i32(4, dstart)
  args.set_i32(5, dend)
  let value = m_input_filter__filter.invoke_obj(self.0, args)
  m_input_filter__filter.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] InputFilter::cast(obj : T) -> InputFilter? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.text.InputFilter.filter`.
pub fn InputFilter::implement(
  filter : (@JavaLang.CharSequence?, Int32, Int32, Spanned?, Int32, Int32) -> @JavaLang.CharSequence? raise?,
) -> InputFilter raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"android/text/InputFilter"], (
    __sig,
    __args,
  ) => {
    if __sig ==
      "filter(Ljava/lang/CharSequence;IILandroid/text/Spanned;II)Ljava/lang/CharSequence;" &&
      __args.length() >= 6 {
      let __a0 : @JavaLang.CharSequence? = match __args[0] {
        None => None
        Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
      }
      let __a1 = @JniRuntime.unbox_int(__args[1])
      let __a2 = @JniRuntime.unbox_int(__args[2])
      let __a3 : Spanned? = match __args[3] {
        None => None
        Some(obj) => Some(Spanned::from_jobject(obj))
      }
      let __a4 = @JniRuntime.unbox_int(__args[4])
      let __a5 = @JniRuntime.unbox_int(__args[5])
      match filter(__a0, __a1, __a2, __a3, __a4, __a5) {
        None => None
        Some(__v) => Some(__v.as_jobject())
      }
    } else {
      None
    }
  })
  InputFilter::from_jobject(__proxy)
}
