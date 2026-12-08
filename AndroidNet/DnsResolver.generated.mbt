///|
/// Dns resolver class for asynchronous dns querying Note that if a client sends a query with more than 1 record in the question section but the remote dns server does not support this,
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/DnsResolver>
/// java: android.net.DnsResolver
pub struct DnsResolver(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DnsResolver with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DnsResolver with fn from_jobject(obj) {
  DnsResolver(obj)
}

///|
pub impl @JniRuntime.JavaObject for DnsResolver with fn static_class_name() {
  Some(b"android/net/DnsResolver")
}

///|
pub impl Eq for DnsResolver with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DnsResolver with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DnsResolver with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DnsResolver with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DnsResolver with Eq::{equal, not_equal}

///|
pub extend DnsResolver with Hash::{hash_combine, hash}

///|
pub extend DnsResolver with Show::{output, to_string}

///|
pub impl @debug.Debug for DnsResolver with fn to_repr(self) {
  @debug.Repr::opaque_("DnsResolver", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend DnsResolver with @debug.Debug::{to_repr}

///|
pub(open) trait IsDnsResolver {
  fn as_dns_resolver(Self) -> DnsResolver
}

///|
pub impl IsDnsResolver for DnsResolver with fn as_dns_resolver(self) {
  self
}

///|
pub extend DnsResolver with IsDnsResolver::{as_dns_resolver}

///|
pub impl @JavaLang.IsObject for DnsResolver with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DnsResolver with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/net/DnsResolver#CLASS_IN>
pub const DnsResolver_CLASS_IN : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/net/DnsResolver#ERROR_PARSE>
pub const DnsResolver_ERROR_PARSE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/net/DnsResolver#ERROR_SYSTEM>
pub const DnsResolver_ERROR_SYSTEM : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/net/DnsResolver#FLAG_EMPTY>
pub const DnsResolver_FLAG_EMPTY : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/net/DnsResolver#FLAG_NO_CACHE_LOOKUP>
pub const DnsResolver_FLAG_NO_CACHE_LOOKUP : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/net/DnsResolver#FLAG_NO_CACHE_STORE>
pub const DnsResolver_FLAG_NO_CACHE_STORE : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/net/DnsResolver#FLAG_NO_RETRY>
pub const DnsResolver_FLAG_NO_RETRY : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/net/DnsResolver#TYPE_A>
pub const DnsResolver_TYPE_A : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/net/DnsResolver#TYPE_AAAA>
pub const DnsResolver_TYPE_AAAA : Int32 = 28

///|
let m_dns_resolver__instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/DnsResolver", b"getInstance", b"()Landroid/net/DnsResolver;", true,
)

///|
/// Get instance for DnsResolver
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/DnsResolver#getInstance()>
pub fn DnsResolver::instance() -> DnsResolver raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_dns_resolver__instance.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      DnsResolver::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DnsResolver::from_jobject(obj)
  }
}

///|
pub fn DnsResolver::instance_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_dns_resolver__query : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/DnsResolver", b"query", b"(Landroid/net/Network;Ljava/lang/String;ILjava/util/concurrent/Executor;Landroid/os/CancellationSignal;Landroid/net/DnsResolver$Callback;)V",
  false,
)

///|
/// Send a DNS query with the specified name on a network with both IPv4 and IPv6, get back a set of InetAddresses with rfc6724 sorting style asynchronously.
/// signature: (Landroid/net/Network;Ljava/lang/String;ILjava/util/concurrent/Executor;Landroid/os/CancellationSignal;Landroid/net/DnsResolver$Callback<-Ljava/util/List<Ljava/net/InetAddress;>;>;)V
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/DnsResolver#query(android.net.Network,%20java.lang.String,%20int,%20java.util.concurrent.Executor,%20android.os.CancellationSignal,%20android.net.DnsResolver.Callback)>
pub fn[
  T0 : IsNetwork,
  T3 : @JavaUtilConcurrent.IsExecutor,
  T4 : @AndroidOs.IsCancellationSignal,
  T5 : IsDnsResolver_Callback,
] DnsResolver::query(
  self : DnsResolver,
  network : T0?,
  domain : String,
  flags : Int32,
  executor : T3,
  cancellation_signal : T4?,
  callback : T5,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_dns_resolver__query.borrow_args(6)
  let held0 = match network {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_network().as_jobject()
  }
  args.set_obj(0, held0)
  args.set_string(1, domain)
  args.set_i32(2, flags)
  let held3 = executor.as_executor().as_jobject()
  args.set_obj(3, held3)
  let held4 = match cancellation_signal {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_cancellation_signal().as_jobject()
  }
  args.set_obj(4, held4)
  let held5 = callback.as_dns_resolver_callback().as_jobject()
  args.set_obj(5, held5)
  m_dns_resolver__query.invoke_void(self.0, args)
  args.drop_locals()
  m_dns_resolver__query.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
}

///|
pub fn DnsResolver::query_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_dns_resolver__query_int_executor_cancellation_signal_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/DnsResolver", b"query", b"(Landroid/net/Network;Ljava/lang/String;IILjava/util/concurrent/Executor;Landroid/os/CancellationSignal;Landroid/net/DnsResolver$Callback;)V",
  false,
)

///|
/// Send a DNS query with the specified name and query type, get back a set of InetAddresses with rfc6724 sorting style asynchronously.
/// signature: (Landroid/net/Network;Ljava/lang/String;IILjava/util/concurrent/Executor;Landroid/os/CancellationSignal;Landroid/net/DnsResolver$Callback<-Ljava/util/List<Ljava/net/InetAddress;>;>;)V
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/DnsResolver#query(android.net.Network,%20java.lang.String,%20int,%20int,%20java.util.concurrent.Executor,%20android.os.CancellationSignal,%20android.net.DnsResolver.Callback)>
pub fn[
  T0 : IsNetwork,
  T4 : @JavaUtilConcurrent.IsExecutor,
  T5 : @AndroidOs.IsCancellationSignal,
  T6 : IsDnsResolver_Callback,
] DnsResolver::query_int_executor_cancellation_signal_callback(
  self : DnsResolver,
  network : T0?,
  domain : String,
  ns_type : Int32,
  flags : Int32,
  executor : T4,
  cancellation_signal : T5?,
  callback : T6,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_dns_resolver__query_int_executor_cancellation_signal_callback.borrow_args(
    7,
  )
  let held0 = match network {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_network().as_jobject()
  }
  args.set_obj(0, held0)
  args.set_string(1, domain)
  args.set_i32(2, ns_type)
  args.set_i32(3, flags)
  let held4 = executor.as_executor().as_jobject()
  args.set_obj(4, held4)
  let held5 = match cancellation_signal {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_cancellation_signal().as_jobject()
  }
  args.set_obj(5, held5)
  let held6 = callback.as_dns_resolver_callback().as_jobject()
  args.set_obj(6, held6)
  m_dns_resolver__query_int_executor_cancellation_signal_callback.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_dns_resolver__query_int_executor_cancellation_signal_callback.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
  @JniRuntime.keepalive(held6)
}

///|
pub fn DnsResolver::query_int_executor_cancellation_signal_callback_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_dns_resolver__raw_query : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/DnsResolver", b"rawQuery", b"(Landroid/net/Network;[BILjava/util/concurrent/Executor;Landroid/os/CancellationSignal;Landroid/net/DnsResolver$Callback;)V",
  false,
)

///|
/// Send a raw DNS query.
/// signature: (Landroid/net/Network;[BILjava/util/concurrent/Executor;Landroid/os/CancellationSignal;Landroid/net/DnsResolver$Callback<-[B>;)V
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/DnsResolver#rawQuery(android.net.Network,%20byte[],%20int,%20java.util.concurrent.Executor,%20android.os.CancellationSignal,%20android.net.DnsResolver.Callback)>
pub fn[
  T0 : IsNetwork,
  T3 : @JavaUtilConcurrent.IsExecutor,
  T4 : @AndroidOs.IsCancellationSignal,
  T5 : IsDnsResolver_Callback,
] DnsResolver::raw_query(
  self : DnsResolver,
  network : T0?,
  query : @JniRuntime.JByteArray,
  flags : Int32,
  executor : T3,
  cancellation_signal : T4?,
  callback : T5,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_dns_resolver__raw_query.borrow_args(6)
  let held0 = match network {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_network().as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = query.as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, flags)
  let held3 = executor.as_executor().as_jobject()
  args.set_obj(3, held3)
  let held4 = match cancellation_signal {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_cancellation_signal().as_jobject()
  }
  args.set_obj(4, held4)
  let held5 = callback.as_dns_resolver_callback().as_jobject()
  args.set_obj(5, held5)
  m_dns_resolver__raw_query.invoke_void(self.0, args)
  m_dns_resolver__raw_query.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
}

///|
pub fn DnsResolver::raw_query_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_dns_resolver__raw_query_string_int_int_int_executor_cancellation_signal_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/DnsResolver", b"rawQuery", b"(Landroid/net/Network;Ljava/lang/String;IIILjava/util/concurrent/Executor;Landroid/os/CancellationSignal;Landroid/net/DnsResolver$Callback;)V",
  false,
)

///|
/// Send a DNS query with the specified name, class and query type.
/// signature: (Landroid/net/Network;Ljava/lang/String;IIILjava/util/concurrent/Executor;Landroid/os/CancellationSignal;Landroid/net/DnsResolver$Callback<-[B>;)V
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/DnsResolver#rawQuery(android.net.Network,%20java.lang.String,%20int,%20int,%20int,%20java.util.concurrent.Executor,%20android.os.CancellationSignal,%20android.net.DnsResolver.Callback)>
pub fn[
  T0 : IsNetwork,
  T5 : @JavaUtilConcurrent.IsExecutor,
  T6 : @AndroidOs.IsCancellationSignal,
  T7 : IsDnsResolver_Callback,
] DnsResolver::raw_query_string_int_int_int_executor_cancellation_signal_callback(
  self : DnsResolver,
  network : T0?,
  domain : String,
  ns_class : Int32,
  ns_type : Int32,
  flags : Int32,
  executor : T5,
  cancellation_signal : T6?,
  callback : T7,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_dns_resolver__raw_query_string_int_int_int_executor_cancellation_signal_callback.borrow_args(
    8,
  )
  let held0 = match network {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_network().as_jobject()
  }
  args.set_obj(0, held0)
  args.set_string(1, domain)
  args.set_i32(2, ns_class)
  args.set_i32(3, ns_type)
  args.set_i32(4, flags)
  let held5 = executor.as_executor().as_jobject()
  args.set_obj(5, held5)
  let held6 = match cancellation_signal {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_cancellation_signal().as_jobject()
  }
  args.set_obj(6, held6)
  let held7 = callback.as_dns_resolver_callback().as_jobject()
  args.set_obj(7, held7)
  m_dns_resolver__raw_query_string_int_int_int_executor_cancellation_signal_callback.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_dns_resolver__raw_query_string_int_int_int_executor_cancellation_signal_callback.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held5)
  @JniRuntime.keepalive(held6)
  @JniRuntime.keepalive(held7)
}

///|
pub fn DnsResolver::raw_query_string_int_int_int_executor_cancellation_signal_callback_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] DnsResolver::cast(obj : T) -> DnsResolver? {
  @JniRuntime.cast(obj.as_jobject())
}
