///|
/// Interface used to format current value into a string for presentation.
/// Docs: <https://developer.android.com/reference/android/widget/NumberPicker.Formatter>
/// java: android.widget.NumberPicker$Formatter
pub struct NumberPicker_Formatter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NumberPicker_Formatter with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NumberPicker_Formatter with fn from_jobject(
  obj,
) {
  NumberPicker_Formatter(obj)
}

///|
pub impl @JniRuntime.JavaObject for NumberPicker_Formatter with fn static_class_name() {
  Some(b"android/widget/NumberPicker$Formatter")
}

///|
pub impl Eq for NumberPicker_Formatter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NumberPicker_Formatter with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NumberPicker_Formatter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NumberPicker_Formatter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NumberPicker_Formatter with Eq::{equal, not_equal}

///|
pub extend NumberPicker_Formatter with Hash::{hash_combine, hash}

///|
pub extend NumberPicker_Formatter with Show::{output, to_string}

///|
pub impl @debug.Debug for NumberPicker_Formatter with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NumberPicker_Formatter",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NumberPicker_Formatter with @debug.Debug::{to_repr}

///|
pub(open) trait IsNumberPicker_Formatter {
  fn as_number_picker_formatter(Self) -> NumberPicker_Formatter
}

///|
pub impl IsNumberPicker_Formatter for NumberPicker_Formatter with fn as_number_picker_formatter(
  self,
) {
  self
}

///|
pub extend NumberPicker_Formatter with IsNumberPicker_Formatter::{
  as_number_picker_formatter,
}

///|
pub impl @JavaLang.IsObject for NumberPicker_Formatter with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NumberPicker_Formatter with @JavaLang.IsObject::{as_object}

///|
let m_number_picker_formatter__format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/NumberPicker$Formatter", b"format", b"(I)Ljava/lang/String;",
  false,
)

///|
/// Formats a string representation of the current value.
/// Docs: <https://developer.android.com/reference/android/widget/NumberPicker.Formatter#format(int)>
pub fn NumberPicker_Formatter::format(
  self : NumberPicker_Formatter,
  value : Int32,
) -> String? {
  let value = m_number_picker_formatter__format.invoke_string_i32(self.0, value)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] NumberPicker_Formatter::cast(
  obj : T,
) -> NumberPicker_Formatter? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.widget.NumberPicker$Formatter.format`.
pub fn NumberPicker_Formatter::implement(
  format : (Int32) -> String? raise?,
) -> NumberPicker_Formatter raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/widget/NumberPicker$Formatter"],
    (__sig, __args) => {
      if __sig == "format(I)Ljava/lang/String;" && __args.length() >= 1 {
        let __a0 = @JniRuntime.unbox_int(__args[0])
        match format(__a0) {
          None => None
          Some(__s) => @JniRuntime.jstring(__s)
        }
      } else {
        None
      }
    },
  )
  NumberPicker_Formatter::from_jobject(__proxy)
}
