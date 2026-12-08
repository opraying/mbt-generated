///|
/// Docs: <https://developer.android.com/reference/android/media/session/PlaybackState>
/// java: android.media.session.PlaybackState
pub struct PlaybackState(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PlaybackState with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PlaybackState with fn from_jobject(obj) {
  PlaybackState(obj)
}

///|
pub impl @JniRuntime.JavaObject for PlaybackState with fn static_class_name() {
  Some(b"android/media/session/PlaybackState")
}

///|
pub impl Eq for PlaybackState with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PlaybackState with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PlaybackState with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PlaybackState with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PlaybackState with Eq::{equal, not_equal}

///|
pub extend PlaybackState with Hash::{hash_combine, hash}

///|
pub extend PlaybackState with Show::{output, to_string}

///|
pub impl @debug.Debug for PlaybackState with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PlaybackState",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PlaybackState with @debug.Debug::{to_repr}

///|
pub(open) trait IsPlaybackState {
  fn as_playback_state(Self) -> PlaybackState
}

///|
pub impl IsPlaybackState for PlaybackState with fn as_playback_state(self) {
  self
}

///|
pub extend PlaybackState with IsPlaybackState::{as_playback_state}

///|
pub impl @AndroidOs.IsParcelable for PlaybackState with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend PlaybackState with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for PlaybackState with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PlaybackState with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/media/session/PlaybackState#ACTION_FAST_FORWARD>
pub const PlaybackState_ACTION_FAST_FORWARD : Int64 = 64L

///|
/// Docs: <https://developer.android.com/reference/android/media/session/PlaybackState#ACTION_PAUSE>
pub const PlaybackState_ACTION_PAUSE : Int64 = 2L

///|
/// Docs: <https://developer.android.com/reference/android/media/session/PlaybackState#ACTION_PLAY>
pub const PlaybackState_ACTION_PLAY : Int64 = 4L

///|
/// Docs: <https://developer.android.com/reference/android/media/session/PlaybackState#ACTION_PLAY_FROM_MEDIA_ID>
pub const PlaybackState_ACTION_PLAY_FROM_MEDIA_ID : Int64 = 1024L

///|
/// Docs: <https://developer.android.com/reference/android/media/session/PlaybackState#ACTION_PLAY_FROM_SEARCH>
pub const PlaybackState_ACTION_PLAY_FROM_SEARCH : Int64 = 2048L

///|
/// Docs: <https://developer.android.com/reference/android/media/session/PlaybackState#ACTION_PLAY_FROM_URI>
pub const PlaybackState_ACTION_PLAY_FROM_URI : Int64 = 8192L

///|
/// Docs: <https://developer.android.com/reference/android/media/session/PlaybackState#ACTION_PLAY_PAUSE>
pub const PlaybackState_ACTION_PLAY_PAUSE : Int64 = 512L

///|
/// Docs: <https://developer.android.com/reference/android/media/session/PlaybackState#ACTION_PREPARE>
pub const PlaybackState_ACTION_PREPARE : Int64 = 16384L

///|
/// Docs: <https://developer.android.com/reference/android/media/session/PlaybackState#ACTION_PREPARE_FROM_MEDIA_ID>
pub const PlaybackState_ACTION_PREPARE_FROM_MEDIA_ID : Int64 = 32768L

///|
/// Docs: <https://developer.android.com/reference/android/media/session/PlaybackState#ACTION_PREPARE_FROM_SEARCH>
pub const PlaybackState_ACTION_PREPARE_FROM_SEARCH : Int64 = 65536L

///|
/// Docs: <https://developer.android.com/reference/android/media/session/PlaybackState#ACTION_PREPARE_FROM_URI>
pub const PlaybackState_ACTION_PREPARE_FROM_URI : Int64 = 131072L

///|
/// Docs: <https://developer.android.com/reference/android/media/session/PlaybackState#ACTION_REWIND>
pub const PlaybackState_ACTION_REWIND : Int64 = 8L

///|
/// Docs: <https://developer.android.com/reference/android/media/session/PlaybackState#ACTION_SEEK_TO>
pub const PlaybackState_ACTION_SEEK_TO : Int64 = 256L

///|
/// Docs: <https://developer.android.com/reference/android/media/session/PlaybackState#ACTION_SET_PLAYBACK_SPEED>
pub const PlaybackState_ACTION_SET_PLAYBACK_SPEED : Int64 = 4194304L

///|
/// Docs: <https://developer.android.com/reference/android/media/session/PlaybackState#ACTION_SET_RATING>
pub const PlaybackState_ACTION_SET_RATING : Int64 = 128L

///|
/// Docs: <https://developer.android.com/reference/android/media/session/PlaybackState#ACTION_SKIP_TO_NEXT>
pub const PlaybackState_ACTION_SKIP_TO_NEXT : Int64 = 32L

///|
/// Docs: <https://developer.android.com/reference/android/media/session/PlaybackState#ACTION_SKIP_TO_PREVIOUS>
pub const PlaybackState_ACTION_SKIP_TO_PREVIOUS : Int64 = 16L

///|
/// Docs: <https://developer.android.com/reference/android/media/session/PlaybackState#ACTION_SKIP_TO_QUEUE_ITEM>
pub const PlaybackState_ACTION_SKIP_TO_QUEUE_ITEM : Int64 = 4096L

///|
/// Docs: <https://developer.android.com/reference/android/media/session/PlaybackState#ACTION_STOP>
pub const PlaybackState_ACTION_STOP : Int64 = 1L

///|
let f_playback_state__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/session/PlaybackState", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/media/session/PlaybackState;>;
/// Docs: <https://developer.android.com/reference/android/media/session/PlaybackState#CREATOR>
pub fn PlaybackState::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_playback_state__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/media/session/PlaybackState#PLAYBACK_POSITION_UNKNOWN>
pub const PlaybackState_PLAYBACK_POSITION_UNKNOWN : Int64 = -1L

///|
/// Docs: <https://developer.android.com/reference/android/media/session/PlaybackState#STATE_BUFFERING>
pub const PlaybackState_STATE_BUFFERING : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/android/media/session/PlaybackState#STATE_CONNECTING>
pub const PlaybackState_STATE_CONNECTING : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/media/session/PlaybackState#STATE_ERROR>
pub const PlaybackState_STATE_ERROR : Int32 = 7

///|
/// Docs: <https://developer.android.com/reference/android/media/session/PlaybackState#STATE_FAST_FORWARDING>
pub const PlaybackState_STATE_FAST_FORWARDING : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/media/session/PlaybackState#STATE_NONE>
pub const PlaybackState_STATE_NONE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/media/session/PlaybackState#STATE_PAUSED>
pub const PlaybackState_STATE_PAUSED : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/session/PlaybackState#STATE_PLAYING>
pub const PlaybackState_STATE_PLAYING : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/media/session/PlaybackState#STATE_REWINDING>
pub const PlaybackState_STATE_REWINDING : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/media/session/PlaybackState#STATE_SKIPPING_TO_NEXT>
pub const PlaybackState_STATE_SKIPPING_TO_NEXT : Int32 = 10

///|
/// Docs: <https://developer.android.com/reference/android/media/session/PlaybackState#STATE_SKIPPING_TO_PREVIOUS>
pub const PlaybackState_STATE_SKIPPING_TO_PREVIOUS : Int32 = 9

///|
/// Docs: <https://developer.android.com/reference/android/media/session/PlaybackState#STATE_SKIPPING_TO_QUEUE_ITEM>
pub const PlaybackState_STATE_SKIPPING_TO_QUEUE_ITEM : Int32 = 11

///|
/// Docs: <https://developer.android.com/reference/android/media/session/PlaybackState#STATE_STOPPED>
pub const PlaybackState_STATE_STOPPED : Int32 = 1

///|
let m_playback_state__actions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/PlaybackState", b"getActions", b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/PlaybackState#getActions()>
pub fn PlaybackState::actions(self : PlaybackState) -> Int64 {
  let value = m_playback_state__actions.invoke_i64_0(self.0)
  value
}

///|
let m_playback_state__active_queue_item_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/PlaybackState", b"getActiveQueueItemId", b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/PlaybackState#getActiveQueueItemId()>
pub fn PlaybackState::active_queue_item_id(self : PlaybackState) -> Int64 {
  let value = m_playback_state__active_queue_item_id.invoke_i64_0(self.0)
  value
}

///|
let m_playback_state__buffered_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/PlaybackState", b"getBufferedPosition", b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/PlaybackState#getBufferedPosition()>
pub fn PlaybackState::buffered_position(self : PlaybackState) -> Int64 {
  let value = m_playback_state__buffered_position.invoke_i64_0(self.0)
  value
}

///|
let m_playback_state__custom_actions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/PlaybackState", b"getCustomActions", b"()Ljava/util/List;",
  false,
)

///|
/// signature: ()Ljava/util/List<Landroid/media/session/PlaybackState$CustomAction;>;
/// Docs: <https://developer.android.com/reference/android/media/session/PlaybackState#getCustomActions()>
pub fn PlaybackState::custom_actions(
  self : PlaybackState,
) -> @JavaUtil.List[PlaybackState_CustomAction]? {
  let value = m_playback_state__custom_actions.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
let m_playback_state__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/PlaybackState", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/PlaybackState#describeContents()>
pub fn PlaybackState::describe_contents(self : PlaybackState) -> Int32 {
  let value = m_playback_state__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_playback_state__error_message : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/PlaybackState", b"getErrorMessage", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/PlaybackState#getErrorMessage()>
pub fn PlaybackState::error_message(
  self : PlaybackState,
) -> @JavaLang.CharSequence? {
  let value = m_playback_state__error_message.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_playback_state__extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/PlaybackState", b"getExtras", b"()Landroid/os/Bundle;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/PlaybackState#getExtras()>
pub fn PlaybackState::extras(self : PlaybackState) -> @AndroidOs.Bundle? {
  let value = m_playback_state__extras.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Bundle::from_jobject(obj))
  }
}

///|
let m_playback_state__is_active : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/PlaybackState", b"isActive", b"()Z", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/session/PlaybackState#isActive()>
pub fn PlaybackState::is_active(
  self : PlaybackState,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_playback_state__is_active.invoke_bool_0(self.0)
  value
}

///|
pub fn PlaybackState::is_active_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_playback_state__last_position_update_time : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/PlaybackState", b"getLastPositionUpdateTime", b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/PlaybackState#getLastPositionUpdateTime()>
pub fn PlaybackState::last_position_update_time(self : PlaybackState) -> Int64 {
  let value = m_playback_state__last_position_update_time.invoke_i64_0(self.0)
  value
}

///|
let m_playback_state__playback_speed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/PlaybackState", b"getPlaybackSpeed", b"()F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/PlaybackState#getPlaybackSpeed()>
pub fn PlaybackState::playback_speed(self : PlaybackState) -> Float {
  let value = m_playback_state__playback_speed.invoke_f32_0(self.0)
  value
}

///|
let m_playback_state__position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/PlaybackState", b"getPosition", b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/PlaybackState#getPosition()>
pub fn PlaybackState::position(self : PlaybackState) -> Int64 {
  let value = m_playback_state__position.invoke_i64_0(self.0)
  value
}

///|
let m_playback_state__state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/PlaybackState", b"getState", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/PlaybackState#getState()>
pub fn PlaybackState::state(self : PlaybackState) -> Int32 {
  let value = m_playback_state__state.invoke_i32_0(self.0)
  value
}

///|
let m_playback_state__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/PlaybackState", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/PlaybackState#toString()>
pub fn PlaybackState::to_string_(self : PlaybackState) -> String? {
  let value = m_playback_state__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_playback_state__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/PlaybackState", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/PlaybackState#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] PlaybackState::write_to_parcel(
  self : PlaybackState,
  dest : T,
  flags : Int32,
) -> Unit {
  m_playback_state__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] PlaybackState::cast(
  obj : T,
) -> PlaybackState? {
  @JniRuntime.cast(obj.as_jobject())
}
