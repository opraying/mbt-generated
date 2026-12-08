///|
/// A Profile represents one browsing session for WebView.
/// Docs: <https://developer.android.com/reference/androidx/webkit/Profile>
/// java: androidx.webkit.Profile
pub struct Profile(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Profile with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Profile with fn from_jobject(obj) {
  Profile(obj)
}

///|
pub impl @JniRuntime.JavaObject for Profile with fn static_class_name() {
  Some(b"androidx/webkit/Profile")
}

///|
pub impl Eq for Profile with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Profile with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Profile with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Profile with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Profile with Eq::{equal, not_equal}

///|
pub extend Profile with Hash::{hash_combine, hash}

///|
pub extend Profile with Show::{output, to_string}

///|
pub impl @debug.Debug for Profile with fn to_repr(self) {
  @debug.Repr::opaque_("Profile", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Profile with @debug.Debug::{to_repr}

///|
pub(open) trait IsProfile {
  fn as_profile(Self) -> Profile
}

///|
pub impl IsProfile for Profile with fn as_profile(self) {
  self
}

///|
pub extend Profile with IsProfile::{as_profile}

///|
pub impl @JavaLang.IsObject for Profile with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Profile with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/Profile#DEFAULT_PROFILE_NAME>
pub const Profile_DEFAULT_PROFILE_NAME : String = "Default"

///|
let m_profile__add_custom_header : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/Profile", b"addCustomHeader", b"(Landroidx/webkit/CustomHeader;)V",
  false,
)

///|
/// Add a header for outgoing requests that match the given origin rules.
/// Docs: <https://developer.android.com/reference/androidx/webkit/Profile#addCustomHeader(androidx.webkit.CustomHeader)>
pub fn[T : IsCustomHeader] Profile::add_custom_header(
  self : Profile,
  header : T,
) -> Unit {
  m_profile__add_custom_header.invoke_void_obj(
    self.0,
    header.as_custom_header().as_jobject(),
  )
}

///|
let m_profile__add_quic_hints : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/Profile", b"addQuicHints", b"(Ljava/util/Set;)V", false,
)

///|
/// Advises that the given origins support the QUIC protocol and that WebView should use that to connect to them.
/// signature: (Ljava/util/Set<Ljava/lang/String;>;)V
/// Docs: <https://developer.android.com/reference/androidx/webkit/Profile#addQuicHints(java.util.Set)>
pub fn[T : @JavaUtil.IsSet] Profile::add_quic_hints(
  self : Profile,
  urls : T,
) -> Unit {
  m_profile__add_quic_hints.invoke_void_obj(self.0, urls.as_set().as_jobject())
}

///|
let m_profile__clear_all_custom_headers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/Profile", b"clearAllCustomHeaders", b"()V", false,
)

///|
/// Remove any currently set headers from being applied to network requests.
/// Docs: <https://developer.android.com/reference/androidx/webkit/Profile#clearAllCustomHeaders()>
pub fn Profile::clear_all_custom_headers(self : Profile) -> Unit {
  m_profile__clear_all_custom_headers.invoke_void_0(self.0)
}

///|
let m_profile__clear_custom_header : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/Profile", b"clearCustomHeader", b"(Ljava/lang/String;)V", false,
)

///|
/// Removes the specified headers from the set of headers attached to requests.
/// Docs: <https://developer.android.com/reference/androidx/webkit/Profile#clearCustomHeader(java.lang.String)>
pub fn Profile::clear_custom_header(
  self : Profile,
  header_name : String,
) -> Unit {
  let args = m_profile__clear_custom_header.borrow_args(1)
  args.set_string(0, header_name)
  m_profile__clear_custom_header.invoke_void(self.0, args)
  args.drop_locals()
  m_profile__clear_custom_header.release_args()
}

///|
let m_profile__clear_custom_header_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/Profile", b"clearCustomHeader", b"(Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Removes the specified header from the set of headers attached to requests.
/// Docs: <https://developer.android.com/reference/androidx/webkit/Profile#clearCustomHeader(java.lang.String,%20java.lang.String)>
pub fn Profile::clear_custom_header_string(
  self : Profile,
  header_name : String,
  header_value : String,
) -> Unit {
  let args = m_profile__clear_custom_header_string.borrow_args(2)
  args.set_string(0, header_name)
  args.set_string(1, header_value)
  m_profile__clear_custom_header_string.invoke_void(self.0, args)
  args.drop_locals()
  m_profile__clear_custom_header_string.release_args()
}

///|
let m_profile__clear_max_prerenders : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/Profile", b"clearMaxPrerenders", b"()V", false,
)

///|
/// Resets the max prerenders for the current profile session to system default.
/// Docs: <https://developer.android.com/reference/androidx/webkit/Profile#clearMaxPrerenders()>
pub fn Profile::clear_max_prerenders(self : Profile) -> Unit {
  m_profile__clear_max_prerenders.invoke_void_0(self.0)
}

///|
let m_profile__cookie_manager : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/Profile", b"getCookieManager", b"()Landroid/webkit/CookieManager;",
  false,
)

///|
/// Returns the profile's cookie manager.
/// Docs: <https://developer.android.com/reference/androidx/webkit/Profile#getCookieManager()>
pub fn Profile::cookie_manager(self : Profile) -> @AndroidWebkit.CookieManager {
  let value = m_profile__cookie_manager.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidWebkit.CookieManager::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidWebkit.CookieManager::from_jobject(obj)
  }
}

///|
let m_profile__cross_origin_isolated_allowlist : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/Profile", b"getCrossOriginIsolatedAllowlist", b"()Ljava/util/Set;",
  false,
)

///|
/// Get the current allowlist of origins, with explicitly written ports, for cross-origin isolated APIs.
/// signature: ()Ljava/util/Set<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/androidx/webkit/Profile#getCrossOriginIsolatedAllowlist()>
pub fn Profile::cross_origin_isolated_allowlist(
  self : Profile,
) -> @JavaUtil.Set[@JavaLang.JString] {
  let value = m_profile__cross_origin_isolated_allowlist.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Set::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Set::from_jobject(obj)
  }
}

///|
let m_profile__custom_headers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/Profile", b"getCustomHeaders", b"()Ljava/util/Set;", false,
)

///|
/// Returns all custom headers set with `#addCustomHeader(CustomHeader)`.
/// signature: ()Ljava/util/Set<Landroidx/webkit/CustomHeader;>;
/// Docs: <https://developer.android.com/reference/androidx/webkit/Profile#getCustomHeaders()>
pub fn Profile::custom_headers(self : Profile) -> @JavaUtil.Set[CustomHeader] {
  let value = m_profile__custom_headers.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Set::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Set::from_jobject(obj)
  }
}

///|
let m_profile__enqueue_preconnect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/Profile", b"enqueuePreconnect", b"(Ljava/lang/String;)V", false,
)

///|
/// Enqueue a network preconnect to occur once WebView has started up.
/// Docs: <https://developer.android.com/reference/androidx/webkit/Profile#enqueuePreconnect(java.lang.String)>
pub fn Profile::enqueue_preconnect(self : Profile, url : String) -> Unit {
  let args = m_profile__enqueue_preconnect.borrow_args(1)
  args.set_string(0, url)
  m_profile__enqueue_preconnect.invoke_void(self.0, args)
  args.drop_locals()
  m_profile__enqueue_preconnect.release_args()
}

///|
let m_profile__geolocation_permissions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/Profile", b"getGeolocationPermissions", b"()Landroid/webkit/GeolocationPermissions;",
  false,
)

///|
/// Returns the geolocation permissions of the profile.
/// Docs: <https://developer.android.com/reference/androidx/webkit/Profile#getGeolocationPermissions()>
pub fn Profile::geolocation_permissions(
  self : Profile,
) -> @AndroidWebkit.GeolocationPermissions {
  let value = m_profile__geolocation_permissions.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidWebkit.GeolocationPermissions::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => @AndroidWebkit.GeolocationPermissions::from_jobject(obj)
  }
}

///|
let m_profile__get_custom_headers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/Profile", b"getCustomHeaders", b"(Ljava/lang/String;)Ljava/util/Set;",
  false,
)

///|
/// Returns all custom headers set with `#addCustomHeader(CustomHeader)` which have the specified `name`.
/// signature: (Ljava/lang/String;)Ljava/util/Set<Landroidx/webkit/CustomHeader;>;
/// Docs: <https://developer.android.com/reference/androidx/webkit/Profile#getCustomHeaders(java.lang.String)>
pub fn Profile::get_custom_headers(
  self : Profile,
  name : String,
) -> @JavaUtil.Set[CustomHeader] {
  let args = m_profile__get_custom_headers.borrow_args(1)
  args.set_string(0, name)
  let value = m_profile__get_custom_headers.invoke_obj(self.0, args)
  args.drop_locals()
  m_profile__get_custom_headers.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Set::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Set::from_jobject(obj)
  }
}

///|
let m_profile__get_custom_headers_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/Profile", b"getCustomHeaders", b"(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;",
  false,
)

///|
/// Returns all custom headers set with `#addCustomHeader(CustomHeader)` which have the specified `name` and `value`.
/// signature: (Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set<Landroidx/webkit/CustomHeader;>;
/// Docs: <https://developer.android.com/reference/androidx/webkit/Profile#getCustomHeaders(java.lang.String,%20java.lang.String)>
pub fn Profile::get_custom_headers_string(
  self : Profile,
  name : String,
  value : String,
) -> @JavaUtil.Set[CustomHeader] {
  let args = m_profile__get_custom_headers_string.borrow_args(2)
  args.set_string(0, name)
  args.set_string(1, value)
  let value = m_profile__get_custom_headers_string.invoke_obj(self.0, args)
  args.drop_locals()
  m_profile__get_custom_headers_string.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Set::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Set::from_jobject(obj)
  }
}

///|
let m_profile__has_custom_header : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/Profile", b"hasCustomHeader", b"(Ljava/lang/String;)Z", false,
)

///|
/// Returns true if the profile has a value set for the given header name.
/// Docs: <https://developer.android.com/reference/androidx/webkit/Profile#hasCustomHeader(java.lang.String)>
pub fn Profile::has_custom_header(self : Profile, header_name : String) -> Bool {
  let args = m_profile__has_custom_header.borrow_args(1)
  args.set_string(0, header_name)
  let value = m_profile__has_custom_header.invoke_bool(self.0, args)
  args.drop_locals()
  m_profile__has_custom_header.release_args()
  value
}

///|
let m_profile__http_cache : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/Profile", b"getHttpCache", b"()Landroidx/webkit/HttpCache;",
  false,
)

///|
/// Returns the `HttpCache` associated with this `Profile`.
/// Docs: <https://developer.android.com/reference/androidx/webkit/Profile#getHttpCache()>
pub fn Profile::http_cache(self : Profile) -> HttpCache {
  let value = m_profile__http_cache.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      HttpCache::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => HttpCache::from_jobject(obj)
  }
}

///|
let m_profile__max_prerenders : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/Profile", b"getMaxPrerenders", b"()I", false,
)

///|
/// Returns maximum prerenders for the current profile session.
/// Docs: <https://developer.android.com/reference/androidx/webkit/Profile#getMaxPrerenders()>
pub fn Profile::max_prerenders(self : Profile) -> Int32 {
  let value = m_profile__max_prerenders.invoke_i32_0(self.0)
  value
}

///|
let m_profile__name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/Profile", b"getName", b"()Ljava/lang/String;", false,
)

///|
/// Returns the name of this Profile.
/// Docs: <https://developer.android.com/reference/androidx/webkit/Profile#getName()>
pub fn Profile::name(self : Profile) -> String {
  let value = m_profile__name.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_profile__preconnect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/Profile", b"preconnect", b"(Ljava/lang/String;)V", false,
)

///|
/// Preconnect to the given origin to speed up future network requests.
/// Docs: <https://developer.android.com/reference/androidx/webkit/Profile#preconnect(java.lang.String)>
pub fn Profile::preconnect(self : Profile, url : String) -> Unit {
  let args = m_profile__preconnect.borrow_args(1)
  args.set_string(0, url)
  m_profile__preconnect.invoke_void(self.0, args)
  args.drop_locals()
  m_profile__preconnect.release_args()
}

///|
let m_profile__prefer_quic_for : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/Profile", b"preferQuicFor", b"(Ljava/util/Set;)V", false,
)

///|
/// Advises that the given origins support the QUIC protocol and that WebView should use that to connect to them.
/// signature: (Ljava/util/Set<Ljava/lang/String;>;)V
/// Docs: <https://developer.android.com/reference/androidx/webkit/Profile#preferQuicFor(java.util.Set)>
pub fn[T : @JavaUtil.IsSet] Profile::prefer_quic_for(
  self : Profile,
  urls : T,
) -> Unit {
  m_profile__prefer_quic_for.invoke_void_obj(self.0, urls.as_set().as_jobject())
}

///|
let m_profile__prefetch_cache : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/Profile", b"getPrefetchCache", b"()Landroidx/webkit/PrefetchCache;",
  false,
)

///|
/// Returns the `PrefetchCache` associated with this `Profile`.
/// Docs: <https://developer.android.com/reference/androidx/webkit/Profile#getPrefetchCache()>
pub fn Profile::prefetch_cache(self : Profile) -> PrefetchCache {
  let value = m_profile__prefetch_cache.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      PrefetchCache::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PrefetchCache::from_jobject(obj)
  }
}

///|
let m_profile__prefetch_url_async : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/Profile", b"prefetchUrlAsync", b"(Ljava/lang/String;Landroid/os/CancellationSignal;Ljava/util/concurrent/Executor;Landroidx/webkit/WebViewOutcomeReceiver;)V",
  false,
)

///|
/// Starts a URL prefetch request.
/// signature: (Ljava/lang/String;Landroid/os/CancellationSignal;Ljava/util/concurrent/Executor;Landroidx/webkit/WebViewOutcomeReceiver<Ljava/lang/Void;Landroidx/webkit/PrefetchException;>;)V
/// Docs: <https://developer.android.com/reference/androidx/webkit/Profile#prefetchUrlAsync(java.lang.String,%20android.os.CancellationSignal,%20java.util.concurrent.Executor,%20androidx.webkit.WebViewOutcomeReceiver)>
pub fn[
  T1 : @AndroidOs.IsCancellationSignal,
  T2 : @JavaUtilConcurrent.IsExecutor,
  T3 : IsWebViewOutcomeReceiver,
] Profile::prefetch_url_async(
  self : Profile,
  url : String,
  cancellation_signal : T1?,
  callback_executor : T2?,
  outcome_receiver : T3?,
) -> Unit {
  let args = m_profile__prefetch_url_async.borrow_args(4)
  args.set_string(0, url)
  let held1 = match cancellation_signal {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_cancellation_signal().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = match callback_executor {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_executor().as_jobject()
  }
  args.set_obj(2, held2)
  let held3 = match outcome_receiver {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_web_view_outcome_receiver().as_jobject()
  }
  args.set_obj(3, held3)
  m_profile__prefetch_url_async.invoke_void(self.0, args)
  args.drop_locals()
  m_profile__prefetch_url_async.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
}

///|
let m_profile__prefetch_url_async_speculative_loading_parameters_web_view_outcome_receiver : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/Profile", b"prefetchUrlAsync", b"(Ljava/lang/String;Landroid/os/CancellationSignal;Ljava/util/concurrent/Executor;Landroidx/webkit/SpeculativeLoadingParameters;Landroidx/webkit/WebViewOutcomeReceiver;)V",
  false,
)

///|
/// Starts a URL prefetch request.
/// signature: (Ljava/lang/String;Landroid/os/CancellationSignal;Ljava/util/concurrent/Executor;Landroidx/webkit/SpeculativeLoadingParameters;Landroidx/webkit/WebViewOutcomeReceiver<Ljava/lang/Void;Landroidx/webkit/PrefetchException;>;)V
/// Docs: <https://developer.android.com/reference/androidx/webkit/Profile#prefetchUrlAsync(java.lang.String,%20android.os.CancellationSignal,%20java.util.concurrent.Executor,%20androidx.webkit.SpeculativeLoadingParameters,%20androidx.webkit.WebViewOutcomeReceiver)>
pub fn[
  T1 : @AndroidOs.IsCancellationSignal,
  T2 : @JavaUtilConcurrent.IsExecutor,
  T3 : IsSpeculativeLoadingParameters,
  T4 : IsWebViewOutcomeReceiver,
] Profile::prefetch_url_async_speculative_loading_parameters_web_view_outcome_receiver(
  self : Profile,
  url : String,
  cancellation_signal : T1?,
  callback_executor : T2?,
  speculative_loading_parameters : T3,
  outcome_receiver : T4?,
) -> Unit {
  let args = m_profile__prefetch_url_async_speculative_loading_parameters_web_view_outcome_receiver.borrow_args(
    5,
  )
  args.set_string(0, url)
  let held1 = match cancellation_signal {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_cancellation_signal().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = match callback_executor {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_executor().as_jobject()
  }
  args.set_obj(2, held2)
  let held3 = speculative_loading_parameters
    .as_speculative_loading_parameters()
    .as_jobject()
  args.set_obj(3, held3)
  let held4 = match outcome_receiver {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_web_view_outcome_receiver().as_jobject()
  }
  args.set_obj(4, held4)
  m_profile__prefetch_url_async_speculative_loading_parameters_web_view_outcome_receiver.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_profile__prefetch_url_async_speculative_loading_parameters_web_view_outcome_receiver.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
}

///|
let m_profile__service_worker_controller : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/Profile", b"getServiceWorkerController", b"()Landroid/webkit/ServiceWorkerController;",
  false,
)

///|
/// Returns the service worker controller of the profile.
/// Docs: <https://developer.android.com/reference/androidx/webkit/Profile#getServiceWorkerController()>
pub fn Profile::service_worker_controller(
  self : Profile,
) -> @AndroidWebkit.ServiceWorkerController {
  let value = m_profile__service_worker_controller.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidWebkit.ServiceWorkerController::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => @AndroidWebkit.ServiceWorkerController::from_jobject(obj)
  }
}

///|
let m_profile__set_cross_origin_isolated_allowlist : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/Profile", b"setCrossOriginIsolatedAllowlist", b"(Ljava/util/Set;)V",
  false,
)

///|
/// Set the list of origin patterns where Cross Origin Isolated APIs should be accessible.
/// signature: (Ljava/util/Set<Ljava/lang/String;>;)V
/// Docs: <https://developer.android.com/reference/androidx/webkit/Profile#setCrossOriginIsolatedAllowlist(java.util.Set)>
pub fn[T : @JavaUtil.IsSet] Profile::set_cross_origin_isolated_allowlist(
  self : Profile,
  allowed_origin_rules : T,
) -> Unit {
  m_profile__set_cross_origin_isolated_allowlist.invoke_void_obj(
    self.0,
    allowed_origin_rules.as_set().as_jobject(),
  )
}

///|
let m_profile__set_max_prerenders : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/Profile", b"setMaxPrerenders", b"(I)V", false,
)

///|
/// Sets the max prerenders for the current profile session.
/// Docs: <https://developer.android.com/reference/androidx/webkit/Profile#setMaxPrerenders(int)>
pub fn Profile::set_max_prerenders(
  self : Profile,
  max_prerenders : Int32,
) -> Unit {
  m_profile__set_max_prerenders.invoke_void_i32(self.0, max_prerenders)
}

///|
let m_profile__set_speculative_loading_config : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/Profile", b"setSpeculativeLoadingConfig", b"(Landroidx/webkit/SpeculativeLoadingConfig;)V",
  false,
)

///|
/// Sets the `SpeculativeLoadingConfig` for the current profile session.
/// Docs: <https://developer.android.com/reference/androidx/webkit/Profile#setSpeculativeLoadingConfig(androidx.webkit.SpeculativeLoadingConfig)>
pub fn[T : IsSpeculativeLoadingConfig] Profile::set_speculative_loading_config(
  self : Profile,
  speculative_loading_config : T,
) -> Unit {
  m_profile__set_speculative_loading_config.invoke_void_obj(
    self.0,
    speculative_loading_config.as_speculative_loading_config().as_jobject(),
  )
}

///|
let m_profile__warm_up_renderer_process : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/Profile", b"warmUpRendererProcess", b"()V", false,
)

///|
/// Initiates warm-up of the renderer process associated with this Profile.
/// Docs: <https://developer.android.com/reference/androidx/webkit/Profile#warmUpRendererProcess()>
pub fn Profile::warm_up_renderer_process(self : Profile) -> Unit {
  m_profile__warm_up_renderer_process.invoke_void_0(self.0)
}

///|
let m_profile__web_storage : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/Profile", b"getWebStorage", b"()Landroid/webkit/WebStorage;",
  false,
)

///|
/// Returns the profile's web storage.
/// Docs: <https://developer.android.com/reference/androidx/webkit/Profile#getWebStorage()>
pub fn Profile::web_storage(self : Profile) -> @AndroidWebkit.WebStorage {
  let value = m_profile__web_storage.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidWebkit.WebStorage::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidWebkit.WebStorage::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Profile::cast(obj : T) -> Profile? {
  @JniRuntime.cast(obj.as_jobject())
}
