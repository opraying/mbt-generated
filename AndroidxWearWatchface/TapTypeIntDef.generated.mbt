/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/TapTypeIntDef>
/// java: androidx.wear.watchface.TapTypeIntDef
pub struct TapTypeIntDef(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for TapTypeIntDef with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for TapTypeIntDef with from_jobject(obj) {
  TapTypeIntDef(obj)
}

pub impl @JniRuntime.JavaObject for TapTypeIntDef with static_class_name() {
  Some(b"androidx/wear/watchface/TapTypeIntDef")
}

pub impl Eq for TapTypeIntDef with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for TapTypeIntDef with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for TapTypeIntDef with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend TapTypeIntDef with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend TapTypeIntDef with Eq::{equal, not_equal}

pub extend TapTypeIntDef with Hash::{hash_combine, hash}

pub extend TapTypeIntDef with Show::{output, to_string}

pub impl @debug.Debug for TapTypeIntDef with to_repr(self) {
  @debug.Repr::opaque_("TapTypeIntDef", @debug.Repr::literal(self.0.to_string()))
}

pub extend TapTypeIntDef with @debug.Debug::{to_repr}

pub(open) trait IsTapTypeIntDef {
  as_tap_type_int_def(Self) -> TapTypeIntDef
}

pub impl IsTapTypeIntDef for TapTypeIntDef with as_tap_type_int_def(self) {
  self
}

pub extend TapTypeIntDef with IsTapTypeIntDef::{as_tap_type_int_def}

pub impl @JavaLang.IsObject for TapTypeIntDef with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend TapTypeIntDef with @JavaLang.IsObject::{as_object}

pub impl @JavaLangAnnotation.IsAnnotation for TapTypeIntDef with as_annotation(self) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

pub extend TapTypeIntDef with @JavaLangAnnotation.IsAnnotation::{as_annotation}

pub fn[T : @JniRuntime.JavaObject] TapTypeIntDef::cast(obj : T) -> TapTypeIntDef? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.wear.watchface.TapTypeIntDef.annotationType`.
pub fn TapTypeIntDef::implement(annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?) -> TapTypeIntDef raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"androidx/wear/watchface/TapTypeIntDef"], (__sig, _args) => {
    if __sig == "annotationType()Ljava/lang/Class;" {
      match annotation_type() {
        None => None
        Some(__v) => Some(__v.as_jobject())
      }
    } else {
      None
    }
  })
  TapTypeIntDef::from_jobject(__proxy)
}

