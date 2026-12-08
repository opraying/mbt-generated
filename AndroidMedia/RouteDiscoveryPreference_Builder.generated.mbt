///|
/// Builder for `RouteDiscoveryPreference`.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/RouteDiscoveryPreference.Builder>
/// java: android.media.RouteDiscoveryPreference$Builder
pub struct RouteDiscoveryPreference_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RouteDiscoveryPreference_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RouteDiscoveryPreference_Builder with fn from_jobject(
  obj,
) {
  RouteDiscoveryPreference_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for RouteDiscoveryPreference_Builder with fn static_class_name() {
  Some(b"android/media/RouteDiscoveryPreference$Builder")
}

///|
pub impl Eq for RouteDiscoveryPreference_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RouteDiscoveryPreference_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RouteDiscoveryPreference_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RouteDiscoveryPreference_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RouteDiscoveryPreference_Builder with Eq::{equal, not_equal}

///|
pub extend RouteDiscoveryPreference_Builder with Hash::{hash_combine, hash}

///|
pub extend RouteDiscoveryPreference_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for RouteDiscoveryPreference_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "RouteDiscoveryPreference_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RouteDiscoveryPreference_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsRouteDiscoveryPreference_Builder {
  fn as_route_discovery_preference_builder(Self) -> RouteDiscoveryPreference_Builder
}

///|
pub impl IsRouteDiscoveryPreference_Builder for RouteDiscoveryPreference_Builder with fn as_route_discovery_preference_builder(
  self,
) {
  self
}

///|
pub extend RouteDiscoveryPreference_Builder with IsRouteDiscoveryPreference_Builder::{
  as_route_discovery_preference_builder,
}

///|
pub impl @JavaLang.IsObject for RouteDiscoveryPreference_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RouteDiscoveryPreference_Builder with @JavaLang.IsObject::{as_object}

///|
let m_route_discovery_preference_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RouteDiscoveryPreference$Builder", b"build", b"()Landroid/media/RouteDiscoveryPreference;",
  false,
)

///|
/// Builds the `RouteDiscoveryPreference`.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/RouteDiscoveryPreference.Builder#build()>
pub fn RouteDiscoveryPreference_Builder::build(
  self : RouteDiscoveryPreference_Builder,
) -> RouteDiscoveryPreference raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_route_discovery_preference_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      RouteDiscoveryPreference::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => RouteDiscoveryPreference::from_jobject(obj)
  }
}

///|
pub fn RouteDiscoveryPreference_Builder::build_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_route_discovery_preference_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RouteDiscoveryPreference$Builder", b"<init>", b"(Landroid/media/RouteDiscoveryPreference;)V",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/RouteDiscoveryPreference.Builder#Builder(android.media.RouteDiscoveryPreference)>
pub fn[T : IsRouteDiscoveryPreference] RouteDiscoveryPreference_Builder::new(
  preference : T,
) -> RouteDiscoveryPreference_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let made = m_route_discovery_preference_builder__new.invoke_new_obj(
    preference.as_route_discovery_preference().as_jobject(),
  )
  match made {
    Some(obj) => RouteDiscoveryPreference_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RouteDiscoveryPreference_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn RouteDiscoveryPreference_Builder::new_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_route_discovery_preference_builder__new_list_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RouteDiscoveryPreference$Builder", b"<init>", b"(Ljava/util/List;Z)V",
  false,
)

///|
/// signature: (Ljava/util/List<Ljava/lang/String;>;Z)V
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/RouteDiscoveryPreference.Builder#Builder(java.util.List,%20boolean)>
pub fn[T : @JavaUtil.IsList] RouteDiscoveryPreference_Builder::new_list_bool(
  preferred_features : T,
  active_scan : Bool,
) -> RouteDiscoveryPreference_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_route_discovery_preference_builder__new_list_bool.borrow_args(2)
  let held0 = preferred_features.as_list().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, active_scan)
  let made = m_route_discovery_preference_builder__new_list_bool.invoke_new(
    args,
  )
  m_route_discovery_preference_builder__new_list_bool.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => RouteDiscoveryPreference_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RouteDiscoveryPreference_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn RouteDiscoveryPreference_Builder::new_list_bool_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_route_discovery_preference_builder__set_preferred_features : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RouteDiscoveryPreference$Builder", b"setPreferredFeatures", b"(Ljava/util/List;)Landroid/media/RouteDiscoveryPreference$Builder;",
  false,
)

///|
/// Sets preferred route features to discover.
/// signature: (Ljava/util/List<Ljava/lang/String;>;)Landroid/media/RouteDiscoveryPreference$Builder;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/RouteDiscoveryPreference.Builder#setPreferredFeatures(java.util.List)>
pub fn[T : @JavaUtil.IsList] RouteDiscoveryPreference_Builder::set_preferred_features(
  self : RouteDiscoveryPreference_Builder,
  preferred_features : T,
) -> RouteDiscoveryPreference_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_route_discovery_preference_builder__set_preferred_features.invoke_obj_obj(
    self.0,
    preferred_features.as_list().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      RouteDiscoveryPreference_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => RouteDiscoveryPreference_Builder::from_jobject(obj)
  }
}

///|
pub fn RouteDiscoveryPreference_Builder::set_preferred_features_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_route_discovery_preference_builder__set_should_perform_active_scan : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RouteDiscoveryPreference$Builder", b"setShouldPerformActiveScan",
  b"(Z)Landroid/media/RouteDiscoveryPreference$Builder;", false,
)

///|
/// Sets if active scanning should be performed.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/RouteDiscoveryPreference.Builder#setShouldPerformActiveScan(boolean)>
pub fn RouteDiscoveryPreference_Builder::set_should_perform_active_scan(
  self : RouteDiscoveryPreference_Builder,
  active_scan : Bool,
) -> RouteDiscoveryPreference_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_route_discovery_preference_builder__set_should_perform_active_scan.borrow_args(
    1,
  )
  args.set_bool(0, active_scan)
  let value = m_route_discovery_preference_builder__set_should_perform_active_scan.invoke_obj(
    self.0,
    args,
  )
  m_route_discovery_preference_builder__set_should_perform_active_scan.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      RouteDiscoveryPreference_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => RouteDiscoveryPreference_Builder::from_jobject(obj)
  }
}

///|
pub fn RouteDiscoveryPreference_Builder::set_should_perform_active_scan_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] RouteDiscoveryPreference_Builder::cast(
  obj : T,
) -> RouteDiscoveryPreference_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
