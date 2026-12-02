/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat.NestedScrollType>
/// java: androidx.core.view.ViewCompat$NestedScrollType
pub struct ViewCompat_NestedScrollType(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for ViewCompat_NestedScrollType with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for ViewCompat_NestedScrollType with from_jobject(obj) {
  ViewCompat_NestedScrollType(obj)
}

pub impl @JniRuntime.JavaObject for ViewCompat_NestedScrollType with static_class_name() {
  Some(b"androidx/core/view/ViewCompat$NestedScrollType")
}

pub impl Eq for ViewCompat_NestedScrollType with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for ViewCompat_NestedScrollType with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for ViewCompat_NestedScrollType with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend ViewCompat_NestedScrollType with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend ViewCompat_NestedScrollType with Eq::{equal, not_equal}

pub extend ViewCompat_NestedScrollType with Hash::{hash_combine, hash}

pub extend ViewCompat_NestedScrollType with Show::{output, to_string}

pub impl @debug.Debug for ViewCompat_NestedScrollType with to_repr(self) {
  @debug.Repr::opaque_("ViewCompat_NestedScrollType", @debug.Repr::literal(self.0.to_string()))
}

pub extend ViewCompat_NestedScrollType with @debug.Debug::{to_repr}

pub(open) trait IsViewCompat_NestedScrollType {
  as_view_compat_nested_scroll_type(Self) -> ViewCompat_NestedScrollType
}

pub impl IsViewCompat_NestedScrollType for ViewCompat_NestedScrollType with as_view_compat_nested_scroll_type(self) {
  self
}

pub extend ViewCompat_NestedScrollType with IsViewCompat_NestedScrollType::{as_view_compat_nested_scroll_type}

pub impl @JavaLang.IsObject for ViewCompat_NestedScrollType with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend ViewCompat_NestedScrollType with @JavaLang.IsObject::{as_object}

pub impl @JavaLangAnnotation.IsAnnotation for ViewCompat_NestedScrollType with as_annotation(self) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

pub extend ViewCompat_NestedScrollType with @JavaLangAnnotation.IsAnnotation::{as_annotation}

pub fn[T : @JniRuntime.JavaObject] ViewCompat_NestedScrollType::cast(obj : T) -> ViewCompat_NestedScrollType? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.core.view.ViewCompat$NestedScrollType.annotationType`.
pub fn ViewCompat_NestedScrollType::implement(annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?) -> ViewCompat_NestedScrollType raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"androidx/core/view/ViewCompat$NestedScrollType"], (__sig, _args) => {
    if __sig == "annotationType()Ljava/lang/Class;" {
      match annotation_type() {
        None => None
        Some(__v) => Some(__v.as_jobject())
      }
    } else {
      None
    }
  })
  ViewCompat_NestedScrollType::from_jobject(__proxy)
}

