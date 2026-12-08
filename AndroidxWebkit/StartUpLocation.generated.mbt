///|
/// The code location where WebView startup was triggered.
/// Docs: <https://developer.android.com/reference/androidx/webkit/StartUpLocation>
/// java: androidx.webkit.StartUpLocation
pub struct StartUpLocation(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for StartUpLocation with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for StartUpLocation with fn from_jobject(obj) {
  StartUpLocation(obj)
}

///|
pub impl @JniRuntime.JavaObject for StartUpLocation with fn static_class_name() {
  Some(b"androidx/webkit/StartUpLocation")
}

///|
pub impl Eq for StartUpLocation with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for StartUpLocation with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for StartUpLocation with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend StartUpLocation with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend StartUpLocation with Eq::{equal, not_equal}

///|
pub extend StartUpLocation with Hash::{hash_combine, hash}

///|
pub extend StartUpLocation with Show::{output, to_string}

///|
pub impl @debug.Debug for StartUpLocation with fn to_repr(self) {
  @debug.Repr::opaque_(
    "StartUpLocation",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend StartUpLocation with @debug.Debug::{to_repr}

///|
pub(open) trait IsStartUpLocation {
  fn as_start_up_location(Self) -> StartUpLocation
}

///|
pub impl IsStartUpLocation for StartUpLocation with fn as_start_up_location(
  self,
) {
  self
}

///|
pub extend StartUpLocation with IsStartUpLocation::{as_start_up_location}

///|
pub impl @JavaLang.IsObject for StartUpLocation with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend StartUpLocation with @JavaLang.IsObject::{as_object}

///|
let m_start_up_location__stack_information : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/StartUpLocation", b"getStackInformation", b"()Ljava/lang/Throwable;",
  false,
)

///|
/// Gets information about the code location including the stack trace.
/// Docs: <https://developer.android.com/reference/androidx/webkit/StartUpLocation#getStackInformation()>
pub fn StartUpLocation::stack_information(
  self : StartUpLocation,
) -> @JavaLang.Throwable {
  let value = m_start_up_location__stack_information.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaLang.Throwable::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaLang.Throwable::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] StartUpLocation::cast(
  obj : T,
) -> StartUpLocation? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.webkit.StartUpLocation.getStackInformation`.
pub fn StartUpLocation::implement(
  stack_information : () -> @JavaLang.Throwable raise?,
) -> StartUpLocation raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/webkit/StartUpLocation"],
    (__sig, _args) => {
      if __sig == "getStackInformation()Ljava/lang/Throwable;" {
        Some(stack_information().as_jobject())
      } else {
        None
      }
    },
  )
  StartUpLocation::from_jobject(__proxy)
}
