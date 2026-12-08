///|
/// Docs: <https://developer.android.com/reference/java/nio/file/WatchService>
/// java: java.nio.file.WatchService
pub struct WatchService(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WatchService with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WatchService with fn from_jobject(obj) {
  WatchService(obj)
}

///|
pub impl @JniRuntime.JavaObject for WatchService with fn static_class_name() {
  Some(b"java/nio/file/WatchService")
}

///|
pub impl Eq for WatchService with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WatchService with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WatchService with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WatchService with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WatchService with Eq::{equal, not_equal}

///|
pub extend WatchService with Hash::{hash_combine, hash}

///|
pub extend WatchService with Show::{output, to_string}

///|
pub impl @debug.Debug for WatchService with fn to_repr(self) {
  @debug.Repr::opaque_("WatchService", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend WatchService with @debug.Debug::{to_repr}

///|
pub(open) trait IsWatchService {
  fn as_watch_service(Self) -> WatchService
}

///|
pub impl IsWatchService for WatchService with fn as_watch_service(self) {
  self
}

///|
pub extend WatchService with IsWatchService::{as_watch_service}

///|
pub impl @JavaIo.IsCloseable for WatchService with fn as_closeable(self) {
  @JavaIo.Closeable::from_jobject(self.0)
}

///|
pub extend WatchService with @JavaIo.IsCloseable::{as_closeable}

///|
pub impl @JavaLang.IsAutoCloseable for WatchService with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend WatchService with @JavaLang.IsAutoCloseable::{as_auto_closeable}

///|
pub impl @JavaLang.IsObject for WatchService with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WatchService with @JavaLang.IsObject::{as_object}

///|
let m_watch_service__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/WatchService", b"close", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/WatchService#close()>
pub fn WatchService::close(
  self : WatchService,
) -> Unit raise @JniRuntime.JniError {
  m_watch_service__close.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_watch_service__poll : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/WatchService", b"poll", b"()Ljava/nio/file/WatchKey;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/WatchService#poll()>
pub fn WatchService::poll(self : WatchService) -> WatchKey? {
  let value = m_watch_service__poll.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(WatchKey::from_jobject(obj))
  }
}

///|
let m_watch_service__poll_long_time_unit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/WatchService", b"poll", b"(JLjava/util/concurrent/TimeUnit;)Ljava/nio/file/WatchKey;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/WatchService#poll(long,%20java.util.concurrent.TimeUnit)>
pub fn[T : @JavaUtilConcurrent.IsTimeUnit] WatchService::poll_long_time_unit(
  self : WatchService,
  arg0 : Int64,
  arg1 : T,
) -> WatchKey? raise @JniRuntime.JniError {
  let args = m_watch_service__poll_long_time_unit.borrow_args(2)
  args.set_i64(0, arg0)
  let held1 = arg1.as_time_unit().as_jobject()
  args.set_obj(1, held1)
  let value = m_watch_service__poll_long_time_unit.invoke_obj(self.0, args)
  m_watch_service__poll_long_time_unit.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(WatchKey::from_jobject(obj))
  }
}

///|
let m_watch_service__take : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/WatchService", b"take", b"()Ljava/nio/file/WatchKey;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/WatchService#take()>
pub fn WatchService::take(
  self : WatchService,
) -> WatchKey? raise @JniRuntime.JniError {
  let value = m_watch_service__take.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(WatchKey::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] WatchService::cast(obj : T) -> WatchService? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `java.nio.file.WatchService`.
pub fn WatchService::implement(
  close? : () -> Unit raise?,
  poll? : () -> WatchKey? raise?,
  poll_long_time_unit? : (Int64, @JavaUtilConcurrent.TimeUnit?) -> WatchKey? raise?,
  take? : () -> WatchKey? raise?,
) -> WatchService raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"java/nio/file/WatchService"], (
    __sig,
    __args,
  ) => {
    if __sig == "close()V" {
      match close {
        None => None
        Some(__cb) => {
          __cb()
          None
        }
      }
    } else if __sig == "poll()Ljava/nio/file/WatchKey;" {
      match poll {
        None => None
        Some(__cb) =>
          match __cb() {
            None => None
            Some(__v) => Some(__v.as_jobject())
          }
      }
    } else if __sig ==
      "poll(JLjava/util/concurrent/TimeUnit;)Ljava/nio/file/WatchKey;" &&
      __args.length() >= 2 {
      match poll_long_time_unit {
        None => None
        Some(__cb) => {
          let __a0 = @JniRuntime.unbox_long(__args[0])
          let __a1 : @JavaUtilConcurrent.TimeUnit? = match __args[1] {
            None => None
            Some(obj) => Some(@JavaUtilConcurrent.TimeUnit::from_jobject(obj))
          }
          match __cb(__a0, __a1) {
            None => None
            Some(__v) => Some(__v.as_jobject())
          }
        }
      }
    } else if __sig == "take()Ljava/nio/file/WatchKey;" {
      match take {
        None => None
        Some(__cb) =>
          match __cb() {
            None => None
            Some(__v) => Some(__v.as_jobject())
          }
      }
    } else {
      None
    }
  })
  WatchService::from_jobject(__proxy)
}
