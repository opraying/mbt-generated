///|
/// Listener for handling fragment results.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentResultListener>
/// java: androidx.fragment.app.FragmentResultListener
pub struct FragmentResultListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FragmentResultListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FragmentResultListener with fn from_jobject(
  obj,
) {
  FragmentResultListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for FragmentResultListener with fn static_class_name() {
  Some(b"androidx/fragment/app/FragmentResultListener")
}

///|
pub impl Eq for FragmentResultListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FragmentResultListener with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FragmentResultListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FragmentResultListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FragmentResultListener with Eq::{equal, not_equal}

///|
pub extend FragmentResultListener with Hash::{hash_combine, hash}

///|
pub extend FragmentResultListener with Show::{output, to_string}

///|
pub impl @debug.Debug for FragmentResultListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "FragmentResultListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend FragmentResultListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsFragmentResultListener {
  fn as_fragment_result_listener(Self) -> FragmentResultListener
}

///|
pub impl IsFragmentResultListener for FragmentResultListener with fn as_fragment_result_listener(
  self,
) {
  self
}

///|
pub extend FragmentResultListener with IsFragmentResultListener::{
  as_fragment_result_listener,
}

///|
pub impl @JavaLang.IsObject for FragmentResultListener with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FragmentResultListener with @JavaLang.IsObject::{as_object}

///|
let m_fragment_result_listener__on_fragment_result : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/FragmentResultListener", b"onFragmentResult", b"(Ljava/lang/String;Landroid/os/Bundle;)V",
  false,
)

///|
/// Callback used to handle results passed between fragments.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentResultListener#onFragmentResult(java.lang.String,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] FragmentResultListener::on_fragment_result(
  self : FragmentResultListener,
  request_key : String,
  result : T,
) -> Unit {
  let args = m_fragment_result_listener__on_fragment_result.borrow_args(2)
  args.set_string(0, request_key)
  let held1 = result.as_bundle().as_jobject()
  args.set_obj(1, held1)
  m_fragment_result_listener__on_fragment_result.invoke_void(self.0, args)
  args.drop_locals()
  m_fragment_result_listener__on_fragment_result.release_args()
  @JniRuntime.keepalive(held1)
}

///|
pub fn[T : @JniRuntime.JavaObject] FragmentResultListener::cast(
  obj : T,
) -> FragmentResultListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.fragment.app.FragmentResultListener.onFragmentResult`.
pub fn FragmentResultListener::implement(
  on_fragment_result : (String, @AndroidOs.Bundle) -> Unit raise?,
) -> FragmentResultListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/fragment/app/FragmentResultListener"],
    (__sig, __args) => {
      if __sig == "onFragmentResult(Ljava/lang/String;Landroid/os/Bundle;)V" &&
        __args.length() >= 2 {
        let __a0 : String = match __args[0] {
          None => {
            @JniRuntime.abort_null()
            ""
          }
          Some(obj) => obj.as_string()
        }
        let __a1 : @AndroidOs.Bundle = match __args[1] {
          None => {
            @JniRuntime.abort_null()
            @AndroidOs.Bundle::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => @AndroidOs.Bundle::from_jobject(obj)
        }
        on_fragment_result(__a0, __a1)
        None
      } else {
        None
      }
    },
  )
  FragmentResultListener::from_jobject(__proxy)
}
