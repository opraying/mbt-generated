///|
/// Interface which allows `android.widget.TextView` and subclasses to tint compound drawables with `TextViewCompat` when running on API v22 devices or lower.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/TintableCompoundDrawablesView>
/// java: androidx.core.widget.TintableCompoundDrawablesView
pub struct TintableCompoundDrawablesView(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TintableCompoundDrawablesView with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TintableCompoundDrawablesView with fn from_jobject(
  obj,
) {
  TintableCompoundDrawablesView(obj)
}

///|
pub impl @JniRuntime.JavaObject for TintableCompoundDrawablesView with fn static_class_name() {
  Some(b"androidx/core/widget/TintableCompoundDrawablesView")
}

///|
pub impl Eq for TintableCompoundDrawablesView with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TintableCompoundDrawablesView with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TintableCompoundDrawablesView with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TintableCompoundDrawablesView with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TintableCompoundDrawablesView with Eq::{equal, not_equal}

///|
pub extend TintableCompoundDrawablesView with Hash::{hash_combine, hash}

///|
pub extend TintableCompoundDrawablesView with Show::{output, to_string}

///|
pub impl @debug.Debug for TintableCompoundDrawablesView with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TintableCompoundDrawablesView",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TintableCompoundDrawablesView with @debug.Debug::{to_repr}

///|
pub(open) trait IsTintableCompoundDrawablesView {
  fn as_tintable_compound_drawables_view(Self) -> TintableCompoundDrawablesView
}

///|
pub impl IsTintableCompoundDrawablesView for TintableCompoundDrawablesView with fn as_tintable_compound_drawables_view(
  self,
) {
  self
}

///|
pub extend TintableCompoundDrawablesView with IsTintableCompoundDrawablesView::{
  as_tintable_compound_drawables_view,
}

///|
pub impl @JavaLang.IsObject for TintableCompoundDrawablesView with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TintableCompoundDrawablesView with @JavaLang.IsObject::{as_object}

///|
let m_tintable_compound_drawables_view__set_support_compound_drawables_tint_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/TintableCompoundDrawablesView", b"setSupportCompoundDrawablesTintList",
  b"(Landroid/content/res/ColorStateList;)V", false,
)

///|
/// Applies a tint to the compound drawables.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/TintableCompoundDrawablesView#setSupportCompoundDrawablesTintList(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] TintableCompoundDrawablesView::set_support_compound_drawables_tint_list(
  self : TintableCompoundDrawablesView,
  tint : T?,
) -> Unit {
  let held0 = match tint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_color_state_list().as_jobject()
  }
  m_tintable_compound_drawables_view__set_support_compound_drawables_tint_list.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
let m_tintable_compound_drawables_view__set_support_compound_drawables_tint_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/TintableCompoundDrawablesView", b"setSupportCompoundDrawablesTintMode",
  b"(Landroid/graphics/PorterDuff$Mode;)V", false,
)

///|
/// Specifies the blending mode used to apply the tint specified by `#setSupportCompoundDrawablesTintList(ColorStateList)` to the compound drawables.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/TintableCompoundDrawablesView#setSupportCompoundDrawablesTintMode(android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] TintableCompoundDrawablesView::set_support_compound_drawables_tint_mode(
  self : TintableCompoundDrawablesView,
  tint_mode : T?,
) -> Unit {
  let held0 = match tint_mode {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_porter_duff_mode().as_jobject()
  }
  m_tintable_compound_drawables_view__set_support_compound_drawables_tint_mode.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
let m_tintable_compound_drawables_view__support_compound_drawables_tint_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/TintableCompoundDrawablesView", b"getSupportCompoundDrawablesTintList",
  b"()Landroid/content/res/ColorStateList;", false,
)

///|
/// Return the tint applied to the compound drawables, if specified.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/TintableCompoundDrawablesView#getSupportCompoundDrawablesTintList()>
pub fn TintableCompoundDrawablesView::support_compound_drawables_tint_list(
  self : TintableCompoundDrawablesView,
) -> @AndroidContentRes.ColorStateList? {
  let value = m_tintable_compound_drawables_view__support_compound_drawables_tint_list.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidContentRes.ColorStateList::from_jobject(obj))
  }
}

///|
let m_tintable_compound_drawables_view__support_compound_drawables_tint_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/TintableCompoundDrawablesView", b"getSupportCompoundDrawablesTintMode",
  b"()Landroid/graphics/PorterDuff$Mode;", false,
)

///|
/// Returns the blending mode used to apply the tint to the compound drawables, if specified.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/TintableCompoundDrawablesView#getSupportCompoundDrawablesTintMode()>
pub fn TintableCompoundDrawablesView::support_compound_drawables_tint_mode(
  self : TintableCompoundDrawablesView,
) -> @AndroidGraphics.PorterDuff_Mode? {
  let value = m_tintable_compound_drawables_view__support_compound_drawables_tint_mode.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.PorterDuff_Mode::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TintableCompoundDrawablesView::cast(
  obj : T,
) -> TintableCompoundDrawablesView? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.core.widget.TintableCompoundDrawablesView`.
pub fn TintableCompoundDrawablesView::implement(
  set_support_compound_drawables_tint_list? : (
    @AndroidContentRes.ColorStateList?,
  ) -> Unit raise?,
  support_compound_drawables_tint_list? : () -> @AndroidContentRes.ColorStateList? raise?,
  set_support_compound_drawables_tint_mode? : (
    @AndroidGraphics.PorterDuff_Mode?,
  ) -> Unit raise?,
  support_compound_drawables_tint_mode? : () -> @AndroidGraphics.PorterDuff_Mode? raise?,
) -> TintableCompoundDrawablesView raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/core/widget/TintableCompoundDrawablesView"],
    (__sig, __args) => {
      if __sig ==
        "setSupportCompoundDrawablesTintList(Landroid/content/res/ColorStateList;)V" &&
        __args.length() >= 1 {
        match set_support_compound_drawables_tint_list {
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
        "getSupportCompoundDrawablesTintList()Landroid/content/res/ColorStateList;" {
        match support_compound_drawables_tint_list {
          None => None
          Some(__cb) =>
            match __cb() {
              None => None
              Some(__v) => Some(__v.as_jobject())
            }
        }
      } else if __sig ==
        "setSupportCompoundDrawablesTintMode(Landroid/graphics/PorterDuff$Mode;)V" &&
        __args.length() >= 1 {
        match set_support_compound_drawables_tint_mode {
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
        "getSupportCompoundDrawablesTintMode()Landroid/graphics/PorterDuff$Mode;" {
        match support_compound_drawables_tint_mode {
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
  TintableCompoundDrawablesView::from_jobject(__proxy)
}
