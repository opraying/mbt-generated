///|
/// Data sources keys for platform health sources.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/PlatformHealthSources.Keys>
/// java: androidx.wear.protolayout.expression.PlatformHealthSources$Keys
pub struct PlatformHealthSources_Keys(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PlatformHealthSources_Keys with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PlatformHealthSources_Keys with fn from_jobject(
  obj,
) {
  PlatformHealthSources_Keys(obj)
}

///|
pub impl @JniRuntime.JavaObject for PlatformHealthSources_Keys with fn static_class_name() {
  Some(b"androidx/wear/protolayout/expression/PlatformHealthSources$Keys")
}

///|
pub impl Eq for PlatformHealthSources_Keys with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PlatformHealthSources_Keys with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PlatformHealthSources_Keys with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PlatformHealthSources_Keys with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PlatformHealthSources_Keys with Eq::{equal, not_equal}

///|
pub extend PlatformHealthSources_Keys with Hash::{hash_combine, hash}

///|
pub extend PlatformHealthSources_Keys with Show::{output, to_string}

///|
pub impl @debug.Debug for PlatformHealthSources_Keys with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PlatformHealthSources_Keys",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PlatformHealthSources_Keys with @debug.Debug::{to_repr}

///|
pub(open) trait IsPlatformHealthSources_Keys {
  fn as_platform_health_sources_keys(Self) -> PlatformHealthSources_Keys
}

///|
pub impl IsPlatformHealthSources_Keys for PlatformHealthSources_Keys with fn as_platform_health_sources_keys(
  self,
) {
  self
}

///|
pub extend PlatformHealthSources_Keys with IsPlatformHealthSources_Keys::{
  as_platform_health_sources_keys,
}

///|
pub impl @JavaLang.IsObject for PlatformHealthSources_Keys with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PlatformHealthSources_Keys with @JavaLang.IsObject::{as_object}

///|
let f_platform_health_sources_keys__daily_calories : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/protolayout/expression/PlatformHealthSources$Keys", b"DAILY_CALORIES",
  b"Landroidx/wear/protolayout/expression/PlatformDataKey;", true,
)

///|
/// signature: Landroidx/wear/protolayout/expression/PlatformDataKey<Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/PlatformHealthSources.Keys#DAILY_CALORIES>
pub fn PlatformHealthSources_Keys::get_daily_calories() -> PlatformDataKey[
  @JniRuntime.JObject,
] {
  match f_platform_health_sources_keys__daily_calories.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      PlatformDataKey::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PlatformDataKey::from_jobject(obj)
  }
}

///|
let f_platform_health_sources_keys__daily_distance_meters : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/protolayout/expression/PlatformHealthSources$Keys", b"DAILY_DISTANCE_METERS",
  b"Landroidx/wear/protolayout/expression/PlatformDataKey;", true,
)

///|
/// signature: Landroidx/wear/protolayout/expression/PlatformDataKey<Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/PlatformHealthSources.Keys#DAILY_DISTANCE_METERS>
pub fn PlatformHealthSources_Keys::get_daily_distance_meters() -> PlatformDataKey[
  @JniRuntime.JObject,
] {
  match f_platform_health_sources_keys__daily_distance_meters.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      PlatformDataKey::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PlatformDataKey::from_jobject(obj)
  }
}

///|
let f_platform_health_sources_keys__daily_floors : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/protolayout/expression/PlatformHealthSources$Keys", b"DAILY_FLOORS",
  b"Landroidx/wear/protolayout/expression/PlatformDataKey;", true,
)

///|
/// signature: Landroidx/wear/protolayout/expression/PlatformDataKey<Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/PlatformHealthSources.Keys#DAILY_FLOORS>
pub fn PlatformHealthSources_Keys::get_daily_floors() -> PlatformDataKey[
  @JniRuntime.JObject,
] {
  match f_platform_health_sources_keys__daily_floors.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      PlatformDataKey::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PlatformDataKey::from_jobject(obj)
  }
}

///|
let f_platform_health_sources_keys__daily_steps : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/protolayout/expression/PlatformHealthSources$Keys", b"DAILY_STEPS",
  b"Landroidx/wear/protolayout/expression/PlatformDataKey;", true,
)

///|
/// signature: Landroidx/wear/protolayout/expression/PlatformDataKey<Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/PlatformHealthSources.Keys#DAILY_STEPS>
pub fn PlatformHealthSources_Keys::get_daily_steps() -> PlatformDataKey[
  @JniRuntime.JObject,
] {
  match f_platform_health_sources_keys__daily_steps.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      PlatformDataKey::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PlatformDataKey::from_jobject(obj)
  }
}

///|
let f_platform_health_sources_keys__heart_rate_accuracy : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/protolayout/expression/PlatformHealthSources$Keys", b"HEART_RATE_ACCURACY",
  b"Landroidx/wear/protolayout/expression/PlatformDataKey;", true,
)

///|
/// signature: Landroidx/wear/protolayout/expression/PlatformDataKey<Landroidx/wear/protolayout/expression/PlatformHealthSources$DynamicHeartRateAccuracy;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/PlatformHealthSources.Keys#HEART_RATE_ACCURACY>
pub fn PlatformHealthSources_Keys::get_heart_rate_accuracy() -> PlatformDataKey[
  @JniRuntime.JObject,
] {
  match f_platform_health_sources_keys__heart_rate_accuracy.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      PlatformDataKey::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PlatformDataKey::from_jobject(obj)
  }
}

///|
let f_platform_health_sources_keys__heart_rate_bpm : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/protolayout/expression/PlatformHealthSources$Keys", b"HEART_RATE_BPM",
  b"Landroidx/wear/protolayout/expression/PlatformDataKey;", true,
)

///|
/// signature: Landroidx/wear/protolayout/expression/PlatformDataKey<Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/PlatformHealthSources.Keys#HEART_RATE_BPM>
pub fn PlatformHealthSources_Keys::get_heart_rate_bpm() -> PlatformDataKey[
  @JniRuntime.JObject,
] {
  match f_platform_health_sources_keys__heart_rate_bpm.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      PlatformDataKey::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PlatformDataKey::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] PlatformHealthSources_Keys::cast(
  obj : T,
) -> PlatformHealthSources_Keys? {
  @JniRuntime.cast(obj.as_jobject())
}
