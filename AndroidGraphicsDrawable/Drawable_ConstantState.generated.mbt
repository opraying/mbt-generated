///|
/// This abstract class is used by `Drawable`s to store shared constant state and data between Drawables.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable.ConstantState>
/// java: android.graphics.drawable.Drawable$ConstantState
pub struct Drawable_ConstantState(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Drawable_ConstantState with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Drawable_ConstantState with fn from_jobject(
  obj,
) {
  Drawable_ConstantState(obj)
}

///|
pub impl @JniRuntime.JavaObject for Drawable_ConstantState with fn static_class_name() {
  Some(b"android/graphics/drawable/Drawable$ConstantState")
}

///|
pub impl Eq for Drawable_ConstantState with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Drawable_ConstantState with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Drawable_ConstantState with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Drawable_ConstantState with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Drawable_ConstantState with Eq::{equal, not_equal}

///|
pub extend Drawable_ConstantState with Hash::{hash_combine, hash}

///|
pub extend Drawable_ConstantState with Show::{output, to_string}

///|
pub impl @debug.Debug for Drawable_ConstantState with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Drawable_ConstantState",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Drawable_ConstantState with @debug.Debug::{to_repr}

///|
pub(open) trait IsDrawable_ConstantState {
  fn as_drawable_constant_state(Self) -> Drawable_ConstantState
}

///|
pub impl IsDrawable_ConstantState for Drawable_ConstantState with fn as_drawable_constant_state(
  self,
) {
  self
}

///|
pub extend Drawable_ConstantState with IsDrawable_ConstantState::{
  as_drawable_constant_state,
}

///|
pub impl @JavaLang.IsObject for Drawable_ConstantState with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Drawable_ConstantState with @JavaLang.IsObject::{as_object}

///|
let m_drawable_constant_state__can_apply_theme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Drawable$ConstantState", b"canApplyTheme", b"()Z",
  false,
)

///|
/// Return whether this constant state can have a theme applied.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable.ConstantState#canApplyTheme()>
pub fn Drawable_ConstantState::can_apply_theme(
  self : Drawable_ConstantState,
) -> Bool {
  let value = m_drawable_constant_state__can_apply_theme.invoke_bool_0(self.0)
  value
}

///|
let m_drawable_constant_state__changing_configurations : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Drawable$ConstantState", b"getChangingConfigurations",
  b"()I", false,
)

///|
/// Return a bit mask of configuration changes that will impact this drawable (and thus require completely reloading it).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable.ConstantState#getChangingConfigurations()>
pub fn Drawable_ConstantState::changing_configurations(
  self : Drawable_ConstantState,
) -> Int32 {
  let value = m_drawable_constant_state__changing_configurations.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_drawable_constant_state__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Drawable$ConstantState", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable.ConstantState#ConstantState()>
pub fn Drawable_ConstantState::new() -> Drawable_ConstantState {
  let made = m_drawable_constant_state__new.invoke_new_0()
  match made {
    Some(obj) => Drawable_ConstantState::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Drawable_ConstantState::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_drawable_constant_state__new_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Drawable$ConstantState", b"newDrawable", b"()Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Creates a new Drawable instance from its constant state.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable.ConstantState#newDrawable()>
pub fn Drawable_ConstantState::new_drawable(
  self : Drawable_ConstantState,
) -> Drawable {
  let value = m_drawable_constant_state__new_drawable.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Drawable::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Drawable::from_jobject(obj)
  }
}

///|
let m_drawable_constant_state__new_drawable_resources : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Drawable$ConstantState", b"newDrawable", b"(Landroid/content/res/Resources;)Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Creates a new Drawable instance from its constant state using the specified resources.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable.ConstantState#newDrawable(android.content.res.Resources)>
pub fn[T : @AndroidContentRes.IsResources] Drawable_ConstantState::new_drawable_resources(
  self : Drawable_ConstantState,
  res : T?,
) -> Drawable {
  let held0 = match res {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_resources().as_jobject()
  }
  let value = m_drawable_constant_state__new_drawable_resources.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Drawable::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Drawable::from_jobject(obj)
  }
}

///|
let m_drawable_constant_state__new_drawable_resources_theme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Drawable$ConstantState", b"newDrawable", b"(Landroid/content/res/Resources;Landroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Creates a new Drawable instance from its constant state using the specified resources and theme.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable.ConstantState#newDrawable(android.content.res.Resources,%20android.content.res.Resources.Theme)>
pub fn[
  T0 : @AndroidContentRes.IsResources,
  T1 : @AndroidContentRes.IsResources_Theme,
] Drawable_ConstantState::new_drawable_resources_theme(
  self : Drawable_ConstantState,
  res : T0?,
  theme : T1?,
) -> Drawable {
  let held0 = match res {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_resources().as_jobject()
  }
  let held1 = match theme {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_resources_theme().as_jobject()
  }
  let value = m_drawable_constant_state__new_drawable_resources_theme.invoke_obj_obj_obj(
    self.0,
    held0,
    held1,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Drawable::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Drawable::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Drawable_ConstantState::cast(
  obj : T,
) -> Drawable_ConstantState? {
  @JniRuntime.cast(obj.as_jobject())
}
