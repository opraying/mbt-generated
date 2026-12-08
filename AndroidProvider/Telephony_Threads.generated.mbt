///|
/// Helper functions for the "threads" table used by MMS and SMS.
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Threads>
/// java: android.provider.Telephony$Threads
pub struct Telephony_Threads(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Telephony_Threads with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Telephony_Threads with fn from_jobject(obj) {
  Telephony_Threads(obj)
}

///|
pub impl @JniRuntime.JavaObject for Telephony_Threads with fn static_class_name() {
  Some(b"android/provider/Telephony$Threads")
}

///|
pub impl Eq for Telephony_Threads with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Telephony_Threads with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Telephony_Threads with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Telephony_Threads with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Telephony_Threads with Eq::{equal, not_equal}

///|
pub extend Telephony_Threads with Hash::{hash_combine, hash}

///|
pub extend Telephony_Threads with Show::{output, to_string}

///|
pub impl @debug.Debug for Telephony_Threads with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Telephony_Threads",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Telephony_Threads with @debug.Debug::{to_repr}

///|
pub(open) trait IsTelephony_Threads {
  fn as_telephony_threads(Self) -> Telephony_Threads
}

///|
pub impl IsTelephony_Threads for Telephony_Threads with fn as_telephony_threads(
  self,
) {
  self
}

///|
pub extend Telephony_Threads with IsTelephony_Threads::{as_telephony_threads}

///|
pub impl IsBaseColumns for Telephony_Threads with fn as_base_columns(self) {
  BaseColumns::from_jobject(self.0)
}

///|
pub extend Telephony_Threads with IsBaseColumns::{as_base_columns}

///|
pub impl IsTelephony_ThreadsColumns for Telephony_Threads with fn as_telephony_threads_columns(
  self,
) {
  Telephony_ThreadsColumns::from_jobject(self.0)
}

///|
pub extend Telephony_Threads with IsTelephony_ThreadsColumns::{
  as_telephony_threads_columns,
}

///|
pub impl @JavaLang.IsObject for Telephony_Threads with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Telephony_Threads with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Threads#BROADCAST_THREAD>
pub const Telephony_Threads_BROADCAST_THREAD : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Threads#COMMON_THREAD>
pub const Telephony_Threads_COMMON_THREAD : Int32 = 0

///|
let f_telephony_threads__content_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/Telephony$Threads", b"CONTENT_URI", b"Landroid/net/Uri;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Threads#CONTENT_URI>
pub fn Telephony_Threads::get_content_uri() -> @AndroidNet.Uri? {
  match f_telephony_threads__content_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let f_telephony_threads__obsolete_threads_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/Telephony$Threads", b"OBSOLETE_THREADS_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Threads#OBSOLETE_THREADS_URI>
pub fn Telephony_Threads::get_obsolete_threads_uri() -> @AndroidNet.Uri? {
  match f_telephony_threads__obsolete_threads_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_telephony_threads__get_or_create_thread_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/Telephony$Threads", b"getOrCreateThreadId", b"(Landroid/content/Context;Ljava/lang/String;)J",
  true,
)

///|
/// This is a single-recipient version of `getOrCreateThreadId`.
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Threads#getOrCreateThreadId(android.content.Context,%20java.lang.String)>
pub fn[T : @AndroidContent.IsContext] Telephony_Threads::get_or_create_thread_id(
  context : T,
  recipient : String,
) -> Int64 {
  let args = m_telephony_threads__get_or_create_thread_id.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, recipient)
  let value = m_telephony_threads__get_or_create_thread_id.invoke_static_i64(
    args,
  )
  args.drop_locals()
  m_telephony_threads__get_or_create_thread_id.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_telephony_threads__get_or_create_thread_id_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/Telephony$Threads", b"getOrCreateThreadId", b"(Landroid/content/Context;Ljava/util/Set;)J",
  true,
)

///|
/// Given a set of recipients return its thread ID.
/// signature: (Landroid/content/Context;Ljava/util/Set<Ljava/lang/String;>;)J
/// Docs: <https://developer.android.com/reference/android/provider/Telephony.Threads#getOrCreateThreadId(android.content.Context,%20java.util.Set)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @JavaUtil.IsSet] Telephony_Threads::get_or_create_thread_id_set(
  context : T0,
  recipients : T1,
) -> Int64 {
  let args = m_telephony_threads__get_or_create_thread_id_set.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = recipients.as_set().as_jobject()
  args.set_obj(1, held1)
  let value = m_telephony_threads__get_or_create_thread_id_set.invoke_static_i64(
    args,
  )
  m_telephony_threads__get_or_create_thread_id_set.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] Telephony_Threads::cast(
  obj : T,
) -> Telephony_Threads? {
  @JniRuntime.cast(obj.as_jobject())
}
