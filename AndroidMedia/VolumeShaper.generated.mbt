///|
/// The `VolumeShaper` class is used to automatically control audio volume during media playback, allowing simple implementation of transition effects and ducking.
/// Docs: <https://developer.android.com/reference/android/media/VolumeShaper>
/// java: android.media.VolumeShaper
pub struct VolumeShaper(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for VolumeShaper with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for VolumeShaper with fn from_jobject(obj) {
  VolumeShaper(obj)
}

///|
pub impl @JniRuntime.JavaObject for VolumeShaper with fn static_class_name() {
  Some(b"android/media/VolumeShaper")
}

///|
pub impl Eq for VolumeShaper with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for VolumeShaper with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for VolumeShaper with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend VolumeShaper with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend VolumeShaper with Eq::{equal, not_equal}

///|
pub extend VolumeShaper with Hash::{hash_combine, hash}

///|
pub extend VolumeShaper with Show::{output, to_string}

///|
pub impl @debug.Debug for VolumeShaper with fn to_repr(self) {
  @debug.Repr::opaque_("VolumeShaper", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend VolumeShaper with @debug.Debug::{to_repr}

///|
pub(open) trait IsVolumeShaper {
  fn as_volume_shaper(Self) -> VolumeShaper
}

///|
pub impl IsVolumeShaper for VolumeShaper with fn as_volume_shaper(self) {
  self
}

///|
pub extend VolumeShaper with IsVolumeShaper::{as_volume_shaper}

///|
pub impl @JavaLang.IsAutoCloseable for VolumeShaper with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend VolumeShaper with @JavaLang.IsAutoCloseable::{as_auto_closeable}

///|
pub impl @JavaLang.IsObject for VolumeShaper with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend VolumeShaper with @JavaLang.IsObject::{as_object}

///|
let m_volume_shaper__apply : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/VolumeShaper", b"apply", b"(Landroid/media/VolumeShaper$Operation;)V",
  false,
)

///|
/// Applies the `VolumeShaper.Operation` to the `VolumeShaper`.
/// Docs: <https://developer.android.com/reference/android/media/VolumeShaper#apply(android.media.VolumeShaper.Operation)>
pub fn[T : IsVolumeShaper_Operation] VolumeShaper::apply(
  self : VolumeShaper,
  operation : T,
) -> Unit {
  m_volume_shaper__apply.invoke_void_obj(
    self.0,
    operation.as_volume_shaper_operation().as_jobject(),
  )
}

///|
let m_volume_shaper__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/VolumeShaper", b"close", b"()V", false,
)

///|
/// Releases the `VolumeShaper` object; any volume scale due to the `VolumeShaper` is removed after closing.
/// Docs: <https://developer.android.com/reference/android/media/VolumeShaper#close()>
pub fn VolumeShaper::close(self : VolumeShaper) -> Unit {
  m_volume_shaper__close.invoke_void_0(self.0)
}

///|
let m_volume_shaper__finalize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/VolumeShaper", b"finalize", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/VolumeShaper#finalize()>
pub fn VolumeShaper::finalize(self : VolumeShaper) -> Unit {
  m_volume_shaper__finalize.invoke_void_0(self.0)
}

///|
let m_volume_shaper__replace : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/VolumeShaper", b"replace", b"(Landroid/media/VolumeShaper$Configuration;Landroid/media/VolumeShaper$Operation;Z)V",
  false,
)

///|
/// Replaces the current `VolumeShaper` `configuration` with a new `configuration`.
/// Docs: <https://developer.android.com/reference/android/media/VolumeShaper#replace(android.media.VolumeShaper.Configuration,%20android.media.VolumeShaper.Operation,%20boolean)>
pub fn[T0 : IsVolumeShaper_Configuration, T1 : IsVolumeShaper_Operation] VolumeShaper::replace(
  self : VolumeShaper,
  configuration : T0,
  operation : T1,
  join : Bool,
) -> Unit {
  let args = m_volume_shaper__replace.borrow_args(3)
  let held0 = configuration.as_volume_shaper_configuration().as_jobject()
  args.set_obj(0, held0)
  let held1 = operation.as_volume_shaper_operation().as_jobject()
  args.set_obj(1, held1)
  args.set_bool(2, join)
  m_volume_shaper__replace.invoke_void(self.0, args)
  m_volume_shaper__replace.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_volume_shaper__volume : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/VolumeShaper", b"getVolume", b"()F", false,
)

///|
/// Returns the current volume scale attributable to the `VolumeShaper`.
/// Docs: <https://developer.android.com/reference/android/media/VolumeShaper#getVolume()>
pub fn VolumeShaper::volume(self : VolumeShaper) -> Float {
  let value = m_volume_shaper__volume.invoke_f32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] VolumeShaper::cast(obj : T) -> VolumeShaper? {
  @JniRuntime.cast(obj.as_jobject())
}
