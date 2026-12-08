///|
/// Docs: <https://developer.android.com/reference/android/media/session/PlaybackState.CustomAction>
/// java: android.media.session.PlaybackState$CustomAction
pub struct PlaybackState_CustomAction(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PlaybackState_CustomAction with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PlaybackState_CustomAction with fn from_jobject(
  obj,
) {
  PlaybackState_CustomAction(obj)
}

///|
pub impl @JniRuntime.JavaObject for PlaybackState_CustomAction with fn static_class_name() {
  Some(b"android/media/session/PlaybackState$CustomAction")
}

///|
pub impl Eq for PlaybackState_CustomAction with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PlaybackState_CustomAction with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PlaybackState_CustomAction with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PlaybackState_CustomAction with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PlaybackState_CustomAction with Eq::{equal, not_equal}

///|
pub extend PlaybackState_CustomAction with Hash::{hash_combine, hash}

///|
pub extend PlaybackState_CustomAction with Show::{output, to_string}

///|
pub impl @debug.Debug for PlaybackState_CustomAction with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PlaybackState_CustomAction",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PlaybackState_CustomAction with @debug.Debug::{to_repr}

///|
pub(open) trait IsPlaybackState_CustomAction {
  fn as_playback_state_custom_action(Self) -> PlaybackState_CustomAction
}

///|
pub impl IsPlaybackState_CustomAction for PlaybackState_CustomAction with fn as_playback_state_custom_action(
  self,
) {
  self
}

///|
pub extend PlaybackState_CustomAction with IsPlaybackState_CustomAction::{
  as_playback_state_custom_action,
}

///|
pub impl @AndroidOs.IsParcelable for PlaybackState_CustomAction with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend PlaybackState_CustomAction with @AndroidOs.IsParcelable::{
  as_parcelable,
}

///|
pub impl @JavaLang.IsObject for PlaybackState_CustomAction with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PlaybackState_CustomAction with @JavaLang.IsObject::{as_object}

///|
let f_playback_state_custom_action__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/session/PlaybackState$CustomAction", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/media/session/PlaybackState$CustomAction;>;
/// Docs: <https://developer.android.com/reference/android/media/session/PlaybackState.CustomAction#CREATOR>
pub fn PlaybackState_CustomAction::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_playback_state_custom_action__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
let m_playback_state_custom_action__action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/PlaybackState$CustomAction", b"getAction", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/PlaybackState.CustomAction#getAction()>
pub fn PlaybackState_CustomAction::action(
  self : PlaybackState_CustomAction,
) -> String? {
  let value = m_playback_state_custom_action__action.invoke_string_0(self.0)
  value
}

///|
let m_playback_state_custom_action__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/PlaybackState$CustomAction", b"describeContents", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/PlaybackState.CustomAction#describeContents()>
pub fn PlaybackState_CustomAction::describe_contents(
  self : PlaybackState_CustomAction,
) -> Int32 {
  let value = m_playback_state_custom_action__describe_contents.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_playback_state_custom_action__extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/PlaybackState$CustomAction", b"getExtras", b"()Landroid/os/Bundle;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/PlaybackState.CustomAction#getExtras()>
pub fn PlaybackState_CustomAction::extras(
  self : PlaybackState_CustomAction,
) -> @AndroidOs.Bundle? {
  let value = m_playback_state_custom_action__extras.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Bundle::from_jobject(obj))
  }
}

///|
let m_playback_state_custom_action__icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/PlaybackState$CustomAction", b"getIcon", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/PlaybackState.CustomAction#getIcon()>
pub fn PlaybackState_CustomAction::icon(
  self : PlaybackState_CustomAction,
) -> Int32 {
  let value = m_playback_state_custom_action__icon.invoke_i32_0(self.0)
  value
}

///|
let m_playback_state_custom_action__name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/PlaybackState$CustomAction", b"getName", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/PlaybackState.CustomAction#getName()>
pub fn PlaybackState_CustomAction::name(
  self : PlaybackState_CustomAction,
) -> @JavaLang.CharSequence? {
  let value = m_playback_state_custom_action__name.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_playback_state_custom_action__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/PlaybackState$CustomAction", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/PlaybackState.CustomAction#toString()>
pub fn PlaybackState_CustomAction::to_string_(
  self : PlaybackState_CustomAction,
) -> String? {
  let value = m_playback_state_custom_action__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_playback_state_custom_action__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/PlaybackState$CustomAction", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/PlaybackState.CustomAction#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] PlaybackState_CustomAction::write_to_parcel(
  self : PlaybackState_CustomAction,
  dest : T,
  flags : Int32,
) -> Unit {
  m_playback_state_custom_action__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] PlaybackState_CustomAction::cast(
  obj : T,
) -> PlaybackState_CustomAction? {
  @JniRuntime.cast(obj.as_jobject())
}
