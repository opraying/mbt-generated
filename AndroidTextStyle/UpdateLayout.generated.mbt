/// Docs: <https://developer.android.com/reference/android/text/style/UpdateLayout>
/// java: android.text.style.UpdateLayout
pub struct UpdateLayout(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for UpdateLayout with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for UpdateLayout with from_jobject(obj) {
  UpdateLayout(obj)
}

pub impl @JniRuntime.JavaObject for UpdateLayout with static_class_name() {
  Some(b"android/text/style/UpdateLayout")
}

pub impl Eq for UpdateLayout with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for UpdateLayout with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for UpdateLayout with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend UpdateLayout with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend UpdateLayout with Eq::{equal, not_equal}

pub extend UpdateLayout with Hash::{hash_combine, hash}

pub extend UpdateLayout with Show::{output, to_string}

pub impl @debug.Debug for UpdateLayout with to_repr(self) {
  @debug.Repr::opaque_("UpdateLayout", @debug.Repr::literal(self.0.to_string()))
}

pub extend UpdateLayout with @debug.Debug::{to_repr}

pub(open) trait IsUpdateLayout {
  as_update_layout(Self) -> UpdateLayout
}

pub impl IsUpdateLayout for UpdateLayout with as_update_layout(self) {
  self
}

pub extend UpdateLayout with IsUpdateLayout::{as_update_layout}

pub impl IsUpdateAppearance for UpdateLayout with as_update_appearance(self) {
  UpdateAppearance::from_jobject(self.0)
}

pub extend UpdateLayout with IsUpdateAppearance::{as_update_appearance}

pub impl @JavaLang.IsObject for UpdateLayout with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend UpdateLayout with @JavaLang.IsObject::{as_object}

pub fn[T : @JniRuntime.JavaObject] UpdateLayout::cast(obj : T) -> UpdateLayout? {
  @JniRuntime.cast(obj.as_jobject())
}

