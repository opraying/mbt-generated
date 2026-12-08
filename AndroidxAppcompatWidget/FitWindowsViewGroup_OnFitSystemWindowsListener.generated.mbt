///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/FitWindowsViewGroup.OnFitSystemWindowsListener>
/// java: androidx.appcompat.widget.FitWindowsViewGroup$OnFitSystemWindowsListener
pub struct FitWindowsViewGroup_OnFitSystemWindowsListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FitWindowsViewGroup_OnFitSystemWindowsListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FitWindowsViewGroup_OnFitSystemWindowsListener with fn from_jobject(
  obj,
) {
  FitWindowsViewGroup_OnFitSystemWindowsListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for FitWindowsViewGroup_OnFitSystemWindowsListener with fn static_class_name() {
  Some(
    b"androidx/appcompat/widget/FitWindowsViewGroup$OnFitSystemWindowsListener",
  )
}

///|
pub impl Eq for FitWindowsViewGroup_OnFitSystemWindowsListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for FitWindowsViewGroup_OnFitSystemWindowsListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FitWindowsViewGroup_OnFitSystemWindowsListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FitWindowsViewGroup_OnFitSystemWindowsListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FitWindowsViewGroup_OnFitSystemWindowsListener with Eq::{
  equal,
  not_equal,
}

///|
pub extend FitWindowsViewGroup_OnFitSystemWindowsListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend FitWindowsViewGroup_OnFitSystemWindowsListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for FitWindowsViewGroup_OnFitSystemWindowsListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "FitWindowsViewGroup_OnFitSystemWindowsListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend FitWindowsViewGroup_OnFitSystemWindowsListener with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsFitWindowsViewGroup_OnFitSystemWindowsListener {
  fn as_fit_windows_view_group_on_fit_system_windows_listener(Self) -> FitWindowsViewGroup_OnFitSystemWindowsListener
}

///|
pub impl IsFitWindowsViewGroup_OnFitSystemWindowsListener for FitWindowsViewGroup_OnFitSystemWindowsListener with fn as_fit_windows_view_group_on_fit_system_windows_listener(
  self,
) {
  self
}

///|
pub extend FitWindowsViewGroup_OnFitSystemWindowsListener with IsFitWindowsViewGroup_OnFitSystemWindowsListener::{
  as_fit_windows_view_group_on_fit_system_windows_listener,
}

///|
pub impl @JavaLang.IsObject for FitWindowsViewGroup_OnFitSystemWindowsListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FitWindowsViewGroup_OnFitSystemWindowsListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_fit_windows_view_group_on_fit_system_windows_listener__on_fit_system_windows : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/FitWindowsViewGroup$OnFitSystemWindowsListener", b"onFitSystemWindows",
  b"(Landroid/graphics/Rect;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/FitWindowsViewGroup.OnFitSystemWindowsListener#onFitSystemWindows(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] FitWindowsViewGroup_OnFitSystemWindowsListener::on_fit_system_windows(
  self : FitWindowsViewGroup_OnFitSystemWindowsListener,
  insets : T,
) -> Unit {
  m_fit_windows_view_group_on_fit_system_windows_listener__on_fit_system_windows.invoke_void_obj(
    self.0,
    insets.as_rect().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] FitWindowsViewGroup_OnFitSystemWindowsListener::cast(
  obj : T,
) -> FitWindowsViewGroup_OnFitSystemWindowsListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.appcompat.widget.FitWindowsViewGroup$OnFitSystemWindowsListener.onFitSystemWindows`.
pub fn FitWindowsViewGroup_OnFitSystemWindowsListener::implement(
  on_fit_system_windows : (@AndroidGraphics.Rect?) -> Unit raise?,
) -> FitWindowsViewGroup_OnFitSystemWindowsListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [
      b"androidx/appcompat/widget/FitWindowsViewGroup$OnFitSystemWindowsListener",
    ],
    (__sig, __args) => {
      if __sig == "onFitSystemWindows(Landroid/graphics/Rect;)V" &&
        __args.length() >= 1 {
        let __a0 : @AndroidGraphics.Rect? = match __args[0] {
          None => None
          Some(obj) => Some(@AndroidGraphics.Rect::from_jobject(obj))
        }
        on_fit_system_windows(__a0)
        None
      } else {
        None
      }
    },
  )
  FitWindowsViewGroup_OnFitSystemWindowsListener::from_jobject(__proxy)
}
