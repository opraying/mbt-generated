///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/SynthesisCallback>
/// java: android.speech.tts.SynthesisCallback
pub struct SynthesisCallback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SynthesisCallback with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SynthesisCallback with fn from_jobject(obj) {
  SynthesisCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for SynthesisCallback with fn static_class_name() {
  Some(b"android/speech/tts/SynthesisCallback")
}

///|
pub impl Eq for SynthesisCallback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SynthesisCallback with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SynthesisCallback with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SynthesisCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SynthesisCallback with Eq::{equal, not_equal}

///|
pub extend SynthesisCallback with Hash::{hash_combine, hash}

///|
pub extend SynthesisCallback with Show::{output, to_string}

///|
pub impl @debug.Debug for SynthesisCallback with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SynthesisCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SynthesisCallback with @debug.Debug::{to_repr}

///|
pub(open) trait IsSynthesisCallback {
  fn as_synthesis_callback(Self) -> SynthesisCallback
}

///|
pub impl IsSynthesisCallback for SynthesisCallback with fn as_synthesis_callback(
  self,
) {
  self
}

///|
pub extend SynthesisCallback with IsSynthesisCallback::{as_synthesis_callback}

///|
pub impl @JavaLang.IsObject for SynthesisCallback with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SynthesisCallback with @JavaLang.IsObject::{as_object}

///|
let m_synthesis_callback__audio_available : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/SynthesisCallback", b"audioAvailable", b"([BII)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/SynthesisCallback#audioAvailable(byte[],%20int,%20int)>
pub fn SynthesisCallback::audio_available(
  self : SynthesisCallback,
  arg0 : @JniRuntime.JByteArray,
  arg1 : Int32,
  arg2 : Int32,
) -> Int32 {
  let args = m_synthesis_callback__audio_available.borrow_args(3)
  let held0 = arg0.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, arg1)
  args.set_i32(2, arg2)
  let value = m_synthesis_callback__audio_available.invoke_i32(self.0, args)
  m_synthesis_callback__audio_available.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_synthesis_callback__done : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/SynthesisCallback", b"done", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/SynthesisCallback#done()>
pub fn SynthesisCallback::done(self : SynthesisCallback) -> Int32 {
  let value = m_synthesis_callback__done.invoke_i32_0(self.0)
  value
}

///|
let m_synthesis_callback__error : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/SynthesisCallback", b"error", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/SynthesisCallback#error()>
pub fn SynthesisCallback::error(self : SynthesisCallback) -> Unit {
  m_synthesis_callback__error.invoke_void_0(self.0)
}

///|
let m_synthesis_callback__error_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/SynthesisCallback", b"error", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/SynthesisCallback#error(int)>
pub fn SynthesisCallback::error_int(
  self : SynthesisCallback,
  arg0 : Int32,
) -> Unit {
  m_synthesis_callback__error_int.invoke_void_i32(self.0, arg0)
}

///|
let m_synthesis_callback__has_finished : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/SynthesisCallback", b"hasFinished", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/SynthesisCallback#hasFinished()>
pub fn SynthesisCallback::has_finished(self : SynthesisCallback) -> Bool {
  let value = m_synthesis_callback__has_finished.invoke_bool_0(self.0)
  value
}

///|
let m_synthesis_callback__has_started : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/SynthesisCallback", b"hasStarted", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/SynthesisCallback#hasStarted()>
pub fn SynthesisCallback::has_started(self : SynthesisCallback) -> Bool {
  let value = m_synthesis_callback__has_started.invoke_bool_0(self.0)
  value
}

///|
let m_synthesis_callback__max_buffer_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/SynthesisCallback", b"getMaxBufferSize", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/SynthesisCallback#getMaxBufferSize()>
pub fn SynthesisCallback::max_buffer_size(self : SynthesisCallback) -> Int32 {
  let value = m_synthesis_callback__max_buffer_size.invoke_i32_0(self.0)
  value
}

///|
let m_synthesis_callback__range_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/SynthesisCallback", b"rangeStart", b"(III)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/SynthesisCallback#rangeStart(int,%20int,%20int)>
pub fn SynthesisCallback::range_start(
  self : SynthesisCallback,
  marker_in_frames : Int32,
  start : Int32,
  end : Int32,
) -> Unit {
  let args = m_synthesis_callback__range_start.borrow_args(3)
  args.set_i32(0, marker_in_frames)
  args.set_i32(1, start)
  args.set_i32(2, end)
  m_synthesis_callback__range_start.invoke_void(self.0, args)
  m_synthesis_callback__range_start.release_args()
}

///|
let m_synthesis_callback__start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/tts/SynthesisCallback", b"start", b"(III)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/speech/tts/SynthesisCallback#start(int,%20int,%20int)>
pub fn SynthesisCallback::start(
  self : SynthesisCallback,
  arg0 : Int32,
  arg1 : Int32,
  arg2 : Int32,
) -> Int32 {
  let args = m_synthesis_callback__start.borrow_args(3)
  args.set_i32(0, arg0)
  args.set_i32(1, arg1)
  args.set_i32(2, arg2)
  let value = m_synthesis_callback__start.invoke_i32(self.0, args)
  m_synthesis_callback__start.release_args()
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] SynthesisCallback::cast(
  obj : T,
) -> SynthesisCallback? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.speech.tts.SynthesisCallback`.
pub fn SynthesisCallback::implement(
  max_buffer_size? : () -> Int32 raise?,
  start? : (Int32, Int32, Int32) -> Int32 raise?,
  audio_available? : (@JniRuntime.JByteArray?, Int32, Int32) -> Int32 raise?,
  done? : () -> Int32 raise?,
  error? : () -> Unit raise?,
  error_int? : (Int32) -> Unit raise?,
  has_started? : () -> Bool raise?,
  has_finished? : () -> Bool raise?,
) -> SynthesisCallback raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/speech/tts/SynthesisCallback"],
    (__sig, __args) => {
      if __sig == "getMaxBufferSize()I" {
        match max_buffer_size {
          None => Some(@JniRuntime.box_int(0))
          Some(__cb) => Some(@JniRuntime.box_int(__cb()))
        }
      } else if __sig == "start(III)I" && __args.length() >= 3 {
        match start {
          None => Some(@JniRuntime.box_int(0))
          Some(__cb) => {
            let __a0 = @JniRuntime.unbox_int(__args[0])
            let __a1 = @JniRuntime.unbox_int(__args[1])
            let __a2 = @JniRuntime.unbox_int(__args[2])
            Some(@JniRuntime.box_int(__cb(__a0, __a1, __a2)))
          }
        }
      } else if __sig == "audioAvailable([BII)I" && __args.length() >= 3 {
        match audio_available {
          None => Some(@JniRuntime.box_int(0))
          Some(__cb) => {
            let __a0 : @JniRuntime.JByteArray? = match __args[0] {
              None => None
              Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
            }
            let __a1 = @JniRuntime.unbox_int(__args[1])
            let __a2 = @JniRuntime.unbox_int(__args[2])
            Some(@JniRuntime.box_int(__cb(__a0, __a1, __a2)))
          }
        }
      } else if __sig == "done()I" {
        match done {
          None => Some(@JniRuntime.box_int(0))
          Some(__cb) => Some(@JniRuntime.box_int(__cb()))
        }
      } else if __sig == "error()V" {
        match error {
          None => None
          Some(__cb) => {
            __cb()
            None
          }
        }
      } else if __sig == "error(I)V" && __args.length() >= 1 {
        match error_int {
          None => None
          Some(__cb) => {
            let __a0 = @JniRuntime.unbox_int(__args[0])
            __cb(__a0)
            None
          }
        }
      } else if __sig == "hasStarted()Z" {
        match has_started {
          None => Some(@JniRuntime.box_bool(false))
          Some(__cb) => Some(@JniRuntime.box_bool(__cb()))
        }
      } else if __sig == "hasFinished()Z" {
        match has_finished {
          None => Some(@JniRuntime.box_bool(false))
          Some(__cb) => Some(@JniRuntime.box_bool(__cb()))
        }
      } else {
        None
      }
    },
  )
  SynthesisCallback::from_jobject(__proxy)
}
