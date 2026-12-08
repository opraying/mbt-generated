///|
/// Builder class for a `VolumeShaper.Configuration` object.
/// Docs: <https://developer.android.com/reference/android/media/VolumeShaper.Configuration.Builder>
/// java: android.media.VolumeShaper$Configuration$Builder
pub struct VolumeShaper_Configuration_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for VolumeShaper_Configuration_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for VolumeShaper_Configuration_Builder with fn from_jobject(
  obj,
) {
  VolumeShaper_Configuration_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for VolumeShaper_Configuration_Builder with fn static_class_name() {
  Some(b"android/media/VolumeShaper$Configuration$Builder")
}

///|
pub impl Eq for VolumeShaper_Configuration_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for VolumeShaper_Configuration_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for VolumeShaper_Configuration_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend VolumeShaper_Configuration_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend VolumeShaper_Configuration_Builder with Eq::{equal, not_equal}

///|
pub extend VolumeShaper_Configuration_Builder with Hash::{hash_combine, hash}

///|
pub extend VolumeShaper_Configuration_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for VolumeShaper_Configuration_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "VolumeShaper_Configuration_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend VolumeShaper_Configuration_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsVolumeShaper_Configuration_Builder {
  fn as_volume_shaper_configuration_builder(Self) -> VolumeShaper_Configuration_Builder
}

///|
pub impl IsVolumeShaper_Configuration_Builder for VolumeShaper_Configuration_Builder with fn as_volume_shaper_configuration_builder(
  self,
) {
  self
}

///|
pub extend VolumeShaper_Configuration_Builder with IsVolumeShaper_Configuration_Builder::{
  as_volume_shaper_configuration_builder,
}

///|
pub impl @JavaLang.IsObject for VolumeShaper_Configuration_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend VolumeShaper_Configuration_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_volume_shaper_configuration_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/VolumeShaper$Configuration$Builder", b"build", b"()Landroid/media/VolumeShaper$Configuration;",
  false,
)

///|
/// Builds a new `VolumeShaper` object.
/// Docs: <https://developer.android.com/reference/android/media/VolumeShaper.Configuration.Builder#build()>
pub fn VolumeShaper_Configuration_Builder::build(
  self : VolumeShaper_Configuration_Builder,
) -> VolumeShaper_Configuration {
  let value = m_volume_shaper_configuration_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      VolumeShaper_Configuration::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => VolumeShaper_Configuration::from_jobject(obj)
  }
}

///|
let m_volume_shaper_configuration_builder__invert_volumes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/VolumeShaper$Configuration$Builder", b"invertVolumes", b"()Landroid/media/VolumeShaper$Configuration$Builder;",
  false,
)

///|
/// Inverts the volume curve so that the max volume becomes the min volume and vice versa.
/// Docs: <https://developer.android.com/reference/android/media/VolumeShaper.Configuration.Builder#invertVolumes()>
pub fn VolumeShaper_Configuration_Builder::invert_volumes(
  self : VolumeShaper_Configuration_Builder,
) -> VolumeShaper_Configuration_Builder {
  let value = m_volume_shaper_configuration_builder__invert_volumes.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      VolumeShaper_Configuration_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => VolumeShaper_Configuration_Builder::from_jobject(obj)
  }
}

///|
let m_volume_shaper_configuration_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/VolumeShaper$Configuration$Builder", b"<init>", b"()V", false,
)

///|
/// Constructs a new `Builder` with the defaults.
/// Docs: <https://developer.android.com/reference/android/media/VolumeShaper.Configuration.Builder#Builder()>
pub fn VolumeShaper_Configuration_Builder::new() -> VolumeShaper_Configuration_Builder {
  let made = m_volume_shaper_configuration_builder__new.invoke_new_0()
  match made {
    Some(obj) => VolumeShaper_Configuration_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      VolumeShaper_Configuration_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_volume_shaper_configuration_builder__new_configuration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/VolumeShaper$Configuration$Builder", b"<init>", b"(Landroid/media/VolumeShaper$Configuration;)V",
  false,
)

///|
/// Constructs a new `Builder` with settings copied from a given `VolumeShaper.Configuration`.
/// Docs: <https://developer.android.com/reference/android/media/VolumeShaper.Configuration.Builder#Builder(android.media.VolumeShaper.Configuration)>
pub fn[T : IsVolumeShaper_Configuration] VolumeShaper_Configuration_Builder::new_configuration(
  configuration : T,
) -> VolumeShaper_Configuration_Builder {
  let made = m_volume_shaper_configuration_builder__new_configuration.invoke_new_obj(
    configuration.as_volume_shaper_configuration().as_jobject(),
  )
  match made {
    Some(obj) => VolumeShaper_Configuration_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      VolumeShaper_Configuration_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_volume_shaper_configuration_builder__reflect_times : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/VolumeShaper$Configuration$Builder", b"reflectTimes", b"()Landroid/media/VolumeShaper$Configuration$Builder;",
  false,
)

///|
/// Reflects the volume curve so that the shaper changes volume from the end to the start.
/// Docs: <https://developer.android.com/reference/android/media/VolumeShaper.Configuration.Builder#reflectTimes()>
pub fn VolumeShaper_Configuration_Builder::reflect_times(
  self : VolumeShaper_Configuration_Builder,
) -> VolumeShaper_Configuration_Builder {
  let value = m_volume_shaper_configuration_builder__reflect_times.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      VolumeShaper_Configuration_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => VolumeShaper_Configuration_Builder::from_jobject(obj)
  }
}

///|
let m_volume_shaper_configuration_builder__scale_to_end_volume : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/VolumeShaper$Configuration$Builder", b"scaleToEndVolume", b"(F)Landroid/media/VolumeShaper$Configuration$Builder;",
  false,
)

///|
/// Scale the curve end volume to a target value.
/// Docs: <https://developer.android.com/reference/android/media/VolumeShaper.Configuration.Builder#scaleToEndVolume(float)>
pub fn VolumeShaper_Configuration_Builder::scale_to_end_volume(
  self : VolumeShaper_Configuration_Builder,
  volume : Float,
) -> VolumeShaper_Configuration_Builder {
  let args = m_volume_shaper_configuration_builder__scale_to_end_volume.borrow_args(
    1,
  )
  args.set_f32(0, volume)
  let value = m_volume_shaper_configuration_builder__scale_to_end_volume.invoke_obj(
    self.0,
    args,
  )
  m_volume_shaper_configuration_builder__scale_to_end_volume.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      VolumeShaper_Configuration_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => VolumeShaper_Configuration_Builder::from_jobject(obj)
  }
}

///|
let m_volume_shaper_configuration_builder__scale_to_start_volume : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/VolumeShaper$Configuration$Builder", b"scaleToStartVolume", b"(F)Landroid/media/VolumeShaper$Configuration$Builder;",
  false,
)

///|
/// Scale the curve start volume to a target value.
/// Docs: <https://developer.android.com/reference/android/media/VolumeShaper.Configuration.Builder#scaleToStartVolume(float)>
pub fn VolumeShaper_Configuration_Builder::scale_to_start_volume(
  self : VolumeShaper_Configuration_Builder,
  volume : Float,
) -> VolumeShaper_Configuration_Builder {
  let args = m_volume_shaper_configuration_builder__scale_to_start_volume.borrow_args(
    1,
  )
  args.set_f32(0, volume)
  let value = m_volume_shaper_configuration_builder__scale_to_start_volume.invoke_obj(
    self.0,
    args,
  )
  m_volume_shaper_configuration_builder__scale_to_start_volume.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      VolumeShaper_Configuration_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => VolumeShaper_Configuration_Builder::from_jobject(obj)
  }
}

///|
let m_volume_shaper_configuration_builder__set_curve : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/VolumeShaper$Configuration$Builder", b"setCurve", b"([F[F)Landroid/media/VolumeShaper$Configuration$Builder;",
  false,
)

///|
/// Sets the volume curve.
/// Docs: <https://developer.android.com/reference/android/media/VolumeShaper.Configuration.Builder#setCurve(float[],%20float[])>
pub fn VolumeShaper_Configuration_Builder::set_curve(
  self : VolumeShaper_Configuration_Builder,
  times : @JniRuntime.JFloatArray,
  volumes : @JniRuntime.JFloatArray,
) -> VolumeShaper_Configuration_Builder {
  let value = m_volume_shaper_configuration_builder__set_curve.invoke_obj_obj_obj(
    self.0,
    times.as_jobject(),
    volumes.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      VolumeShaper_Configuration_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => VolumeShaper_Configuration_Builder::from_jobject(obj)
  }
}

///|
let m_volume_shaper_configuration_builder__set_duration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/VolumeShaper$Configuration$Builder", b"setDuration", b"(J)Landroid/media/VolumeShaper$Configuration$Builder;",
  false,
)

///|
/// Sets the `VolumeShaper` duration in milliseconds.
/// Docs: <https://developer.android.com/reference/android/media/VolumeShaper.Configuration.Builder#setDuration(long)>
pub fn VolumeShaper_Configuration_Builder::set_duration(
  self : VolumeShaper_Configuration_Builder,
  duration_millis : Int64,
) -> VolumeShaper_Configuration_Builder {
  let value = m_volume_shaper_configuration_builder__set_duration.invoke_obj_i64(
    self.0,
    duration_millis,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      VolumeShaper_Configuration_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => VolumeShaper_Configuration_Builder::from_jobject(obj)
  }
}

///|
let m_volume_shaper_configuration_builder__set_interpolator_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/VolumeShaper$Configuration$Builder", b"setInterpolatorType", b"(I)Landroid/media/VolumeShaper$Configuration$Builder;",
  false,
)

///|
/// Sets the interpolator type.
/// Docs: <https://developer.android.com/reference/android/media/VolumeShaper.Configuration.Builder#setInterpolatorType(int)>
pub fn VolumeShaper_Configuration_Builder::set_interpolator_type(
  self : VolumeShaper_Configuration_Builder,
  interpolator_type : Int32,
) -> VolumeShaper_Configuration_Builder {
  let value = m_volume_shaper_configuration_builder__set_interpolator_type.invoke_obj_i32(
    self.0,
    interpolator_type,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      VolumeShaper_Configuration_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => VolumeShaper_Configuration_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] VolumeShaper_Configuration_Builder::cast(
  obj : T,
) -> VolumeShaper_Configuration_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
