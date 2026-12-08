///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/OutputConfiguration>
/// java: android.hardware.camera2.params.OutputConfiguration
pub struct OutputConfiguration(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for OutputConfiguration with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for OutputConfiguration with fn from_jobject(
  obj,
) {
  OutputConfiguration(obj)
}

///|
pub impl @JniRuntime.JavaObject for OutputConfiguration with fn static_class_name() {
  Some(b"android/hardware/camera2/params/OutputConfiguration")
}

///|
pub impl Eq for OutputConfiguration with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for OutputConfiguration with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for OutputConfiguration with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend OutputConfiguration with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend OutputConfiguration with Eq::{equal, not_equal}

///|
pub extend OutputConfiguration with Hash::{hash_combine, hash}

///|
pub extend OutputConfiguration with Show::{output, to_string}

///|
pub impl @debug.Debug for OutputConfiguration with fn to_repr(self) {
  @debug.Repr::opaque_(
    "OutputConfiguration",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend OutputConfiguration with @debug.Debug::{to_repr}

///|
pub(open) trait IsOutputConfiguration {
  fn as_output_configuration(Self) -> OutputConfiguration
}

///|
pub impl IsOutputConfiguration for OutputConfiguration with fn as_output_configuration(
  self,
) {
  self
}

///|
pub extend OutputConfiguration with IsOutputConfiguration::{
  as_output_configuration,
}

///|
pub impl @AndroidOs.IsParcelable for OutputConfiguration with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend OutputConfiguration with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for OutputConfiguration with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend OutputConfiguration with @JavaLang.IsObject::{as_object}

///|
let f_output_configuration__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/camera2/params/OutputConfiguration", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/hardware/camera2/params/OutputConfiguration;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/OutputConfiguration#CREATOR>
pub fn OutputConfiguration::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_output_configuration__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/OutputConfiguration#MIRROR_MODE_AUTO>
pub const OutputConfiguration_MIRROR_MODE_AUTO : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/OutputConfiguration#MIRROR_MODE_H>
pub const OutputConfiguration_MIRROR_MODE_H : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/OutputConfiguration#MIRROR_MODE_NONE>
pub const OutputConfiguration_MIRROR_MODE_NONE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/OutputConfiguration#MIRROR_MODE_V>
pub const OutputConfiguration_MIRROR_MODE_V : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/OutputConfiguration#SURFACE_GROUP_ID_NONE>
pub const OutputConfiguration_SURFACE_GROUP_ID_NONE : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/OutputConfiguration#TIMESTAMP_BASE_CHOREOGRAPHER_SYNCED>
pub const OutputConfiguration_TIMESTAMP_BASE_CHOREOGRAPHER_SYNCED : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/OutputConfiguration#TIMESTAMP_BASE_DEFAULT>
pub const OutputConfiguration_TIMESTAMP_BASE_DEFAULT : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/OutputConfiguration#TIMESTAMP_BASE_MONOTONIC>
pub const OutputConfiguration_TIMESTAMP_BASE_MONOTONIC : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/OutputConfiguration#TIMESTAMP_BASE_REALTIME>
pub const OutputConfiguration_TIMESTAMP_BASE_REALTIME : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/OutputConfiguration#TIMESTAMP_BASE_SENSOR>
pub const OutputConfiguration_TIMESTAMP_BASE_SENSOR : Int32 = 1

///|
let m_output_configuration__add_sensor_pixel_mode_used : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/OutputConfiguration", b"addSensorPixelModeUsed",
  b"(I)V", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/OutputConfiguration#addSensorPixelModeUsed(int)>
pub fn OutputConfiguration::add_sensor_pixel_mode_used(
  self : OutputConfiguration,
  sensor_pixel_mode_used : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_output_configuration__add_sensor_pixel_mode_used.invoke_void_i32(
    self.0,
    sensor_pixel_mode_used,
  )
}

///|
pub fn OutputConfiguration::add_sensor_pixel_mode_used_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_output_configuration__add_surface : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/OutputConfiguration", b"addSurface", b"(Landroid/view/Surface;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/OutputConfiguration#addSurface(android.view.Surface)>
pub fn[T : @AndroidView.IsSurface] OutputConfiguration::add_surface(
  self : OutputConfiguration,
  surface : T,
) -> Unit {
  m_output_configuration__add_surface.invoke_void_obj(
    self.0,
    surface.as_surface().as_jobject(),
  )
}

///|
let m_output_configuration__create_instances_for_multi_resolution_output : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/OutputConfiguration", b"createInstancesForMultiResolutionOutput",
  b"(Landroid/hardware/camera2/MultiResolutionImageReader;)Ljava/util/Collection;",
  true,
)

///|
/// signature: (Landroid/hardware/camera2/MultiResolutionImageReader;)Ljava/util/Collection<Landroid/hardware/camera2/params/OutputConfiguration;>;
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/OutputConfiguration#createInstancesForMultiResolutionOutput(android.hardware.camera2.MultiResolutionImageReader)>
pub fn OutputConfiguration::create_instances_for_multi_resolution_output(
  multi_resolution_image_reader : @JniRuntime.JObject,
) -> @JavaUtil.Collection[OutputConfiguration] raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_output_configuration__create_instances_for_multi_resolution_output.invoke_static_obj_obj(
    multi_resolution_image_reader.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Collection::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Collection::from_jobject(obj)
  }
}

///|
pub fn OutputConfiguration::create_instances_for_multi_resolution_output_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_output_configuration__create_instances_for_multi_resolution_output_collection_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/OutputConfiguration", b"createInstancesForMultiResolutionOutput",
  b"(Ljava/util/Collection;I)Ljava/util/List;", true,
)

///|
/// signature: (Ljava/util/Collection<Landroid/hardware/camera2/params/MultiResolutionStreamInfo;>;I)Ljava/util/List<Landroid/hardware/camera2/params/OutputConfiguration;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/OutputConfiguration#createInstancesForMultiResolutionOutput(java.util.Collection,%20int)>
pub fn[T : @JavaUtil.IsCollection] OutputConfiguration::create_instances_for_multi_resolution_output_collection_int(
  streams : T,
  format : Int32,
) -> @JavaUtil.List[OutputConfiguration] raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_output_configuration__create_instances_for_multi_resolution_output_collection_int.borrow_args(
    2,
  )
  let held0 = streams.as_collection().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, format)
  let value = m_output_configuration__create_instances_for_multi_resolution_output_collection_int.invoke_static_obj(
    args,
  )
  m_output_configuration__create_instances_for_multi_resolution_output_collection_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn OutputConfiguration::create_instances_for_multi_resolution_output_collection_int_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_output_configuration__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/OutputConfiguration", b"describeContents", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/OutputConfiguration#describeContents()>
pub fn OutputConfiguration::describe_contents(
  self : OutputConfiguration,
) -> Int32 {
  let value = m_output_configuration__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_output_configuration__dynamic_range_profile : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/OutputConfiguration", b"getDynamicRangeProfile",
  b"()J", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/OutputConfiguration#getDynamicRangeProfile()>
pub fn OutputConfiguration::dynamic_range_profile(
  self : OutputConfiguration,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_output_configuration__dynamic_range_profile.invoke_i64_0(self.0)
  value
}

///|
pub fn OutputConfiguration::dynamic_range_profile_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_output_configuration__enable_surface_sharing : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/OutputConfiguration", b"enableSurfaceSharing",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/OutputConfiguration#enableSurfaceSharing()>
pub fn OutputConfiguration::enable_surface_sharing(
  self : OutputConfiguration,
) -> Unit {
  m_output_configuration__enable_surface_sharing.invoke_void_0(self.0)
}

///|
let m_output_configuration__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/OutputConfiguration", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/OutputConfiguration#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] OutputConfiguration::equals(
  self : OutputConfiguration,
  obj : T?,
) -> Bool {
  let held0 = match obj {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_output_configuration__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_output_configuration__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/OutputConfiguration", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/OutputConfiguration#hashCode()>
pub fn OutputConfiguration::hash_code(self : OutputConfiguration) -> Int32 {
  let value = m_output_configuration__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_output_configuration__is_readout_timestamp_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/OutputConfiguration", b"isReadoutTimestampEnabled",
  b"()Z", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/OutputConfiguration#isReadoutTimestampEnabled()>
pub fn OutputConfiguration::is_readout_timestamp_enabled(
  self : OutputConfiguration,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_output_configuration__is_readout_timestamp_enabled.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn OutputConfiguration::is_readout_timestamp_enabled_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_output_configuration__max_shared_surface_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/OutputConfiguration", b"getMaxSharedSurfaceCount",
  b"()I", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/OutputConfiguration#getMaxSharedSurfaceCount()>
pub fn OutputConfiguration::max_shared_surface_count(
  self : OutputConfiguration,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_output_configuration__max_shared_surface_count.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn OutputConfiguration::max_shared_surface_count_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_output_configuration__mirror_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/OutputConfiguration", b"getMirrorMode", b"()I",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/OutputConfiguration#getMirrorMode()>
pub fn OutputConfiguration::mirror_mode(
  self : OutputConfiguration,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_output_configuration__mirror_mode.invoke_i32_0(self.0)
  value
}

///|
pub fn OutputConfiguration::mirror_mode_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_output_configuration__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/OutputConfiguration", b"<init>", b"(Landroid/view/Surface;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/OutputConfiguration#OutputConfiguration(android.view.Surface)>
pub fn[T : @AndroidView.IsSurface] OutputConfiguration::new(
  surface : T,
) -> OutputConfiguration {
  let made = m_output_configuration__new.invoke_new_obj(
    surface.as_surface().as_jobject(),
  )
  match made {
    Some(obj) => OutputConfiguration::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      OutputConfiguration::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_output_configuration__new_int_int_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/OutputConfiguration", b"<init>", b"(IILandroid/util/Size;)V",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/OutputConfiguration#OutputConfiguration(int,%20int,%20android.util.Size)>
pub fn[T : @AndroidUtil.IsSize] OutputConfiguration::new_int_int_size(
  surface_group_id : Int32,
  format : Int32,
  surface_size : T,
) -> OutputConfiguration raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_output_configuration__new_int_int_size.borrow_args(3)
  args.set_i32(0, surface_group_id)
  args.set_i32(1, format)
  let held2 = surface_size.as_size().as_jobject()
  args.set_obj(2, held2)
  let made = m_output_configuration__new_int_int_size.invoke_new(args)
  m_output_configuration__new_int_int_size.release_args()
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => OutputConfiguration::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      OutputConfiguration::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn OutputConfiguration::new_int_int_size_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_output_configuration__new_int_int_size_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/OutputConfiguration", b"<init>", b"(IILandroid/util/Size;J)V",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/OutputConfiguration#OutputConfiguration(int,%20int,%20android.util.Size,%20long)>
pub fn[T : @AndroidUtil.IsSize] OutputConfiguration::new_int_int_size_long(
  surface_group_id : Int32,
  format : Int32,
  surface_size : T,
  usage : Int64,
) -> OutputConfiguration raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_output_configuration__new_int_int_size_long.borrow_args(4)
  args.set_i32(0, surface_group_id)
  args.set_i32(1, format)
  let held2 = surface_size.as_size().as_jobject()
  args.set_obj(2, held2)
  args.set_i64(3, usage)
  let made = m_output_configuration__new_int_int_size_long.invoke_new(args)
  m_output_configuration__new_int_int_size_long.release_args()
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => OutputConfiguration::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      OutputConfiguration::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn OutputConfiguration::new_int_int_size_long_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_output_configuration__new_int_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/OutputConfiguration", b"<init>", b"(ILandroid/util/Size;)V",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/OutputConfiguration#OutputConfiguration(int,%20android.util.Size)>
pub fn[T : @AndroidUtil.IsSize] OutputConfiguration::new_int_size(
  format : Int32,
  surface_size : T,
) -> OutputConfiguration raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_output_configuration__new_int_size.borrow_args(2)
  args.set_i32(0, format)
  let held1 = surface_size.as_size().as_jobject()
  args.set_obj(1, held1)
  let made = m_output_configuration__new_int_size.invoke_new(args)
  m_output_configuration__new_int_size.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => OutputConfiguration::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      OutputConfiguration::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn OutputConfiguration::new_int_size_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_output_configuration__new_int_size_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/OutputConfiguration", b"<init>", b"(ILandroid/util/Size;J)V",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/OutputConfiguration#OutputConfiguration(int,%20android.util.Size,%20long)>
pub fn[T : @AndroidUtil.IsSize] OutputConfiguration::new_int_size_long(
  format : Int32,
  surface_size : T,
  usage : Int64,
) -> OutputConfiguration raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_output_configuration__new_int_size_long.borrow_args(3)
  args.set_i32(0, format)
  let held1 = surface_size.as_size().as_jobject()
  args.set_obj(1, held1)
  args.set_i64(2, usage)
  let made = m_output_configuration__new_int_size_long.invoke_new(args)
  m_output_configuration__new_int_size_long.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => OutputConfiguration::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      OutputConfiguration::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn OutputConfiguration::new_int_size_long_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_output_configuration__new_int_surface : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/OutputConfiguration", b"<init>", b"(ILandroid/view/Surface;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/OutputConfiguration#OutputConfiguration(int,%20android.view.Surface)>
pub fn[T : @AndroidView.IsSurface] OutputConfiguration::new_int_surface(
  surface_group_id : Int32,
  surface : T,
) -> OutputConfiguration {
  let args = m_output_configuration__new_int_surface.borrow_args(2)
  args.set_i32(0, surface_group_id)
  let held1 = surface.as_surface().as_jobject()
  args.set_obj(1, held1)
  let made = m_output_configuration__new_int_surface.invoke_new(args)
  m_output_configuration__new_int_surface.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => OutputConfiguration::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      OutputConfiguration::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_output_configuration__new_size_class : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/OutputConfiguration", b"<init>", b"(Landroid/util/Size;Ljava/lang/Class;)V",
  false,
)

///|
/// signature: <T:Ljava/lang/Object;>(Landroid/util/Size;Ljava/lang/Class<TT;>;)V
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/OutputConfiguration#OutputConfiguration(android.util.Size,%20java.lang.Class)>
pub fn[T0 : @AndroidUtil.IsSize, T1 : @JavaLang.IsClass] OutputConfiguration::new_size_class(
  surface_size : T0,
  klass : T1,
) -> OutputConfiguration {
  let args = m_output_configuration__new_size_class.borrow_args(2)
  let held0 = surface_size.as_size().as_jobject()
  args.set_obj(0, held0)
  let held1 = klass.as_class().as_jobject()
  args.set_obj(1, held1)
  let made = m_output_configuration__new_size_class.invoke_new(args)
  m_output_configuration__new_size_class.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => OutputConfiguration::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      OutputConfiguration::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_output_configuration__remove_sensor_pixel_mode_used : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/OutputConfiguration", b"removeSensorPixelModeUsed",
  b"(I)V", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/OutputConfiguration#removeSensorPixelModeUsed(int)>
pub fn OutputConfiguration::remove_sensor_pixel_mode_used(
  self : OutputConfiguration,
  sensor_pixel_mode_used : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_output_configuration__remove_sensor_pixel_mode_used.invoke_void_i32(
    self.0,
    sensor_pixel_mode_used,
  )
}

///|
pub fn OutputConfiguration::remove_sensor_pixel_mode_used_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_output_configuration__remove_surface : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/OutputConfiguration", b"removeSurface", b"(Landroid/view/Surface;)V",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/OutputConfiguration#removeSurface(android.view.Surface)>
pub fn[T : @AndroidView.IsSurface] OutputConfiguration::remove_surface(
  self : OutputConfiguration,
  surface : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_output_configuration__remove_surface.invoke_void_obj(
    self.0,
    surface.as_surface().as_jobject(),
  )
}

///|
pub fn OutputConfiguration::remove_surface_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_output_configuration__set_dynamic_range_profile : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/OutputConfiguration", b"setDynamicRangeProfile",
  b"(J)V", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/OutputConfiguration#setDynamicRangeProfile(long)>
pub fn OutputConfiguration::set_dynamic_range_profile(
  self : OutputConfiguration,
  profile : Int64,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_output_configuration__set_dynamic_range_profile.invoke_void_i64(
    self.0,
    profile,
  )
}

///|
pub fn OutputConfiguration::set_dynamic_range_profile_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_output_configuration__set_mirror_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/OutputConfiguration", b"setMirrorMode", b"(I)V",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/OutputConfiguration#setMirrorMode(int)>
pub fn OutputConfiguration::set_mirror_mode(
  self : OutputConfiguration,
  mirror_mode : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_output_configuration__set_mirror_mode.invoke_void_i32(self.0, mirror_mode)
}

///|
pub fn OutputConfiguration::set_mirror_mode_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_output_configuration__set_physical_camera_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/OutputConfiguration", b"setPhysicalCameraId",
  b"(Ljava/lang/String;)V", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/OutputConfiguration#setPhysicalCameraId(java.lang.String)>
pub fn OutputConfiguration::set_physical_camera_id(
  self : OutputConfiguration,
  physical_camera_id : String?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_output_configuration__set_physical_camera_id.borrow_args(1)
  args.set_string_opt(0, physical_camera_id)
  m_output_configuration__set_physical_camera_id.invoke_void(self.0, args)
  args.drop_locals()
  m_output_configuration__set_physical_camera_id.release_args()
}

///|
pub fn OutputConfiguration::set_physical_camera_id_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_output_configuration__set_readout_timestamp_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/OutputConfiguration", b"setReadoutTimestampEnabled",
  b"(Z)V", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/OutputConfiguration#setReadoutTimestampEnabled(boolean)>
pub fn OutputConfiguration::set_readout_timestamp_enabled(
  self : OutputConfiguration,
  on : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_output_configuration__set_readout_timestamp_enabled.invoke_void_bool(
    self.0,
    on,
  )
}

///|
pub fn OutputConfiguration::set_readout_timestamp_enabled_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_output_configuration__set_stream_use_case : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/OutputConfiguration", b"setStreamUseCase", b"(J)V",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/OutputConfiguration#setStreamUseCase(long)>
pub fn OutputConfiguration::set_stream_use_case(
  self : OutputConfiguration,
  stream_use_case : Int64,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_output_configuration__set_stream_use_case.invoke_void_i64(
    self.0,
    stream_use_case,
  )
}

///|
pub fn OutputConfiguration::set_stream_use_case_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_output_configuration__set_surfaces_for_multi_resolution_output : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/OutputConfiguration", b"setSurfacesForMultiResolutionOutput",
  b"(Ljava/util/Collection;Landroid/hardware/camera2/MultiResolutionImageReader;)V",
  true,
)

///|
/// signature: (Ljava/util/Collection<Landroid/hardware/camera2/params/OutputConfiguration;>;Landroid/hardware/camera2/MultiResolutionImageReader;)V
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/OutputConfiguration#setSurfacesForMultiResolutionOutput(java.util.Collection,%20android.hardware.camera2.MultiResolutionImageReader)>
pub fn[T : @JavaUtil.IsCollection] OutputConfiguration::set_surfaces_for_multi_resolution_output(
  output_configurations : T,
  multi_resolution_image_reader : @JniRuntime.JObject,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_output_configuration__set_surfaces_for_multi_resolution_output.borrow_args(
    2,
  )
  let held0 = output_configurations.as_collection().as_jobject()
  args.set_obj(0, held0)
  let held1 = multi_resolution_image_reader.as_jobject()
  args.set_obj(1, held1)
  m_output_configuration__set_surfaces_for_multi_resolution_output.invoke_static_void(
    args,
  )
  m_output_configuration__set_surfaces_for_multi_resolution_output.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
pub fn OutputConfiguration::set_surfaces_for_multi_resolution_output_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_output_configuration__set_timestamp_base : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/OutputConfiguration", b"setTimestampBase", b"(I)V",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/OutputConfiguration#setTimestampBase(int)>
pub fn OutputConfiguration::set_timestamp_base(
  self : OutputConfiguration,
  timestamp_base : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_output_configuration__set_timestamp_base.invoke_void_i32(
    self.0,
    timestamp_base,
  )
}

///|
pub fn OutputConfiguration::set_timestamp_base_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_output_configuration__stream_use_case : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/OutputConfiguration", b"getStreamUseCase", b"()J",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/OutputConfiguration#getStreamUseCase()>
pub fn OutputConfiguration::stream_use_case(
  self : OutputConfiguration,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_output_configuration__stream_use_case.invoke_i64_0(self.0)
  value
}

///|
pub fn OutputConfiguration::stream_use_case_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_output_configuration__surface : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/OutputConfiguration", b"getSurface", b"()Landroid/view/Surface;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/OutputConfiguration#getSurface()>
pub fn OutputConfiguration::surface(
  self : OutputConfiguration,
) -> @AndroidView.Surface? {
  let value = m_output_configuration__surface.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.Surface::from_jobject(obj))
  }
}

///|
let m_output_configuration__surface_group_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/OutputConfiguration", b"getSurfaceGroupId", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/OutputConfiguration#getSurfaceGroupId()>
pub fn OutputConfiguration::surface_group_id(
  self : OutputConfiguration,
) -> Int32 {
  let value = m_output_configuration__surface_group_id.invoke_i32_0(self.0)
  value
}

///|
let m_output_configuration__surfaces : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/OutputConfiguration", b"getSurfaces", b"()Ljava/util/List;",
  false,
)

///|
/// signature: ()Ljava/util/List<Landroid/view/Surface;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/OutputConfiguration#getSurfaces()>
pub fn OutputConfiguration::surfaces(
  self : OutputConfiguration,
) -> @JavaUtil.List[@AndroidView.Surface] {
  let value = m_output_configuration__surfaces.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_output_configuration__timestamp_base : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/OutputConfiguration", b"getTimestampBase", b"()I",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/OutputConfiguration#getTimestampBase()>
pub fn OutputConfiguration::timestamp_base(
  self : OutputConfiguration,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_output_configuration__timestamp_base.invoke_i32_0(self.0)
  value
}

///|
pub fn OutputConfiguration::timestamp_base_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_output_configuration__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/OutputConfiguration", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/OutputConfiguration#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] OutputConfiguration::write_to_parcel(
  self : OutputConfiguration,
  dest : T,
  flags : Int32,
) -> Unit {
  m_output_configuration__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] OutputConfiguration::cast(
  obj : T,
) -> OutputConfiguration? {
  @JniRuntime.cast(obj.as_jobject())
}
