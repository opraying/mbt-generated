///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceHostApi>
/// java: androidx.wear.watchface.WatchFaceHostApi
pub struct WatchFaceHostApi(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WatchFaceHostApi with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WatchFaceHostApi with fn from_jobject(obj) {
  WatchFaceHostApi(obj)
}

///|
pub impl @JniRuntime.JavaObject for WatchFaceHostApi with fn static_class_name() {
  Some(b"androidx/wear/watchface/WatchFaceHostApi")
}

///|
pub impl Eq for WatchFaceHostApi with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WatchFaceHostApi with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WatchFaceHostApi with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WatchFaceHostApi with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WatchFaceHostApi with Eq::{equal, not_equal}

///|
pub extend WatchFaceHostApi with Hash::{hash_combine, hash}

///|
pub extend WatchFaceHostApi with Show::{output, to_string}

///|
pub impl @debug.Debug for WatchFaceHostApi with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WatchFaceHostApi",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WatchFaceHostApi with @debug.Debug::{to_repr}

///|
pub(open) trait IsWatchFaceHostApi {
  fn as_watch_face_host_api(Self) -> WatchFaceHostApi
}

///|
pub impl IsWatchFaceHostApi for WatchFaceHostApi with fn as_watch_face_host_api(
  self,
) {
  self
}

///|
pub extend WatchFaceHostApi with IsWatchFaceHostApi::{as_watch_face_host_api}

///|
pub impl @JavaLang.IsObject for WatchFaceHostApi with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WatchFaceHostApi with @JavaLang.IsObject::{as_object}

///|
let m_watch_face_host_api__background_thread_handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceHostApi", b"getBackgroundThreadHandler", b"()Landroid/os/Handler;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceHostApi#getBackgroundThreadHandler()>
pub fn WatchFaceHostApi::background_thread_handler(
  self : WatchFaceHostApi,
) -> @AndroidOs.Handler {
  let value = m_watch_face_host_api__background_thread_handler.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Handler::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Handler::from_jobject(obj)
  }
}

///|
let m_watch_face_host_api__complication_denied_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceHostApi", b"getComplicationDeniedIntent", b"()Landroid/content/Intent;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceHostApi#getComplicationDeniedIntent()>
pub fn WatchFaceHostApi::complication_denied_intent(
  self : WatchFaceHostApi,
) -> @AndroidContent.Intent? {
  let value = m_watch_face_host_api__complication_denied_intent.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.Intent::from_jobject(obj))
  }
}

///|
let m_watch_face_host_api__complication_rationale_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceHostApi", b"getComplicationRationaleIntent",
  b"()Landroid/content/Intent;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceHostApi#getComplicationRationaleIntent()>
pub fn WatchFaceHostApi::complication_rationale_intent(
  self : WatchFaceHostApi,
) -> @AndroidContent.Intent? {
  let value = m_watch_face_host_api__complication_rationale_intent.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.Intent::from_jobject(obj))
  }
}

///|
let m_watch_face_host_api__component_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceHostApi", b"getComponentName", b"()Landroid/content/ComponentName;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceHostApi#getComponentName()>
pub fn WatchFaceHostApi::component_name(
  self : WatchFaceHostApi,
) -> @AndroidContent.ComponentName {
  let value = m_watch_face_host_api__component_name.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidContent.ComponentName::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidContent.ComponentName::from_jobject(obj)
  }
}

///|
let m_watch_face_host_api__context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceHostApi", b"getContext", b"()Landroid/content/Context;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceHostApi#getContext()>
pub fn WatchFaceHostApi::context(
  self : WatchFaceHostApi,
) -> @AndroidContent.Context {
  let value = m_watch_face_host_api__context.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidContent.Context::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidContent.Context::from_jobject(obj)
  }
}

///|
let m_watch_face_host_api__initial_user_style : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceHostApi", b"getInitialUserStyle", b"()Landroidx/wear/watchface/style/data/UserStyleWireFormat;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceHostApi#getInitialUserStyle()>
pub fn WatchFaceHostApi::initial_user_style(
  self : WatchFaceHostApi,
) -> @AndroidxWearWatchfaceStyleData.UserStyleWireFormat? {
  let value = m_watch_face_host_api__initial_user_style.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) =>
      Some(
        @AndroidxWearWatchfaceStyleData.UserStyleWireFormat::from_jobject(obj),
      )
  }
}

///|
let m_watch_face_host_api__invalidate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceHostApi", b"invalidate", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceHostApi#invalidate()>
pub fn WatchFaceHostApi::invalidate(self : WatchFaceHostApi) -> Unit {
  m_watch_face_host_api__invalidate.invoke_void_0(self.0)
}

///|
let m_watch_face_host_api__on_action_time_tick : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceHostApi", b"onActionTimeTick", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceHostApi#onActionTimeTick()>
pub fn WatchFaceHostApi::on_action_time_tick(self : WatchFaceHostApi) -> Unit {
  m_watch_face_host_api__on_action_time_tick.invoke_void_0(self.0)
}

///|
let m_watch_face_host_api__on_watch_face_colors_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceHostApi", b"onWatchFaceColorsChanged", b"(Landroidx/wear/watchface/WatchFaceColors;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceHostApi#onWatchFaceColorsChanged(androidx.wear.watchface.WatchFaceColors)>
pub fn[T : IsWatchFaceColors] WatchFaceHostApi::on_watch_face_colors_changed(
  self : WatchFaceHostApi,
  watch_face_colors : T?,
) -> Unit {
  let held0 = match watch_face_colors {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_watch_face_colors().as_jobject()
  }
  m_watch_face_host_api__on_watch_face_colors_changed.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
let m_watch_face_host_api__post_invalidate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceHostApi", b"postInvalidate", b"(Ljava/time/Duration;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceHostApi#postInvalidate(java.time.Duration)>
pub fn[T : @JavaTime.IsDuration] WatchFaceHostApi::post_invalidate(
  self : WatchFaceHostApi,
  delay : T,
) -> Unit {
  m_watch_face_host_api__post_invalidate.invoke_void_obj(
    self.0,
    delay.as_duration().as_jobject(),
  )
}

///|
let m_watch_face_host_api__send_preview_image_needs_update_request : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceHostApi", b"sendPreviewImageNeedsUpdateRequest",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceHostApi#sendPreviewImageNeedsUpdateRequest()>
pub fn WatchFaceHostApi::send_preview_image_needs_update_request(
  self : WatchFaceHostApi,
) -> Unit {
  m_watch_face_host_api__send_preview_image_needs_update_request.invoke_void_0(
    self.0,
  )
}

///|
let m_watch_face_host_api__set_active_complication_slots : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceHostApi", b"setActiveComplicationSlots", b"([I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceHostApi#setActiveComplicationSlots(int[])>
pub fn WatchFaceHostApi::set_active_complication_slots(
  self : WatchFaceHostApi,
  complicationSlotIds : @JniRuntime.JIntArray,
) -> Unit {
  m_watch_face_host_api__set_active_complication_slots.invoke_void_obj(
    self.0,
    complicationSlotIds.as_jobject(),
  )
}

///|
let m_watch_face_host_api__set_default_complication_data_source_with_fallbacks : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceHostApi", b"setDefaultComplicationDataSourceWithFallbacks",
  b"(ILjava/util/List;II)V", false,
)

///|
/// signature: (ILjava/util/List<Landroid/content/ComponentName;>;II)V
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceHostApi#setDefaultComplicationDataSourceWithFallbacks(int,%20java.util.List,%20int,%20int)>
pub fn[T : @JavaUtil.IsList] WatchFaceHostApi::set_default_complication_data_source_with_fallbacks(
  self : WatchFaceHostApi,
  complicationSlotId : Int32,
  dataSources : T?,
  fallbackSystemProvider : Int32,
  type_ : Int32,
) -> Unit {
  let args = m_watch_face_host_api__set_default_complication_data_source_with_fallbacks.borrow_args(
    4,
  )
  args.set_i32(0, complicationSlotId)
  let held1 = match dataSources {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_list().as_jobject()
  }
  args.set_obj(1, held1)
  args.set_i32(2, fallbackSystemProvider)
  args.set_i32(3, type_)
  m_watch_face_host_api__set_default_complication_data_source_with_fallbacks.invoke_void(
    self.0,
    args,
  )
  m_watch_face_host_api__set_default_complication_data_source_with_fallbacks.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_watch_face_host_api__system_time_provider : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceHostApi", b"getSystemTimeProvider", b"()Landroidx/wear/watchface/WatchFaceService$SystemTimeProvider;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceHostApi#getSystemTimeProvider()>
pub fn WatchFaceHostApi::system_time_provider(
  self : WatchFaceHostApi,
) -> WatchFaceService_SystemTimeProvider {
  let value = m_watch_face_host_api__system_time_provider.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      WatchFaceService_SystemTimeProvider::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => WatchFaceService_SystemTimeProvider::from_jobject(obj)
  }
}

///|
let m_watch_face_host_api__ui_thread_coroutine_scope : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceHostApi", b"getUiThreadCoroutineScope", b"()Lkotlinx/coroutines/CoroutineScope;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceHostApi#getUiThreadCoroutineScope()>
pub fn WatchFaceHostApi::ui_thread_coroutine_scope(
  self : WatchFaceHostApi,
) -> @KotlinxCoroutines.CoroutineScope {
  let value = m_watch_face_host_api__ui_thread_coroutine_scope.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @KotlinxCoroutines.CoroutineScope::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @KotlinxCoroutines.CoroutineScope::from_jobject(obj)
  }
}

///|
let m_watch_face_host_api__ui_thread_handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceHostApi", b"getUiThreadHandler", b"()Landroid/os/Handler;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceHostApi#getUiThreadHandler()>
pub fn WatchFaceHostApi::ui_thread_handler(
  self : WatchFaceHostApi,
) -> @AndroidOs.Handler {
  let value = m_watch_face_host_api__ui_thread_handler.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Handler::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Handler::from_jobject(obj)
  }
}

///|
let m_watch_face_host_api__update_content_description_labels : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceHostApi", b"updateContentDescriptionLabels",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceHostApi#updateContentDescriptionLabels()>
pub fn WatchFaceHostApi::update_content_description_labels(
  self : WatchFaceHostApi,
) -> Unit {
  m_watch_face_host_api__update_content_description_labels.invoke_void_0(self.0)
}

///|
let m_watch_face_host_api__wear_sdk_version : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceHostApi", b"getWearSdkVersion", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceHostApi#getWearSdkVersion()>
pub fn WatchFaceHostApi::wear_sdk_version(self : WatchFaceHostApi) -> Int32 {
  let value = m_watch_face_host_api__wear_sdk_version.invoke_i32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] WatchFaceHostApi::cast(
  obj : T,
) -> WatchFaceHostApi? {
  @JniRuntime.cast(obj.as_jobject())
}
