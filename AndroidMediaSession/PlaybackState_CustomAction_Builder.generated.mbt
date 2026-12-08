///|
/// Docs: <https://developer.android.com/reference/android/media/session/PlaybackState.CustomAction.Builder>
/// java: android.media.session.PlaybackState$CustomAction$Builder
pub struct PlaybackState_CustomAction_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PlaybackState_CustomAction_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PlaybackState_CustomAction_Builder with fn from_jobject(
  obj,
) {
  PlaybackState_CustomAction_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for PlaybackState_CustomAction_Builder with fn static_class_name() {
  Some(b"android/media/session/PlaybackState$CustomAction$Builder")
}

///|
pub impl Eq for PlaybackState_CustomAction_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PlaybackState_CustomAction_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PlaybackState_CustomAction_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PlaybackState_CustomAction_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PlaybackState_CustomAction_Builder with Eq::{equal, not_equal}

///|
pub extend PlaybackState_CustomAction_Builder with Hash::{hash_combine, hash}

///|
pub extend PlaybackState_CustomAction_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for PlaybackState_CustomAction_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "PlaybackState_CustomAction_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PlaybackState_CustomAction_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsPlaybackState_CustomAction_Builder {
  fn as_playback_state_custom_action_builder(Self) -> PlaybackState_CustomAction_Builder
}

///|
pub impl IsPlaybackState_CustomAction_Builder for PlaybackState_CustomAction_Builder with fn as_playback_state_custom_action_builder(
  self,
) {
  self
}

///|
pub extend PlaybackState_CustomAction_Builder with IsPlaybackState_CustomAction_Builder::{
  as_playback_state_custom_action_builder,
}

///|
pub impl @JavaLang.IsObject for PlaybackState_CustomAction_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PlaybackState_CustomAction_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_playback_state_custom_action_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/PlaybackState$CustomAction$Builder", b"build", b"()Landroid/media/session/PlaybackState$CustomAction;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/PlaybackState.CustomAction.Builder#build()>
pub fn PlaybackState_CustomAction_Builder::build(
  self : PlaybackState_CustomAction_Builder,
) -> PlaybackState_CustomAction? {
  let value = m_playback_state_custom_action_builder__build.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(PlaybackState_CustomAction::from_jobject(obj))
  }
}

///|
let m_playback_state_custom_action_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/PlaybackState$CustomAction$Builder", b"<init>", b"(Ljava/lang/String;Ljava/lang/CharSequence;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/PlaybackState.CustomAction.Builder#Builder(java.lang.String,%20java.lang.CharSequence,%20int)>
pub fn[T : @JavaLang.ToCharSequence] PlaybackState_CustomAction_Builder::new(
  action : String,
  name : T,
  icon : Int32,
) -> PlaybackState_CustomAction_Builder {
  let args = m_playback_state_custom_action_builder__new.borrow_args(3)
  args.set_string(0, action)
  let held1 = name.to_char_sequence()
  args.set_obj(1, held1)
  args.set_i32(2, icon)
  let made = m_playback_state_custom_action_builder__new.invoke_new(args)
  args.drop_locals()
  m_playback_state_custom_action_builder__new.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => PlaybackState_CustomAction_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PlaybackState_CustomAction_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_playback_state_custom_action_builder__set_extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/PlaybackState$CustomAction$Builder", b"setExtras", b"(Landroid/os/Bundle;)Landroid/media/session/PlaybackState$CustomAction$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/PlaybackState.CustomAction.Builder#setExtras(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] PlaybackState_CustomAction_Builder::set_extras(
  self : PlaybackState_CustomAction_Builder,
  extras : T,
) -> PlaybackState_CustomAction_Builder {
  let value = m_playback_state_custom_action_builder__set_extras.invoke_obj_obj(
    self.0,
    extras.as_bundle().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      PlaybackState_CustomAction_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => PlaybackState_CustomAction_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] PlaybackState_CustomAction_Builder::cast(
  obj : T,
) -> PlaybackState_CustomAction_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
