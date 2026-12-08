///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceImpl>
/// java: androidx.wear.watchface.WatchFaceImpl
pub struct WatchFaceImpl(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WatchFaceImpl with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WatchFaceImpl with fn from_jobject(obj) {
  WatchFaceImpl(obj)
}

///|
pub impl @JniRuntime.JavaObject for WatchFaceImpl with fn static_class_name() {
  Some(b"androidx/wear/watchface/WatchFaceImpl")
}

///|
pub impl Eq for WatchFaceImpl with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WatchFaceImpl with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WatchFaceImpl with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WatchFaceImpl with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WatchFaceImpl with Eq::{equal, not_equal}

///|
pub extend WatchFaceImpl with Hash::{hash_combine, hash}

///|
pub extend WatchFaceImpl with Show::{output, to_string}

///|
pub impl @debug.Debug for WatchFaceImpl with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WatchFaceImpl",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WatchFaceImpl with @debug.Debug::{to_repr}

///|
pub(open) trait IsWatchFaceImpl {
  fn as_watch_face_impl(Self) -> WatchFaceImpl
}

///|
pub impl IsWatchFaceImpl for WatchFaceImpl with fn as_watch_face_impl(self) {
  self
}

///|
pub extend WatchFaceImpl with IsWatchFaceImpl::{as_watch_face_impl}

///|
pub impl @JavaLang.IsObject for WatchFaceImpl with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WatchFaceImpl with @JavaLang.IsObject::{as_object}

///|
let f_watch_face_impl__companion : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/WatchFaceImpl", b"Companion", b"Landroidx/wear/watchface/WatchFaceImpl$Companion;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceImpl#Companion>
pub fn WatchFaceImpl::get_companion() -> WatchFaceImpl_Companion {
  match f_watch_face_impl__companion.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      WatchFaceImpl_Companion::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WatchFaceImpl_Companion::from_jobject(obj)
  }
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceImpl#EXTRA_MOCK_TIME_SPEED_MULTIPLIER>
pub const WatchFaceImpl_EXTRA_MOCK_TIME_SPEED_MULTIPLIER : String = "androidx.wear.watchface.extra.MOCK_TIME_SPEED_MULTIPLIER"

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceImpl#EXTRA_MOCK_TIME_WRAPPING_MAX_TIME>
pub const WatchFaceImpl_EXTRA_MOCK_TIME_WRAPPING_MAX_TIME : String = "androidx.wear.watchface.extra.MOCK_TIME_WRAPPING_MAX_TIME"

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceImpl#EXTRA_MOCK_TIME_WRAPPING_MIN_TIME>
pub const WatchFaceImpl_EXTRA_MOCK_TIME_WRAPPING_MIN_TIME : String = "androidx.wear.watchface.extra.MOCK_TIME_WRAPPING_MIN_TIME"

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceImpl#MAX_LOW_POWER_INTERACTIVE_UPDATE_RATE_MS>
pub const WatchFaceImpl_MAX_LOW_POWER_INTERACTIVE_UPDATE_RATE_MS : Int64 = 100L

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceImpl#MOCK_TIME_INTENT>
pub const WatchFaceImpl_MOCK_TIME_INTENT : String = "androidx.wear.watchface.MockTime"

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceImpl#NO_DEFAULT_DATA_SOURCE>
pub const WatchFaceImpl_NO_DEFAULT_DATA_SOURCE : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceImpl#POST_CHOREOGRAPHER_FRAME_MILLIS_BEFORE_DEADLINE>
pub const WatchFaceImpl_POST_CHOREOGRAPHER_FRAME_MILLIS_BEFORE_DEADLINE : Int32 = 10

///|
let m_watch_face_impl__complication_slots_manager : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceImpl", b"getComplicationSlotsManager", b"()Landroidx/wear/watchface/ComplicationSlotsManager;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceImpl#getComplicationSlotsManager()>
pub fn WatchFaceImpl::complication_slots_manager(
  self : WatchFaceImpl,
) -> ComplicationSlotsManager {
  let value = m_watch_face_impl__complication_slots_manager.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ComplicationSlotsManager::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ComplicationSlotsManager::from_jobject(obj)
  }
}

///|
let m_watch_face_impl__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceImpl", b"<init>", b"(Landroidx/wear/watchface/WatchFace;Landroidx/wear/watchface/WatchFaceHostApi;Landroidx/wear/watchface/WatchState;Landroidx/wear/watchface/style/CurrentUserStyleRepository;Landroidx/wear/watchface/ComplicationSlotsManager;Landroidx/wear/watchface/BroadcastsObserver;Landroidx/wear/watchface/BroadcastsReceiver;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceImpl#WatchFaceImpl(androidx.wear.watchface.WatchFace,%20androidx.wear.watchface.WatchFaceHostApi,%20androidx.wear.watchface.WatchState,%20androidx.wear.watchface.style.CurrentUserStyleRepository,%20androidx.wear.watchface.ComplicationSlotsManager,%20androidx.wear.watchface.BroadcastsObserver,%20androidx.wear.watchface.BroadcastsReceiver)>
pub fn[
  T0 : IsWatchFace,
  T1 : IsWatchFaceHostApi,
  T2 : IsWatchState,
  T3 : @AndroidxWearWatchfaceStyle.IsCurrentUserStyleRepository,
  T4 : IsComplicationSlotsManager,
  T5 : IsBroadcastsObserver,
  T6 : IsBroadcastsReceiver,
] WatchFaceImpl::new(
  watchface : T0,
  watch_face_host_api : T1,
  watch_state : T2,
  current_user_style_repository : T3,
  complication_slots_manager : T4,
  broadcasts_observer : T5,
  broadcasts_receiver : T6?,
) -> WatchFaceImpl {
  let args = m_watch_face_impl__new.borrow_args(7)
  let held0 = watchface.as_watch_face().as_jobject()
  args.set_obj(0, held0)
  let held1 = watch_face_host_api.as_watch_face_host_api().as_jobject()
  args.set_obj(1, held1)
  let held2 = watch_state.as_watch_state().as_jobject()
  args.set_obj(2, held2)
  let held3 = current_user_style_repository
    .as_current_user_style_repository()
    .as_jobject()
  args.set_obj(3, held3)
  let held4 = complication_slots_manager
    .as_complication_slots_manager()
    .as_jobject()
  args.set_obj(4, held4)
  let held5 = broadcasts_observer.as_broadcasts_observer().as_jobject()
  args.set_obj(5, held5)
  let held6 = match broadcasts_receiver {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_broadcasts_receiver().as_jobject()
  }
  args.set_obj(6, held6)
  let made = m_watch_face_impl__new.invoke_new(args)
  m_watch_face_impl__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
  @JniRuntime.keepalive(held6)
  match made {
    Some(obj) => WatchFaceImpl::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WatchFaceImpl::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_watch_face_impl__on_draw : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceImpl", b"onDraw", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceImpl#onDraw()>
pub fn WatchFaceImpl::on_draw(self : WatchFaceImpl) -> Unit {
  m_watch_face_impl__on_draw.invoke_void_0(self.0)
}

///|
let m_watch_face_impl__preview_reference_instant : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceImpl", b"getPreviewReferenceInstant", b"()Ljava/time/Instant;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceImpl#getPreviewReferenceInstant()>
pub fn WatchFaceImpl::preview_reference_instant(
  self : WatchFaceImpl,
) -> @JavaTime.Instant {
  let value = m_watch_face_impl__preview_reference_instant.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaTime.Instant::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaTime.Instant::from_jobject(obj)
  }
}

///|
let m_watch_face_impl__set_complication_slots_manager : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceImpl", b"setComplicationSlotsManager", b"(Landroidx/wear/watchface/ComplicationSlotsManager;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceImpl#setComplicationSlotsManager(androidx.wear.watchface.ComplicationSlotsManager)>
pub fn[T : IsComplicationSlotsManager] WatchFaceImpl::set_complication_slots_manager(
  self : WatchFaceImpl,
  arg0 : T,
) -> Unit {
  m_watch_face_impl__set_complication_slots_manager.invoke_void_obj(
    self.0,
    arg0.as_complication_slots_manager().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] WatchFaceImpl::cast(
  obj : T,
) -> WatchFaceImpl? {
  @JniRuntime.cast(obj.as_jobject())
}
