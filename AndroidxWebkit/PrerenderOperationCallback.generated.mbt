///|
/// Callback interface for the prerender operation.
/// Docs: <https://developer.android.com/reference/androidx/webkit/PrerenderOperationCallback>
/// java: androidx.webkit.PrerenderOperationCallback
pub struct PrerenderOperationCallback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PrerenderOperationCallback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PrerenderOperationCallback with fn from_jobject(
  obj,
) {
  PrerenderOperationCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for PrerenderOperationCallback with fn static_class_name() {
  Some(b"androidx/webkit/PrerenderOperationCallback")
}

///|
pub impl Eq for PrerenderOperationCallback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PrerenderOperationCallback with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PrerenderOperationCallback with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PrerenderOperationCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PrerenderOperationCallback with Eq::{equal, not_equal}

///|
pub extend PrerenderOperationCallback with Hash::{hash_combine, hash}

///|
pub extend PrerenderOperationCallback with Show::{output, to_string}

///|
pub impl @debug.Debug for PrerenderOperationCallback with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PrerenderOperationCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PrerenderOperationCallback with @debug.Debug::{to_repr}

///|
pub(open) trait IsPrerenderOperationCallback {
  fn as_prerender_operation_callback(Self) -> PrerenderOperationCallback
}

///|
pub impl IsPrerenderOperationCallback for PrerenderOperationCallback with fn as_prerender_operation_callback(
  self,
) {
  self
}

///|
pub extend PrerenderOperationCallback with IsPrerenderOperationCallback::{
  as_prerender_operation_callback,
}

///|
pub impl @JavaLang.IsObject for PrerenderOperationCallback with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PrerenderOperationCallback with @JavaLang.IsObject::{as_object}

///|
let m_prerender_operation_callback__on_error : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/PrerenderOperationCallback", b"onError", b"(Landroidx/webkit/PrerenderException;)V",
  false,
)

///|
/// Called when the prerender operation fails.
/// Docs: <https://developer.android.com/reference/androidx/webkit/PrerenderOperationCallback#onError(androidx.webkit.PrerenderException)>
pub fn[T : IsPrerenderException] PrerenderOperationCallback::on_error(
  self : PrerenderOperationCallback,
  exception : T,
) -> Unit {
  m_prerender_operation_callback__on_error.invoke_void_obj(
    self.0,
    exception.as_prerender_exception().as_jobject(),
  )
}

///|
let m_prerender_operation_callback__on_prerender_activated : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/PrerenderOperationCallback", b"onPrerenderActivated", b"()V",
  false,
)

///|
/// Called when a prerendered page is activated (used for an actual navigation).
/// Docs: <https://developer.android.com/reference/androidx/webkit/PrerenderOperationCallback#onPrerenderActivated()>
pub fn PrerenderOperationCallback::on_prerender_activated(
  self : PrerenderOperationCallback,
) -> Unit {
  m_prerender_operation_callback__on_prerender_activated.invoke_void_0(self.0)
}

///|
pub fn[T : @JniRuntime.JavaObject] PrerenderOperationCallback::cast(
  obj : T,
) -> PrerenderOperationCallback? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.webkit.PrerenderOperationCallback`.
pub fn PrerenderOperationCallback::implement(
  on_prerender_activated? : () -> Unit raise?,
  on_error? : (PrerenderException) -> Unit raise?,
) -> PrerenderOperationCallback raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/webkit/PrerenderOperationCallback"],
    (__sig, __args) => {
      if __sig == "onPrerenderActivated()V" {
        match on_prerender_activated {
          None => None
          Some(__cb) => {
            __cb()
            None
          }
        }
      } else if __sig == "onError(Landroidx/webkit/PrerenderException;)V" &&
        __args.length() >= 1 {
        match on_error {
          None => None
          Some(__cb) => {
            let __a0 : PrerenderException = match __args[0] {
              None => {
                @JniRuntime.abort_null()
                PrerenderException::from_jobject(@JniRuntime.null_object())
              }
              Some(obj) => PrerenderException::from_jobject(obj)
            }
            __cb(__a0)
            None
          }
        }
      } else {
        None
      }
    },
  )
  PrerenderOperationCallback::from_jobject(__proxy)
}
