///|
/// Interface for Views that expose EmojiCompat configuration.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/EmojiCompatConfigurationView>
/// java: androidx.appcompat.widget.EmojiCompatConfigurationView
pub struct EmojiCompatConfigurationView(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for EmojiCompatConfigurationView with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for EmojiCompatConfigurationView with fn from_jobject(
  obj,
) {
  EmojiCompatConfigurationView(obj)
}

///|
pub impl @JniRuntime.JavaObject for EmojiCompatConfigurationView with fn static_class_name() {
  Some(b"androidx/appcompat/widget/EmojiCompatConfigurationView")
}

///|
pub impl Eq for EmojiCompatConfigurationView with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for EmojiCompatConfigurationView with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for EmojiCompatConfigurationView with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend EmojiCompatConfigurationView with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend EmojiCompatConfigurationView with Eq::{equal, not_equal}

///|
pub extend EmojiCompatConfigurationView with Hash::{hash_combine, hash}

///|
pub extend EmojiCompatConfigurationView with Show::{output, to_string}

///|
pub impl @debug.Debug for EmojiCompatConfigurationView with fn to_repr(self) {
  @debug.Repr::opaque_(
    "EmojiCompatConfigurationView",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend EmojiCompatConfigurationView with @debug.Debug::{to_repr}

///|
pub(open) trait IsEmojiCompatConfigurationView {
  fn as_emoji_compat_configuration_view(Self) -> EmojiCompatConfigurationView
}

///|
pub impl IsEmojiCompatConfigurationView for EmojiCompatConfigurationView with fn as_emoji_compat_configuration_view(
  self,
) {
  self
}

///|
pub extend EmojiCompatConfigurationView with IsEmojiCompatConfigurationView::{
  as_emoji_compat_configuration_view,
}

///|
pub impl @JavaLang.IsObject for EmojiCompatConfigurationView with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend EmojiCompatConfigurationView with @JavaLang.IsObject::{as_object}

///|
let m_emoji_compat_configuration_view__is_emoji_compat_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/EmojiCompatConfigurationView", b"isEmojiCompatEnabled",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/EmojiCompatConfigurationView#isEmojiCompatEnabled()>
pub fn EmojiCompatConfigurationView::is_emoji_compat_enabled(
  self : EmojiCompatConfigurationView,
) -> Bool {
  let value = m_emoji_compat_configuration_view__is_emoji_compat_enabled.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_emoji_compat_configuration_view__set_emoji_compat_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/EmojiCompatConfigurationView", b"setEmojiCompatEnabled",
  b"(Z)V", false,
)

///|
/// Configure emoji fallback behavior using EmojiCompat.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/EmojiCompatConfigurationView#setEmojiCompatEnabled(boolean)>
pub fn EmojiCompatConfigurationView::set_emoji_compat_enabled(
  self : EmojiCompatConfigurationView,
  enabled : Bool,
) -> Unit {
  m_emoji_compat_configuration_view__set_emoji_compat_enabled.invoke_void_bool(
    self.0,
    enabled,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] EmojiCompatConfigurationView::cast(
  obj : T,
) -> EmojiCompatConfigurationView? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.appcompat.widget.EmojiCompatConfigurationView`.
pub fn EmojiCompatConfigurationView::implement(
  set_emoji_compat_enabled? : (Bool) -> Unit raise?,
  is_emoji_compat_enabled? : () -> Bool raise?,
) -> EmojiCompatConfigurationView raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/appcompat/widget/EmojiCompatConfigurationView"],
    (__sig, __args) => {
      if __sig == "setEmojiCompatEnabled(Z)V" && __args.length() >= 1 {
        match set_emoji_compat_enabled {
          None => None
          Some(__cb) => {
            let __a0 = @JniRuntime.unbox_bool(__args[0])
            __cb(__a0)
            None
          }
        }
      } else if __sig == "isEmojiCompatEnabled()Z" {
        match is_emoji_compat_enabled {
          None => Some(@JniRuntime.box_bool(false))
          Some(__cb) => Some(@JniRuntime.box_bool(__cb()))
        }
      } else {
        None
      }
    },
  )
  EmojiCompatConfigurationView::from_jobject(__proxy)
}
