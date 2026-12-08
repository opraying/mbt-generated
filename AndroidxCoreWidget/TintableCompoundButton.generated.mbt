///|
/// Interface which allows a `android.widget.CompoundButton` to receive tinting calls from `CompoundButtonCompat` when running on API v20 devices or lower.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/TintableCompoundButton>
/// java: androidx.core.widget.TintableCompoundButton
pub struct TintableCompoundButton(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TintableCompoundButton with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TintableCompoundButton with fn from_jobject(
  obj,
) {
  TintableCompoundButton(obj)
}

///|
pub impl @JniRuntime.JavaObject for TintableCompoundButton with fn static_class_name() {
  Some(b"androidx/core/widget/TintableCompoundButton")
}

///|
pub impl Eq for TintableCompoundButton with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TintableCompoundButton with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TintableCompoundButton with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TintableCompoundButton with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TintableCompoundButton with Eq::{equal, not_equal}

///|
pub extend TintableCompoundButton with Hash::{hash_combine, hash}

///|
pub extend TintableCompoundButton with Show::{output, to_string}

///|
pub impl @debug.Debug for TintableCompoundButton with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TintableCompoundButton",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TintableCompoundButton with @debug.Debug::{to_repr}

///|
pub(open) trait IsTintableCompoundButton {
  fn as_tintable_compound_button(Self) -> TintableCompoundButton
}

///|
pub impl IsTintableCompoundButton for TintableCompoundButton with fn as_tintable_compound_button(
  self,
) {
  self
}

///|
pub extend TintableCompoundButton with IsTintableCompoundButton::{
  as_tintable_compound_button,
}

///|
pub impl @JavaLang.IsObject for TintableCompoundButton with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TintableCompoundButton with @JavaLang.IsObject::{as_object}

///|
let m_tintable_compound_button__set_support_button_tint_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/TintableCompoundButton", b"setSupportButtonTintList", b"(Landroid/content/res/ColorStateList;)V",
  false,
)

///|
/// Applies a tint to the button drawable.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/TintableCompoundButton#setSupportButtonTintList(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] TintableCompoundButton::set_support_button_tint_list(
  self : TintableCompoundButton,
  tint : T?,
) -> Unit {
  let held0 = match tint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_color_state_list().as_jobject()
  }
  m_tintable_compound_button__set_support_button_tint_list.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
let m_tintable_compound_button__set_support_button_tint_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/TintableCompoundButton", b"setSupportButtonTintMode", b"(Landroid/graphics/PorterDuff$Mode;)V",
  false,
)

///|
/// Specifies the blending mode which should be used to apply the tint specified by `#setSupportButtonTintList(ColorStateList)` to the button drawable.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/TintableCompoundButton#setSupportButtonTintMode(android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] TintableCompoundButton::set_support_button_tint_mode(
  self : TintableCompoundButton,
  tint_mode : T?,
) -> Unit {
  let held0 = match tint_mode {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_porter_duff_mode().as_jobject()
  }
  m_tintable_compound_button__set_support_button_tint_mode.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
let m_tintable_compound_button__support_button_tint_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/TintableCompoundButton", b"getSupportButtonTintList", b"()Landroid/content/res/ColorStateList;",
  false,
)

///|
/// Returns the tint applied to the button drawable
/// Docs: <https://developer.android.com/reference/androidx/core/widget/TintableCompoundButton#getSupportButtonTintList()>
pub fn TintableCompoundButton::support_button_tint_list(
  self : TintableCompoundButton,
) -> @AndroidContentRes.ColorStateList? {
  let value = m_tintable_compound_button__support_button_tint_list.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidContentRes.ColorStateList::from_jobject(obj))
  }
}

///|
let m_tintable_compound_button__support_button_tint_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/TintableCompoundButton", b"getSupportButtonTintMode", b"()Landroid/graphics/PorterDuff$Mode;",
  false,
)

///|
/// Returns the blending mode used to apply the tint to the button drawable
/// Docs: <https://developer.android.com/reference/androidx/core/widget/TintableCompoundButton#getSupportButtonTintMode()>
pub fn TintableCompoundButton::support_button_tint_mode(
  self : TintableCompoundButton,
) -> @AndroidGraphics.PorterDuff_Mode? {
  let value = m_tintable_compound_button__support_button_tint_mode.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.PorterDuff_Mode::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TintableCompoundButton::cast(
  obj : T,
) -> TintableCompoundButton? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.core.widget.TintableCompoundButton`.
pub fn TintableCompoundButton::implement(
  set_support_button_tint_list? : (@AndroidContentRes.ColorStateList?) -> Unit raise?,
  support_button_tint_list? : () -> @AndroidContentRes.ColorStateList? raise?,
  set_support_button_tint_mode? : (@AndroidGraphics.PorterDuff_Mode?) -> Unit raise?,
  support_button_tint_mode? : () -> @AndroidGraphics.PorterDuff_Mode? raise?,
) -> TintableCompoundButton raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/core/widget/TintableCompoundButton"],
    (__sig, __args) => {
      if __sig ==
        "setSupportButtonTintList(Landroid/content/res/ColorStateList;)V" &&
        __args.length() >= 1 {
        match set_support_button_tint_list {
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
        "getSupportButtonTintList()Landroid/content/res/ColorStateList;" {
        match support_button_tint_list {
          None => None
          Some(__cb) =>
            match __cb() {
              None => None
              Some(__v) => Some(__v.as_jobject())
            }
        }
      } else if __sig ==
        "setSupportButtonTintMode(Landroid/graphics/PorterDuff$Mode;)V" &&
        __args.length() >= 1 {
        match set_support_button_tint_mode {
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
        "getSupportButtonTintMode()Landroid/graphics/PorterDuff$Mode;" {
        match support_button_tint_mode {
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
  TintableCompoundButton::from_jobject(__proxy)
}
