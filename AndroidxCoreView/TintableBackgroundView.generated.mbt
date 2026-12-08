///|
/// Interface which allows a `android.view.View` to receive background tinting calls from `ViewCompat` when running on API v20 devices or lower.
/// Docs: <https://developer.android.com/reference/androidx/core/view/TintableBackgroundView>
/// java: androidx.core.view.TintableBackgroundView
pub struct TintableBackgroundView(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TintableBackgroundView with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TintableBackgroundView with fn from_jobject(
  obj,
) {
  TintableBackgroundView(obj)
}

///|
pub impl @JniRuntime.JavaObject for TintableBackgroundView with fn static_class_name() {
  Some(b"androidx/core/view/TintableBackgroundView")
}

///|
pub impl Eq for TintableBackgroundView with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TintableBackgroundView with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TintableBackgroundView with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TintableBackgroundView with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TintableBackgroundView with Eq::{equal, not_equal}

///|
pub extend TintableBackgroundView with Hash::{hash_combine, hash}

///|
pub extend TintableBackgroundView with Show::{output, to_string}

///|
pub impl @debug.Debug for TintableBackgroundView with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TintableBackgroundView",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TintableBackgroundView with @debug.Debug::{to_repr}

///|
pub(open) trait IsTintableBackgroundView {
  fn as_tintable_background_view(Self) -> TintableBackgroundView
}

///|
pub impl IsTintableBackgroundView for TintableBackgroundView with fn as_tintable_background_view(
  self,
) {
  self
}

///|
pub extend TintableBackgroundView with IsTintableBackgroundView::{
  as_tintable_background_view,
}

///|
pub impl @JavaLang.IsObject for TintableBackgroundView with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TintableBackgroundView with @JavaLang.IsObject::{as_object}

///|
let m_tintable_background_view__set_support_background_tint_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/TintableBackgroundView", b"setSupportBackgroundTintList",
  b"(Landroid/content/res/ColorStateList;)V", false,
)

///|
/// Applies a tint to the background drawable.
/// Docs: <https://developer.android.com/reference/androidx/core/view/TintableBackgroundView#setSupportBackgroundTintList(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] TintableBackgroundView::set_support_background_tint_list(
  self : TintableBackgroundView,
  tint : T?,
) -> Unit {
  let held0 = match tint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_color_state_list().as_jobject()
  }
  m_tintable_background_view__set_support_background_tint_list.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
let m_tintable_background_view__set_support_background_tint_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/TintableBackgroundView", b"setSupportBackgroundTintMode",
  b"(Landroid/graphics/PorterDuff$Mode;)V", false,
)

///|
/// Specifies the blending mode used to apply the tint specified by `#setSupportBackgroundTintList(ColorStateList)`} to the background drawable.
/// Docs: <https://developer.android.com/reference/androidx/core/view/TintableBackgroundView#setSupportBackgroundTintMode(android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] TintableBackgroundView::set_support_background_tint_mode(
  self : TintableBackgroundView,
  tint_mode : T?,
) -> Unit {
  let held0 = match tint_mode {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_porter_duff_mode().as_jobject()
  }
  m_tintable_background_view__set_support_background_tint_mode.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
let m_tintable_background_view__support_background_tint_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/TintableBackgroundView", b"getSupportBackgroundTintList",
  b"()Landroid/content/res/ColorStateList;", false,
)

///|
/// Return the tint applied to the background drawable, if specified.
/// Docs: <https://developer.android.com/reference/androidx/core/view/TintableBackgroundView#getSupportBackgroundTintList()>
pub fn TintableBackgroundView::support_background_tint_list(
  self : TintableBackgroundView,
) -> @AndroidContentRes.ColorStateList? {
  let value = m_tintable_background_view__support_background_tint_list.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidContentRes.ColorStateList::from_jobject(obj))
  }
}

///|
let m_tintable_background_view__support_background_tint_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/TintableBackgroundView", b"getSupportBackgroundTintMode",
  b"()Landroid/graphics/PorterDuff$Mode;", false,
)

///|
/// Return the blending mode used to apply the tint to the background drawable, if specified.
/// Docs: <https://developer.android.com/reference/androidx/core/view/TintableBackgroundView#getSupportBackgroundTintMode()>
pub fn TintableBackgroundView::support_background_tint_mode(
  self : TintableBackgroundView,
) -> @AndroidGraphics.PorterDuff_Mode? {
  let value = m_tintable_background_view__support_background_tint_mode.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.PorterDuff_Mode::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TintableBackgroundView::cast(
  obj : T,
) -> TintableBackgroundView? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.core.view.TintableBackgroundView`.
pub fn TintableBackgroundView::implement(
  set_support_background_tint_list? : (@AndroidContentRes.ColorStateList?) -> Unit raise?,
  support_background_tint_list? : () -> @AndroidContentRes.ColorStateList? raise?,
  set_support_background_tint_mode? : (@AndroidGraphics.PorterDuff_Mode?) -> Unit raise?,
  support_background_tint_mode? : () -> @AndroidGraphics.PorterDuff_Mode? raise?,
) -> TintableBackgroundView raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/core/view/TintableBackgroundView"],
    (__sig, __args) => {
      if __sig ==
        "setSupportBackgroundTintList(Landroid/content/res/ColorStateList;)V" &&
        __args.length() >= 1 {
        match set_support_background_tint_list {
          None => None
          Some(__cb) => {
            let __a0 : @AndroidContentRes.ColorStateList? = match __args[0] {
              None => None
              Some(obj) =>
                Some(@AndroidContentRes.ColorStateList::from_jobject(obj))
            }
            __cb(__a0)
            None
          }
        }
      } else if __sig ==
        "getSupportBackgroundTintList()Landroid/content/res/ColorStateList;" {
        match support_background_tint_list {
          None => None
          Some(__cb) =>
            match __cb() {
              None => None
              Some(__v) => Some(__v.as_jobject())
            }
        }
      } else if __sig ==
        "setSupportBackgroundTintMode(Landroid/graphics/PorterDuff$Mode;)V" &&
        __args.length() >= 1 {
        match set_support_background_tint_mode {
          None => None
          Some(__cb) => {
            let __a0 : @AndroidGraphics.PorterDuff_Mode? = match __args[0] {
              None => None
              Some(obj) =>
                Some(@AndroidGraphics.PorterDuff_Mode::from_jobject(obj))
            }
            __cb(__a0)
            None
          }
        }
      } else if __sig ==
        "getSupportBackgroundTintMode()Landroid/graphics/PorterDuff$Mode;" {
        match support_background_tint_mode {
          None => None
          Some(__cb) =>
            match __cb() {
              None => None
              Some(__v) => Some(__v.as_jobject())
            }
        }
      } else {
        None
      }
    },
  )
  TintableBackgroundView::from_jobject(__proxy)
}
