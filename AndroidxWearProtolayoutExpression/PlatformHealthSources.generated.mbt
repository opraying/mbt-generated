///|
/// Dynamic types for platform health sources.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/PlatformHealthSources>
/// java: androidx.wear.protolayout.expression.PlatformHealthSources
pub struct PlatformHealthSources(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PlatformHealthSources with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PlatformHealthSources with fn from_jobject(
  obj,
) {
  PlatformHealthSources(obj)
}

///|
pub impl @JniRuntime.JavaObject for PlatformHealthSources with fn static_class_name() {
  Some(b"androidx/wear/protolayout/expression/PlatformHealthSources")
}

///|
pub impl Eq for PlatformHealthSources with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PlatformHealthSources with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PlatformHealthSources with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PlatformHealthSources with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PlatformHealthSources with Eq::{equal, not_equal}

///|
pub extend PlatformHealthSources with Hash::{hash_combine, hash}

///|
pub extend PlatformHealthSources with Show::{output, to_string}

///|
pub impl @debug.Debug for PlatformHealthSources with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PlatformHealthSources",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PlatformHealthSources with @debug.Debug::{to_repr}

///|
pub(open) trait IsPlatformHealthSources {
  fn as_platform_health_sources(Self) -> PlatformHealthSources
}

///|
pub impl IsPlatformHealthSources for PlatformHealthSources with fn as_platform_health_sources(
  self,
) {
  self
}

///|
pub extend PlatformHealthSources with IsPlatformHealthSources::{
  as_platform_health_sources,
}

///|
pub impl @JavaLang.IsObject for PlatformHealthSources with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PlatformHealthSources with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/PlatformHealthSources#HEART_RATE_ACCURACY_HIGH>
pub const PlatformHealthSources_HEART_RATE_ACCURACY_HIGH : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/PlatformHealthSources#HEART_RATE_ACCURACY_LOW>
pub const PlatformHealthSources_HEART_RATE_ACCURACY_LOW : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/PlatformHealthSources#HEART_RATE_ACCURACY_MEDIUM>
pub const PlatformHealthSources_HEART_RATE_ACCURACY_MEDIUM : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/PlatformHealthSources#HEART_RATE_ACCURACY_NO_CONTACT>
pub const PlatformHealthSources_HEART_RATE_ACCURACY_NO_CONTACT : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/PlatformHealthSources#HEART_RATE_ACCURACY_UNKNOWN>
pub const PlatformHealthSources_HEART_RATE_ACCURACY_UNKNOWN : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/PlatformHealthSources#HEART_RATE_ACCURACY_UNRELIABLE>
pub const PlatformHealthSources_HEART_RATE_ACCURACY_UNRELIABLE : Int32 = 2

///|
let m_platform_health_sources__daily_calories : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/PlatformHealthSources", b"dailyCalories",
  b"()Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat;", true,
)

///|
/// Creates a `DynamicFloat` which receives the current daily calories from platform health sources.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/PlatformHealthSources#dailyCalories()>
pub fn PlatformHealthSources::daily_calories() -> DynamicBuilders_DynamicFloat {
  let value = m_platform_health_sources__daily_calories.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicFloat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicFloat::from_jobject(obj)
  }
}

///|
let m_platform_health_sources__daily_distance_meters : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/PlatformHealthSources", b"dailyDistanceMeters",
  b"()Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat;", true,
)

///|
/// Creates a `DynamicFloat` which receives the current daily distance expressed in meters from platform health sources.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/PlatformHealthSources#dailyDistanceMeters()>
pub fn PlatformHealthSources::daily_distance_meters() -> DynamicBuilders_DynamicFloat {
  let value = m_platform_health_sources__daily_distance_meters.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicFloat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicFloat::from_jobject(obj)
  }
}

///|
let m_platform_health_sources__daily_floors : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/PlatformHealthSources", b"dailyFloors",
  b"()Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat;", true,
)

///|
/// Creates a `DynamicFloat` which receives the current daily floors from platform health sources.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/PlatformHealthSources#dailyFloors()>
pub fn PlatformHealthSources::daily_floors() -> DynamicBuilders_DynamicFloat {
  let value = m_platform_health_sources__daily_floors.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicFloat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicFloat::from_jobject(obj)
  }
}

///|
let m_platform_health_sources__daily_steps : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/PlatformHealthSources", b"dailySteps", b"()Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32;",
  true,
)

///|
/// Creates a `DynamicInt32` which receives the current daily steps from platform health sources.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/PlatformHealthSources#dailySteps()>
pub fn PlatformHealthSources::daily_steps() -> DynamicBuilders_DynamicInt32 {
  let value = m_platform_health_sources__daily_steps.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicInt32::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicInt32::from_jobject(obj)
  }
}

///|
let m_platform_health_sources__heart_rate_accuracy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/PlatformHealthSources", b"heartRateAccuracy",
  b"()Landroidx/wear/protolayout/expression/PlatformHealthSources$DynamicHeartRateAccuracy;",
  true,
)

///|
/// Creates a `DynamicHeartRateAccuracy` which receives the current heat rate sensor accuracy from platform sources.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/PlatformHealthSources#heartRateAccuracy()>
pub fn PlatformHealthSources::heart_rate_accuracy() -> PlatformHealthSources_DynamicHeartRateAccuracy {
  let value = m_platform_health_sources__heart_rate_accuracy.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      PlatformHealthSources_DynamicHeartRateAccuracy::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      PlatformHealthSources_DynamicHeartRateAccuracy::from_jobject(obj)
  }
}

///|
let m_platform_health_sources__heart_rate_bpm : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/PlatformHealthSources", b"heartRateBpm",
  b"()Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat;", true,
)

///|
/// Creates a `DynamicFloat` which receives the current heat rate from platform sources.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/PlatformHealthSources#heartRateBpm()>
pub fn PlatformHealthSources::heart_rate_bpm() -> DynamicBuilders_DynamicFloat {
  let value = m_platform_health_sources__heart_rate_bpm.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicFloat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicFloat::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] PlatformHealthSources::cast(
  obj : T,
) -> PlatformHealthSources? {
  @JniRuntime.cast(obj.as_jobject())
}
