///|
/// Docs: <https://developer.android.com/reference/android/media/SoundPool.OnLoadCompleteListener>
/// java: android.media.SoundPool$OnLoadCompleteListener
pub struct SoundPool_OnLoadCompleteListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SoundPool_OnLoadCompleteListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SoundPool_OnLoadCompleteListener with fn from_jobject(
  obj,
) {
  SoundPool_OnLoadCompleteListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for SoundPool_OnLoadCompleteListener with fn static_class_name() {
  Some(b"android/media/SoundPool$OnLoadCompleteListener")
}

///|
pub impl Eq for SoundPool_OnLoadCompleteListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SoundPool_OnLoadCompleteListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SoundPool_OnLoadCompleteListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SoundPool_OnLoadCompleteListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SoundPool_OnLoadCompleteListener with Eq::{equal, not_equal}

///|
pub extend SoundPool_OnLoadCompleteListener with Hash::{hash_combine, hash}

///|
pub extend SoundPool_OnLoadCompleteListener with Show::{output, to_string}

///|
pub impl @debug.Debug for SoundPool_OnLoadCompleteListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SoundPool_OnLoadCompleteListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SoundPool_OnLoadCompleteListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsSoundPool_OnLoadCompleteListener {
  fn as_sound_pool_on_load_complete_listener(Self) -> SoundPool_OnLoadCompleteListener
}

///|
pub impl IsSoundPool_OnLoadCompleteListener for SoundPool_OnLoadCompleteListener with fn as_sound_pool_on_load_complete_listener(
  self,
) {
  self
}

///|
pub extend SoundPool_OnLoadCompleteListener with IsSoundPool_OnLoadCompleteListener::{
  as_sound_pool_on_load_complete_listener,
}

///|
pub impl @JavaLang.IsObject for SoundPool_OnLoadCompleteListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SoundPool_OnLoadCompleteListener with @JavaLang.IsObject::{as_object}

///|
let m_sound_pool_on_load_complete_listener__on_load_complete : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/SoundPool$OnLoadCompleteListener", b"onLoadComplete", b"(Landroid/media/SoundPool;II)V",
  false,
)

///|
/// Called when a sound has completed loading.
/// Docs: <https://developer.android.com/reference/android/media/SoundPool.OnLoadCompleteListener#onLoadComplete(android.media.SoundPool,%20int,%20int)>
pub fn[T : IsSoundPool] SoundPool_OnLoadCompleteListener::on_load_complete(
  self : SoundPool_OnLoadCompleteListener,
  sound_pool : T,
  sample_id : Int32,
  status : Int32,
) -> Unit {
  m_sound_pool_on_load_complete_listener__on_load_complete.invoke_void_obj_i32_i32(
    self.0,
    sound_pool.as_sound_pool().as_jobject(),
    sample_id,
    status,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] SoundPool_OnLoadCompleteListener::cast(
  obj : T,
) -> SoundPool_OnLoadCompleteListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.media.SoundPool$OnLoadCompleteListener.onLoadComplete`.
pub fn SoundPool_OnLoadCompleteListener::implement(
  on_load_complete : (SoundPool?, Int32, Int32) -> Unit raise?,
) -> SoundPool_OnLoadCompleteListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/media/SoundPool$OnLoadCompleteListener"],
    (__sig, __args) => {
      if __sig == "onLoadComplete(Landroid/media/SoundPool;II)V" &&
        __args.length() >= 3 {
        let __a0 : SoundPool? = match __args[0] {
          None => None
          Some(obj) => Some(SoundPool::from_jobject(obj))
        }
        let __a1 = @JniRuntime.unbox_int(__args[1])
        let __a2 = @JniRuntime.unbox_int(__args[2])
        on_load_complete(__a0, __a1, __a2)
        None
      } else {
        None
      }
    },
  )
  SoundPool_OnLoadCompleteListener::from_jobject(__proxy)
}
