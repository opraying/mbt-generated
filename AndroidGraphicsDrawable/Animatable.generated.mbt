/// Interface that drawables supporting animations should implement.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Animatable>
/// java: android.graphics.drawable.Animatable
pub struct Animatable(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for Animatable with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for Animatable with from_jobject(obj) {
  Animatable(obj)
}

pub impl @JniRuntime.JavaObject for Animatable with static_class_name() {
  Some(b"android/graphics/drawable/Animatable")
}

pub impl Eq for Animatable with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for Animatable with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for Animatable with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend Animatable with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend Animatable with Eq::{equal, not_equal}

pub extend Animatable with Hash::{hash_combine, hash}

pub extend Animatable with Show::{output, to_string}

pub impl @debug.Debug for Animatable with to_repr(self) {
  @debug.Repr::opaque_("Animatable", @debug.Repr::literal(self.0.to_string()))
}

pub extend Animatable with @debug.Debug::{to_repr}

pub(open) trait IsAnimatable {
  as_animatable(Self) -> Animatable
}

pub impl IsAnimatable for Animatable with as_animatable(self) {
  self
}

pub extend Animatable with IsAnimatable::{as_animatable}

pub impl @JavaLang.IsObject for Animatable with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend Animatable with @JavaLang.IsObject::{as_object}

let m_animatable__is_running : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/graphics/drawable/Animatable", b"isRunning", b"()Z", false)
/// Indicates whether the animation is running.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Animatable#isRunning()>
pub fn Animatable::is_running(self : Animatable) -> Bool {
  let value = m_animatable__is_running.invoke_bool_0(self.0)
  value
}

let m_animatable__start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/graphics/drawable/Animatable", b"start", b"()V", false)
/// Starts the drawable's animation.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Animatable#start()>
pub fn Animatable::start(self : Animatable) -> Unit {
  m_animatable__start.invoke_void_0(self.0)
}

let m_animatable__stop : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/graphics/drawable/Animatable", b"stop", b"()V", false)
/// Stops the drawable's animation.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Animatable#stop()>
pub fn Animatable::stop(self : Animatable) -> Unit {
  m_animatable__stop.invoke_void_0(self.0)
}

pub fn[T : @JniRuntime.JavaObject] Animatable::cast(obj : T) -> Animatable? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.graphics.drawable.Animatable`.
pub fn Animatable::implement(start? : () -> Unit raise?, stop? : () -> Unit raise?, is_running? : () -> Bool raise?) -> Animatable raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"android/graphics/drawable/Animatable"], (__sig, _args) => {
    if __sig == "start()V" {
      match start {
        None => None
        Some(__cb) => {
          __cb()
          None
        }
      }
    } else if __sig == "stop()V" {
      match stop {
        None => None
        Some(__cb) => {
          __cb()
          None
        }
      }
    } else if __sig == "isRunning()Z" {
      match is_running {
        None => Some(@JniRuntime.box_bool(false))
        Some(__cb) => {
          Some(@JniRuntime.box_bool(__cb()))
        }
      }
    } else {
      None
    }
  })
  Animatable::from_jobject(__proxy)
}

