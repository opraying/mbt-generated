///|
/// Implementation of a `android.util.Printer` that sends its output to a `StringBuilder`.
/// Docs: <https://developer.android.com/reference/android/util/StringBuilderPrinter>
/// java: android.util.StringBuilderPrinter
pub struct StringBuilderPrinter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for StringBuilderPrinter with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for StringBuilderPrinter with fn from_jobject(
  obj,
) {
  StringBuilderPrinter(obj)
}

///|
pub impl @JniRuntime.JavaObject for StringBuilderPrinter with fn static_class_name() {
  Some(b"android/util/StringBuilderPrinter")
}

///|
pub impl Eq for StringBuilderPrinter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for StringBuilderPrinter with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for StringBuilderPrinter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend StringBuilderPrinter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend StringBuilderPrinter with Eq::{equal, not_equal}

///|
pub extend StringBuilderPrinter with Hash::{hash_combine, hash}

///|
pub extend StringBuilderPrinter with Show::{output, to_string}

///|
pub impl @debug.Debug for StringBuilderPrinter with fn to_repr(self) {
  @debug.Repr::opaque_(
    "StringBuilderPrinter",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend StringBuilderPrinter with @debug.Debug::{to_repr}

///|
pub(open) trait IsStringBuilderPrinter {
  fn as_string_builder_printer(Self) -> StringBuilderPrinter
}

///|
pub impl IsStringBuilderPrinter for StringBuilderPrinter with fn as_string_builder_printer(
  self,
) {
  self
}

///|
pub extend StringBuilderPrinter with IsStringBuilderPrinter::{
  as_string_builder_printer,
}

///|
pub impl IsPrinter for StringBuilderPrinter with fn as_printer(self) {
  Printer::from_jobject(self.0)
}

///|
pub extend StringBuilderPrinter with IsPrinter::{as_printer}

///|
pub impl @JavaLang.IsObject for StringBuilderPrinter with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend StringBuilderPrinter with @JavaLang.IsObject::{as_object}

///|
let m_string_builder_printer__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/StringBuilderPrinter", b"<init>", b"(Ljava/lang/StringBuilder;)V",
  false,
)

///|
/// Create a new Printer that sends to a StringBuilder object.
/// Docs: <https://developer.android.com/reference/android/util/StringBuilderPrinter#StringBuilderPrinter(java.lang.StringBuilder)>
pub fn[T : @JavaLang.IsStringBuilder] StringBuilderPrinter::new(
  builder : T,
) -> StringBuilderPrinter {
  let made = m_string_builder_printer__new.invoke_new_obj(
    builder.as_string_builder().as_jobject(),
  )
  match made {
    Some(obj) => StringBuilderPrinter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      StringBuilderPrinter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_string_builder_printer__println : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/StringBuilderPrinter", b"println", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/StringBuilderPrinter#println(java.lang.String)>
pub fn StringBuilderPrinter::println(
  self : StringBuilderPrinter,
  x : String,
) -> Unit {
  let args = m_string_builder_printer__println.borrow_args(1)
  args.set_string(0, x)
  m_string_builder_printer__println.invoke_void(self.0, args)
  args.drop_locals()
  m_string_builder_printer__println.release_args()
}

///|
pub fn[T : @JniRuntime.JavaObject] StringBuilderPrinter::cast(
  obj : T,
) -> StringBuilderPrinter? {
  @JniRuntime.cast(obj.as_jobject())
}
