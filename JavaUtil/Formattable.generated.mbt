///|
/// The `Formattable` interface must be implemented by any class that needs to perform custom formatting using the `'s'` conversion specifier of `java.util.Formatter`.
/// Docs: <https://developer.android.com/reference/java/util/Formattable>
/// java: java.util.Formattable
pub struct Formattable(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Formattable with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Formattable with fn from_jobject(obj) {
  Formattable(obj)
}

///|
pub impl @JniRuntime.JavaObject for Formattable with fn static_class_name() {
  Some(b"java/util/Formattable")
}

///|
pub impl Eq for Formattable with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Formattable with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Formattable with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Formattable with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Formattable with Eq::{equal, not_equal}

///|
pub extend Formattable with Hash::{hash_combine, hash}

///|
pub extend Formattable with Show::{output, to_string}

///|
pub impl @debug.Debug for Formattable with fn to_repr(self) {
  @debug.Repr::opaque_("Formattable", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Formattable with @debug.Debug::{to_repr}

///|
pub(open) trait IsFormattable {
  fn as_formattable(Self) -> Formattable
}

///|
pub impl IsFormattable for Formattable with fn as_formattable(self) {
  self
}

///|
pub extend Formattable with IsFormattable::{as_formattable}

///|
pub impl @JavaLang.IsObject for Formattable with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Formattable with @JavaLang.IsObject::{as_object}

///|
let m_formattable__format_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Formattable", b"formatTo", b"(Ljava/util/Formatter;III)V", false,
)

///|
/// Formats the object using the provided `Formatter formatter`.
/// Docs: <https://developer.android.com/reference/java/util/Formattable#formatTo(java.util.Formatter,%20int,%20int,%20int)>
pub fn[T : IsFormatter] Formattable::format_to(
  self : Formattable,
  formatter : T,
  flags : Int32,
  width : Int32,
  precision : Int32,
) -> Unit {
  let args = m_formattable__format_to.borrow_args(4)
  let held0 = formatter.as_formatter().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, flags)
  args.set_i32(2, width)
  args.set_i32(3, precision)
  m_formattable__format_to.invoke_void(self.0, args)
  m_formattable__format_to.release_args()
  @JniRuntime.keepalive(held0)
}

///|
pub fn[T : @JniRuntime.JavaObject] Formattable::cast(obj : T) -> Formattable? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `java.util.Formattable.formatTo`.
pub fn Formattable::implement(
  format_to : (Formatter?, Int32, Int32, Int32) -> Unit raise?,
) -> Formattable raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"java/util/Formattable"], (
    __sig,
    __args,
  ) => {
    if __sig == "formatTo(Ljava/util/Formatter;III)V" && __args.length() >= 4 {
      let __a0 : Formatter? = match __args[0] {
        None => None
        Some(obj) => Some(Formatter::from_jobject(obj))
      }
      let __a1 = @JniRuntime.unbox_int(__args[1])
      let __a2 = @JniRuntime.unbox_int(__args[2])
      let __a3 = @JniRuntime.unbox_int(__args[3])
      format_to(__a0, __a1, __a2, __a3)
      None
    } else {
      None
    }
  })
  Formattable::from_jobject(__proxy)
}
