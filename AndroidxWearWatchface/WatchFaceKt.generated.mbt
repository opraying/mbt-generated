///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceKt>
/// java: androidx.wear.watchface.WatchFaceKt
pub struct WatchFaceKt(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WatchFaceKt with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WatchFaceKt with fn from_jobject(obj) {
  WatchFaceKt(obj)
}

///|
pub impl @JniRuntime.JavaObject for WatchFaceKt with fn static_class_name() {
  Some(b"androidx/wear/watchface/WatchFaceKt")
}

///|
pub impl Eq for WatchFaceKt with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WatchFaceKt with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WatchFaceKt with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WatchFaceKt with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WatchFaceKt with Eq::{equal, not_equal}

///|
pub extend WatchFaceKt with Hash::{hash_combine, hash}

///|
pub extend WatchFaceKt with Show::{output, to_string}

///|
pub impl @debug.Debug for WatchFaceKt with fn to_repr(self) {
  @debug.Repr::opaque_("WatchFaceKt", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend WatchFaceKt with @debug.Debug::{to_repr}

///|
pub(open) trait IsWatchFaceKt {
  fn as_watch_face_kt(Self) -> WatchFaceKt
}

///|
pub impl IsWatchFaceKt for WatchFaceKt with fn as_watch_face_kt(self) {
  self
}

///|
pub extend WatchFaceKt with IsWatchFaceKt::{as_watch_face_kt}

///|
pub impl @JavaLang.IsObject for WatchFaceKt with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WatchFaceKt with @JavaLang.IsObject::{as_object}

///|
let m_watch_face_kt__get_value_or : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceKt", b"getValueOr", b"(Lkotlinx/coroutines/flow/StateFlow;Ljava/lang/Object;)Ljava/lang/Object;",
  true,
)

///|
/// signature: <Boolean:Ljava/lang/Object;>(Lkotlinx/coroutines/flow/StateFlow<+TBoolean;>;TBoolean;)TBoolean;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceKt#getValueOr(kotlinx.coroutines.flow.StateFlow,%20java.lang.Object)>
pub fn[
  TBoolean : @JniRuntime.JavaObject,
  T : @KotlinxCoroutinesFlow.IsStateFlow,
] WatchFaceKt::get_value_or(
  receiver : T,
  default_ : TBoolean,
) -> TBoolean? {
  let args = m_watch_face_kt__get_value_or.borrow_args(2)
  let held0 = receiver.as_state_flow().as_jobject()
  args.set_obj(0, held0)
  let held1 = default_.as_jobject()
  args.set_obj(1, held1)
  let value = m_watch_face_kt__get_value_or.invoke_static_obj(args)
  m_watch_face_kt__get_value_or.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(TBoolean::from_jobject(obj))
  }
}

///|
let m_watch_face_kt__has_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceKt", b"hasValue", b"(Lkotlinx/coroutines/flow/StateFlow;)Z",
  true,
)

///|
/// signature: <T:Ljava/lang/Object;>(Lkotlinx/coroutines/flow/StateFlow<+TT;>;)Z
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceKt#hasValue(kotlinx.coroutines.flow.StateFlow)>
pub fn[W : @KotlinxCoroutinesFlow.IsStateFlow] WatchFaceKt::has_value(
  receiver : W,
) -> Bool {
  let value = m_watch_face_kt__has_value.invoke_static_bool_obj(
    receiver.as_state_flow().as_jobject(),
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] WatchFaceKt::cast(obj : T) -> WatchFaceKt? {
  @JniRuntime.cast(obj.as_jobject())
}
