///|
/// Interface which allows a `android.widget.CheckedTextView` to receive tinting calls from `CheckedTextViewCompat` when running on API v20 devices or lower.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/TintableCheckedTextView>
/// java: androidx.core.widget.TintableCheckedTextView
pub struct TintableCheckedTextView(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TintableCheckedTextView with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TintableCheckedTextView with fn from_jobject(
  obj,
) {
  TintableCheckedTextView(obj)
}

///|
pub impl @JniRuntime.JavaObject for TintableCheckedTextView with fn static_class_name() {
  Some(b"androidx/core/widget/TintableCheckedTextView")
}

///|
pub impl Eq for TintableCheckedTextView with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TintableCheckedTextView with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TintableCheckedTextView with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TintableCheckedTextView with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TintableCheckedTextView with Eq::{equal, not_equal}

///|
pub extend TintableCheckedTextView with Hash::{hash_combine, hash}

///|
pub extend TintableCheckedTextView with Show::{output, to_string}

///|
pub impl @debug.Debug for TintableCheckedTextView with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TintableCheckedTextView",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TintableCheckedTextView with @debug.Debug::{to_repr}

///|
pub(open) trait IsTintableCheckedTextView {
  fn as_tintable_checked_text_view(Self) -> TintableCheckedTextView
}

///|
pub impl IsTintableCheckedTextView for TintableCheckedTextView with fn as_tintable_checked_text_view(
  self,
) {
  self
}

///|
pub extend TintableCheckedTextView with IsTintableCheckedTextView::{
  as_tintable_checked_text_view,
}

///|
pub impl @JavaLang.IsObject for TintableCheckedTextView with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TintableCheckedTextView with @JavaLang.IsObject::{as_object}

///|
let m_tintable_checked_text_view__set_support_check_mark_tint_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/TintableCheckedTextView", b"setSupportCheckMarkTintList",
  b"(Landroid/content/res/ColorStateList;)V", false,
)

///|
/// Applies a tint to the check mark drawable.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/TintableCheckedTextView#setSupportCheckMarkTintList(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] TintableCheckedTextView::set_support_check_mark_tint_list(
  self : TintableCheckedTextView,
  tint : T?,
) -> Unit {
  let held0 = match tint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_color_state_list().as_jobject()
  }
  m_tintable_checked_text_view__set_support_check_mark_tint_list.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
let m_tintable_checked_text_view__set_support_check_mark_tint_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/TintableCheckedTextView", b"setSupportCheckMarkTintMode",
  b"(Landroid/graphics/PorterDuff$Mode;)V", false,
)

///|
/// Specifies the blending mode which should be used to apply the tint specified by `#setSupportCheckMarkTintList(ColorStateList)` to the check mark drawable.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/TintableCheckedTextView#setSupportCheckMarkTintMode(android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] TintableCheckedTextView::set_support_check_mark_tint_mode(
  self : TintableCheckedTextView,
  tint_mode : T?,
) -> Unit {
  let held0 = match tint_mode {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_porter_duff_mode().as_jobject()
  }
  m_tintable_checked_text_view__set_support_check_mark_tint_mode.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
let m_tintable_checked_text_view__support_check_mark_tint_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/TintableCheckedTextView", b"getSupportCheckMarkTintList",
  b"()Landroid/content/res/ColorStateList;", false,
)

///|
/// Returns the tint applied to the check mark drawable
/// Docs: <https://developer.android.com/reference/androidx/core/widget/TintableCheckedTextView#getSupportCheckMarkTintList()>
pub fn TintableCheckedTextView::support_check_mark_tint_list(
  self : TintableCheckedTextView,
) -> @AndroidContentRes.ColorStateList? {
  let value = m_tintable_checked_text_view__support_check_mark_tint_list.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidContentRes.ColorStateList::from_jobject(obj))
  }
}

///|
let m_tintable_checked_text_view__support_check_mark_tint_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/TintableCheckedTextView", b"getSupportCheckMarkTintMode",
  b"()Landroid/graphics/PorterDuff$Mode;", false,
)

///|
/// Returns the blending mode used to apply the tint to the check mark drawable
/// Docs: <https://developer.android.com/reference/androidx/core/widget/TintableCheckedTextView#getSupportCheckMarkTintMode()>
pub fn TintableCheckedTextView::support_check_mark_tint_mode(
  self : TintableCheckedTextView,
) -> @AndroidGraphics.PorterDuff_Mode? {
  let value = m_tintable_checked_text_view__support_check_mark_tint_mode.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.PorterDuff_Mode::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TintableCheckedTextView::cast(
  obj : T,
) -> TintableCheckedTextView? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.core.widget.TintableCheckedTextView`.
pub fn TintableCheckedTextView::implement(
  set_support_check_mark_tint_list? : (@AndroidContentRes.ColorStateList?) -> Unit raise?,
  support_check_mark_tint_list? : () -> @AndroidContentRes.ColorStateList? raise?,
  set_support_check_mark_tint_mode? : (@AndroidGraphics.PorterDuff_Mode?) -> Unit raise?,
  support_check_mark_tint_mode? : () -> @AndroidGraphics.PorterDuff_Mode? raise?,
) -> TintableCheckedTextView raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/core/widget/TintableCheckedTextView"],
    (__sig, __args) => {
      if __sig ==
        "setSupportCheckMarkTintList(Landroid/content/res/ColorStateList;)V" &&
        __args.length() >= 1 {
        match set_support_check_mark_tint_list {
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
        "getSupportCheckMarkTintList()Landroid/content/res/ColorStateList;" {
        match support_check_mark_tint_list {
          None => None
          Some(__cb) =>
            match __cb() {
              None => None
              Some(__v) => Some(__v.as_jobject())
            }
        }
      } else if __sig ==
        "setSupportCheckMarkTintMode(Landroid/graphics/PorterDuff$Mode;)V" &&
        __args.length() >= 1 {
        match set_support_check_mark_tint_mode {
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
        "getSupportCheckMarkTintMode()Landroid/graphics/PorterDuff$Mode;" {
        match support_check_mark_tint_mode {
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
  TintableCheckedTextView::from_jobject(__proxy)
}
