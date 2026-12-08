///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/PictureInPictureParamsCompat>
/// java: androidx.core.app.PictureInPictureParamsCompat
pub struct PictureInPictureParamsCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PictureInPictureParamsCompat with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PictureInPictureParamsCompat with fn from_jobject(
  obj,
) {
  PictureInPictureParamsCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for PictureInPictureParamsCompat with fn static_class_name() {
  Some(b"androidx/core/app/PictureInPictureParamsCompat")
}

///|
pub impl Eq for PictureInPictureParamsCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PictureInPictureParamsCompat with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PictureInPictureParamsCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PictureInPictureParamsCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PictureInPictureParamsCompat with Eq::{equal, not_equal}

///|
pub extend PictureInPictureParamsCompat with Hash::{hash_combine, hash}

///|
pub extend PictureInPictureParamsCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for PictureInPictureParamsCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PictureInPictureParamsCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PictureInPictureParamsCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsPictureInPictureParamsCompat {
  fn as_picture_in_picture_params_compat(Self) -> PictureInPictureParamsCompat
}

///|
pub impl IsPictureInPictureParamsCompat for PictureInPictureParamsCompat with fn as_picture_in_picture_params_compat(
  self,
) {
  self
}

///|
pub extend PictureInPictureParamsCompat with IsPictureInPictureParamsCompat::{
  as_picture_in_picture_params_compat,
}

///|
pub impl @JavaLang.IsObject for PictureInPictureParamsCompat with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PictureInPictureParamsCompat with @JavaLang.IsObject::{as_object}

///|
let m_picture_in_picture_params_compat__actions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/PictureInPictureParamsCompat", b"getActions", b"()Ljava/util/List;",
  false,
)

///|
/// signature: ()Ljava/util/List<Landroid/app/RemoteAction;>;
/// Docs: <https://developer.android.com/reference/androidx/core/app/PictureInPictureParamsCompat#getActions()>
pub fn PictureInPictureParamsCompat::actions(
  self : PictureInPictureParamsCompat,
) -> @JavaUtil.List[@AndroidApp.RemoteAction] {
  let value = m_picture_in_picture_params_compat__actions.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_picture_in_picture_params_compat__aspect_ratio : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/PictureInPictureParamsCompat", b"getAspectRatio", b"()Landroid/util/Rational;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/PictureInPictureParamsCompat#getAspectRatio()>
pub fn PictureInPictureParamsCompat::aspect_ratio(
  self : PictureInPictureParamsCompat,
) -> @AndroidUtil.Rational? {
  let value = m_picture_in_picture_params_compat__aspect_ratio.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidUtil.Rational::from_jobject(obj))
  }
}

///|
let m_picture_in_picture_params_compat__close_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/PictureInPictureParamsCompat", b"getCloseAction", b"()Landroid/app/RemoteAction;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/PictureInPictureParamsCompat#getCloseAction()>
pub fn PictureInPictureParamsCompat::close_action(
  self : PictureInPictureParamsCompat,
) -> @AndroidApp.RemoteAction? {
  let value = m_picture_in_picture_params_compat__close_action.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidApp.RemoteAction::from_jobject(obj))
  }
}

///|
let m_picture_in_picture_params_compat__expanded_aspect_ratio : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/PictureInPictureParamsCompat", b"getExpandedAspectRatio", b"()Landroid/util/Rational;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/PictureInPictureParamsCompat#getExpandedAspectRatio()>
pub fn PictureInPictureParamsCompat::expanded_aspect_ratio(
  self : PictureInPictureParamsCompat,
) -> @AndroidUtil.Rational? {
  let value = m_picture_in_picture_params_compat__expanded_aspect_ratio.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidUtil.Rational::from_jobject(obj))
  }
}

///|
let m_picture_in_picture_params_compat__is_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/PictureInPictureParamsCompat", b"isEnabled", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/PictureInPictureParamsCompat#isEnabled()>
pub fn PictureInPictureParamsCompat::is_enabled(
  self : PictureInPictureParamsCompat,
) -> Bool {
  let value = m_picture_in_picture_params_compat__is_enabled.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_picture_in_picture_params_compat__is_seamless_resize_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/PictureInPictureParamsCompat", b"isSeamlessResizeEnabled",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/PictureInPictureParamsCompat#isSeamlessResizeEnabled()>
pub fn PictureInPictureParamsCompat::is_seamless_resize_enabled(
  self : PictureInPictureParamsCompat,
) -> Bool {
  let value = m_picture_in_picture_params_compat__is_seamless_resize_enabled.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_picture_in_picture_params_compat__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/PictureInPictureParamsCompat", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/PictureInPictureParamsCompat#PictureInPictureParamsCompat()>
pub fn PictureInPictureParamsCompat::new() -> PictureInPictureParamsCompat {
  let made = m_picture_in_picture_params_compat__new.invoke_new_0()
  match made {
    Some(obj) => PictureInPictureParamsCompat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PictureInPictureParamsCompat::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_picture_in_picture_params_compat__new_bool_rational_list_rect_bool_remote_action_rational_char_sequence_char_sequence : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/PictureInPictureParamsCompat", b"<init>", b"(ZLandroid/util/Rational;Ljava/util/List;Landroid/graphics/Rect;ZLandroid/app/RemoteAction;Landroid/util/Rational;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V",
  false,
)

///|
/// signature: (ZLandroid/util/Rational;Ljava/util/List<Landroid/app/RemoteAction;>;Landroid/graphics/Rect;ZLandroid/app/RemoteAction;Landroid/util/Rational;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V
/// Docs: <https://developer.android.com/reference/androidx/core/app/PictureInPictureParamsCompat#PictureInPictureParamsCompat(boolean,%20android.util.Rational,%20java.util.List,%20android.graphics.Rect,%20boolean,%20android.app.RemoteAction,%20android.util.Rational,%20java.lang.CharSequence,%20java.lang.CharSequence)>
pub fn[
  T1 : @AndroidUtil.IsRational,
  T2 : @JavaUtil.IsList,
  T3 : @AndroidGraphics.IsRect,
  T5 : @AndroidApp.IsRemoteAction,
  T6 : @AndroidUtil.IsRational,
  T7 : @JavaLang.ToCharSequence,
  T8 : @JavaLang.ToCharSequence,
] PictureInPictureParamsCompat::new_bool_rational_list_rect_bool_remote_action_rational_char_sequence_char_sequence(
  is_enabled : Bool,
  aspect_ratio : T1?,
  actions : T2,
  source_rect_hint : T3?,
  is_seamless_resize_enabled : Bool,
  close_action : T5?,
  expanded_aspect_ratio : T6?,
  title : T7,
  sub_title : T8,
) -> PictureInPictureParamsCompat {
  let args = m_picture_in_picture_params_compat__new_bool_rational_list_rect_bool_remote_action_rational_char_sequence_char_sequence.borrow_args(
    9,
  )
  args.set_bool(0, is_enabled)
  let held1 = match aspect_ratio {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_rational().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = actions.as_list().as_jobject()
  args.set_obj(2, held2)
  let held3 = match source_rect_hint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_rect().as_jobject()
  }
  args.set_obj(3, held3)
  args.set_bool(4, is_seamless_resize_enabled)
  let held5 = match close_action {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_remote_action().as_jobject()
  }
  args.set_obj(5, held5)
  let held6 = match expanded_aspect_ratio {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_rational().as_jobject()
  }
  args.set_obj(6, held6)
  let held7 = title.to_char_sequence()
  args.set_obj(7, held7)
  let held8 = sub_title.to_char_sequence()
  args.set_obj(8, held8)
  let made = m_picture_in_picture_params_compat__new_bool_rational_list_rect_bool_remote_action_rational_char_sequence_char_sequence.invoke_new(
    args,
  )
  m_picture_in_picture_params_compat__new_bool_rational_list_rect_bool_remote_action_rational_char_sequence_char_sequence.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held5)
  @JniRuntime.keepalive(held6)
  @JniRuntime.keepalive(held7)
  @JniRuntime.keepalive(held8)
  match made {
    Some(obj) => PictureInPictureParamsCompat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PictureInPictureParamsCompat::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_picture_in_picture_params_compat__source_rect_hint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/PictureInPictureParamsCompat", b"getSourceRectHint", b"()Landroid/graphics/Rect;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/PictureInPictureParamsCompat#getSourceRectHint()>
pub fn PictureInPictureParamsCompat::source_rect_hint(
  self : PictureInPictureParamsCompat,
) -> @AndroidGraphics.Rect? {
  let value = m_picture_in_picture_params_compat__source_rect_hint.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Rect::from_jobject(obj))
  }
}

///|
let m_picture_in_picture_params_compat__sub_title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/PictureInPictureParamsCompat", b"getSubTitle", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/PictureInPictureParamsCompat#getSubTitle()>
pub fn PictureInPictureParamsCompat::sub_title(
  self : PictureInPictureParamsCompat,
) -> @JavaLang.CharSequence? {
  let value = m_picture_in_picture_params_compat__sub_title.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_picture_in_picture_params_compat__title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/PictureInPictureParamsCompat", b"getTitle", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/PictureInPictureParamsCompat#getTitle()>
pub fn PictureInPictureParamsCompat::title(
  self : PictureInPictureParamsCompat,
) -> @JavaLang.CharSequence? {
  let value = m_picture_in_picture_params_compat__title.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_picture_in_picture_params_compat__to_picture_in_picture_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/PictureInPictureParamsCompat", b"toPictureInPictureParams",
  b"()Landroid/app/PictureInPictureParams;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/PictureInPictureParamsCompat#toPictureInPictureParams()>
pub fn PictureInPictureParamsCompat::to_picture_in_picture_params(
  self : PictureInPictureParamsCompat,
) -> @AndroidApp.PictureInPictureParams {
  let value = m_picture_in_picture_params_compat__to_picture_in_picture_params.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidApp.PictureInPictureParams::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => @AndroidApp.PictureInPictureParams::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] PictureInPictureParamsCompat::cast(
  obj : T,
) -> PictureInPictureParamsCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
