/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.AngularAlignment>
/// java: androidx.wear.protolayout.LayoutElementBuilders$AngularAlignment
pub struct LayoutElementBuilders_AngularAlignment(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for LayoutElementBuilders_AngularAlignment with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for LayoutElementBuilders_AngularAlignment with from_jobject(obj) {
  LayoutElementBuilders_AngularAlignment(obj)
}

pub impl @JniRuntime.JavaObject for LayoutElementBuilders_AngularAlignment with static_class_name() {
  Some(b"androidx/wear/protolayout/LayoutElementBuilders$AngularAlignment")
}

pub impl Eq for LayoutElementBuilders_AngularAlignment with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for LayoutElementBuilders_AngularAlignment with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for LayoutElementBuilders_AngularAlignment with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend LayoutElementBuilders_AngularAlignment with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend LayoutElementBuilders_AngularAlignment with Eq::{equal, not_equal}

pub extend LayoutElementBuilders_AngularAlignment with Hash::{hash_combine, hash}

pub extend LayoutElementBuilders_AngularAlignment with Show::{output, to_string}

pub impl @debug.Debug for LayoutElementBuilders_AngularAlignment with to_repr(self) {
  @debug.Repr::opaque_("LayoutElementBuilders_AngularAlignment", @debug.Repr::literal(self.0.to_string()))
}

pub extend LayoutElementBuilders_AngularAlignment with @debug.Debug::{to_repr}

pub(open) trait IsLayoutElementBuilders_AngularAlignment {
  as_layout_element_builders_angular_alignment(Self) -> LayoutElementBuilders_AngularAlignment
}

pub impl IsLayoutElementBuilders_AngularAlignment for LayoutElementBuilders_AngularAlignment with as_layout_element_builders_angular_alignment(self) {
  self
}

pub extend LayoutElementBuilders_AngularAlignment with IsLayoutElementBuilders_AngularAlignment::{as_layout_element_builders_angular_alignment}

pub impl @JavaLang.IsObject for LayoutElementBuilders_AngularAlignment with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend LayoutElementBuilders_AngularAlignment with @JavaLang.IsObject::{as_object}

pub impl @JavaLangAnnotation.IsAnnotation for LayoutElementBuilders_AngularAlignment with as_annotation(self) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

pub extend LayoutElementBuilders_AngularAlignment with @JavaLangAnnotation.IsAnnotation::{as_annotation}

pub fn[T : @JniRuntime.JavaObject] LayoutElementBuilders_AngularAlignment::cast(obj : T) -> LayoutElementBuilders_AngularAlignment? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.wear.protolayout.LayoutElementBuilders$AngularAlignment.annotationType`.
pub fn LayoutElementBuilders_AngularAlignment::implement(annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?) -> LayoutElementBuilders_AngularAlignment raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"androidx/wear/protolayout/LayoutElementBuilders$AngularAlignment"], (__sig, _args) => {
    if __sig == "annotationType()Ljava/lang/Class;" {
      match annotation_type() {
        None => None
        Some(__v) => Some(__v.as_jobject())
      }
    } else {
      None
    }
  })
  LayoutElementBuilders_AngularAlignment::from_jobject(__proxy)
}

