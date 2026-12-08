///|
/// The MediaSyncEvent class defines events that can be used to synchronize playback or capture actions between different players and recorders.
/// Docs: <https://developer.android.com/reference/android/media/MediaSyncEvent>
/// java: android.media.MediaSyncEvent
pub struct MediaSyncEvent(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaSyncEvent with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaSyncEvent with fn from_jobject(obj) {
  MediaSyncEvent(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaSyncEvent with fn static_class_name() {
  Some(b"android/media/MediaSyncEvent")
}

///|
pub impl Eq for MediaSyncEvent with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaSyncEvent with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaSyncEvent with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaSyncEvent with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaSyncEvent with Eq::{equal, not_equal}

///|
pub extend MediaSyncEvent with Hash::{hash_combine, hash}

///|
pub extend MediaSyncEvent with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaSyncEvent with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaSyncEvent",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaSyncEvent with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaSyncEvent {
  fn as_media_sync_event(Self) -> MediaSyncEvent
}

///|
pub impl IsMediaSyncEvent for MediaSyncEvent with fn as_media_sync_event(self) {
  self
}

///|
pub extend MediaSyncEvent with IsMediaSyncEvent::{as_media_sync_event}

///|
pub impl @AndroidOs.IsParcelable for MediaSyncEvent with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend MediaSyncEvent with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for MediaSyncEvent with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaSyncEvent with @JavaLang.IsObject::{as_object}

///|
let f_media_sync_event__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/MediaSyncEvent", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/media/MediaSyncEvent;>;
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaSyncEvent#CREATOR>
pub fn MediaSyncEvent::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  match f_media_sync_event__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn MediaSyncEvent::creator_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaSyncEvent#SYNC_EVENT_NONE>
pub const MediaSyncEvent_SYNC_EVENT_NONE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaSyncEvent#SYNC_EVENT_PRESENTATION_COMPLETE>
pub const MediaSyncEvent_SYNC_EVENT_PRESENTATION_COMPLETE : Int32 = 1

///|
let m_media_sync_event__audio_session_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaSyncEvent", b"getAudioSessionId", b"()I", false,
)

///|
/// Gets the synchronization event audio session ID.
/// Docs: <https://developer.android.com/reference/android/media/MediaSyncEvent#getAudioSessionId()>
pub fn MediaSyncEvent::audio_session_id(self : MediaSyncEvent) -> Int32 {
  let value = m_media_sync_event__audio_session_id.invoke_i32_0(self.0)
  value
}

///|
let m_media_sync_event__create_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaSyncEvent", b"createEvent", b"(I)Landroid/media/MediaSyncEvent;",
  true,
)

///|
/// Creates a synchronization event of the sepcified type.
/// Docs: <https://developer.android.com/reference/android/media/MediaSyncEvent#createEvent(int)>
pub fn MediaSyncEvent::create_event(event_type : Int32) -> MediaSyncEvent? {
  let value = m_media_sync_event__create_event.invoke_static_obj_i32(event_type)
  match value {
    None => None
    Some(obj) => Some(MediaSyncEvent::from_jobject(obj))
  }
}

///|
let m_media_sync_event__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaSyncEvent", b"describeContents", b"()I", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaSyncEvent#describeContents()>
pub fn MediaSyncEvent::describe_contents(
  self : MediaSyncEvent,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_media_sync_event__describe_contents.invoke_i32_0(self.0)
  value
}

///|
pub fn MediaSyncEvent::describe_contents_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_media_sync_event__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaSyncEvent", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaSyncEvent#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] MediaSyncEvent::equals(
  self : MediaSyncEvent,
  o : T,
) -> Bool {
  let value = m_media_sync_event__equals.invoke_bool_obj(
    self.0,
    o.as_object().as_jobject(),
  )
  value
}

///|
let m_media_sync_event__get_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaSyncEvent", b"getType", b"()I", false,
)

///|
/// Gets the synchronization event type.
/// Docs: <https://developer.android.com/reference/android/media/MediaSyncEvent#getType()>
pub fn MediaSyncEvent::get_type(self : MediaSyncEvent) -> Int32 {
  let value = m_media_sync_event__get_type.invoke_i32_0(self.0)
  value
}

///|
let m_media_sync_event__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaSyncEvent", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaSyncEvent#hashCode()>
pub fn MediaSyncEvent::hash_code(self : MediaSyncEvent) -> Int32 {
  let value = m_media_sync_event__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_media_sync_event__set_audio_session_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaSyncEvent", b"setAudioSessionId", b"(I)Landroid/media/MediaSyncEvent;",
  false,
)

///|
/// Sets the event source audio session ID.
/// Docs: <https://developer.android.com/reference/android/media/MediaSyncEvent#setAudioSessionId(int)>
pub fn MediaSyncEvent::set_audio_session_id(
  self : MediaSyncEvent,
  audio_session_id : Int32,
) -> MediaSyncEvent? {
  let value = m_media_sync_event__set_audio_session_id.invoke_obj_i32(
    self.0,
    audio_session_id,
  )
  match value {
    None => None
    Some(obj) => Some(MediaSyncEvent::from_jobject(obj))
  }
}

///|
let m_media_sync_event__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaSyncEvent", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaSyncEvent#toString()>
pub fn MediaSyncEvent::to_string_(self : MediaSyncEvent) -> String? {
  let value = m_media_sync_event__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_media_sync_event__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaSyncEvent", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaSyncEvent#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] MediaSyncEvent::write_to_parcel(
  self : MediaSyncEvent,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_media_sync_event__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn MediaSyncEvent::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaSyncEvent::cast(
  obj : T,
) -> MediaSyncEvent? {
  @JniRuntime.cast(obj.as_jobject())
}
