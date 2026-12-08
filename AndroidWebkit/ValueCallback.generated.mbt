///|
/// A callback interface used to provide values asynchronously.
/// signature: <T:Ljava/lang/Object;>Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/android/webkit/ValueCallback>
/// java: android.webkit.ValueCallback
pub struct ValueCallback[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for ValueCallback[T] with fn as_jobject(self) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for ValueCallback[T] with fn from_jobject(
  obj,
) {
  ValueCallback(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for ValueCallback[T] with fn static_class_name() {
  Some(b"android/webkit/ValueCallback")
}

///|
pub impl[T] Eq for ValueCallback[T] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T] Hash for ValueCallback[T] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for ValueCallback[T] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ValueCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ValueCallback with Eq::{equal, not_equal}

///|
pub extend ValueCallback with Hash::{hash_combine, hash}

///|
pub extend ValueCallback with Show::{output, to_string}

///|
pub impl[T] @debug.Debug for ValueCallback[T] with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ValueCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ValueCallback with @debug.Debug::{to_repr}

///|
pub(open) trait IsValueCallback {
  fn as_value_callback(Self) -> ValueCallback[@JniRuntime.JObject]
}

///|
pub impl[T] IsValueCallback for ValueCallback[T] with fn as_value_callback(self) {
  ValueCallback::from_jobject(self.0)
}

///|
pub extend ValueCallback with IsValueCallback::{as_value_callback}

///|
pub impl[T] @JavaLang.IsObject for ValueCallback[T] with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ValueCallback with @JavaLang.IsObject::{as_object}

///|
let m_value_callback__on_receive_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/ValueCallback", b"onReceiveValue", b"(Ljava/lang/Object;)V", false,
)

///|
/// Invoked when the value is available.
/// signature: (TT;)V
/// Docs: <https://developer.android.com/reference/android/webkit/ValueCallback#onReceiveValue(java.lang.Object)>
pub fn[T : @JniRuntime.JavaObject] ValueCallback::on_receive_value(
  self : ValueCallback[T],
  value : T,
) -> Unit {
  m_value_callback__on_receive_value.invoke_void_obj(self.0, value.as_jobject())
}

///|
pub fn[W : @JniRuntime.JavaObject, T] ValueCallback::cast(
  obj : W,
) -> ValueCallback[T]? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.webkit.ValueCallback.onReceiveValue`.
pub fn[T : @JniRuntime.JavaObject] ValueCallback::implement(
  on_receive_value : (T?) -> Unit raise?,
) -> ValueCallback[T] raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"android/webkit/ValueCallback"], (
    __sig,
    __args,
  ) => {
    if __sig == "onReceiveValue(Ljava/lang/Object;)V" && __args.length() >= 1 {
      let __a0 : T? = match __args[0] {
        None => None
        Some(obj) => Some(T::from_jobject(obj))
      }
      on_receive_value(__a0)
      None
    } else {
      None
    }
  })
  ValueCallback::from_jobject(__proxy)
}
