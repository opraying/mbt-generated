///|
/// Builder class for `PictureInPictureParams` objects.
/// Docs: <https://developer.android.com/reference/android/app/PictureInPictureParams.Builder>
/// java: android.app.PictureInPictureParams$Builder
pub struct PictureInPictureParams_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PictureInPictureParams_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PictureInPictureParams_Builder with fn from_jobject(
  obj,
) {
  PictureInPictureParams_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for PictureInPictureParams_Builder with fn static_class_name() {
  Some(b"android/app/PictureInPictureParams$Builder")
}

///|
pub impl Eq for PictureInPictureParams_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PictureInPictureParams_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PictureInPictureParams_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PictureInPictureParams_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PictureInPictureParams_Builder with Eq::{equal, not_equal}

///|
pub extend PictureInPictureParams_Builder with Hash::{hash_combine, hash}

///|
pub extend PictureInPictureParams_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for PictureInPictureParams_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PictureInPictureParams_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PictureInPictureParams_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsPictureInPictureParams_Builder {
  fn as_picture_in_picture_params_builder(Self) -> PictureInPictureParams_Builder
}

///|
pub impl IsPictureInPictureParams_Builder for PictureInPictureParams_Builder with fn as_picture_in_picture_params_builder(
  self,
) {
  self
}

///|
pub extend PictureInPictureParams_Builder with IsPictureInPictureParams_Builder::{
  as_picture_in_picture_params_builder,
}

///|
pub impl @JavaLang.IsObject for PictureInPictureParams_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PictureInPictureParams_Builder with @JavaLang.IsObject::{as_object}

///|
let m_picture_in_picture_params_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/PictureInPictureParams$Builder", b"build", b"()Landroid/app/PictureInPictureParams;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/PictureInPictureParams.Builder#build()>
pub fn PictureInPictureParams_Builder::build(
  self : PictureInPictureParams_Builder,
) -> PictureInPictureParams? {
  let value = m_picture_in_picture_params_builder__build.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(PictureInPictureParams::from_jobject(obj))
  }
}

///|
let m_picture_in_picture_params_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/PictureInPictureParams$Builder", b"<init>", b"()V", false,
)

///|
/// Default constructor
/// Docs: <https://developer.android.com/reference/android/app/PictureInPictureParams.Builder#Builder()>
pub fn PictureInPictureParams_Builder::new() -> PictureInPictureParams_Builder {
  let made = m_picture_in_picture_params_builder__new.invoke_new_0()
  match made {
    Some(obj) => PictureInPictureParams_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PictureInPictureParams_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_picture_in_picture_params_builder__new_picture_in_picture_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/PictureInPictureParams$Builder", b"<init>", b"(Landroid/app/PictureInPictureParams;)V",
  false,
)

///|
/// Copy constructor
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/PictureInPictureParams.Builder#Builder(android.app.PictureInPictureParams)>
pub fn[T : IsPictureInPictureParams] PictureInPictureParams_Builder::new_picture_in_picture_params(
  original : T,
) -> PictureInPictureParams_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let made = m_picture_in_picture_params_builder__new_picture_in_picture_params.invoke_new_obj(
    original.as_picture_in_picture_params().as_jobject(),
  )
  match made {
    Some(obj) => PictureInPictureParams_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PictureInPictureParams_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn PictureInPictureParams_Builder::new_picture_in_picture_params_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_picture_in_picture_params_builder__set_actions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/PictureInPictureParams$Builder", b"setActions", b"(Ljava/util/List;)Landroid/app/PictureInPictureParams$Builder;",
  false,
)

///|
/// Sets the user actions.
/// signature: (Ljava/util/List<Landroid/app/RemoteAction;>;)Landroid/app/PictureInPictureParams$Builder;
/// Docs: <https://developer.android.com/reference/android/app/PictureInPictureParams.Builder#setActions(java.util.List)>
pub fn[T : @JavaUtil.IsList] PictureInPictureParams_Builder::set_actions(
  self : PictureInPictureParams_Builder,
  actions : T,
) -> PictureInPictureParams_Builder {
  let value = m_picture_in_picture_params_builder__set_actions.invoke_obj_obj(
    self.0,
    actions.as_list().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      PictureInPictureParams_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PictureInPictureParams_Builder::from_jobject(obj)
  }
}

///|
let m_picture_in_picture_params_builder__set_aspect_ratio : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/PictureInPictureParams$Builder", b"setAspectRatio", b"(Landroid/util/Rational;)Landroid/app/PictureInPictureParams$Builder;",
  false,
)

///|
/// Sets the aspect ratio.
/// Docs: <https://developer.android.com/reference/android/app/PictureInPictureParams.Builder#setAspectRatio(android.util.Rational)>
pub fn[T : @AndroidUtil.IsRational] PictureInPictureParams_Builder::set_aspect_ratio(
  self : PictureInPictureParams_Builder,
  aspect_ratio : T,
) -> PictureInPictureParams_Builder {
  let value = m_picture_in_picture_params_builder__set_aspect_ratio.invoke_obj_obj(
    self.0,
    aspect_ratio.as_rational().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      PictureInPictureParams_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PictureInPictureParams_Builder::from_jobject(obj)
  }
}

///|
let m_picture_in_picture_params_builder__set_auto_enter_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/PictureInPictureParams$Builder", b"setAutoEnterEnabled", b"(Z)Landroid/app/PictureInPictureParams$Builder;",
  false,
)

///|
/// Sets whether the system will automatically put the activity in picture-in-picture mode without needing/waiting for the activity to call `Activity#enterPictureInPictureMode(PictureInPictureParams)`.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/PictureInPictureParams.Builder#setAutoEnterEnabled(boolean)>
pub fn PictureInPictureParams_Builder::set_auto_enter_enabled(
  self : PictureInPictureParams_Builder,
  auto_enter_enabled : Bool,
) -> PictureInPictureParams_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_picture_in_picture_params_builder__set_auto_enter_enabled.borrow_args(
    1,
  )
  args.set_bool(0, auto_enter_enabled)
  let value = m_picture_in_picture_params_builder__set_auto_enter_enabled.invoke_obj(
    self.0,
    args,
  )
  m_picture_in_picture_params_builder__set_auto_enter_enabled.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      PictureInPictureParams_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PictureInPictureParams_Builder::from_jobject(obj)
  }
}

///|
pub fn PictureInPictureParams_Builder::set_auto_enter_enabled_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_picture_in_picture_params_builder__set_close_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/PictureInPictureParams$Builder", b"setCloseAction", b"(Landroid/app/RemoteAction;)Landroid/app/PictureInPictureParams$Builder;",
  false,
)

///|
/// Sets a close action that should be invoked before the default close PiP action.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/PictureInPictureParams.Builder#setCloseAction(android.app.RemoteAction)>
pub fn[T : IsRemoteAction] PictureInPictureParams_Builder::set_close_action(
  self : PictureInPictureParams_Builder,
  action : T?,
) -> PictureInPictureParams_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let held0 = match action {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_remote_action().as_jobject()
  }
  let value = m_picture_in_picture_params_builder__set_close_action.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      PictureInPictureParams_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PictureInPictureParams_Builder::from_jobject(obj)
  }
}

///|
pub fn PictureInPictureParams_Builder::set_close_action_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_picture_in_picture_params_builder__set_expanded_aspect_ratio : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/PictureInPictureParams$Builder", b"setExpandedAspectRatio", b"(Landroid/util/Rational;)Landroid/app/PictureInPictureParams$Builder;",
  false,
)

///|
/// Sets the aspect ratio for the expanded picture-in-picture mode.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/PictureInPictureParams.Builder#setExpandedAspectRatio(android.util.Rational)>
pub fn[T : @AndroidUtil.IsRational] PictureInPictureParams_Builder::set_expanded_aspect_ratio(
  self : PictureInPictureParams_Builder,
  expanded_aspect_ratio : T?,
) -> PictureInPictureParams_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let held0 = match expanded_aspect_ratio {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_rational().as_jobject()
  }
  let value = m_picture_in_picture_params_builder__set_expanded_aspect_ratio.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      PictureInPictureParams_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PictureInPictureParams_Builder::from_jobject(obj)
  }
}

///|
pub fn PictureInPictureParams_Builder::set_expanded_aspect_ratio_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_picture_in_picture_params_builder__set_seamless_resize_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/PictureInPictureParams$Builder", b"setSeamlessResizeEnabled", b"(Z)Landroid/app/PictureInPictureParams$Builder;",
  false,
)

///|
/// Sets whether the system can seamlessly resize the window while the activity is in picture-in-picture mode.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/PictureInPictureParams.Builder#setSeamlessResizeEnabled(boolean)>
pub fn PictureInPictureParams_Builder::set_seamless_resize_enabled(
  self : PictureInPictureParams_Builder,
  seamless_resize_enabled : Bool,
) -> PictureInPictureParams_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_picture_in_picture_params_builder__set_seamless_resize_enabled.borrow_args(
    1,
  )
  args.set_bool(0, seamless_resize_enabled)
  let value = m_picture_in_picture_params_builder__set_seamless_resize_enabled.invoke_obj(
    self.0,
    args,
  )
  m_picture_in_picture_params_builder__set_seamless_resize_enabled.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      PictureInPictureParams_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PictureInPictureParams_Builder::from_jobject(obj)
  }
}

///|
pub fn PictureInPictureParams_Builder::set_seamless_resize_enabled_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_picture_in_picture_params_builder__set_source_rect_hint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/PictureInPictureParams$Builder", b"setSourceRectHint", b"(Landroid/graphics/Rect;)Landroid/app/PictureInPictureParams$Builder;",
  false,
)

///|
/// Sets the window-coordinate bounds of an activity transitioning to picture-in-picture.
/// Docs: <https://developer.android.com/reference/android/app/PictureInPictureParams.Builder#setSourceRectHint(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] PictureInPictureParams_Builder::set_source_rect_hint(
  self : PictureInPictureParams_Builder,
  launch_bounds : T,
) -> PictureInPictureParams_Builder {
  let value = m_picture_in_picture_params_builder__set_source_rect_hint.invoke_obj_obj(
    self.0,
    launch_bounds.as_rect().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      PictureInPictureParams_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PictureInPictureParams_Builder::from_jobject(obj)
  }
}

///|
let m_picture_in_picture_params_builder__set_subtitle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/PictureInPictureParams$Builder", b"setSubtitle", b"(Ljava/lang/CharSequence;)Landroid/app/PictureInPictureParams$Builder;",
  false,
)

///|
/// Sets a subtitle for the picture-in-picture window, which may be displayed by the system to give the user more detailed information about what this PIP is displaying. Setting a title
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/PictureInPictureParams.Builder#setSubtitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] PictureInPictureParams_Builder::set_subtitle(
  self : PictureInPictureParams_Builder,
  subtitle : T,
) -> PictureInPictureParams_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_picture_in_picture_params_builder__set_subtitle.invoke_obj_obj(
    self.0,
    subtitle.to_char_sequence(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      PictureInPictureParams_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PictureInPictureParams_Builder::from_jobject(obj)
  }
}

///|
pub fn PictureInPictureParams_Builder::set_subtitle_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_picture_in_picture_params_builder__set_title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/PictureInPictureParams$Builder", b"setTitle", b"(Ljava/lang/CharSequence;)Landroid/app/PictureInPictureParams$Builder;",
  false,
)

///|
/// Sets a title for the picture-in-picture window, which may be displayed by the system to give the user information about what this PIP is generally being used for.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/PictureInPictureParams.Builder#setTitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] PictureInPictureParams_Builder::set_title(
  self : PictureInPictureParams_Builder,
  title : T,
) -> PictureInPictureParams_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_picture_in_picture_params_builder__set_title.invoke_obj_obj(
    self.0,
    title.to_char_sequence(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      PictureInPictureParams_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PictureInPictureParams_Builder::from_jobject(obj)
  }
}

///|
pub fn PictureInPictureParams_Builder::set_title_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject] PictureInPictureParams_Builder::cast(
  obj : T,
) -> PictureInPictureParams_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
