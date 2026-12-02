/// The `Runnable` interface should be implemented by any class whose instances are intended to be executed by a thread.
/// Docs: <https://developer.android.com/reference/java/lang/Runnable>
/// java: java.lang.Runnable
pub struct Runnable(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for Runnable with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for Runnable with from_jobject(obj) {
  Runnable(obj)
}

pub impl @JniRuntime.JavaObject for Runnable with static_class_name() {
  Some(b"java/lang/Runnable")
}

pub impl Eq for Runnable with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for Runnable with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for Runnable with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend Runnable with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend Runnable with Eq::{equal, not_equal}

pub extend Runnable with Hash::{hash_combine, hash}

pub extend Runnable with Show::{output, to_string}

pub impl @debug.Debug for Runnable with to_repr(self) {
  @debug.Repr::opaque_("Runnable", @debug.Repr::literal(self.0.to_string()))
}

pub extend Runnable with @debug.Debug::{to_repr}

pub(open) trait IsRunnable {
  as_runnable(Self) -> Runnable
}

pub impl IsRunnable for Runnable with as_runnable(self) {
  self
}

pub extend Runnable with IsRunnable::{as_runnable}

pub impl IsObject for Runnable with as_object(self) {
  Object::from_jobject(self.0)
}

pub extend Runnable with IsObject::{as_object}

let m_runnable__run : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/lang/Runnable", b"run", b"()V", false)
/// When an object implementing interface `Runnable` is used to create a thread, starting the thread causes the object's `run` method to be called in that separately executing thread.
/// Docs: <https://developer.android.com/reference/java/lang/Runnable#run()>
pub fn Runnable::run(self : Runnable) -> Unit {
  m_runnable__run.invoke_void_0(self.0)
}

pub fn[T : @JniRuntime.JavaObject] Runnable::cast(obj : T) -> Runnable? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `java.lang.Runnable.run`.
pub fn Runnable::implement(run : () -> Unit raise?) -> Runnable raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"java/lang/Runnable"], (__sig, _args) => {
    if __sig == "run()V" {
      run()
      None
    } else {
      None
    }
  })
  Runnable::from_jobject(__proxy)
}

