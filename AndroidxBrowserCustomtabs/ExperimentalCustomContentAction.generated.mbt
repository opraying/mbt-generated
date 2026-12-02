/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/ExperimentalCustomContentAction>
/// java: androidx.browser.customtabs.ExperimentalCustomContentAction
pub struct ExperimentalCustomContentAction(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for ExperimentalCustomContentAction with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for ExperimentalCustomContentAction with from_jobject(obj) {
  ExperimentalCustomContentAction(obj)
}

pub impl @JniRuntime.JavaObject for ExperimentalCustomContentAction with static_class_name() {
  Some(b"androidx/browser/customtabs/ExperimentalCustomContentAction")
}

pub impl Eq for ExperimentalCustomContentAction with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for ExperimentalCustomContentAction with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for ExperimentalCustomContentAction with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend ExperimentalCustomContentAction with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend ExperimentalCustomContentAction with Eq::{equal, not_equal}

pub extend ExperimentalCustomContentAction with Hash::{hash_combine, hash}

pub extend ExperimentalCustomContentAction with Show::{output, to_string}

pub impl @debug.Debug for ExperimentalCustomContentAction with to_repr(self) {
  @debug.Repr::opaque_("ExperimentalCustomContentAction", @debug.Repr::literal(self.0.to_string()))
}

pub extend ExperimentalCustomContentAction with @debug.Debug::{to_repr}

pub(open) trait IsExperimentalCustomContentAction {
  as_experimental_custom_content_action(Self) -> ExperimentalCustomContentAction
}

pub impl IsExperimentalCustomContentAction for ExperimentalCustomContentAction with as_experimental_custom_content_action(self) {
  self
}

pub extend ExperimentalCustomContentAction with IsExperimentalCustomContentAction::{as_experimental_custom_content_action}

pub impl @JavaLang.IsObject for ExperimentalCustomContentAction with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend ExperimentalCustomContentAction with @JavaLang.IsObject::{as_object}

pub impl @JavaLangAnnotation.IsAnnotation for ExperimentalCustomContentAction with as_annotation(self) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

pub extend ExperimentalCustomContentAction with @JavaLangAnnotation.IsAnnotation::{as_annotation}

pub fn[T : @JniRuntime.JavaObject] ExperimentalCustomContentAction::cast(obj : T) -> ExperimentalCustomContentAction? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.browser.customtabs.ExperimentalCustomContentAction.annotationType`.
pub fn ExperimentalCustomContentAction::implement(annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?) -> ExperimentalCustomContentAction raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"androidx/browser/customtabs/ExperimentalCustomContentAction"], (__sig, _args) => {
    if __sig == "annotationType()Ljava/lang/Class;" {
      match annotation_type() {
        None => None
        Some(__v) => Some(__v.as_jobject())
      }
    } else {
      None
    }
  })
  ExperimentalCustomContentAction::from_jobject(__proxy)
}

