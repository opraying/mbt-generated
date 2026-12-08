///|
/// Handles requests to adjust or set the volume on a session.
/// Docs: <https://developer.android.com/reference/android/media/VolumeProvider>
/// java: android.media.VolumeProvider
pub struct VolumeProvider(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for VolumeProvider with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for VolumeProvider with fn from_jobject(obj) {
  VolumeProvider(obj)
}

///|
pub impl @JniRuntime.JavaObject for VolumeProvider with fn static_class_name() {
  Some(b"android/media/VolumeProvider")
}

///|
pub impl Eq for VolumeProvider with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for VolumeProvider with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for VolumeProvider with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend VolumeProvider with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend VolumeProvider with Eq::{equal, not_equal}

///|
pub extend VolumeProvider with Hash::{hash_combine, hash}

///|
pub extend VolumeProvider with Show::{output, to_string}

///|
pub impl @debug.Debug for VolumeProvider with fn to_repr(self) {
  @debug.Repr::opaque_(
    "VolumeProvider",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend VolumeProvider with @debug.Debug::{to_repr}

///|
pub(open) trait IsVolumeProvider {
  fn as_volume_provider(Self) -> VolumeProvider
}

///|
pub impl IsVolumeProvider for VolumeProvider with fn as_volume_provider(self) {
  self
}

///|
pub extend VolumeProvider with IsVolumeProvider::{as_volume_provider}

///|
pub impl @JavaLang.IsObject for VolumeProvider with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend VolumeProvider with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/media/VolumeProvider#VOLUME_CONTROL_ABSOLUTE>
pub const VolumeProvider_VOLUME_CONTROL_ABSOLUTE : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/VolumeProvider#VOLUME_CONTROL_FIXED>
pub const VolumeProvider_VOLUME_CONTROL_FIXED : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/media/VolumeProvider#VOLUME_CONTROL_RELATIVE>
pub const VolumeProvider_VOLUME_CONTROL_RELATIVE : Int32 = 1

///|
let m_volume_provider__current_volume : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/VolumeProvider", b"getCurrentVolume", b"()I", false,
)

///|
/// Gets the current volume.
/// Docs: <https://developer.android.com/reference/android/media/VolumeProvider#getCurrentVolume()>
pub fn VolumeProvider::current_volume(self : VolumeProvider) -> Int32 {
  let value = m_volume_provider__current_volume.invoke_i32_0(self.0)
  value
}

///|
let m_volume_provider__max_volume : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/VolumeProvider", b"getMaxVolume", b"()I", false,
)

///|
/// Gets the maximum volume this provider allows.
/// Docs: <https://developer.android.com/reference/android/media/VolumeProvider#getMaxVolume()>
pub fn VolumeProvider::max_volume(self : VolumeProvider) -> Int32 {
  let value = m_volume_provider__max_volume.invoke_i32_0(self.0)
  value
}

///|
let m_volume_provider__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/VolumeProvider", b"<init>", b"(III)V", false,
)

///|
/// Creates a new volume provider for handling volume events.
/// Docs: <https://developer.android.com/reference/android/media/VolumeProvider#VolumeProvider(int,%20int,%20int)>
pub fn VolumeProvider::new(
  volume_control : Int32,
  max_volume : Int32,
  current_volume : Int32,
) -> VolumeProvider {
  let args = m_volume_provider__new.borrow_args(3)
  args.set_i32(0, volume_control)
  args.set_i32(1, max_volume)
  args.set_i32(2, current_volume)
  let made = m_volume_provider__new.invoke_new(args)
  m_volume_provider__new.release_args()
  match made {
    Some(obj) => VolumeProvider::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      VolumeProvider::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_volume_provider__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/VolumeProvider", b"<init>", b"(IIILjava/lang/String;)V", false,
)

///|
/// Creates a new volume provider for handling volume events.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/VolumeProvider#VolumeProvider(int,%20int,%20int,%20java.lang.String)>
pub fn VolumeProvider::new_string(
  volume_control : Int32,
  max_volume : Int32,
  current_volume : Int32,
  volume_control_id : String?,
) -> VolumeProvider raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_volume_provider__new_string.borrow_args(4)
  args.set_i32(0, volume_control)
  args.set_i32(1, max_volume)
  args.set_i32(2, current_volume)
  args.set_string_opt(3, volume_control_id)
  let made = m_volume_provider__new_string.invoke_new(args)
  args.drop_locals()
  m_volume_provider__new_string.release_args()
  match made {
    Some(obj) => VolumeProvider::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      VolumeProvider::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn VolumeProvider::new_string_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_volume_provider__on_adjust_volume : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/VolumeProvider", b"onAdjustVolume", b"(I)V", false,
)

///|
/// Override to handle requests to adjust the volume of the current output.
/// Docs: <https://developer.android.com/reference/android/media/VolumeProvider#onAdjustVolume(int)>
pub fn VolumeProvider::on_adjust_volume(
  self : VolumeProvider,
  direction : Int32,
) -> Unit {
  m_volume_provider__on_adjust_volume.invoke_void_i32(self.0, direction)
}

///|
let m_volume_provider__on_set_volume_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/VolumeProvider", b"onSetVolumeTo", b"(I)V", false,
)

///|
/// Override to handle requests to set the volume of the current output.
/// Docs: <https://developer.android.com/reference/android/media/VolumeProvider#onSetVolumeTo(int)>
pub fn VolumeProvider::on_set_volume_to(
  self : VolumeProvider,
  volume : Int32,
) -> Unit {
  m_volume_provider__on_set_volume_to.invoke_void_i32(self.0, volume)
}

///|
let m_volume_provider__set_current_volume : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/VolumeProvider", b"setCurrentVolume", b"(I)V", false,
)

///|
/// Notifies the system that the current volume has been changed.
/// Docs: <https://developer.android.com/reference/android/media/VolumeProvider#setCurrentVolume(int)>
pub fn VolumeProvider::set_current_volume(
  self : VolumeProvider,
  current_volume : Int32,
) -> Unit {
  m_volume_provider__set_current_volume.invoke_void_i32(self.0, current_volume)
}

///|
let m_volume_provider__volume_control : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/VolumeProvider", b"getVolumeControl", b"()I", false,
)

///|
/// Gets the volume control type that this volume provider uses.
/// Docs: <https://developer.android.com/reference/android/media/VolumeProvider#getVolumeControl()>
pub fn VolumeProvider::volume_control(self : VolumeProvider) -> Int32 {
  let value = m_volume_provider__volume_control.invoke_i32_0(self.0)
  value
}

///|
let m_volume_provider__volume_control_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/VolumeProvider", b"getVolumeControlId", b"()Ljava/lang/String;",
  false,
)

///|
/// Gets the `RoutingController#getId() routing controller id` of the RoutingController} associated with this volume provider, or null if unset.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/VolumeProvider#getVolumeControlId()>
pub fn VolumeProvider::volume_control_id(
  self : VolumeProvider,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_volume_provider__volume_control_id.invoke_string_0(self.0)
  value
}

///|
pub fn VolumeProvider::volume_control_id_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] VolumeProvider::cast(
  obj : T,
) -> VolumeProvider? {
  @JniRuntime.cast(obj.as_jobject())
}
