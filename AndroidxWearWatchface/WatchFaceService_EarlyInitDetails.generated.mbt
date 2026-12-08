///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService.EarlyInitDetails>
/// java: androidx.wear.watchface.WatchFaceService$EarlyInitDetails
pub struct WatchFaceService_EarlyInitDetails(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WatchFaceService_EarlyInitDetails with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WatchFaceService_EarlyInitDetails with fn from_jobject(
  obj,
) {
  WatchFaceService_EarlyInitDetails(obj)
}

///|
pub impl @JniRuntime.JavaObject for WatchFaceService_EarlyInitDetails with fn static_class_name() {
  Some(b"androidx/wear/watchface/WatchFaceService$EarlyInitDetails")
}

///|
pub impl Eq for WatchFaceService_EarlyInitDetails with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WatchFaceService_EarlyInitDetails with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WatchFaceService_EarlyInitDetails with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WatchFaceService_EarlyInitDetails with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WatchFaceService_EarlyInitDetails with Eq::{equal, not_equal}

///|
pub extend WatchFaceService_EarlyInitDetails with Hash::{hash_combine, hash}

///|
pub extend WatchFaceService_EarlyInitDetails with Show::{output, to_string}

///|
pub impl @debug.Debug for WatchFaceService_EarlyInitDetails with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "WatchFaceService_EarlyInitDetails",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WatchFaceService_EarlyInitDetails with @debug.Debug::{to_repr}

///|
pub(open) trait IsWatchFaceService_EarlyInitDetails {
  fn as_watch_face_service_early_init_details(Self) -> WatchFaceService_EarlyInitDetails
}

///|
pub impl IsWatchFaceService_EarlyInitDetails for WatchFaceService_EarlyInitDetails with fn as_watch_face_service_early_init_details(
  self,
) {
  self
}

///|
pub extend WatchFaceService_EarlyInitDetails with IsWatchFaceService_EarlyInitDetails::{
  as_watch_face_service_early_init_details,
}

///|
pub impl @JavaLang.IsObject for WatchFaceService_EarlyInitDetails with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WatchFaceService_EarlyInitDetails with @JavaLang.IsObject::{
  as_object,
}

///|
let m_watch_face_service_early_init_details__complication_slots_manager : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceService$EarlyInitDetails", b"getComplicationSlotsManager",
  b"()Landroidx/wear/watchface/ComplicationSlotsManager;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService.EarlyInitDetails#getComplicationSlotsManager()>
pub fn WatchFaceService_EarlyInitDetails::complication_slots_manager(
  self : WatchFaceService_EarlyInitDetails,
) -> ComplicationSlotsManager {
  let value = m_watch_face_service_early_init_details__complication_slots_manager.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ComplicationSlotsManager::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ComplicationSlotsManager::from_jobject(obj)
  }
}

///|
let m_watch_face_service_early_init_details__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceService$EarlyInitDetails", b"<init>", b"(Landroidx/wear/watchface/ComplicationSlotsManager;Landroidx/wear/watchface/style/CurrentUserStyleRepository;Landroidx/wear/watchface/style/UserStyleFlavors;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService.EarlyInitDetails#EarlyInitDetails(androidx.wear.watchface.ComplicationSlotsManager,%20androidx.wear.watchface.style.CurrentUserStyleRepository,%20androidx.wear.watchface.style.UserStyleFlavors)>
pub fn[
  T0 : IsComplicationSlotsManager,
  T1 : @AndroidxWearWatchfaceStyle.IsCurrentUserStyleRepository,
  T2 : @AndroidxWearWatchfaceStyle.IsUserStyleFlavors,
] WatchFaceService_EarlyInitDetails::new(
  complication_slots_manager : T0,
  user_style_repository : T1,
  user_style_flavors : T2,
) -> WatchFaceService_EarlyInitDetails {
  let args = m_watch_face_service_early_init_details__new.borrow_args(3)
  let held0 = complication_slots_manager
    .as_complication_slots_manager()
    .as_jobject()
  args.set_obj(0, held0)
  let held1 = user_style_repository
    .as_current_user_style_repository()
    .as_jobject()
  args.set_obj(1, held1)
  let held2 = user_style_flavors.as_user_style_flavors().as_jobject()
  args.set_obj(2, held2)
  let made = m_watch_face_service_early_init_details__new.invoke_new(args)
  m_watch_face_service_early_init_details__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => WatchFaceService_EarlyInitDetails::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WatchFaceService_EarlyInitDetails::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_watch_face_service_early_init_details__user_style_flavors : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceService$EarlyInitDetails", b"getUserStyleFlavors",
  b"()Landroidx/wear/watchface/style/UserStyleFlavors;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService.EarlyInitDetails#getUserStyleFlavors()>
pub fn WatchFaceService_EarlyInitDetails::user_style_flavors(
  self : WatchFaceService_EarlyInitDetails,
) -> @AndroidxWearWatchfaceStyle.UserStyleFlavors {
  let value = m_watch_face_service_early_init_details__user_style_flavors.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearWatchfaceStyle.UserStyleFlavors::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => @AndroidxWearWatchfaceStyle.UserStyleFlavors::from_jobject(obj)
  }
}

///|
let m_watch_face_service_early_init_details__user_style_repository : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceService$EarlyInitDetails", b"getUserStyleRepository",
  b"()Landroidx/wear/watchface/style/CurrentUserStyleRepository;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService.EarlyInitDetails#getUserStyleRepository()>
pub fn WatchFaceService_EarlyInitDetails::user_style_repository(
  self : WatchFaceService_EarlyInitDetails,
) -> @AndroidxWearWatchfaceStyle.CurrentUserStyleRepository {
  let value = m_watch_face_service_early_init_details__user_style_repository.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearWatchfaceStyle.CurrentUserStyleRepository::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearWatchfaceStyle.CurrentUserStyleRepository::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] WatchFaceService_EarlyInitDetails::cast(
  obj : T,
) -> WatchFaceService_EarlyInitDetails? {
  @JniRuntime.cast(obj.as_jobject())
}
