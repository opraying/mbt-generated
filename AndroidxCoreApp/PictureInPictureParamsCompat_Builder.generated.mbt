///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/PictureInPictureParamsCompat.Builder>
/// java: androidx.core.app.PictureInPictureParamsCompat$Builder
pub struct PictureInPictureParamsCompat_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PictureInPictureParamsCompat_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PictureInPictureParamsCompat_Builder with fn from_jobject(
  obj,
) {
  PictureInPictureParamsCompat_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for PictureInPictureParamsCompat_Builder with fn static_class_name() {
  Some(b"androidx/core/app/PictureInPictureParamsCompat$Builder")
}

///|
pub impl Eq for PictureInPictureParamsCompat_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PictureInPictureParamsCompat_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PictureInPictureParamsCompat_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PictureInPictureParamsCompat_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PictureInPictureParamsCompat_Builder with Eq::{equal, not_equal}

///|
pub extend PictureInPictureParamsCompat_Builder with Hash::{hash_combine, hash}

///|
pub extend PictureInPictureParamsCompat_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for PictureInPictureParamsCompat_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "PictureInPictureParamsCompat_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PictureInPictureParamsCompat_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsPictureInPictureParamsCompat_Builder {
  fn as_picture_in_picture_params_compat_builder(Self) -> PictureInPictureParamsCompat_Builder
}

///|
pub impl IsPictureInPictureParamsCompat_Builder for PictureInPictureParamsCompat_Builder with fn as_picture_in_picture_params_compat_builder(
  self,
) {
  self
}

///|
pub extend PictureInPictureParamsCompat_Builder with IsPictureInPictureParamsCompat_Builder::{
  as_picture_in_picture_params_compat_builder,
}

///|
pub impl @JavaLang.IsObject for PictureInPictureParamsCompat_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PictureInPictureParamsCompat_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_picture_in_picture_params_compat_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/PictureInPictureParamsCompat$Builder", b"build", b"()Landroidx/core/app/PictureInPictureParamsCompat;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/PictureInPictureParamsCompat.Builder#build()>
pub fn PictureInPictureParamsCompat_Builder::build(
  self : PictureInPictureParamsCompat_Builder,
) -> PictureInPictureParamsCompat {
  let value = m_picture_in_picture_params_compat_builder__build.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      PictureInPictureParamsCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PictureInPictureParamsCompat::from_jobject(obj)
  }
}

///|
let m_picture_in_picture_params_compat_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/PictureInPictureParamsCompat$Builder", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/PictureInPictureParamsCompat.Builder#Builder()>
pub fn PictureInPictureParamsCompat_Builder::new() -> PictureInPictureParamsCompat_Builder {
  let made = m_picture_in_picture_params_compat_builder__new.invoke_new_0()
  match made {
    Some(obj) => PictureInPictureParamsCompat_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PictureInPictureParamsCompat_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_picture_in_picture_params_compat_builder__set_actions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/PictureInPictureParamsCompat$Builder", b"setActions", b"(Ljava/util/List;)Landroidx/core/app/PictureInPictureParamsCompat$Builder;",
  false,
)

///|
/// signature: (Ljava/util/List<Landroid/app/RemoteAction;>;)Landroidx/core/app/PictureInPictureParamsCompat$Builder;
/// Docs: <https://developer.android.com/reference/androidx/core/app/PictureInPictureParamsCompat.Builder#setActions(java.util.List)>
pub fn[T : @JavaUtil.IsList] PictureInPictureParamsCompat_Builder::set_actions(
  self : PictureInPictureParamsCompat_Builder,
  actions : T,
) -> PictureInPictureParamsCompat_Builder {
  let value = m_picture_in_picture_params_compat_builder__set_actions.invoke_obj_obj(
    self.0,
    actions.as_list().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      PictureInPictureParamsCompat_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => PictureInPictureParamsCompat_Builder::from_jobject(obj)
  }
}

///|
let m_picture_in_picture_params_compat_builder__set_aspect_ratio : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/PictureInPictureParamsCompat$Builder", b"setAspectRatio", b"(Landroid/util/Rational;)Landroidx/core/app/PictureInPictureParamsCompat$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/PictureInPictureParamsCompat.Builder#setAspectRatio(android.util.Rational)>
pub fn[T : @AndroidUtil.IsRational] PictureInPictureParamsCompat_Builder::set_aspect_ratio(
  self : PictureInPictureParamsCompat_Builder,
  aspect_ratio : T?,
) -> PictureInPictureParamsCompat_Builder {
  let held0 = match aspect_ratio {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_rational().as_jobject()
  }
  let value = m_picture_in_picture_params_compat_builder__set_aspect_ratio.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      PictureInPictureParamsCompat_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => PictureInPictureParamsCompat_Builder::from_jobject(obj)
  }
}

///|
let m_picture_in_picture_params_compat_builder__set_close_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/PictureInPictureParamsCompat$Builder", b"setCloseAction", b"(Landroid/app/RemoteAction;)Landroidx/core/app/PictureInPictureParamsCompat$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/PictureInPictureParamsCompat.Builder#setCloseAction(android.app.RemoteAction)>
pub fn[T : @AndroidApp.IsRemoteAction] PictureInPictureParamsCompat_Builder::set_close_action(
  self : PictureInPictureParamsCompat_Builder,
  close_action : T?,
) -> PictureInPictureParamsCompat_Builder {
  let held0 = match close_action {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_remote_action().as_jobject()
  }
  let value = m_picture_in_picture_params_compat_builder__set_close_action.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      PictureInPictureParamsCompat_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => PictureInPictureParamsCompat_Builder::from_jobject(obj)
  }
}

///|
let m_picture_in_picture_params_compat_builder__set_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/PictureInPictureParamsCompat$Builder", b"setEnabled", b"(Z)Landroidx/core/app/PictureInPictureParamsCompat$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/PictureInPictureParamsCompat.Builder#setEnabled(boolean)>
pub fn PictureInPictureParamsCompat_Builder::set_enabled(
  self : PictureInPictureParamsCompat_Builder,
  enabled : Bool,
) -> PictureInPictureParamsCompat_Builder {
  let args = m_picture_in_picture_params_compat_builder__set_enabled.borrow_args(
    1,
  )
  args.set_bool(0, enabled)
  let value = m_picture_in_picture_params_compat_builder__set_enabled.invoke_obj(
    self.0,
    args,
  )
  m_picture_in_picture_params_compat_builder__set_enabled.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      PictureInPictureParamsCompat_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => PictureInPictureParamsCompat_Builder::from_jobject(obj)
  }
}

///|
let m_picture_in_picture_params_compat_builder__set_expanded_aspect_ratio : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/PictureInPictureParamsCompat$Builder", b"setExpandedAspectRatio",
  b"(Landroid/util/Rational;)Landroidx/core/app/PictureInPictureParamsCompat$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/PictureInPictureParamsCompat.Builder#setExpandedAspectRatio(android.util.Rational)>
pub fn[T : @AndroidUtil.IsRational] PictureInPictureParamsCompat_Builder::set_expanded_aspect_ratio(
  self : PictureInPictureParamsCompat_Builder,
  expanded_aspect_ratio : T?,
) -> PictureInPictureParamsCompat_Builder {
  let held0 = match expanded_aspect_ratio {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_rational().as_jobject()
  }
  let value = m_picture_in_picture_params_compat_builder__set_expanded_aspect_ratio.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      PictureInPictureParamsCompat_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => PictureInPictureParamsCompat_Builder::from_jobject(obj)
  }
}

///|
let m_picture_in_picture_params_compat_builder__set_seamless_resize_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/PictureInPictureParamsCompat$Builder", b"setSeamlessResizeEnabled",
  b"(Z)Landroidx/core/app/PictureInPictureParamsCompat$Builder;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/PictureInPictureParamsCompat.Builder#setSeamlessResizeEnabled(boolean)>
pub fn PictureInPictureParamsCompat_Builder::set_seamless_resize_enabled(
  self : PictureInPictureParamsCompat_Builder,
  seamless_resize_enabled : Bool,
) -> PictureInPictureParamsCompat_Builder {
  let args = m_picture_in_picture_params_compat_builder__set_seamless_resize_enabled.borrow_args(
    1,
  )
  args.set_bool(0, seamless_resize_enabled)
  let value = m_picture_in_picture_params_compat_builder__set_seamless_resize_enabled.invoke_obj(
    self.0,
    args,
  )
  m_picture_in_picture_params_compat_builder__set_seamless_resize_enabled.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      PictureInPictureParamsCompat_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => PictureInPictureParamsCompat_Builder::from_jobject(obj)
  }
}

///|
let m_picture_in_picture_params_compat_builder__set_source_rect_hint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/PictureInPictureParamsCompat$Builder", b"setSourceRectHint",
  b"(Landroid/graphics/Rect;)Landroidx/core/app/PictureInPictureParamsCompat$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/PictureInPictureParamsCompat.Builder#setSourceRectHint(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] PictureInPictureParamsCompat_Builder::set_source_rect_hint(
  self : PictureInPictureParamsCompat_Builder,
  source_rect_hint : T?,
) -> PictureInPictureParamsCompat_Builder {
  let held0 = match source_rect_hint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_rect().as_jobject()
  }
  let value = m_picture_in_picture_params_compat_builder__set_source_rect_hint.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      PictureInPictureParamsCompat_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => PictureInPictureParamsCompat_Builder::from_jobject(obj)
  }
}

///|
let m_picture_in_picture_params_compat_builder__set_sub_title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/PictureInPictureParamsCompat$Builder", b"setSubTitle", b"(Ljava/lang/CharSequence;)Landroidx/core/app/PictureInPictureParamsCompat$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/PictureInPictureParamsCompat.Builder#setSubTitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] PictureInPictureParamsCompat_Builder::set_sub_title(
  self : PictureInPictureParamsCompat_Builder,
  sub_title : T,
) -> PictureInPictureParamsCompat_Builder {
  let value = m_picture_in_picture_params_compat_builder__set_sub_title.invoke_obj_obj(
    self.0,
    sub_title.to_char_sequence(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      PictureInPictureParamsCompat_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => PictureInPictureParamsCompat_Builder::from_jobject(obj)
  }
}

///|
let m_picture_in_picture_params_compat_builder__set_title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/PictureInPictureParamsCompat$Builder", b"setTitle", b"(Ljava/lang/CharSequence;)Landroidx/core/app/PictureInPictureParamsCompat$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/PictureInPictureParamsCompat.Builder#setTitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] PictureInPictureParamsCompat_Builder::set_title(
  self : PictureInPictureParamsCompat_Builder,
  title : T,
) -> PictureInPictureParamsCompat_Builder {
  let value = m_picture_in_picture_params_compat_builder__set_title.invoke_obj_obj(
    self.0,
    title.to_char_sequence(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      PictureInPictureParamsCompat_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => PictureInPictureParamsCompat_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] PictureInPictureParamsCompat_Builder::cast(
  obj : T,
) -> PictureInPictureParamsCompat_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
