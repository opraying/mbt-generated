///|
/// Interface that defines the behavior of the main content of a transient bottom bar.
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/ContentViewCallback>
/// java: com.google.android.material.snackbar.ContentViewCallback
pub struct ContentViewCallback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContentViewCallback with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContentViewCallback with fn from_jobject(
  obj,
) {
  ContentViewCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContentViewCallback with fn static_class_name() {
  Some(b"com/google/android/material/snackbar/ContentViewCallback")
}

///|
pub impl Eq for ContentViewCallback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ContentViewCallback with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContentViewCallback with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContentViewCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContentViewCallback with Eq::{equal, not_equal}

///|
pub extend ContentViewCallback with Hash::{hash_combine, hash}

///|
pub extend ContentViewCallback with Show::{output, to_string}

///|
pub impl @debug.Debug for ContentViewCallback with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ContentViewCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ContentViewCallback with @debug.Debug::{to_repr}

///|
pub(open) trait IsContentViewCallback {
  fn as_content_view_callback(Self) -> ContentViewCallback
}

///|
pub impl IsContentViewCallback for ContentViewCallback with fn as_content_view_callback(
  self,
) {
  self
}

///|
pub extend ContentViewCallback with IsContentViewCallback::{
  as_content_view_callback,
}

///|
pub impl @JavaLang.IsObject for ContentViewCallback with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContentViewCallback with @JavaLang.IsObject::{as_object}

///|
let m_content_view_callback__animate_content_in : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/snackbar/ContentViewCallback", b"animateContentIn",
  b"(II)V", false,
)

///|
/// Animates the content of the transient bottom bar in.
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/ContentViewCallback#animateContentIn(int,%20int)>
pub fn ContentViewCallback::animate_content_in(
  self : ContentViewCallback,
  delay : Int32,
  duration : Int32,
) -> Unit {
  m_content_view_callback__animate_content_in.invoke_void_i32_i32(
    self.0,
    delay,
    duration,
  )
}

///|
let m_content_view_callback__animate_content_out : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/snackbar/ContentViewCallback", b"animateContentOut",
  b"(II)V", false,
)

///|
/// Animates the content of the transient bottom bar out.
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/ContentViewCallback#animateContentOut(int,%20int)>
pub fn ContentViewCallback::animate_content_out(
  self : ContentViewCallback,
  delay : Int32,
  duration : Int32,
) -> Unit {
  m_content_view_callback__animate_content_out.invoke_void_i32_i32(
    self.0,
    delay,
    duration,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ContentViewCallback::cast(
  obj : T,
) -> ContentViewCallback? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `com.google.android.material.snackbar.ContentViewCallback`.
pub fn ContentViewCallback::implement(
  animate_content_in? : (Int32, Int32) -> Unit raise?,
  animate_content_out? : (Int32, Int32) -> Unit raise?,
) -> ContentViewCallback raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"com/google/android/material/snackbar/ContentViewCallback"],
    (__sig, __args) => {
      if __sig == "animateContentIn(II)V" && __args.length() >= 2 {
        match animate_content_in {
          None => None
          Some(__cb) => {
            let __a0 = @JniRuntime.unbox_int(__args[0])
            let __a1 = @JniRuntime.unbox_int(__args[1])
            __cb(__a0, __a1)
            None
          }
        }
      } else if __sig == "animateContentOut(II)V" && __args.length() >= 2 {
        match animate_content_out {
          None => None
          Some(__cb) => {
            let __a0 = @JniRuntime.unbox_int(__args[0])
            let __a1 = @JniRuntime.unbox_int(__args[1])
            __cb(__a0, __a1)
            None
          }
        }
      } else {
        None
      }
    },
  )
  ContentViewCallback::from_jobject(__proxy)
}
