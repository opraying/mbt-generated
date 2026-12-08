///|
/// A TokenWatcher watches a collection of `IBinder`s.
/// Docs: <https://developer.android.com/reference/android/os/TokenWatcher>
/// java: android.os.TokenWatcher
pub struct TokenWatcher(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TokenWatcher with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TokenWatcher with fn from_jobject(obj) {
  TokenWatcher(obj)
}

///|
pub impl @JniRuntime.JavaObject for TokenWatcher with fn static_class_name() {
  Some(b"android/os/TokenWatcher")
}

///|
pub impl Eq for TokenWatcher with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TokenWatcher with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TokenWatcher with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TokenWatcher with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TokenWatcher with Eq::{equal, not_equal}

///|
pub extend TokenWatcher with Hash::{hash_combine, hash}

///|
pub extend TokenWatcher with Show::{output, to_string}

///|
pub impl @debug.Debug for TokenWatcher with fn to_repr(self) {
  @debug.Repr::opaque_("TokenWatcher", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend TokenWatcher with @debug.Debug::{to_repr}

///|
pub(open) trait IsTokenWatcher {
  fn as_token_watcher(Self) -> TokenWatcher
}

///|
pub impl IsTokenWatcher for TokenWatcher with fn as_token_watcher(self) {
  self
}

///|
pub extend TokenWatcher with IsTokenWatcher::{as_token_watcher}

///|
pub impl @JavaLang.IsObject for TokenWatcher with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TokenWatcher with @JavaLang.IsObject::{as_object}

///|
let m_token_watcher__acquire : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/TokenWatcher", b"acquire", b"(Landroid/os/IBinder;Ljava/lang/String;)V",
  false,
)

///|
/// Record that this token has been acquired.
/// Docs: <https://developer.android.com/reference/android/os/TokenWatcher#acquire(android.os.IBinder,%20java.lang.String)>
pub fn[T : IsIBinder] TokenWatcher::acquire(
  self : TokenWatcher,
  token : T,
  tag : String,
) -> Unit {
  let args = m_token_watcher__acquire.borrow_args(2)
  let held0 = token.as_i_binder().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, tag)
  m_token_watcher__acquire.invoke_void(self.0, args)
  args.drop_locals()
  m_token_watcher__acquire.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_token_watcher__acquired : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/TokenWatcher", b"acquired", b"()V", false,
)

///|
/// Called when the number of active tokens goes from 0 to 1.
/// Docs: <https://developer.android.com/reference/android/os/TokenWatcher#acquired()>
pub fn TokenWatcher::acquired(self : TokenWatcher) -> Unit {
  m_token_watcher__acquired.invoke_void_0(self.0)
}

///|
let m_token_watcher__cleanup : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/TokenWatcher", b"cleanup", b"(Landroid/os/IBinder;Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/TokenWatcher#cleanup(android.os.IBinder,%20boolean)>
pub fn[T : IsIBinder] TokenWatcher::cleanup(
  self : TokenWatcher,
  token : T,
  unlink : Bool,
) -> Unit {
  let args = m_token_watcher__cleanup.borrow_args(2)
  let held0 = token.as_i_binder().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, unlink)
  m_token_watcher__cleanup.invoke_void(self.0, args)
  m_token_watcher__cleanup.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_token_watcher__dump : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/TokenWatcher", b"dump", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/TokenWatcher#dump()>
pub fn TokenWatcher::dump(self : TokenWatcher) -> Unit {
  m_token_watcher__dump.invoke_void_0(self.0)
}

///|
let m_token_watcher__dump_print_writer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/TokenWatcher", b"dump", b"(Ljava/io/PrintWriter;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/TokenWatcher#dump(java.io.PrintWriter)>
pub fn[T : @JavaIo.IsPrintWriter] TokenWatcher::dump_print_writer(
  self : TokenWatcher,
  pw : T,
) -> Unit {
  m_token_watcher__dump_print_writer.invoke_void_obj(
    self.0,
    pw.as_print_writer().as_jobject(),
  )
}

///|
let m_token_watcher__is_acquired : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/TokenWatcher", b"isAcquired", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/TokenWatcher#isAcquired()>
pub fn TokenWatcher::is_acquired(self : TokenWatcher) -> Bool {
  let value = m_token_watcher__is_acquired.invoke_bool_0(self.0)
  value
}

///|
let m_token_watcher__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/TokenWatcher", b"<init>", b"(Landroid/os/Handler;Ljava/lang/String;)V",
  false,
)

///|
/// Construct the TokenWatcher
/// Docs: <https://developer.android.com/reference/android/os/TokenWatcher#TokenWatcher(android.os.Handler,%20java.lang.String)>
pub fn[T : IsHandler] TokenWatcher::new(h : T, tag : String) -> TokenWatcher {
  let args = m_token_watcher__new.borrow_args(2)
  let held0 = h.as_handler().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, tag)
  let made = m_token_watcher__new.invoke_new(args)
  args.drop_locals()
  m_token_watcher__new.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => TokenWatcher::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TokenWatcher::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_token_watcher__release : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/TokenWatcher", b"release", b"(Landroid/os/IBinder;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/TokenWatcher#release(android.os.IBinder)>
pub fn[T : IsIBinder] TokenWatcher::release(
  self : TokenWatcher,
  token : T,
) -> Unit {
  m_token_watcher__release.invoke_void_obj(
    self.0,
    token.as_i_binder().as_jobject(),
  )
}

///|
let m_token_watcher__released : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/TokenWatcher", b"released", b"()V", false,
)

///|
/// Called when the number of active tokens goes from 1 to 0.
/// Docs: <https://developer.android.com/reference/android/os/TokenWatcher#released()>
pub fn TokenWatcher::released(self : TokenWatcher) -> Unit {
  m_token_watcher__released.invoke_void_0(self.0)
}

///|
pub fn[T : @JniRuntime.JavaObject] TokenWatcher::cast(obj : T) -> TokenWatcher? {
  @JniRuntime.cast(obj.as_jobject())
}
