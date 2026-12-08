///|
/// The SoundPool class manages and plays audio resources for applications.
/// Docs: <https://developer.android.com/reference/android/media/SoundPool>
/// java: android.media.SoundPool
pub struct SoundPool(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SoundPool with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SoundPool with fn from_jobject(obj) {
  SoundPool(obj)
}

///|
pub impl @JniRuntime.JavaObject for SoundPool with fn static_class_name() {
  Some(b"android/media/SoundPool")
}

///|
pub impl Eq for SoundPool with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SoundPool with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SoundPool with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SoundPool with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SoundPool with Eq::{equal, not_equal}

///|
pub extend SoundPool with Hash::{hash_combine, hash}

///|
pub extend SoundPool with Show::{output, to_string}

///|
pub impl @debug.Debug for SoundPool with fn to_repr(self) {
  @debug.Repr::opaque_("SoundPool", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend SoundPool with @debug.Debug::{to_repr}

///|
pub(open) trait IsSoundPool {
  fn as_sound_pool(Self) -> SoundPool
}

///|
pub impl IsSoundPool for SoundPool with fn as_sound_pool(self) {
  self
}

///|
pub extend SoundPool with IsSoundPool::{as_sound_pool}

///|
pub impl @JavaLang.IsObject for SoundPool with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SoundPool with @JavaLang.IsObject::{as_object}

///|
let m_sound_pool__auto_pause : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/SoundPool", b"autoPause", b"()V", false,
)

///|
/// Pause all active streams.
/// Docs: <https://developer.android.com/reference/android/media/SoundPool#autoPause()>
pub fn SoundPool::auto_pause(self : SoundPool) -> Unit {
  m_sound_pool__auto_pause.invoke_void_0(self.0)
}

///|
let m_sound_pool__auto_resume : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/SoundPool", b"autoResume", b"()V", false,
)

///|
/// Resume all previously active streams.
/// Docs: <https://developer.android.com/reference/android/media/SoundPool#autoResume()>
pub fn SoundPool::auto_resume(self : SoundPool) -> Unit {
  m_sound_pool__auto_resume.invoke_void_0(self.0)
}

///|
let m_sound_pool__finalize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/SoundPool", b"finalize", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/SoundPool#finalize()>
pub fn SoundPool::finalize(self : SoundPool) -> Unit {
  m_sound_pool__finalize.invoke_void_0(self.0)
}

///|
let m_sound_pool__load : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/SoundPool", b"load", b"(Ljava/lang/String;I)I", false,
)

///|
/// Load the sound from the specified path.
/// Docs: <https://developer.android.com/reference/android/media/SoundPool#load(java.lang.String,%20int)>
pub fn SoundPool::load(
  self : SoundPool,
  path : String,
  priority : Int32,
) -> Int32 {
  let args = m_sound_pool__load.borrow_args(2)
  args.set_string(0, path)
  args.set_i32(1, priority)
  let value = m_sound_pool__load.invoke_i32(self.0, args)
  args.drop_locals()
  m_sound_pool__load.release_args()
  value
}

///|
let m_sound_pool__load_asset_file_descriptor_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/SoundPool", b"load", b"(Landroid/content/res/AssetFileDescriptor;I)I",
  false,
)

///|
/// Load the sound from an asset file descriptor.
/// Docs: <https://developer.android.com/reference/android/media/SoundPool#load(android.content.res.AssetFileDescriptor,%20int)>
pub fn[T : @AndroidContentRes.IsAssetFileDescriptor] SoundPool::load_asset_file_descriptor_int(
  self : SoundPool,
  afd : T,
  priority : Int32,
) -> Int32 {
  let value = m_sound_pool__load_asset_file_descriptor_int.invoke_i32_obj_i32(
    self.0,
    afd.as_asset_file_descriptor().as_jobject(),
    priority,
  )
  value
}

///|
let m_sound_pool__load_context_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/SoundPool", b"load", b"(Landroid/content/Context;II)I", false,
)

///|
/// Load the sound from the specified APK resource.
/// Docs: <https://developer.android.com/reference/android/media/SoundPool#load(android.content.Context,%20int,%20int)>
pub fn[T : @AndroidContent.IsContext] SoundPool::load_context_int_int(
  self : SoundPool,
  context : T,
  res_id : Int32,
  priority : Int32,
) -> Int32 {
  let args = m_sound_pool__load_context_int_int.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, res_id)
  args.set_i32(2, priority)
  let value = m_sound_pool__load_context_int_int.invoke_i32(self.0, args)
  m_sound_pool__load_context_int_int.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_sound_pool__load_file_descriptor_long_long_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/SoundPool", b"load", b"(Ljava/io/FileDescriptor;JJI)I", false,
)

///|
/// Load the sound from a FileDescriptor.
/// Docs: <https://developer.android.com/reference/android/media/SoundPool#load(java.io.FileDescriptor,%20long,%20long,%20int)>
pub fn[T : @JavaIo.IsFileDescriptor] SoundPool::load_file_descriptor_long_long_int(
  self : SoundPool,
  fd : T,
  offset : Int64,
  length : Int64,
  priority : Int32,
) -> Int32 {
  let args = m_sound_pool__load_file_descriptor_long_long_int.borrow_args(4)
  let held0 = fd.as_file_descriptor().as_jobject()
  args.set_obj(0, held0)
  args.set_i64(1, offset)
  args.set_i64(2, length)
  args.set_i32(3, priority)
  let value = m_sound_pool__load_file_descriptor_long_long_int.invoke_i32(
    self.0,
    args,
  )
  m_sound_pool__load_file_descriptor_long_long_int.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_sound_pool__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/SoundPool", b"<init>", b"(III)V", false,
)

///|
/// Constructor. Constructs a SoundPool object with the following characteristics:
/// Docs: <https://developer.android.com/reference/android/media/SoundPool#SoundPool(int,%20int,%20int)>
pub fn SoundPool::new(
  max_streams : Int32,
  stream_type : Int32,
  src_quality : Int32,
) -> SoundPool {
  let args = m_sound_pool__new.borrow_args(3)
  args.set_i32(0, max_streams)
  args.set_i32(1, stream_type)
  args.set_i32(2, src_quality)
  let made = m_sound_pool__new.invoke_new(args)
  m_sound_pool__new.release_args()
  match made {
    Some(obj) => SoundPool::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SoundPool::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_sound_pool__pause : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/SoundPool", b"pause", b"(I)V", false,
)

///|
/// Pause a playback stream.
/// Docs: <https://developer.android.com/reference/android/media/SoundPool#pause(int)>
pub fn SoundPool::pause(self : SoundPool, stream_id : Int32) -> Unit {
  m_sound_pool__pause.invoke_void_i32(self.0, stream_id)
}

///|
let m_sound_pool__play : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/SoundPool", b"play", b"(IFFIIF)I", false,
)

///|
/// Play a sound from a sound ID.
/// Docs: <https://developer.android.com/reference/android/media/SoundPool#play(int,%20float,%20float,%20int,%20int,%20float)>
pub fn SoundPool::play(
  self : SoundPool,
  sound_id : Int32,
  left_volume : Float,
  right_volume : Float,
  priority : Int32,
  loop_ : Int32,
  rate : Float,
) -> Int32 {
  let args = m_sound_pool__play.borrow_args(6)
  args.set_i32(0, sound_id)
  args.set_f32(1, left_volume)
  args.set_f32(2, right_volume)
  args.set_i32(3, priority)
  args.set_i32(4, loop_)
  args.set_f32(5, rate)
  let value = m_sound_pool__play.invoke_i32(self.0, args)
  m_sound_pool__play.release_args()
  value
}

///|
let m_sound_pool__release : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/SoundPool", b"release", b"()V", false,
)

///|
/// Release the SoundPool resources.
/// Docs: <https://developer.android.com/reference/android/media/SoundPool#release()>
pub fn SoundPool::release(self : SoundPool) -> Unit {
  m_sound_pool__release.invoke_void_0(self.0)
}

///|
let m_sound_pool__resume_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/SoundPool", b"resume", b"(I)V", false,
)

///|
/// Resume a playback stream.
/// Docs: <https://developer.android.com/reference/android/media/SoundPool#resume(int)>
pub fn SoundPool::resume_(self : SoundPool, stream_id : Int32) -> Unit {
  m_sound_pool__resume_.invoke_void_i32(self.0, stream_id)
}

///|
let m_sound_pool__set_loop : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/SoundPool", b"setLoop", b"(II)V", false,
)

///|
/// Set loop mode. Change the loop mode.
/// Docs: <https://developer.android.com/reference/android/media/SoundPool#setLoop(int,%20int)>
pub fn SoundPool::set_loop(
  self : SoundPool,
  stream_id : Int32,
  loop_ : Int32,
) -> Unit {
  m_sound_pool__set_loop.invoke_void_i32_i32(self.0, stream_id, loop_)
}

///|
let m_sound_pool__set_on_load_complete_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/SoundPool", b"setOnLoadCompleteListener", b"(Landroid/media/SoundPool$OnLoadCompleteListener;)V",
  false,
)

///|
/// Sets the callback hook for the OnLoadCompleteListener.
/// Docs: <https://developer.android.com/reference/android/media/SoundPool#setOnLoadCompleteListener(android.media.SoundPool.OnLoadCompleteListener)>
pub fn[T : IsSoundPool_OnLoadCompleteListener] SoundPool::set_on_load_complete_listener(
  self : SoundPool,
  listener : T,
) -> Unit {
  m_sound_pool__set_on_load_complete_listener.invoke_void_obj(
    self.0,
    listener.as_sound_pool_on_load_complete_listener().as_jobject(),
  )
}

///|
let m_sound_pool__set_priority : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/SoundPool", b"setPriority", b"(II)V", false,
)

///|
/// Change stream priority.
/// Docs: <https://developer.android.com/reference/android/media/SoundPool#setPriority(int,%20int)>
pub fn SoundPool::set_priority(
  self : SoundPool,
  stream_id : Int32,
  priority : Int32,
) -> Unit {
  m_sound_pool__set_priority.invoke_void_i32_i32(self.0, stream_id, priority)
}

///|
let m_sound_pool__set_rate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/SoundPool", b"setRate", b"(IF)V", false,
)

///|
/// Change playback rate.
/// Docs: <https://developer.android.com/reference/android/media/SoundPool#setRate(int,%20float)>
pub fn SoundPool::set_rate(
  self : SoundPool,
  stream_id : Int32,
  rate : Float,
) -> Unit {
  m_sound_pool__set_rate.invoke_void_i32_f32(self.0, stream_id, rate)
}

///|
let m_sound_pool__set_volume : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/SoundPool", b"setVolume", b"(IFF)V", false,
)

///|
/// Set stream volume. Sets the volume on the stream specified by the streamID.
/// Docs: <https://developer.android.com/reference/android/media/SoundPool#setVolume(int,%20float,%20float)>
pub fn SoundPool::set_volume(
  self : SoundPool,
  stream_id : Int32,
  left_volume : Float,
  right_volume : Float,
) -> Unit {
  let args = m_sound_pool__set_volume.borrow_args(3)
  args.set_i32(0, stream_id)
  args.set_f32(1, left_volume)
  args.set_f32(2, right_volume)
  m_sound_pool__set_volume.invoke_void(self.0, args)
  m_sound_pool__set_volume.release_args()
}

///|
let m_sound_pool__stop : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/SoundPool", b"stop", b"(I)V", false,
)

///|
/// Stop a playback stream.
/// Docs: <https://developer.android.com/reference/android/media/SoundPool#stop(int)>
pub fn SoundPool::stop(self : SoundPool, stream_id : Int32) -> Unit {
  m_sound_pool__stop.invoke_void_i32(self.0, stream_id)
}

///|
let m_sound_pool__unload : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/SoundPool", b"unload", b"(I)Z", false,
)

///|
/// Unload a sound from a sound ID.
/// Docs: <https://developer.android.com/reference/android/media/SoundPool#unload(int)>
pub fn SoundPool::unload(self : SoundPool, sound_id : Int32) -> Bool {
  let value = m_sound_pool__unload.invoke_bool_i32(self.0, sound_id)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] SoundPool::cast(obj : T) -> SoundPool? {
  @JniRuntime.cast(obj.as_jobject())
}
