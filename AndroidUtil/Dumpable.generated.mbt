///|
/// Represents an object whose state can be dumped into a `PrintWriter`.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/util/Dumpable>
/// java: android.util.Dumpable
pub struct Dumpable(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Dumpable with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Dumpable with fn from_jobject(obj) {
  Dumpable(obj)
}

///|
pub impl @JniRuntime.JavaObject for Dumpable with fn static_class_name() {
  Some(b"android/util/Dumpable")
}

///|
pub impl Eq for Dumpable with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Dumpable with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Dumpable with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Dumpable with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Dumpable with Eq::{equal, not_equal}

///|
pub extend Dumpable with Hash::{hash_combine, hash}

///|
pub extend Dumpable with Show::{output, to_string}

///|
pub impl @debug.Debug for Dumpable with fn to_repr(self) {
  @debug.Repr::opaque_("Dumpable", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Dumpable with @debug.Debug::{to_repr}

///|
pub(open) trait IsDumpable {
  fn as_dumpable(Self) -> Dumpable
}

///|
pub impl IsDumpable for Dumpable with fn as_dumpable(self) {
  self
}

///|
pub extend Dumpable with IsDumpable::{as_dumpable}

///|
pub impl @JavaLang.IsObject for Dumpable with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Dumpable with @JavaLang.IsObject::{as_object}

///|
let m_dumpable__dump : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Dumpable", b"dump", b"(Ljava/io/PrintWriter;[Ljava/lang/String;)V",
  false,
)

///|
/// Dumps the internal state into the given `writer`.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/util/Dumpable#dump(java.io.PrintWriter,%20java.lang.String[])>
pub fn[T : @JavaIo.IsPrintWriter] Dumpable::dump(
  self : Dumpable,
  writer : T,
  args_ : @JniRuntime.JObjectArray[@JavaLang.JString]?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let held1 = match args_ {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  m_dumpable__dump.invoke_void_obj_obj(
    self.0,
    writer.as_print_writer().as_jobject(),
    held1,
  )
}

///|
pub fn Dumpable::dump_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_dumpable__dumpable_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Dumpable", b"getDumpableName", b"()Ljava/lang/String;", false,
)

///|
/// Gets the name of the `Dumpable`.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/util/Dumpable#getDumpableName()>
pub fn Dumpable::dumpable_name(
  self : Dumpable,
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_dumpable__dumpable_name.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn Dumpable::dumpable_name_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject] Dumpable::cast(obj : T) -> Dumpable? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.util.Dumpable.dump`.
pub fn Dumpable::implement(
  dump : (@JavaIo.PrintWriter, @JniRuntime.JObjectArray[@JavaLang.JString]?) -> Unit raise?,
) -> Dumpable raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"android/util/Dumpable"], (
    __sig,
    __args,
  ) => {
    if __sig == "dump(Ljava/io/PrintWriter;[Ljava/lang/String;)V" &&
      __args.length() >= 2 {
      let __a0 : @JavaIo.PrintWriter = match __args[0] {
        None => {
          @JniRuntime.abort_null()
          @JavaIo.PrintWriter::from_jobject(@JniRuntime.null_object())
        }
        Some(obj) => @JavaIo.PrintWriter::from_jobject(obj)
      }
      let __a1 : @JniRuntime.JObjectArray[@JavaLang.JString]? = match
        __args[1] {
        None => None
        Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
      }
      dump(__a0, __a1)
      None
    } else {
      None
    }
  })
  Dumpable::from_jobject(__proxy)
}
