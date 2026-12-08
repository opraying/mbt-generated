///|
/// Docs: <https://developer.android.com/reference/android/media/session/PlaybackState.Builder>
/// java: android.media.session.PlaybackState$Builder
pub struct PlaybackState_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PlaybackState_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PlaybackState_Builder with fn from_jobject(
  obj,
) {
  PlaybackState_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for PlaybackState_Builder with fn static_class_name() {
  Some(b"android/media/session/PlaybackState$Builder")
}

///|
pub impl Eq for PlaybackState_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PlaybackState_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PlaybackState_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PlaybackState_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PlaybackState_Builder with Eq::{equal, not_equal}

///|
pub extend PlaybackState_Builder with Hash::{hash_combine, hash}

///|
pub extend PlaybackState_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for PlaybackState_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PlaybackState_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PlaybackState_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsPlaybackState_Builder {
  fn as_playback_state_builder(Self) -> PlaybackState_Builder
}

///|
pub impl IsPlaybackState_Builder for PlaybackState_Builder with fn as_playback_state_builder(
  self,
) {
  self
}

///|
pub extend PlaybackState_Builder with IsPlaybackState_Builder::{
  as_playback_state_builder,
}

///|
pub impl @JavaLang.IsObject for PlaybackState_Builder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PlaybackState_Builder with @JavaLang.IsObject::{as_object}

///|
let m_playback_state_builder__add_custom_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/PlaybackState$Builder", b"addCustomAction", b"(Landroid/media/session/PlaybackState$CustomAction;)Landroid/media/session/PlaybackState$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/PlaybackState.Builder#addCustomAction(android.media.session.PlaybackState.CustomAction)>
pub fn[T : IsPlaybackState_CustomAction] PlaybackState_Builder::add_custom_action(
  self : PlaybackState_Builder,
  custom_action : T,
) -> PlaybackState_Builder {
  let value = m_playback_state_builder__add_custom_action.invoke_obj_obj(
    self.0,
    custom_action.as_playback_state_custom_action().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      PlaybackState_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PlaybackState_Builder::from_jobject(obj)
  }
}

///|
let m_playback_state_builder__add_custom_action_string_string_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/PlaybackState$Builder", b"addCustomAction", b"(Ljava/lang/String;Ljava/lang/String;I)Landroid/media/session/PlaybackState$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/PlaybackState.Builder#addCustomAction(java.lang.String,%20java.lang.String,%20int)>
pub fn PlaybackState_Builder::add_custom_action_string_string_int(
  self : PlaybackState_Builder,
  action : String,
  name : String,
  icon : Int32,
) -> PlaybackState_Builder {
  let args = m_playback_state_builder__add_custom_action_string_string_int.borrow_args(
    3,
  )
  args.set_string(0, action)
  args.set_string(1, name)
  args.set_i32(2, icon)
  let value = m_playback_state_builder__add_custom_action_string_string_int.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_playback_state_builder__add_custom_action_string_string_int.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      PlaybackState_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PlaybackState_Builder::from_jobject(obj)
  }
}

///|
let m_playback_state_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/PlaybackState$Builder", b"build", b"()Landroid/media/session/PlaybackState;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/PlaybackState.Builder#build()>
pub fn PlaybackState_Builder::build(
  self : PlaybackState_Builder,
) -> PlaybackState? {
  let value = m_playback_state_builder__build.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(PlaybackState::from_jobject(obj))
  }
}

///|
let m_playback_state_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/PlaybackState$Builder", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/PlaybackState.Builder#Builder()>
pub fn PlaybackState_Builder::new() -> PlaybackState_Builder {
  let made = m_playback_state_builder__new.invoke_new_0()
  match made {
    Some(obj) => PlaybackState_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PlaybackState_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_playback_state_builder__new_playback_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/PlaybackState$Builder", b"<init>", b"(Landroid/media/session/PlaybackState;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/PlaybackState.Builder#Builder(android.media.session.PlaybackState)>
pub fn[T : IsPlaybackState] PlaybackState_Builder::new_playback_state(
  from : T,
) -> PlaybackState_Builder {
  let made = m_playback_state_builder__new_playback_state.invoke_new_obj(
    from.as_playback_state().as_jobject(),
  )
  match made {
    Some(obj) => PlaybackState_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PlaybackState_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_playback_state_builder__set_actions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/PlaybackState$Builder", b"setActions", b"(J)Landroid/media/session/PlaybackState$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/PlaybackState.Builder#setActions(long)>
pub fn PlaybackState_Builder::set_actions(
  self : PlaybackState_Builder,
  actions : Int64,
) -> PlaybackState_Builder {
  let value = m_playback_state_builder__set_actions.invoke_obj_i64(
    self.0,
    actions,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      PlaybackState_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PlaybackState_Builder::from_jobject(obj)
  }
}

///|
let m_playback_state_builder__set_active_queue_item_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/PlaybackState$Builder", b"setActiveQueueItemId", b"(J)Landroid/media/session/PlaybackState$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/PlaybackState.Builder#setActiveQueueItemId(long)>
pub fn PlaybackState_Builder::set_active_queue_item_id(
  self : PlaybackState_Builder,
  id : Int64,
) -> PlaybackState_Builder {
  let value = m_playback_state_builder__set_active_queue_item_id.invoke_obj_i64(
    self.0,
    id,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      PlaybackState_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PlaybackState_Builder::from_jobject(obj)
  }
}

///|
let m_playback_state_builder__set_buffered_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/PlaybackState$Builder", b"setBufferedPosition", b"(J)Landroid/media/session/PlaybackState$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/PlaybackState.Builder#setBufferedPosition(long)>
pub fn PlaybackState_Builder::set_buffered_position(
  self : PlaybackState_Builder,
  buffered_position : Int64,
) -> PlaybackState_Builder {
  let value = m_playback_state_builder__set_buffered_position.invoke_obj_i64(
    self.0,
    buffered_position,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      PlaybackState_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PlaybackState_Builder::from_jobject(obj)
  }
}

///|
let m_playback_state_builder__set_error_message : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/PlaybackState$Builder", b"setErrorMessage", b"(Ljava/lang/CharSequence;)Landroid/media/session/PlaybackState$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/PlaybackState.Builder#setErrorMessage(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] PlaybackState_Builder::set_error_message(
  self : PlaybackState_Builder,
  error : T,
) -> PlaybackState_Builder {
  let value = m_playback_state_builder__set_error_message.invoke_obj_obj(
    self.0,
    error.to_char_sequence(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      PlaybackState_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PlaybackState_Builder::from_jobject(obj)
  }
}

///|
let m_playback_state_builder__set_extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/PlaybackState$Builder", b"setExtras", b"(Landroid/os/Bundle;)Landroid/media/session/PlaybackState$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/PlaybackState.Builder#setExtras(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] PlaybackState_Builder::set_extras(
  self : PlaybackState_Builder,
  extras : T,
) -> PlaybackState_Builder {
  let value = m_playback_state_builder__set_extras.invoke_obj_obj(
    self.0,
    extras.as_bundle().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      PlaybackState_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PlaybackState_Builder::from_jobject(obj)
  }
}

///|
let m_playback_state_builder__set_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/PlaybackState$Builder", b"setState", b"(IJF)Landroid/media/session/PlaybackState$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/PlaybackState.Builder#setState(int,%20long,%20float)>
pub fn PlaybackState_Builder::set_state(
  self : PlaybackState_Builder,
  state : Int32,
  position : Int64,
  playback_speed : Float,
) -> PlaybackState_Builder {
  let args = m_playback_state_builder__set_state.borrow_args(3)
  args.set_i32(0, state)
  args.set_i64(1, position)
  args.set_f32(2, playback_speed)
  let value = m_playback_state_builder__set_state.invoke_obj(self.0, args)
  m_playback_state_builder__set_state.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      PlaybackState_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PlaybackState_Builder::from_jobject(obj)
  }
}

///|
let m_playback_state_builder__set_state_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/PlaybackState$Builder", b"setState", b"(IJFJ)Landroid/media/session/PlaybackState$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/PlaybackState.Builder#setState(int,%20long,%20float,%20long)>
pub fn PlaybackState_Builder::set_state_long(
  self : PlaybackState_Builder,
  state : Int32,
  position : Int64,
  playback_speed : Float,
  update_time : Int64,
) -> PlaybackState_Builder {
  let args = m_playback_state_builder__set_state_long.borrow_args(4)
  args.set_i32(0, state)
  args.set_i64(1, position)
  args.set_f32(2, playback_speed)
  args.set_i64(3, update_time)
  let value = m_playback_state_builder__set_state_long.invoke_obj(self.0, args)
  m_playback_state_builder__set_state_long.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      PlaybackState_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PlaybackState_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] PlaybackState_Builder::cast(
  obj : T,
) -> PlaybackState_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
