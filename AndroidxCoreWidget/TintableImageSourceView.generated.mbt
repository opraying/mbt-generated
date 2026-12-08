///|
/// Interface which allows an `android.widget.ImageView` to receive image tinting calls from `ImageViewCompat` when running on API v20 devices or lower.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/TintableImageSourceView>
/// java: androidx.core.widget.TintableImageSourceView
pub struct TintableImageSourceView(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TintableImageSourceView with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TintableImageSourceView with fn from_jobject(
  obj,
) {
  TintableImageSourceView(obj)
}

///|
pub impl @JniRuntime.JavaObject for TintableImageSourceView with fn static_class_name() {
  Some(b"androidx/core/widget/TintableImageSourceView")
}

///|
pub impl Eq for TintableImageSourceView with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TintableImageSourceView with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TintableImageSourceView with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TintableImageSourceView with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TintableImageSourceView with Eq::{equal, not_equal}

///|
pub extend TintableImageSourceView with Hash::{hash_combine, hash}

///|
pub extend TintableImageSourceView with Show::{output, to_string}

///|
pub impl @debug.Debug for TintableImageSourceView with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TintableImageSourceView",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TintableImageSourceView with @debug.Debug::{to_repr}

///|
pub(open) trait IsTintableImageSourceView {
  fn as_tintable_image_source_view(Self) -> TintableImageSourceView
}

///|
pub impl IsTintableImageSourceView for TintableImageSourceView with fn as_tintable_image_source_view(
  self,
) {
  self
}

///|
pub extend TintableImageSourceView with IsTintableImageSourceView::{
  as_tintable_image_source_view,
}

///|
pub impl @JavaLang.IsObject for TintableImageSourceView with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TintableImageSourceView with @JavaLang.IsObject::{as_object}

///|
let m_tintable_image_source_view__set_support_image_tint_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/TintableImageSourceView", b"setSupportImageTintList", b"(Landroid/content/res/ColorStateList;)V",
  false,
)

///|
/// Applies a tint to the image drawable.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/TintableImageSourceView#setSupportImageTintList(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] TintableImageSourceView::set_support_image_tint_list(
  self : TintableImageSourceView,
  tint : T?,
) -> Unit {
  let held0 = match tint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_color_state_list().as_jobject()
  }
  m_tintable_image_source_view__set_support_image_tint_list.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
let m_tintable_image_source_view__set_support_image_tint_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/TintableImageSourceView", b"setSupportImageTintMode", b"(Landroid/graphics/PorterDuff$Mode;)V",
  false,
)

///|
/// Specifies the blending mode used to apply the tint specified by `#setSupportImageTintList(ColorStateList)`} to the image drawable.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/TintableImageSourceView#setSupportImageTintMode(android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] TintableImageSourceView::set_support_image_tint_mode(
  self : TintableImageSourceView,
  tint_mode : T?,
) -> Unit {
  let held0 = match tint_mode {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_porter_duff_mode().as_jobject()
  }
  m_tintable_image_source_view__set_support_image_tint_mode.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
let m_tintable_image_source_view__support_image_tint_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/TintableImageSourceView", b"getSupportImageTintList", b"()Landroid/content/res/ColorStateList;",
  false,
)

///|
/// Return the tint applied to the image drawable, if specified.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/TintableImageSourceView#getSupportImageTintList()>
pub fn TintableImageSourceView::support_image_tint_list(
  self : TintableImageSourceView,
) -> @AndroidContentRes.ColorStateList? {
  let value = m_tintable_image_source_view__support_image_tint_list.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidContentRes.ColorStateList::from_jobject(obj))
  }
}

///|
let m_tintable_image_source_view__support_image_tint_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/TintableImageSourceView", b"getSupportImageTintMode", b"()Landroid/graphics/PorterDuff$Mode;",
  false,
)

///|
/// Return the blending mode used to apply the tint to the image drawable, if specified.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/TintableImageSourceView#getSupportImageTintMode()>
pub fn TintableImageSourceView::support_image_tint_mode(
  self : TintableImageSourceView,
) -> @AndroidGraphics.PorterDuff_Mode? {
  let value = m_tintable_image_source_view__support_image_tint_mode.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.PorterDuff_Mode::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TintableImageSourceView::cast(
  obj : T,
) -> TintableImageSourceView? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.core.widget.TintableImageSourceView`.
pub fn TintableImageSourceView::implement(
  set_support_image_tint_list? : (@AndroidContentRes.ColorStateList?) -> Unit raise?,
  support_image_tint_list? : () -> @AndroidContentRes.ColorStateList? raise?,
  set_support_image_tint_mode? : (@AndroidGraphics.PorterDuff_Mode?) -> Unit raise?,
  support_image_tint_mode? : () -> @AndroidGraphics.PorterDuff_Mode? raise?,
) -> TintableImageSourceView raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/core/widget/TintableImageSourceView"],
    (__sig, __args) => {
      if __sig ==
        "setSupportImageTintList(Landroid/content/res/ColorStateList;)V" &&
        __args.length() >= 1 {
        match set_support_image_tint_list {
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
        "getSupportImageTintList()Landroid/content/res/ColorStateList;" {
        match support_image_tint_list {
          None => None
          Some(__cb) =>
            match __cb() {
              None => None
              Some(__v) => Some(__v.as_jobject())
            }
        }
      } else if __sig ==
        "setSupportImageTintMode(Landroid/graphics/PorterDuff$Mode;)V" &&
        __args.length() >= 1 {
        match set_support_image_tint_mode {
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
        "getSupportImageTintMode()Landroid/graphics/PorterDuff$Mode;" {
        match support_image_tint_mode {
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
  TintableImageSourceView::from_jobject(__proxy)
}
