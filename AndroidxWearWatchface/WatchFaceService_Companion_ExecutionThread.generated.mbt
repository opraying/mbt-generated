///|
/// signature: Ljava/lang/Enum<Landroidx/wear/watchface/WatchFaceService$Companion$ExecutionThread;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService.Companion.ExecutionThread>
/// java: androidx.wear.watchface.WatchFaceService$Companion$ExecutionThread
pub struct WatchFaceService_Companion_ExecutionThread(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WatchFaceService_Companion_ExecutionThread with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WatchFaceService_Companion_ExecutionThread with fn from_jobject(
  obj,
) {
  WatchFaceService_Companion_ExecutionThread(obj)
}

///|
pub impl @JniRuntime.JavaObject for WatchFaceService_Companion_ExecutionThread with fn static_class_name() {
  Some(b"androidx/wear/watchface/WatchFaceService$Companion$ExecutionThread")
}

///|
pub impl Eq for WatchFaceService_Companion_ExecutionThread with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for WatchFaceService_Companion_ExecutionThread with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WatchFaceService_Companion_ExecutionThread with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WatchFaceService_Companion_ExecutionThread with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WatchFaceService_Companion_ExecutionThread with Eq::{
  equal,
  not_equal,
}

///|
pub extend WatchFaceService_Companion_ExecutionThread with Hash::{
  hash_combine,
  hash,
}

///|
pub extend WatchFaceService_Companion_ExecutionThread with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for WatchFaceService_Companion_ExecutionThread with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "WatchFaceService_Companion_ExecutionThread",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WatchFaceService_Companion_ExecutionThread with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsWatchFaceService_Companion_ExecutionThread {
  fn as_watch_face_service_companion_execution_thread(Self) -> WatchFaceService_Companion_ExecutionThread
}

///|
pub impl IsWatchFaceService_Companion_ExecutionThread for WatchFaceService_Companion_ExecutionThread with fn as_watch_face_service_companion_execution_thread(
  self,
) {
  self
}

///|
pub extend WatchFaceService_Companion_ExecutionThread with IsWatchFaceService_Companion_ExecutionThread::{
  as_watch_face_service_companion_execution_thread,
}

///|
pub impl @JavaIo.IsSerializable for WatchFaceService_Companion_ExecutionThread with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend WatchFaceService_Companion_ExecutionThread with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsComparable for WatchFaceService_Companion_ExecutionThread with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend WatchFaceService_Companion_ExecutionThread with @JavaLang.IsComparable::{
  as_comparable,
}

///|
pub impl @JavaLang.IsEnum for WatchFaceService_Companion_ExecutionThread with fn as_enum(
  self,
) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend WatchFaceService_Companion_ExecutionThread with @JavaLang.IsEnum::{
  as_enum,
}

///|
pub impl @JavaLang.IsObject for WatchFaceService_Companion_ExecutionThread with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WatchFaceService_Companion_ExecutionThread with @JavaLang.IsObject::{
  as_object,
}

///|
let f_watch_face_service_companion_execution_thread__current : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/WatchFaceService$Companion$ExecutionThread", b"CURRENT",
  b"Landroidx/wear/watchface/WatchFaceService$Companion$ExecutionThread;", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService.Companion.ExecutionThread#CURRENT>
pub fn WatchFaceService_Companion_ExecutionThread::get_current() -> WatchFaceService_Companion_ExecutionThread {
  match
    f_watch_face_service_companion_execution_thread__current.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      WatchFaceService_Companion_ExecutionThread::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => WatchFaceService_Companion_ExecutionThread::from_jobject(obj)
  }
}

///|
let f_watch_face_service_companion_execution_thread__ui : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/WatchFaceService$Companion$ExecutionThread", b"UI", b"Landroidx/wear/watchface/WatchFaceService$Companion$ExecutionThread;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService.Companion.ExecutionThread#UI>
pub fn WatchFaceService_Companion_ExecutionThread::get_ui() -> WatchFaceService_Companion_ExecutionThread {
  match f_watch_face_service_companion_execution_thread__ui.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      WatchFaceService_Companion_ExecutionThread::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => WatchFaceService_Companion_ExecutionThread::from_jobject(obj)
  }
}

///|
let m_watch_face_service_companion_execution_thread__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceService$Companion$ExecutionThread", b"valueOf",
  b"(Ljava/lang/String;)Landroidx/wear/watchface/WatchFaceService$Companion$ExecutionThread;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService.Companion.ExecutionThread#valueOf(java.lang.String)>
pub fn WatchFaceService_Companion_ExecutionThread::value_of(
  name : String,
) -> WatchFaceService_Companion_ExecutionThread? {
  let args = m_watch_face_service_companion_execution_thread__value_of.borrow_args(
    1,
  )
  args.set_string(0, name)
  let value = m_watch_face_service_companion_execution_thread__value_of.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_watch_face_service_companion_execution_thread__value_of.release_args()
  match value {
    None => None
    Some(obj) =>
      Some(WatchFaceService_Companion_ExecutionThread::from_jobject(obj))
  }
}

///|
let m_watch_face_service_companion_execution_thread__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceService$Companion$ExecutionThread", b"values",
  b"()[Landroidx/wear/watchface/WatchFaceService$Companion$ExecutionThread;", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService.Companion.ExecutionThread#values()>
pub fn WatchFaceService_Companion_ExecutionThread::values() -> @JniRuntime.JObjectArray[
  WatchFaceService_Companion_ExecutionThread,
]? {
  let value = m_watch_face_service_companion_execution_thread__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] WatchFaceService_Companion_ExecutionThread::cast(
  obj : T,
) -> WatchFaceService_Companion_ExecutionThread? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn WatchFaceService_Companion_ExecutionThread::name(
  self : WatchFaceService_Companion_ExecutionThread,
) -> String {
  let super_ : @JavaLang.Enum[WatchFaceService_Companion_ExecutionThread] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn WatchFaceService_Companion_ExecutionThread::ordinal(
  self : WatchFaceService_Companion_ExecutionThread,
) -> Int32 {
  let super_ : @JavaLang.Enum[WatchFaceService_Companion_ExecutionThread] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn WatchFaceService_Companion_ExecutionThread::to_string_(
  self : WatchFaceService_Companion_ExecutionThread,
) -> String {
  let super_ : @JavaLang.Enum[WatchFaceService_Companion_ExecutionThread] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] WatchFaceService_Companion_ExecutionThread::equals(
  self : WatchFaceService_Companion_ExecutionThread,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[WatchFaceService_Companion_ExecutionThread] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn WatchFaceService_Companion_ExecutionThread::hash_code(
  self : WatchFaceService_Companion_ExecutionThread,
) -> Int32 {
  let super_ : @JavaLang.Enum[WatchFaceService_Companion_ExecutionThread] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn WatchFaceService_Companion_ExecutionThread::clone(
  self : WatchFaceService_Companion_ExecutionThread,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[WatchFaceService_Companion_ExecutionThread] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsWatchFaceService_Companion_ExecutionThread] WatchFaceService_Companion_ExecutionThread::compare_to(
  self : WatchFaceService_Companion_ExecutionThread,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[WatchFaceService_Companion_ExecutionThread] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_watch_face_service_companion_execution_thread())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn WatchFaceService_Companion_ExecutionThread::declaring_class(
  self : WatchFaceService_Companion_ExecutionThread,
) -> @JavaLang.Class[WatchFaceService_Companion_ExecutionThread] {
  let super_ : @JavaLang.Enum[WatchFaceService_Companion_ExecutionThread] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn WatchFaceService_Companion_ExecutionThread::finalize(
  self : WatchFaceService_Companion_ExecutionThread,
) -> Unit {
  let super_ : @JavaLang.Enum[WatchFaceService_Companion_ExecutionThread] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
