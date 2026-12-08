///|
/// Simple interface for printing text, allowing redirection to various targets.
/// Docs: <https://developer.android.com/reference/android/util/Printer>
/// java: android.util.Printer
pub struct Printer(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Printer with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Printer with fn from_jobject(obj) {
  Printer(obj)
}

///|
pub impl @JniRuntime.JavaObject for Printer with fn static_class_name() {
  Some(b"android/util/Printer")
}

///|
pub impl Eq for Printer with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Printer with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Printer with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Printer with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Printer with Eq::{equal, not_equal}

///|
pub extend Printer with Hash::{hash_combine, hash}

///|
pub extend Printer with Show::{output, to_string}

///|
pub impl @debug.Debug for Printer with fn to_repr(self) {
  @debug.Repr::opaque_("Printer", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Printer with @debug.Debug::{to_repr}

///|
pub(open) trait IsPrinter {
  fn as_printer(Self) -> Printer
}

///|
pub impl IsPrinter for Printer with fn as_printer(self) {
  self
}

///|
pub extend Printer with IsPrinter::{as_printer}

///|
pub impl @JavaLang.IsObject for Printer with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Printer with @JavaLang.IsObject::{as_object}

///|
let m_printer__println : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Printer", b"println", b"(Ljava/lang/String;)V", false,
)

///|
/// Write a line of text to the output.
/// Docs: <https://developer.android.com/reference/android/util/Printer#println(java.lang.String)>
pub fn Printer::println(self : Printer, x : String) -> Unit {
  let args = m_printer__println.borrow_args(1)
  args.set_string(0, x)
  m_printer__println.invoke_void(self.0, args)
  args.drop_locals()
  m_printer__println.release_args()
}

///|
pub fn[T : @JniRuntime.JavaObject] Printer::cast(obj : T) -> Printer? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.util.Printer.println`.
pub fn Printer::implement(
  println : (String?) -> Unit raise?,
) -> Printer raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"android/util/Printer"], (
    __sig,
    __args,
  ) => {
    if __sig == "println(Ljava/lang/String;)V" && __args.length() >= 1 {
      let __a0 : String? = match __args[0] {
        None => None
        Some(obj) => Some(obj.as_string())
      }
      println(__a0)
      None
    } else {
      None
    }
  })
  Printer::from_jobject(__proxy)
}
