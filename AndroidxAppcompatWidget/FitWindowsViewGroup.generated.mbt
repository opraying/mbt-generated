///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/FitWindowsViewGroup>
/// java: androidx.appcompat.widget.FitWindowsViewGroup
pub struct FitWindowsViewGroup(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FitWindowsViewGroup with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FitWindowsViewGroup with fn from_jobject(
  obj,
) {
  FitWindowsViewGroup(obj)
}

///|
pub impl @JniRuntime.JavaObject for FitWindowsViewGroup with fn static_class_name() {
  Some(b"androidx/appcompat/widget/FitWindowsViewGroup")
}

///|
pub impl Eq for FitWindowsViewGroup with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FitWindowsViewGroup with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FitWindowsViewGroup with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FitWindowsViewGroup with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FitWindowsViewGroup with Eq::{equal, not_equal}

///|
pub extend FitWindowsViewGroup with Hash::{hash_combine, hash}

///|
pub extend FitWindowsViewGroup with Show::{output, to_string}

///|
pub impl @debug.Debug for FitWindowsViewGroup with fn to_repr(self) {
  @debug.Repr::opaque_(
    "FitWindowsViewGroup",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend FitWindowsViewGroup with @debug.Debug::{to_repr}

///|
pub(open) trait IsFitWindowsViewGroup {
  fn as_fit_windows_view_group(Self) -> FitWindowsViewGroup
}

///|
pub impl IsFitWindowsViewGroup for FitWindowsViewGroup with fn as_fit_windows_view_group(
  self,
) {
  self
}

///|
pub extend FitWindowsViewGroup with IsFitWindowsViewGroup::{
  as_fit_windows_view_group,
}

///|
pub impl @JavaLang.IsObject for FitWindowsViewGroup with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FitWindowsViewGroup with @JavaLang.IsObject::{as_object}

///|
let m_fit_windows_view_group__set_on_fit_system_windows_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/FitWindowsViewGroup", b"setOnFitSystemWindowsListener",
  b"(Landroidx/appcompat/widget/FitWindowsViewGroup$OnFitSystemWindowsListener;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/FitWindowsViewGroup#setOnFitSystemWindowsListener(androidx.appcompat.widget.FitWindowsViewGroup.OnFitSystemWindowsListener)>
pub fn[T : IsFitWindowsViewGroup_OnFitSystemWindowsListener] FitWindowsViewGroup::set_on_fit_system_windows_listener(
  self : FitWindowsViewGroup,
  listener : T,
) -> Unit {
  m_fit_windows_view_group__set_on_fit_system_windows_listener.invoke_void_obj(
    self.0,
    listener
    .as_fit_windows_view_group_on_fit_system_windows_listener()
    .as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] FitWindowsViewGroup::cast(
  obj : T,
) -> FitWindowsViewGroup? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.appcompat.widget.FitWindowsViewGroup.setOnFitSystemWindowsListener`.
pub fn FitWindowsViewGroup::implement(
  set_on_fit_system_windows_listener : (
    FitWindowsViewGroup_OnFitSystemWindowsListener?,
  ) -> Unit raise?,
) -> FitWindowsViewGroup raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/appcompat/widget/FitWindowsViewGroup"],
    (__sig, __args) => {
      if __sig ==
        "setOnFitSystemWindowsListener(Landroidx/appcompat/widget/FitWindowsViewGroup$OnFitSystemWindowsListener;)V" &&
        __args.length() >= 1 {
        let __a0 : FitWindowsViewGroup_OnFitSystemWindowsListener? = match
          __args[0] {
          None => None
          Some(obj) =>
            Some(
              FitWindowsViewGroup_OnFitSystemWindowsListener::from_jobject(obj),
            )
        }
        set_on_fit_system_windows_listener(__a0)
        None
      } else {
        None
      }
    },
  )
  FitWindowsViewGroup::from_jobject(__proxy)
}
