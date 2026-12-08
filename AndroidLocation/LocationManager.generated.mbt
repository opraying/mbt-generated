///|
/// Docs: <https://developer.android.com/reference/android/location/LocationManager>
/// java: android.location.LocationManager
pub struct LocationManager(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LocationManager with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LocationManager with fn from_jobject(obj) {
  LocationManager(obj)
}

///|
pub impl @JniRuntime.JavaObject for LocationManager with fn static_class_name() {
  Some(b"android/location/LocationManager")
}

///|
pub impl Eq for LocationManager with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LocationManager with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LocationManager with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LocationManager with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LocationManager with Eq::{equal, not_equal}

///|
pub extend LocationManager with Hash::{hash_combine, hash}

///|
pub extend LocationManager with Show::{output, to_string}

///|
pub impl @debug.Debug for LocationManager with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LocationManager",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LocationManager with @debug.Debug::{to_repr}

///|
pub(open) trait IsLocationManager {
  fn as_location_manager(Self) -> LocationManager
}

///|
pub impl IsLocationManager for LocationManager with fn as_location_manager(self) {
  self
}

///|
pub extend LocationManager with IsLocationManager::{as_location_manager}

///|
pub impl @JavaLang.IsObject for LocationManager with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LocationManager with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/location/LocationManager#ACTION_GNSS_CAPABILITIES_CHANGED>
pub const LocationManager_ACTION_GNSS_CAPABILITIES_CHANGED : String = "android.location.action.GNSS_CAPABILITIES_CHANGED"

///|
/// Docs: <https://developer.android.com/reference/android/location/LocationManager#EXTRA_GNSS_CAPABILITIES>
pub const LocationManager_EXTRA_GNSS_CAPABILITIES : String = "android.location.extra.GNSS_CAPABILITIES"

///|
/// Docs: <https://developer.android.com/reference/android/location/LocationManager#EXTRA_LOCATION_ENABLED>
pub const LocationManager_EXTRA_LOCATION_ENABLED : String = "android.location.extra.LOCATION_ENABLED"

///|
/// Docs: <https://developer.android.com/reference/android/location/LocationManager#EXTRA_PROVIDER_ENABLED>
pub const LocationManager_EXTRA_PROVIDER_ENABLED : String = "android.location.extra.PROVIDER_ENABLED"

///|
/// Docs: <https://developer.android.com/reference/android/location/LocationManager#EXTRA_PROVIDER_NAME>
pub const LocationManager_EXTRA_PROVIDER_NAME : String = "android.location.extra.PROVIDER_NAME"

///|
/// Docs: <https://developer.android.com/reference/android/location/LocationManager#FUSED_PROVIDER>
pub const LocationManager_FUSED_PROVIDER : String = "fused"

///|
/// Docs: <https://developer.android.com/reference/android/location/LocationManager#GPS_PROVIDER>
pub const LocationManager_GPS_PROVIDER : String = "gps"

///|
/// Docs: <https://developer.android.com/reference/android/location/LocationManager#KEY_FLUSH_COMPLETE>
pub const LocationManager_KEY_FLUSH_COMPLETE : String = "flushComplete"

///|
/// Docs: <https://developer.android.com/reference/android/location/LocationManager#KEY_LOCATIONS>
pub const LocationManager_KEY_LOCATIONS : String = "locations"

///|
/// Docs: <https://developer.android.com/reference/android/location/LocationManager#KEY_LOCATION_CHANGED>
pub const LocationManager_KEY_LOCATION_CHANGED : String = "location"

///|
/// Docs: <https://developer.android.com/reference/android/location/LocationManager#KEY_PROVIDER_ENABLED>
pub const LocationManager_KEY_PROVIDER_ENABLED : String = "providerEnabled"

///|
/// Docs: <https://developer.android.com/reference/android/location/LocationManager#KEY_PROXIMITY_ENTERING>
pub const LocationManager_KEY_PROXIMITY_ENTERING : String = "entering"

///|
/// Docs: <https://developer.android.com/reference/android/location/LocationManager#KEY_STATUS_CHANGED>
pub const LocationManager_KEY_STATUS_CHANGED : String = "status"

///|
/// Docs: <https://developer.android.com/reference/android/location/LocationManager#MODE_CHANGED_ACTION>
pub const LocationManager_MODE_CHANGED_ACTION : String = "android.location.MODE_CHANGED"

///|
/// Docs: <https://developer.android.com/reference/android/location/LocationManager#NETWORK_PROVIDER>
pub const LocationManager_NETWORK_PROVIDER : String = "network"

///|
/// Docs: <https://developer.android.com/reference/android/location/LocationManager#PASSIVE_PROVIDER>
pub const LocationManager_PASSIVE_PROVIDER : String = "passive"

///|
/// Docs: <https://developer.android.com/reference/android/location/LocationManager#PROVIDERS_CHANGED_ACTION>
pub const LocationManager_PROVIDERS_CHANGED_ACTION : String = "android.location.PROVIDERS_CHANGED"

///|
let m_location_manager__add_gps_status_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationManager", b"addGpsStatusListener", b"(Landroid/location/GpsStatus$Listener;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/LocationManager#addGpsStatusListener(android.location.GpsStatus.Listener)>
pub fn[T : IsGpsStatus_Listener] LocationManager::add_gps_status_listener(
  self : LocationManager,
  listener : T,
) -> Bool {
  let value = m_location_manager__add_gps_status_listener.invoke_bool_obj(
    self.0,
    listener.as_gps_status_listener().as_jobject(),
  )
  value
}

///|
let m_location_manager__add_nmea_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationManager", b"addNmeaListener", b"(Landroid/location/GpsStatus$NmeaListener;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/LocationManager#addNmeaListener(android.location.GpsStatus.NmeaListener)>
pub fn[T : IsGpsStatus_NmeaListener] LocationManager::add_nmea_listener(
  self : LocationManager,
  listener : T,
) -> Bool {
  let value = m_location_manager__add_nmea_listener.invoke_bool_obj(
    self.0,
    listener.as_gps_status_nmea_listener().as_jobject(),
  )
  value
}

///|
let m_location_manager__add_nmea_listener_executor_on_nmea_message_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationManager", b"addNmeaListener", b"(Ljava/util/concurrent/Executor;Landroid/location/OnNmeaMessageListener;)Z",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/LocationManager#addNmeaListener(java.util.concurrent.Executor,%20android.location.OnNmeaMessageListener)>
pub fn[T0 : @JavaUtilConcurrent.IsExecutor, T1 : IsOnNmeaMessageListener] LocationManager::add_nmea_listener_executor_on_nmea_message_listener(
  self : LocationManager,
  executor : T0,
  listener : T1,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_location_manager__add_nmea_listener_executor_on_nmea_message_listener.borrow_args(
    2,
  )
  let held0 = executor.as_executor().as_jobject()
  args.set_obj(0, held0)
  let held1 = listener.as_on_nmea_message_listener().as_jobject()
  args.set_obj(1, held1)
  let value = m_location_manager__add_nmea_listener_executor_on_nmea_message_listener.invoke_bool(
    self.0,
    args,
  )
  m_location_manager__add_nmea_listener_executor_on_nmea_message_listener.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn LocationManager::add_nmea_listener_executor_on_nmea_message_listener_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_location_manager__add_nmea_listener_on_nmea_message_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationManager", b"addNmeaListener", b"(Landroid/location/OnNmeaMessageListener;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/LocationManager#addNmeaListener(android.location.OnNmeaMessageListener)>
pub fn[T : IsOnNmeaMessageListener] LocationManager::add_nmea_listener_on_nmea_message_listener(
  self : LocationManager,
  listener : T,
) -> Bool {
  let value = m_location_manager__add_nmea_listener_on_nmea_message_listener.invoke_bool_obj(
    self.0,
    listener.as_on_nmea_message_listener().as_jobject(),
  )
  value
}

///|
let m_location_manager__add_nmea_listener_on_nmea_message_listener_handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationManager", b"addNmeaListener", b"(Landroid/location/OnNmeaMessageListener;Landroid/os/Handler;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/LocationManager#addNmeaListener(android.location.OnNmeaMessageListener,%20android.os.Handler)>
pub fn[T0 : IsOnNmeaMessageListener, T1 : @AndroidOs.IsHandler] LocationManager::add_nmea_listener_on_nmea_message_listener_handler(
  self : LocationManager,
  listener : T0,
  handler : T1?,
) -> Bool {
  let args = m_location_manager__add_nmea_listener_on_nmea_message_listener_handler.borrow_args(
    2,
  )
  let held0 = listener.as_on_nmea_message_listener().as_jobject()
  args.set_obj(0, held0)
  let held1 = match handler {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_handler().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_location_manager__add_nmea_listener_on_nmea_message_listener_handler.invoke_bool(
    self.0,
    args,
  )
  m_location_manager__add_nmea_listener_on_nmea_message_listener_handler.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_location_manager__add_proximity_alert : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationManager", b"addProximityAlert", b"(DDFJLandroid/app/PendingIntent;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/LocationManager#addProximityAlert(double,%20double,%20float,%20long,%20android.app.PendingIntent)>
pub fn LocationManager::add_proximity_alert(
  self : LocationManager,
  latitude : Double,
  longitude : Double,
  radius : Float,
  expiration : Int64,
  pending_intent : @JniRuntime.JObject,
) -> Unit {
  let args = m_location_manager__add_proximity_alert.borrow_args(5)
  args.set_f64(0, latitude)
  args.set_f64(1, longitude)
  args.set_f32(2, radius)
  args.set_i64(3, expiration)
  let held4 = pending_intent.as_jobject()
  args.set_obj(4, held4)
  m_location_manager__add_proximity_alert.invoke_void(self.0, args)
  m_location_manager__add_proximity_alert.release_args()
  @JniRuntime.keepalive(held4)
}

///|
let m_location_manager__add_test_provider : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationManager", b"addTestProvider", b"(Ljava/lang/String;ZZZZZZZII)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/LocationManager#addTestProvider(java.lang.String,%20boolean,%20boolean,%20boolean,%20boolean,%20boolean,%20boolean,%20boolean,%20int,%20int)>
pub fn LocationManager::add_test_provider(
  self : LocationManager,
  provider : String,
  requires_network : Bool,
  requires_satellite : Bool,
  requires_cell : Bool,
  has_monetary_cost : Bool,
  supports_altitude : Bool,
  supports_speed : Bool,
  supports_bearing : Bool,
  power_usage : Int32,
  accuracy : Int32,
) -> Unit {
  let args = m_location_manager__add_test_provider.borrow_args(10)
  args.set_string(0, provider)
  args.set_bool(1, requires_network)
  args.set_bool(2, requires_satellite)
  args.set_bool(3, requires_cell)
  args.set_bool(4, has_monetary_cost)
  args.set_bool(5, supports_altitude)
  args.set_bool(6, supports_speed)
  args.set_bool(7, supports_bearing)
  args.set_i32(8, power_usage)
  args.set_i32(9, accuracy)
  m_location_manager__add_test_provider.invoke_void(self.0, args)
  args.drop_locals()
  m_location_manager__add_test_provider.release_args()
}

///|
let m_location_manager__add_test_provider_provider_properties : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationManager", b"addTestProvider", b"(Ljava/lang/String;Landroid/location/provider/ProviderProperties;)V",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/LocationManager#addTestProvider(java.lang.String,%20android.location.provider.ProviderProperties)>
pub fn[T : @AndroidLocationProvider.IsProviderProperties] LocationManager::add_test_provider_provider_properties(
  self : LocationManager,
  provider : String,
  properties : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_location_manager__add_test_provider_provider_properties.borrow_args(
    2,
  )
  args.set_string(0, provider)
  let held1 = properties.as_provider_properties().as_jobject()
  args.set_obj(1, held1)
  m_location_manager__add_test_provider_provider_properties.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_location_manager__add_test_provider_provider_properties.release_args()
  @JniRuntime.keepalive(held1)
}

///|
pub fn LocationManager::add_test_provider_provider_properties_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_location_manager__add_test_provider_provider_properties_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationManager", b"addTestProvider", b"(Ljava/lang/String;Landroid/location/provider/ProviderProperties;Ljava/util/Set;)V",
  false,
)

///|
/// signature: (Ljava/lang/String;Landroid/location/provider/ProviderProperties;Ljava/util/Set<Ljava/lang/String;>;)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/LocationManager#addTestProvider(java.lang.String,%20android.location.provider.ProviderProperties,%20java.util.Set)>
pub fn[T1 : @AndroidLocationProvider.IsProviderProperties, T2 : @JavaUtil.IsSet] LocationManager::add_test_provider_provider_properties_set(
  self : LocationManager,
  provider : String,
  properties : T1,
  extra_attribution_tags : T2,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_location_manager__add_test_provider_provider_properties_set.borrow_args(
    3,
  )
  args.set_string(0, provider)
  let held1 = properties.as_provider_properties().as_jobject()
  args.set_obj(1, held1)
  let held2 = extra_attribution_tags.as_set().as_jobject()
  args.set_obj(2, held2)
  m_location_manager__add_test_provider_provider_properties_set.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_location_manager__add_test_provider_provider_properties_set.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
pub fn LocationManager::add_test_provider_provider_properties_set_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_location_manager__all_providers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationManager", b"getAllProviders", b"()Ljava/util/List;",
  false,
)

///|
/// signature: ()Ljava/util/List<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/android/location/LocationManager#getAllProviders()>
pub fn LocationManager::all_providers(
  self : LocationManager,
) -> @JavaUtil.List[@JavaLang.JString] {
  let value = m_location_manager__all_providers.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_location_manager__clear_test_provider_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationManager", b"clearTestProviderEnabled", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/LocationManager#clearTestProviderEnabled(java.lang.String)>
pub fn LocationManager::clear_test_provider_enabled(
  self : LocationManager,
  provider : String,
) -> Unit {
  let args = m_location_manager__clear_test_provider_enabled.borrow_args(1)
  args.set_string(0, provider)
  m_location_manager__clear_test_provider_enabled.invoke_void(self.0, args)
  args.drop_locals()
  m_location_manager__clear_test_provider_enabled.release_args()
}

///|
let m_location_manager__clear_test_provider_location : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationManager", b"clearTestProviderLocation", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/LocationManager#clearTestProviderLocation(java.lang.String)>
pub fn LocationManager::clear_test_provider_location(
  self : LocationManager,
  provider : String,
) -> Unit {
  let args = m_location_manager__clear_test_provider_location.borrow_args(1)
  args.set_string(0, provider)
  m_location_manager__clear_test_provider_location.invoke_void(self.0, args)
  args.drop_locals()
  m_location_manager__clear_test_provider_location.release_args()
}

///|
let m_location_manager__clear_test_provider_status : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationManager", b"clearTestProviderStatus", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/LocationManager#clearTestProviderStatus(java.lang.String)>
pub fn LocationManager::clear_test_provider_status(
  self : LocationManager,
  provider : String,
) -> Unit {
  let args = m_location_manager__clear_test_provider_status.borrow_args(1)
  args.set_string(0, provider)
  m_location_manager__clear_test_provider_status.invoke_void(self.0, args)
  args.drop_locals()
  m_location_manager__clear_test_provider_status.release_args()
}

///|
let m_location_manager__get_best_provider : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationManager", b"getBestProvider", b"(Landroid/location/Criteria;Z)Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/LocationManager#getBestProvider(android.location.Criteria,%20boolean)>
pub fn[T : IsCriteria] LocationManager::get_best_provider(
  self : LocationManager,
  criteria : T,
  enabled_only : Bool,
) -> String? {
  let args = m_location_manager__get_best_provider.borrow_args(2)
  let held0 = criteria.as_criteria().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, enabled_only)
  let value = m_location_manager__get_best_provider.invoke_string(self.0, args)
  m_location_manager__get_best_provider.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_location_manager__get_current_location : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationManager", b"getCurrentLocation", b"(Ljava/lang/String;Landroid/os/CancellationSignal;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V",
  false,
)

///|
/// signature: (Ljava/lang/String;Landroid/os/CancellationSignal;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer<Landroid/location/Location;>;)V
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/LocationManager#getCurrentLocation(java.lang.String,%20android.os.CancellationSignal,%20java.util.concurrent.Executor,%20java.util.function.Consumer)>
pub fn[
  T1 : @AndroidOs.IsCancellationSignal,
  T2 : @JavaUtilConcurrent.IsExecutor,
  T3 : @JavaUtilFunction.IsConsumer,
] LocationManager::get_current_location(
  self : LocationManager,
  provider : String,
  cancellation_signal : T1?,
  executor : T2,
  consumer : T3,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_location_manager__get_current_location.borrow_args(4)
  args.set_string(0, provider)
  let held1 = match cancellation_signal {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_cancellation_signal().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = executor.as_executor().as_jobject()
  args.set_obj(2, held2)
  let held3 = consumer.as_consumer().as_jobject()
  args.set_obj(3, held3)
  m_location_manager__get_current_location.invoke_void(self.0, args)
  args.drop_locals()
  m_location_manager__get_current_location.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
}

///|
pub fn LocationManager::get_current_location_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_location_manager__get_current_location_location_request_cancellation_signal_executor_consumer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationManager", b"getCurrentLocation", b"(Ljava/lang/String;Landroid/location/LocationRequest;Landroid/os/CancellationSignal;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V",
  false,
)

///|
/// signature: (Ljava/lang/String;Landroid/location/LocationRequest;Landroid/os/CancellationSignal;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer<Landroid/location/Location;>;)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/LocationManager#getCurrentLocation(java.lang.String,%20android.location.LocationRequest,%20android.os.CancellationSignal,%20java.util.concurrent.Executor,%20java.util.function.Consumer)>
pub fn[
  T1 : IsLocationRequest,
  T2 : @AndroidOs.IsCancellationSignal,
  T3 : @JavaUtilConcurrent.IsExecutor,
  T4 : @JavaUtilFunction.IsConsumer,
] LocationManager::get_current_location_location_request_cancellation_signal_executor_consumer(
  self : LocationManager,
  provider : String,
  location_request : T1,
  cancellation_signal : T2?,
  executor : T3,
  consumer : T4,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_location_manager__get_current_location_location_request_cancellation_signal_executor_consumer.borrow_args(
    5,
  )
  args.set_string(0, provider)
  let held1 = location_request.as_location_request().as_jobject()
  args.set_obj(1, held1)
  let held2 = match cancellation_signal {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_cancellation_signal().as_jobject()
  }
  args.set_obj(2, held2)
  let held3 = executor.as_executor().as_jobject()
  args.set_obj(3, held3)
  let held4 = consumer.as_consumer().as_jobject()
  args.set_obj(4, held4)
  m_location_manager__get_current_location_location_request_cancellation_signal_executor_consumer.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_location_manager__get_current_location_location_request_cancellation_signal_executor_consumer.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
}

///|
pub fn LocationManager::get_current_location_location_request_cancellation_signal_executor_consumer_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_location_manager__get_gps_status : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationManager", b"getGpsStatus", b"(Landroid/location/GpsStatus;)Landroid/location/GpsStatus;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/LocationManager#getGpsStatus(android.location.GpsStatus)>
pub fn[T : IsGpsStatus] LocationManager::get_gps_status(
  self : LocationManager,
  status : T?,
) -> GpsStatus? {
  let held0 = match status {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_gps_status().as_jobject()
  }
  let value = m_location_manager__get_gps_status.invoke_obj_obj(self.0, held0)
  match value {
    None => None
    Some(obj) => Some(GpsStatus::from_jobject(obj))
  }
}

///|
let m_location_manager__get_last_known_location : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationManager", b"getLastKnownLocation", b"(Ljava/lang/String;)Landroid/location/Location;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/LocationManager#getLastKnownLocation(java.lang.String)>
pub fn LocationManager::get_last_known_location(
  self : LocationManager,
  provider : String,
) -> Location? {
  let args = m_location_manager__get_last_known_location.borrow_args(1)
  args.set_string(0, provider)
  let value = m_location_manager__get_last_known_location.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_location_manager__get_last_known_location.release_args()
  match value {
    None => None
    Some(obj) => Some(Location::from_jobject(obj))
  }
}

///|
let m_location_manager__get_provider : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationManager", b"getProvider", b"(Ljava/lang/String;)Landroid/location/LocationProvider;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/LocationManager#getProvider(java.lang.String)>
pub fn LocationManager::get_provider(
  self : LocationManager,
  provider : String,
) -> LocationProvider? {
  let args = m_location_manager__get_provider.borrow_args(1)
  args.set_string(0, provider)
  let value = m_location_manager__get_provider.invoke_obj(self.0, args)
  args.drop_locals()
  m_location_manager__get_provider.release_args()
  match value {
    None => None
    Some(obj) => Some(LocationProvider::from_jobject(obj))
  }
}

///|
let m_location_manager__get_provider_properties : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationManager", b"getProviderProperties", b"(Ljava/lang/String;)Landroid/location/provider/ProviderProperties;",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/LocationManager#getProviderProperties(java.lang.String)>
pub fn LocationManager::get_provider_properties(
  self : LocationManager,
  provider : String,
) -> @AndroidLocationProvider.ProviderProperties? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_location_manager__get_provider_properties.borrow_args(1)
  args.set_string(0, provider)
  let value = m_location_manager__get_provider_properties.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_location_manager__get_provider_properties.release_args()
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidLocationProvider.ProviderProperties::from_jobject(obj))
  }
}

///|
pub fn LocationManager::get_provider_properties_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_location_manager__get_providers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationManager", b"getProviders", b"(Z)Ljava/util/List;", false,
)

///|
/// signature: (Z)Ljava/util/List<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/android/location/LocationManager#getProviders(boolean)>
pub fn LocationManager::get_providers(
  self : LocationManager,
  enabled_only : Bool,
) -> @JavaUtil.List[@JavaLang.JString] {
  let args = m_location_manager__get_providers.borrow_args(1)
  args.set_bool(0, enabled_only)
  let value = m_location_manager__get_providers.invoke_obj(self.0, args)
  m_location_manager__get_providers.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_location_manager__get_providers_criteria_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationManager", b"getProviders", b"(Landroid/location/Criteria;Z)Ljava/util/List;",
  false,
)

///|
/// signature: (Landroid/location/Criteria;Z)Ljava/util/List<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/android/location/LocationManager#getProviders(android.location.Criteria,%20boolean)>
pub fn[T : IsCriteria] LocationManager::get_providers_criteria_bool(
  self : LocationManager,
  criteria : T,
  enabled_only : Bool,
) -> @JavaUtil.List[@JavaLang.JString] {
  let args = m_location_manager__get_providers_criteria_bool.borrow_args(2)
  let held0 = criteria.as_criteria().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, enabled_only)
  let value = m_location_manager__get_providers_criteria_bool.invoke_obj(
    self.0,
    args,
  )
  m_location_manager__get_providers_criteria_bool.release_args()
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
let m_location_manager__gnss_antenna_infos : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationManager", b"getGnssAntennaInfos", b"()Ljava/util/List;",
  false,
)

///|
/// signature: ()Ljava/util/List<Landroid/location/GnssAntennaInfo;>;
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/LocationManager#getGnssAntennaInfos()>
pub fn LocationManager::gnss_antenna_infos(
  self : LocationManager,
) -> @JavaUtil.List[GnssAntennaInfo]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_location_manager__gnss_antenna_infos.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
pub fn LocationManager::gnss_antenna_infos_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_location_manager__gnss_capabilities : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationManager", b"getGnssCapabilities", b"()Landroid/location/GnssCapabilities;",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/LocationManager#getGnssCapabilities()>
pub fn LocationManager::gnss_capabilities(
  self : LocationManager,
) -> GnssCapabilities raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_location_manager__gnss_capabilities.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      GnssCapabilities::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => GnssCapabilities::from_jobject(obj)
  }
}

///|
pub fn LocationManager::gnss_capabilities_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_location_manager__gnss_hardware_model_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationManager", b"getGnssHardwareModelName", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/LocationManager#getGnssHardwareModelName()>
pub fn LocationManager::gnss_hardware_model_name(
  self : LocationManager,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_location_manager__gnss_hardware_model_name.invoke_string_0(
    self.0,
  )
  value
}

///|
pub fn LocationManager::gnss_hardware_model_name_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_location_manager__gnss_year_of_hardware : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationManager", b"getGnssYearOfHardware", b"()I", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/LocationManager#getGnssYearOfHardware()>
pub fn LocationManager::gnss_year_of_hardware(
  self : LocationManager,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_location_manager__gnss_year_of_hardware.invoke_i32_0(self.0)
  value
}

///|
pub fn LocationManager::gnss_year_of_hardware_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_location_manager__has_provider : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationManager", b"hasProvider", b"(Ljava/lang/String;)Z",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/LocationManager#hasProvider(java.lang.String)>
pub fn LocationManager::has_provider(
  self : LocationManager,
  provider : String,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_location_manager__has_provider.borrow_args(1)
  args.set_string(0, provider)
  let value = m_location_manager__has_provider.invoke_bool(self.0, args)
  args.drop_locals()
  m_location_manager__has_provider.release_args()
  value
}

///|
pub fn LocationManager::has_provider_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_location_manager__is_location_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationManager", b"isLocationEnabled", b"()Z", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/LocationManager#isLocationEnabled()>
pub fn LocationManager::is_location_enabled(
  self : LocationManager,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_location_manager__is_location_enabled.invoke_bool_0(self.0)
  value
}

///|
pub fn LocationManager::is_location_enabled_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_location_manager__is_provider_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationManager", b"isProviderEnabled", b"(Ljava/lang/String;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/LocationManager#isProviderEnabled(java.lang.String)>
pub fn LocationManager::is_provider_enabled(
  self : LocationManager,
  provider : String,
) -> Bool {
  let args = m_location_manager__is_provider_enabled.borrow_args(1)
  args.set_string(0, provider)
  let value = m_location_manager__is_provider_enabled.invoke_bool(self.0, args)
  args.drop_locals()
  m_location_manager__is_provider_enabled.release_args()
  value
}

///|
let m_location_manager__register_antenna_info_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationManager", b"registerAntennaInfoListener", b"(Ljava/util/concurrent/Executor;Landroid/location/GnssAntennaInfo$Listener;)Z",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/LocationManager#registerAntennaInfoListener(java.util.concurrent.Executor,%20android.location.GnssAntennaInfo.Listener)>
pub fn[T0 : @JavaUtilConcurrent.IsExecutor, T1 : IsGnssAntennaInfo_Listener] LocationManager::register_antenna_info_listener(
  self : LocationManager,
  executor : T0,
  listener : T1,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_location_manager__register_antenna_info_listener.borrow_args(2)
  let held0 = executor.as_executor().as_jobject()
  args.set_obj(0, held0)
  let held1 = listener.as_gnss_antenna_info_listener().as_jobject()
  args.set_obj(1, held1)
  let value = m_location_manager__register_antenna_info_listener.invoke_bool(
    self.0,
    args,
  )
  m_location_manager__register_antenna_info_listener.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn LocationManager::register_antenna_info_listener_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_location_manager__register_gnss_measurements_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationManager", b"registerGnssMeasurementsCallback", b"(Landroid/location/GnssMeasurementsEvent$Callback;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/LocationManager#registerGnssMeasurementsCallback(android.location.GnssMeasurementsEvent.Callback)>
pub fn[T : IsGnssMeasurementsEvent_Callback] LocationManager::register_gnss_measurements_callback(
  self : LocationManager,
  callback : T,
) -> Bool {
  let value = m_location_manager__register_gnss_measurements_callback.invoke_bool_obj(
    self.0,
    callback.as_gnss_measurements_event_callback().as_jobject(),
  )
  value
}

///|
let m_location_manager__register_gnss_measurements_callback_executor_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationManager", b"registerGnssMeasurementsCallback", b"(Ljava/util/concurrent/Executor;Landroid/location/GnssMeasurementsEvent$Callback;)Z",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/LocationManager#registerGnssMeasurementsCallback(java.util.concurrent.Executor,%20android.location.GnssMeasurementsEvent.Callback)>
pub fn[
  T0 : @JavaUtilConcurrent.IsExecutor,
  T1 : IsGnssMeasurementsEvent_Callback,
] LocationManager::register_gnss_measurements_callback_executor_callback(
  self : LocationManager,
  executor : T0,
  callback : T1,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_location_manager__register_gnss_measurements_callback_executor_callback.borrow_args(
    2,
  )
  let held0 = executor.as_executor().as_jobject()
  args.set_obj(0, held0)
  let held1 = callback.as_gnss_measurements_event_callback().as_jobject()
  args.set_obj(1, held1)
  let value = m_location_manager__register_gnss_measurements_callback_executor_callback.invoke_bool(
    self.0,
    args,
  )
  m_location_manager__register_gnss_measurements_callback_executor_callback.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn LocationManager::register_gnss_measurements_callback_executor_callback_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_location_manager__register_gnss_measurements_callback_gnss_measurement_request_executor_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationManager", b"registerGnssMeasurementsCallback", b"(Landroid/location/GnssMeasurementRequest;Ljava/util/concurrent/Executor;Landroid/location/GnssMeasurementsEvent$Callback;)Z",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/LocationManager#registerGnssMeasurementsCallback(android.location.GnssMeasurementRequest,%20java.util.concurrent.Executor,%20android.location.GnssMeasurementsEvent.Callback)>
pub fn[
  T0 : IsGnssMeasurementRequest,
  T1 : @JavaUtilConcurrent.IsExecutor,
  T2 : IsGnssMeasurementsEvent_Callback,
] LocationManager::register_gnss_measurements_callback_gnss_measurement_request_executor_callback(
  self : LocationManager,
  request : T0,
  executor : T1,
  callback : T2,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_location_manager__register_gnss_measurements_callback_gnss_measurement_request_executor_callback.borrow_args(
    3,
  )
  let held0 = request.as_gnss_measurement_request().as_jobject()
  args.set_obj(0, held0)
  let held1 = executor.as_executor().as_jobject()
  args.set_obj(1, held1)
  let held2 = callback.as_gnss_measurements_event_callback().as_jobject()
  args.set_obj(2, held2)
  let value = m_location_manager__register_gnss_measurements_callback_gnss_measurement_request_executor_callback.invoke_bool(
    self.0,
    args,
  )
  m_location_manager__register_gnss_measurements_callback_gnss_measurement_request_executor_callback.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
pub fn LocationManager::register_gnss_measurements_callback_gnss_measurement_request_executor_callback_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_location_manager__register_gnss_measurements_callback_handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationManager", b"registerGnssMeasurementsCallback", b"(Landroid/location/GnssMeasurementsEvent$Callback;Landroid/os/Handler;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/LocationManager#registerGnssMeasurementsCallback(android.location.GnssMeasurementsEvent.Callback,%20android.os.Handler)>
pub fn[T0 : IsGnssMeasurementsEvent_Callback, T1 : @AndroidOs.IsHandler] LocationManager::register_gnss_measurements_callback_handler(
  self : LocationManager,
  callback : T0,
  handler : T1?,
) -> Bool {
  let args = m_location_manager__register_gnss_measurements_callback_handler.borrow_args(
    2,
  )
  let held0 = callback.as_gnss_measurements_event_callback().as_jobject()
  args.set_obj(0, held0)
  let held1 = match handler {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_handler().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_location_manager__register_gnss_measurements_callback_handler.invoke_bool(
    self.0,
    args,
  )
  m_location_manager__register_gnss_measurements_callback_handler.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_location_manager__register_gnss_navigation_message_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationManager", b"registerGnssNavigationMessageCallback",
  b"(Landroid/location/GnssNavigationMessage$Callback;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/LocationManager#registerGnssNavigationMessageCallback(android.location.GnssNavigationMessage.Callback)>
pub fn[T : IsGnssNavigationMessage_Callback] LocationManager::register_gnss_navigation_message_callback(
  self : LocationManager,
  callback : T,
) -> Bool {
  let value = m_location_manager__register_gnss_navigation_message_callback.invoke_bool_obj(
    self.0,
    callback.as_gnss_navigation_message_callback().as_jobject(),
  )
  value
}

///|
let m_location_manager__register_gnss_navigation_message_callback_executor_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationManager", b"registerGnssNavigationMessageCallback",
  b"(Ljava/util/concurrent/Executor;Landroid/location/GnssNavigationMessage$Callback;)Z",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/LocationManager#registerGnssNavigationMessageCallback(java.util.concurrent.Executor,%20android.location.GnssNavigationMessage.Callback)>
pub fn[
  T0 : @JavaUtilConcurrent.IsExecutor,
  T1 : IsGnssNavigationMessage_Callback,
] LocationManager::register_gnss_navigation_message_callback_executor_callback(
  self : LocationManager,
  executor : T0,
  callback : T1,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_location_manager__register_gnss_navigation_message_callback_executor_callback.borrow_args(
    2,
  )
  let held0 = executor.as_executor().as_jobject()
  args.set_obj(0, held0)
  let held1 = callback.as_gnss_navigation_message_callback().as_jobject()
  args.set_obj(1, held1)
  let value = m_location_manager__register_gnss_navigation_message_callback_executor_callback.invoke_bool(
    self.0,
    args,
  )
  m_location_manager__register_gnss_navigation_message_callback_executor_callback.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn LocationManager::register_gnss_navigation_message_callback_executor_callback_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_location_manager__register_gnss_navigation_message_callback_handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationManager", b"registerGnssNavigationMessageCallback",
  b"(Landroid/location/GnssNavigationMessage$Callback;Landroid/os/Handler;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/LocationManager#registerGnssNavigationMessageCallback(android.location.GnssNavigationMessage.Callback,%20android.os.Handler)>
pub fn[T0 : IsGnssNavigationMessage_Callback, T1 : @AndroidOs.IsHandler] LocationManager::register_gnss_navigation_message_callback_handler(
  self : LocationManager,
  callback : T0,
  handler : T1?,
) -> Bool {
  let args = m_location_manager__register_gnss_navigation_message_callback_handler.borrow_args(
    2,
  )
  let held0 = callback.as_gnss_navigation_message_callback().as_jobject()
  args.set_obj(0, held0)
  let held1 = match handler {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_handler().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_location_manager__register_gnss_navigation_message_callback_handler.invoke_bool(
    self.0,
    args,
  )
  m_location_manager__register_gnss_navigation_message_callback_handler.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_location_manager__register_gnss_status_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationManager", b"registerGnssStatusCallback", b"(Landroid/location/GnssStatus$Callback;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/LocationManager#registerGnssStatusCallback(android.location.GnssStatus.Callback)>
pub fn[T : IsGnssStatus_Callback] LocationManager::register_gnss_status_callback(
  self : LocationManager,
  callback : T,
) -> Bool {
  let value = m_location_manager__register_gnss_status_callback.invoke_bool_obj(
    self.0,
    callback.as_gnss_status_callback().as_jobject(),
  )
  value
}

///|
let m_location_manager__register_gnss_status_callback_executor_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationManager", b"registerGnssStatusCallback", b"(Ljava/util/concurrent/Executor;Landroid/location/GnssStatus$Callback;)Z",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/LocationManager#registerGnssStatusCallback(java.util.concurrent.Executor,%20android.location.GnssStatus.Callback)>
pub fn[T0 : @JavaUtilConcurrent.IsExecutor, T1 : IsGnssStatus_Callback] LocationManager::register_gnss_status_callback_executor_callback(
  self : LocationManager,
  executor : T0,
  callback : T1,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_location_manager__register_gnss_status_callback_executor_callback.borrow_args(
    2,
  )
  let held0 = executor.as_executor().as_jobject()
  args.set_obj(0, held0)
  let held1 = callback.as_gnss_status_callback().as_jobject()
  args.set_obj(1, held1)
  let value = m_location_manager__register_gnss_status_callback_executor_callback.invoke_bool(
    self.0,
    args,
  )
  m_location_manager__register_gnss_status_callback_executor_callback.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn LocationManager::register_gnss_status_callback_executor_callback_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_location_manager__register_gnss_status_callback_handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationManager", b"registerGnssStatusCallback", b"(Landroid/location/GnssStatus$Callback;Landroid/os/Handler;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/LocationManager#registerGnssStatusCallback(android.location.GnssStatus.Callback,%20android.os.Handler)>
pub fn[T0 : IsGnssStatus_Callback, T1 : @AndroidOs.IsHandler] LocationManager::register_gnss_status_callback_handler(
  self : LocationManager,
  callback : T0,
  handler : T1?,
) -> Bool {
  let args = m_location_manager__register_gnss_status_callback_handler.borrow_args(
    2,
  )
  let held0 = callback.as_gnss_status_callback().as_jobject()
  args.set_obj(0, held0)
  let held1 = match handler {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_handler().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_location_manager__register_gnss_status_callback_handler.invoke_bool(
    self.0,
    args,
  )
  m_location_manager__register_gnss_status_callback_handler.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_location_manager__remove_gps_status_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationManager", b"removeGpsStatusListener", b"(Landroid/location/GpsStatus$Listener;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/LocationManager#removeGpsStatusListener(android.location.GpsStatus.Listener)>
pub fn[T : IsGpsStatus_Listener] LocationManager::remove_gps_status_listener(
  self : LocationManager,
  listener : T,
) -> Unit {
  m_location_manager__remove_gps_status_listener.invoke_void_obj(
    self.0,
    listener.as_gps_status_listener().as_jobject(),
  )
}

///|
let m_location_manager__remove_nmea_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationManager", b"removeNmeaListener", b"(Landroid/location/GpsStatus$NmeaListener;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/LocationManager#removeNmeaListener(android.location.GpsStatus.NmeaListener)>
pub fn[T : IsGpsStatus_NmeaListener] LocationManager::remove_nmea_listener(
  self : LocationManager,
  listener : T,
) -> Unit {
  m_location_manager__remove_nmea_listener.invoke_void_obj(
    self.0,
    listener.as_gps_status_nmea_listener().as_jobject(),
  )
}

///|
let m_location_manager__remove_nmea_listener_on_nmea_message_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationManager", b"removeNmeaListener", b"(Landroid/location/OnNmeaMessageListener;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/LocationManager#removeNmeaListener(android.location.OnNmeaMessageListener)>
pub fn[T : IsOnNmeaMessageListener] LocationManager::remove_nmea_listener_on_nmea_message_listener(
  self : LocationManager,
  listener : T,
) -> Unit {
  m_location_manager__remove_nmea_listener_on_nmea_message_listener.invoke_void_obj(
    self.0,
    listener.as_on_nmea_message_listener().as_jobject(),
  )
}

///|
let m_location_manager__remove_proximity_alert : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationManager", b"removeProximityAlert", b"(Landroid/app/PendingIntent;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/LocationManager#removeProximityAlert(android.app.PendingIntent)>
pub fn LocationManager::remove_proximity_alert(
  self : LocationManager,
  intent : @JniRuntime.JObject,
) -> Unit {
  m_location_manager__remove_proximity_alert.invoke_void_obj(
    self.0,
    intent.as_jobject(),
  )
}

///|
let m_location_manager__remove_test_provider : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationManager", b"removeTestProvider", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/LocationManager#removeTestProvider(java.lang.String)>
pub fn LocationManager::remove_test_provider(
  self : LocationManager,
  provider : String,
) -> Unit {
  let args = m_location_manager__remove_test_provider.borrow_args(1)
  args.set_string(0, provider)
  m_location_manager__remove_test_provider.invoke_void(self.0, args)
  args.drop_locals()
  m_location_manager__remove_test_provider.release_args()
}

///|
let m_location_manager__remove_updates : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationManager", b"removeUpdates", b"(Landroid/location/LocationListener;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/LocationManager#removeUpdates(android.location.LocationListener)>
pub fn[T : IsLocationListener] LocationManager::remove_updates(
  self : LocationManager,
  listener : T,
) -> Unit {
  m_location_manager__remove_updates.invoke_void_obj(
    self.0,
    listener.as_location_listener().as_jobject(),
  )
}

///|
let m_location_manager__remove_updates_pending_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationManager", b"removeUpdates", b"(Landroid/app/PendingIntent;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/LocationManager#removeUpdates(android.app.PendingIntent)>
pub fn LocationManager::remove_updates_pending_intent(
  self : LocationManager,
  pending_intent : @JniRuntime.JObject,
) -> Unit {
  m_location_manager__remove_updates_pending_intent.invoke_void_obj(
    self.0,
    pending_intent.as_jobject(),
  )
}

///|
let m_location_manager__request_flush : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationManager", b"requestFlush", b"(Ljava/lang/String;Landroid/app/PendingIntent;I)V",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/LocationManager#requestFlush(java.lang.String,%20android.app.PendingIntent,%20int)>
pub fn LocationManager::request_flush(
  self : LocationManager,
  provider : String,
  pending_intent : @JniRuntime.JObject,
  request_code : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_location_manager__request_flush.borrow_args(3)
  args.set_string(0, provider)
  let held1 = pending_intent.as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, request_code)
  m_location_manager__request_flush.invoke_void(self.0, args)
  args.drop_locals()
  m_location_manager__request_flush.release_args()
  @JniRuntime.keepalive(held1)
}

///|
pub fn LocationManager::request_flush_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_location_manager__request_flush_location_listener_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationManager", b"requestFlush", b"(Ljava/lang/String;Landroid/location/LocationListener;I)V",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/LocationManager#requestFlush(java.lang.String,%20android.location.LocationListener,%20int)>
pub fn[T : IsLocationListener] LocationManager::request_flush_location_listener_int(
  self : LocationManager,
  provider : String,
  listener : T,
  request_code : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_location_manager__request_flush_location_listener_int.borrow_args(
    3,
  )
  args.set_string(0, provider)
  let held1 = listener.as_location_listener().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, request_code)
  m_location_manager__request_flush_location_listener_int.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_location_manager__request_flush_location_listener_int.release_args()
  @JniRuntime.keepalive(held1)
}

///|
pub fn LocationManager::request_flush_location_listener_int_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_location_manager__request_location_updates : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationManager", b"requestLocationUpdates", b"(Ljava/lang/String;JFLandroid/location/LocationListener;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/LocationManager#requestLocationUpdates(java.lang.String,%20long,%20float,%20android.location.LocationListener)>
pub fn[T : IsLocationListener] LocationManager::request_location_updates(
  self : LocationManager,
  provider : String,
  min_time_ms : Int64,
  min_distance_m : Float,
  listener : T,
) -> Unit {
  let args = m_location_manager__request_location_updates.borrow_args(4)
  args.set_string(0, provider)
  args.set_i64(1, min_time_ms)
  args.set_f32(2, min_distance_m)
  let held3 = listener.as_location_listener().as_jobject()
  args.set_obj(3, held3)
  m_location_manager__request_location_updates.invoke_void(self.0, args)
  args.drop_locals()
  m_location_manager__request_location_updates.release_args()
  @JniRuntime.keepalive(held3)
}

///|
let m_location_manager__request_location_updates_executor_location_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationManager", b"requestLocationUpdates", b"(Ljava/lang/String;JFLjava/util/concurrent/Executor;Landroid/location/LocationListener;)V",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/LocationManager#requestLocationUpdates(java.lang.String,%20long,%20float,%20java.util.concurrent.Executor,%20android.location.LocationListener)>
pub fn[T3 : @JavaUtilConcurrent.IsExecutor, T4 : IsLocationListener] LocationManager::request_location_updates_executor_location_listener(
  self : LocationManager,
  provider : String,
  min_time_ms : Int64,
  min_distance_m : Float,
  executor : T3,
  listener : T4,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_location_manager__request_location_updates_executor_location_listener.borrow_args(
    5,
  )
  args.set_string(0, provider)
  args.set_i64(1, min_time_ms)
  args.set_f32(2, min_distance_m)
  let held3 = executor.as_executor().as_jobject()
  args.set_obj(3, held3)
  let held4 = listener.as_location_listener().as_jobject()
  args.set_obj(4, held4)
  m_location_manager__request_location_updates_executor_location_listener.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_location_manager__request_location_updates_executor_location_listener.release_args()
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
}

///|
pub fn LocationManager::request_location_updates_executor_location_listener_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_location_manager__request_location_updates_location_request_executor_location_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationManager", b"requestLocationUpdates", b"(Ljava/lang/String;Landroid/location/LocationRequest;Ljava/util/concurrent/Executor;Landroid/location/LocationListener;)V",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/LocationManager#requestLocationUpdates(java.lang.String,%20android.location.LocationRequest,%20java.util.concurrent.Executor,%20android.location.LocationListener)>
pub fn[
  T1 : IsLocationRequest,
  T2 : @JavaUtilConcurrent.IsExecutor,
  T3 : IsLocationListener,
] LocationManager::request_location_updates_location_request_executor_location_listener(
  self : LocationManager,
  provider : String,
  location_request : T1,
  executor : T2,
  listener : T3,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_location_manager__request_location_updates_location_request_executor_location_listener.borrow_args(
    4,
  )
  args.set_string(0, provider)
  let held1 = location_request.as_location_request().as_jobject()
  args.set_obj(1, held1)
  let held2 = executor.as_executor().as_jobject()
  args.set_obj(2, held2)
  let held3 = listener.as_location_listener().as_jobject()
  args.set_obj(3, held3)
  m_location_manager__request_location_updates_location_request_executor_location_listener.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_location_manager__request_location_updates_location_request_executor_location_listener.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
}

///|
pub fn LocationManager::request_location_updates_location_request_executor_location_listener_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_location_manager__request_location_updates_location_request_pending_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationManager", b"requestLocationUpdates", b"(Ljava/lang/String;Landroid/location/LocationRequest;Landroid/app/PendingIntent;)V",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/LocationManager#requestLocationUpdates(java.lang.String,%20android.location.LocationRequest,%20android.app.PendingIntent)>
pub fn[T : IsLocationRequest] LocationManager::request_location_updates_location_request_pending_intent(
  self : LocationManager,
  provider : String,
  location_request : T,
  pending_intent : @JniRuntime.JObject,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_location_manager__request_location_updates_location_request_pending_intent.borrow_args(
    3,
  )
  args.set_string(0, provider)
  let held1 = location_request.as_location_request().as_jobject()
  args.set_obj(1, held1)
  let held2 = pending_intent.as_jobject()
  args.set_obj(2, held2)
  m_location_manager__request_location_updates_location_request_pending_intent.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_location_manager__request_location_updates_location_request_pending_intent.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
pub fn LocationManager::request_location_updates_location_request_pending_intent_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_location_manager__request_location_updates_long_float_criteria_executor_location_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationManager", b"requestLocationUpdates", b"(JFLandroid/location/Criteria;Ljava/util/concurrent/Executor;Landroid/location/LocationListener;)V",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/LocationManager#requestLocationUpdates(long,%20float,%20android.location.Criteria,%20java.util.concurrent.Executor,%20android.location.LocationListener)>
pub fn[
  T2 : IsCriteria,
  T3 : @JavaUtilConcurrent.IsExecutor,
  T4 : IsLocationListener,
] LocationManager::request_location_updates_long_float_criteria_executor_location_listener(
  self : LocationManager,
  min_time_ms : Int64,
  min_distance_m : Float,
  criteria : T2,
  executor : T3,
  listener : T4,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_location_manager__request_location_updates_long_float_criteria_executor_location_listener.borrow_args(
    5,
  )
  args.set_i64(0, min_time_ms)
  args.set_f32(1, min_distance_m)
  let held2 = criteria.as_criteria().as_jobject()
  args.set_obj(2, held2)
  let held3 = executor.as_executor().as_jobject()
  args.set_obj(3, held3)
  let held4 = listener.as_location_listener().as_jobject()
  args.set_obj(4, held4)
  m_location_manager__request_location_updates_long_float_criteria_executor_location_listener.invoke_void(
    self.0,
    args,
  )
  m_location_manager__request_location_updates_long_float_criteria_executor_location_listener.release_args()
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
}

///|
pub fn LocationManager::request_location_updates_long_float_criteria_executor_location_listener_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_location_manager__request_location_updates_long_float_criteria_location_listener_looper : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationManager", b"requestLocationUpdates", b"(JFLandroid/location/Criteria;Landroid/location/LocationListener;Landroid/os/Looper;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/LocationManager#requestLocationUpdates(long,%20float,%20android.location.Criteria,%20android.location.LocationListener,%20android.os.Looper)>
pub fn[T2 : IsCriteria, T3 : IsLocationListener, T4 : @AndroidOs.IsLooper] LocationManager::request_location_updates_long_float_criteria_location_listener_looper(
  self : LocationManager,
  min_time_ms : Int64,
  min_distance_m : Float,
  criteria : T2,
  listener : T3,
  looper : T4?,
) -> Unit {
  let args = m_location_manager__request_location_updates_long_float_criteria_location_listener_looper.borrow_args(
    5,
  )
  args.set_i64(0, min_time_ms)
  args.set_f32(1, min_distance_m)
  let held2 = criteria.as_criteria().as_jobject()
  args.set_obj(2, held2)
  let held3 = listener.as_location_listener().as_jobject()
  args.set_obj(3, held3)
  let held4 = match looper {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_looper().as_jobject()
  }
  args.set_obj(4, held4)
  m_location_manager__request_location_updates_long_float_criteria_location_listener_looper.invoke_void(
    self.0,
    args,
  )
  m_location_manager__request_location_updates_long_float_criteria_location_listener_looper.release_args()
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
}

///|
let m_location_manager__request_location_updates_long_float_criteria_pending_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationManager", b"requestLocationUpdates", b"(JFLandroid/location/Criteria;Landroid/app/PendingIntent;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/LocationManager#requestLocationUpdates(long,%20float,%20android.location.Criteria,%20android.app.PendingIntent)>
pub fn[T : IsCriteria] LocationManager::request_location_updates_long_float_criteria_pending_intent(
  self : LocationManager,
  min_time_ms : Int64,
  min_distance_m : Float,
  criteria : T,
  pending_intent : @JniRuntime.JObject,
) -> Unit {
  let args = m_location_manager__request_location_updates_long_float_criteria_pending_intent.borrow_args(
    4,
  )
  args.set_i64(0, min_time_ms)
  args.set_f32(1, min_distance_m)
  let held2 = criteria.as_criteria().as_jobject()
  args.set_obj(2, held2)
  let held3 = pending_intent.as_jobject()
  args.set_obj(3, held3)
  m_location_manager__request_location_updates_long_float_criteria_pending_intent.invoke_void(
    self.0,
    args,
  )
  m_location_manager__request_location_updates_long_float_criteria_pending_intent.release_args()
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
}

///|
let m_location_manager__request_location_updates_looper : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationManager", b"requestLocationUpdates", b"(Ljava/lang/String;JFLandroid/location/LocationListener;Landroid/os/Looper;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/LocationManager#requestLocationUpdates(java.lang.String,%20long,%20float,%20android.location.LocationListener,%20android.os.Looper)>
pub fn[T3 : IsLocationListener, T4 : @AndroidOs.IsLooper] LocationManager::request_location_updates_looper(
  self : LocationManager,
  provider : String,
  min_time_ms : Int64,
  min_distance_m : Float,
  listener : T3,
  looper : T4?,
) -> Unit {
  let args = m_location_manager__request_location_updates_looper.borrow_args(5)
  args.set_string(0, provider)
  args.set_i64(1, min_time_ms)
  args.set_f32(2, min_distance_m)
  let held3 = listener.as_location_listener().as_jobject()
  args.set_obj(3, held3)
  let held4 = match looper {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_looper().as_jobject()
  }
  args.set_obj(4, held4)
  m_location_manager__request_location_updates_looper.invoke_void(self.0, args)
  args.drop_locals()
  m_location_manager__request_location_updates_looper.release_args()
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
}

///|
let m_location_manager__request_location_updates_pending_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationManager", b"requestLocationUpdates", b"(Ljava/lang/String;JFLandroid/app/PendingIntent;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/LocationManager#requestLocationUpdates(java.lang.String,%20long,%20float,%20android.app.PendingIntent)>
pub fn LocationManager::request_location_updates_pending_intent(
  self : LocationManager,
  provider : String,
  min_time_ms : Int64,
  min_distance_m : Float,
  pending_intent : @JniRuntime.JObject,
) -> Unit {
  let args = m_location_manager__request_location_updates_pending_intent.borrow_args(
    4,
  )
  args.set_string(0, provider)
  args.set_i64(1, min_time_ms)
  args.set_f32(2, min_distance_m)
  let held3 = pending_intent.as_jobject()
  args.set_obj(3, held3)
  m_location_manager__request_location_updates_pending_intent.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_location_manager__request_location_updates_pending_intent.release_args()
  @JniRuntime.keepalive(held3)
}

///|
let m_location_manager__request_single_update : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationManager", b"requestSingleUpdate", b"(Landroid/location/Criteria;Landroid/app/PendingIntent;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/LocationManager#requestSingleUpdate(android.location.Criteria,%20android.app.PendingIntent)>
pub fn[T : IsCriteria] LocationManager::request_single_update(
  self : LocationManager,
  criteria : T,
  pending_intent : @JniRuntime.JObject,
) -> Unit {
  m_location_manager__request_single_update.invoke_void_obj_obj(
    self.0,
    criteria.as_criteria().as_jobject(),
    pending_intent.as_jobject(),
  )
}

///|
let m_location_manager__request_single_update_location_listener_looper : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationManager", b"requestSingleUpdate", b"(Landroid/location/Criteria;Landroid/location/LocationListener;Landroid/os/Looper;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/LocationManager#requestSingleUpdate(android.location.Criteria,%20android.location.LocationListener,%20android.os.Looper)>
pub fn[T0 : IsCriteria, T1 : IsLocationListener, T2 : @AndroidOs.IsLooper] LocationManager::request_single_update_location_listener_looper(
  self : LocationManager,
  criteria : T0,
  listener : T1,
  looper : T2?,
) -> Unit {
  let args = m_location_manager__request_single_update_location_listener_looper.borrow_args(
    3,
  )
  let held0 = criteria.as_criteria().as_jobject()
  args.set_obj(0, held0)
  let held1 = listener.as_location_listener().as_jobject()
  args.set_obj(1, held1)
  let held2 = match looper {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_looper().as_jobject()
  }
  args.set_obj(2, held2)
  m_location_manager__request_single_update_location_listener_looper.invoke_void(
    self.0,
    args,
  )
  m_location_manager__request_single_update_location_listener_looper.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_location_manager__request_single_update_string_location_listener_looper : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationManager", b"requestSingleUpdate", b"(Ljava/lang/String;Landroid/location/LocationListener;Landroid/os/Looper;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/LocationManager#requestSingleUpdate(java.lang.String,%20android.location.LocationListener,%20android.os.Looper)>
pub fn[T1 : IsLocationListener, T2 : @AndroidOs.IsLooper] LocationManager::request_single_update_string_location_listener_looper(
  self : LocationManager,
  provider : String,
  listener : T1,
  looper : T2?,
) -> Unit {
  let args = m_location_manager__request_single_update_string_location_listener_looper.borrow_args(
    3,
  )
  args.set_string(0, provider)
  let held1 = listener.as_location_listener().as_jobject()
  args.set_obj(1, held1)
  let held2 = match looper {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_looper().as_jobject()
  }
  args.set_obj(2, held2)
  m_location_manager__request_single_update_string_location_listener_looper.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_location_manager__request_single_update_string_location_listener_looper.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_location_manager__request_single_update_string_pending_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationManager", b"requestSingleUpdate", b"(Ljava/lang/String;Landroid/app/PendingIntent;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/LocationManager#requestSingleUpdate(java.lang.String,%20android.app.PendingIntent)>
pub fn LocationManager::request_single_update_string_pending_intent(
  self : LocationManager,
  provider : String,
  pending_intent : @JniRuntime.JObject,
) -> Unit {
  let args = m_location_manager__request_single_update_string_pending_intent.borrow_args(
    2,
  )
  args.set_string(0, provider)
  let held1 = pending_intent.as_jobject()
  args.set_obj(1, held1)
  m_location_manager__request_single_update_string_pending_intent.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_location_manager__request_single_update_string_pending_intent.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_location_manager__send_extra_command : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationManager", b"sendExtraCommand", b"(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/LocationManager#sendExtraCommand(java.lang.String,%20java.lang.String,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] LocationManager::send_extra_command(
  self : LocationManager,
  provider : String,
  command : String,
  extras : T?,
) -> Bool {
  let args = m_location_manager__send_extra_command.borrow_args(3)
  args.set_string(0, provider)
  args.set_string(1, command)
  let held2 = match extras {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_location_manager__send_extra_command.invoke_bool(self.0, args)
  args.drop_locals()
  m_location_manager__send_extra_command.release_args()
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_location_manager__set_test_provider_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationManager", b"setTestProviderEnabled", b"(Ljava/lang/String;Z)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/LocationManager#setTestProviderEnabled(java.lang.String,%20boolean)>
pub fn LocationManager::set_test_provider_enabled(
  self : LocationManager,
  provider : String,
  enabled : Bool,
) -> Unit {
  let args = m_location_manager__set_test_provider_enabled.borrow_args(2)
  args.set_string(0, provider)
  args.set_bool(1, enabled)
  m_location_manager__set_test_provider_enabled.invoke_void(self.0, args)
  args.drop_locals()
  m_location_manager__set_test_provider_enabled.release_args()
}

///|
let m_location_manager__set_test_provider_location : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationManager", b"setTestProviderLocation", b"(Ljava/lang/String;Landroid/location/Location;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/LocationManager#setTestProviderLocation(java.lang.String,%20android.location.Location)>
pub fn[T : IsLocation] LocationManager::set_test_provider_location(
  self : LocationManager,
  provider : String,
  location : T,
) -> Unit {
  let args = m_location_manager__set_test_provider_location.borrow_args(2)
  args.set_string(0, provider)
  let held1 = location.as_location().as_jobject()
  args.set_obj(1, held1)
  m_location_manager__set_test_provider_location.invoke_void(self.0, args)
  args.drop_locals()
  m_location_manager__set_test_provider_location.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_location_manager__set_test_provider_status : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationManager", b"setTestProviderStatus", b"(Ljava/lang/String;ILandroid/os/Bundle;J)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/LocationManager#setTestProviderStatus(java.lang.String,%20int,%20android.os.Bundle,%20long)>
pub fn[T : @AndroidOs.IsBundle] LocationManager::set_test_provider_status(
  self : LocationManager,
  provider : String,
  status : Int32,
  extras : T?,
  update_time : Int64,
) -> Unit {
  let args = m_location_manager__set_test_provider_status.borrow_args(4)
  args.set_string(0, provider)
  args.set_i32(1, status)
  let held2 = match extras {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(2, held2)
  args.set_i64(3, update_time)
  m_location_manager__set_test_provider_status.invoke_void(self.0, args)
  args.drop_locals()
  m_location_manager__set_test_provider_status.release_args()
  @JniRuntime.keepalive(held2)
}

///|
let m_location_manager__unregister_antenna_info_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationManager", b"unregisterAntennaInfoListener", b"(Landroid/location/GnssAntennaInfo$Listener;)V",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/LocationManager#unregisterAntennaInfoListener(android.location.GnssAntennaInfo.Listener)>
pub fn[T : IsGnssAntennaInfo_Listener] LocationManager::unregister_antenna_info_listener(
  self : LocationManager,
  listener : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_location_manager__unregister_antenna_info_listener.invoke_void_obj(
    self.0,
    listener.as_gnss_antenna_info_listener().as_jobject(),
  )
}

///|
pub fn LocationManager::unregister_antenna_info_listener_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_location_manager__unregister_gnss_measurements_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationManager", b"unregisterGnssMeasurementsCallback", b"(Landroid/location/GnssMeasurementsEvent$Callback;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/LocationManager#unregisterGnssMeasurementsCallback(android.location.GnssMeasurementsEvent.Callback)>
pub fn[T : IsGnssMeasurementsEvent_Callback] LocationManager::unregister_gnss_measurements_callback(
  self : LocationManager,
  callback : T,
) -> Unit {
  m_location_manager__unregister_gnss_measurements_callback.invoke_void_obj(
    self.0,
    callback.as_gnss_measurements_event_callback().as_jobject(),
  )
}

///|
let m_location_manager__unregister_gnss_navigation_message_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationManager", b"unregisterGnssNavigationMessageCallback",
  b"(Landroid/location/GnssNavigationMessage$Callback;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/LocationManager#unregisterGnssNavigationMessageCallback(android.location.GnssNavigationMessage.Callback)>
pub fn[T : IsGnssNavigationMessage_Callback] LocationManager::unregister_gnss_navigation_message_callback(
  self : LocationManager,
  callback : T,
) -> Unit {
  m_location_manager__unregister_gnss_navigation_message_callback.invoke_void_obj(
    self.0,
    callback.as_gnss_navigation_message_callback().as_jobject(),
  )
}

///|
let m_location_manager__unregister_gnss_status_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationManager", b"unregisterGnssStatusCallback", b"(Landroid/location/GnssStatus$Callback;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/LocationManager#unregisterGnssStatusCallback(android.location.GnssStatus.Callback)>
pub fn[T : IsGnssStatus_Callback] LocationManager::unregister_gnss_status_callback(
  self : LocationManager,
  callback : T,
) -> Unit {
  m_location_manager__unregister_gnss_status_callback.invoke_void_obj(
    self.0,
    callback.as_gnss_status_callback().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] LocationManager::cast(
  obj : T,
) -> LocationManager? {
  @JniRuntime.cast(obj.as_jobject())
}
