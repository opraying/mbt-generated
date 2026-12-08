///|
/// Base interface for answer callbacks
/// signature: <T:Ljava/lang/Object;>Ljava/lang/Object;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/DnsResolver.Callback>
/// java: android.net.DnsResolver$Callback
pub struct DnsResolver_Callback[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for DnsResolver_Callback[T] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for DnsResolver_Callback[T] with fn from_jobject(
  obj,
) {
  DnsResolver_Callback(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for DnsResolver_Callback[T] with fn static_class_name() {
  Some(b"android/net/DnsResolver$Callback")
}

///|
pub impl[T] Eq for DnsResolver_Callback[T] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T] Hash for DnsResolver_Callback[T] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for DnsResolver_Callback[T] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DnsResolver_Callback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DnsResolver_Callback with Eq::{equal, not_equal}

///|
pub extend DnsResolver_Callback with Hash::{hash_combine, hash}

///|
pub extend DnsResolver_Callback with Show::{output, to_string}

///|
pub impl[T] @debug.Debug for DnsResolver_Callback[T] with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DnsResolver_Callback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DnsResolver_Callback with @debug.Debug::{to_repr}

///|
pub(open) trait IsDnsResolver_Callback {
  fn as_dns_resolver_callback(Self) -> DnsResolver_Callback[@JniRuntime.JObject]
}

///|
pub impl[T] IsDnsResolver_Callback for DnsResolver_Callback[T] with fn as_dns_resolver_callback(
  self,
) {
  DnsResolver_Callback::from_jobject(self.0)
}

///|
pub extend DnsResolver_Callback with IsDnsResolver_Callback::{
  as_dns_resolver_callback,
}

///|
pub impl[T] @JavaLang.IsObject for DnsResolver_Callback[T] with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DnsResolver_Callback with @JavaLang.IsObject::{as_object}

///|
let m_dns_resolver_callback__on_answer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/DnsResolver$Callback", b"onAnswer", b"(Ljava/lang/Object;I)V", false,
)

///|
/// Success response to `android.net.DnsResolver#query query()` or `android.net.DnsResolver#rawQuery rawQuery()`.
/// signature: (TT;I)V
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/DnsResolver.Callback#onAnswer(java.lang.Object,%20int)>
pub fn[T : @JniRuntime.JavaObject] DnsResolver_Callback::on_answer(
  self : DnsResolver_Callback[T],
  answer : T,
  rcode : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_dns_resolver_callback__on_answer.invoke_void_obj_i32(
    self.0,
    answer.as_jobject(),
    rcode,
  )
}

///|
pub fn DnsResolver_Callback::on_answer_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_dns_resolver_callback__on_error : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/DnsResolver$Callback", b"onError", b"(Landroid/net/DnsResolver$DnsException;)V",
  false,
)

///|
/// Error response to `android.net.DnsResolver#query query()` or `android.net.DnsResolver#rawQuery rawQuery()`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/DnsResolver.Callback#onError(android.net.DnsResolver.DnsException)>
pub fn[T, W : IsDnsResolver_DnsException] DnsResolver_Callback::on_error(
  self : DnsResolver_Callback[T],
  error : W,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_dns_resolver_callback__on_error.invoke_void_obj(
    self.0,
    error.as_dns_resolver_dns_exception().as_jobject(),
  )
}

///|
pub fn DnsResolver_Callback::on_error_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[W : @JniRuntime.JavaObject, T] DnsResolver_Callback::cast(
  obj : W,
) -> DnsResolver_Callback[T]? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.net.DnsResolver$Callback`.
pub fn[T : @JniRuntime.JavaObject] DnsResolver_Callback::implement(
  on_answer? : (T, Int32) -> Unit raise?,
  on_error? : (DnsResolver_DnsException) -> Unit raise?,
) -> DnsResolver_Callback[T] raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/net/DnsResolver$Callback"],
    (__sig, __args) => {
      if __sig == "onAnswer(Ljava/lang/Object;I)V" && __args.length() >= 2 {
        match on_answer {
          None => None
          Some(__cb) => {
            let __a0 : T = match __args[0] {
              None => {
                @JniRuntime.abort_null()
                T::from_jobject(@JniRuntime.null_object())
              }
              Some(obj) => T::from_jobject(obj)
            }
            let __a1 = @JniRuntime.unbox_int(__args[1])
            __cb(__a0, __a1)
            None
          }
        }
      } else if __sig == "onError(Landroid/net/DnsResolver$DnsException;)V" &&
        __args.length() >= 1 {
        match on_error {
          None => None
          Some(__cb) => {
            let __a0 : DnsResolver_DnsException = match __args[0] {
              None => {
                @JniRuntime.abort_null()
                DnsResolver_DnsException::from_jobject(
                  @JniRuntime.null_object(),
                )
              }
              Some(obj) => DnsResolver_DnsException::from_jobject(obj)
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
  DnsResolver_Callback::from_jobject(__proxy)
}
