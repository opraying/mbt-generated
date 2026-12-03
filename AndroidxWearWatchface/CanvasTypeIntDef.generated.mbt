/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/CanvasTypeIntDef>
/// java: androidx.wear.watchface.CanvasTypeIntDef
pub struct CanvasTypeIntDef(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for CanvasTypeIntDef with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for CanvasTypeIntDef with from_jobject(obj) {
  CanvasTypeIntDef(obj)
}

pub impl @JniRuntime.JavaObject for CanvasTypeIntDef with static_class_name() {
  Some(b"androidx/wear/watchface/CanvasTypeIntDef")
}

pub impl Eq for CanvasTypeIntDef with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for CanvasTypeIntDef with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for CanvasTypeIntDef with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend CanvasTypeIntDef with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend CanvasTypeIntDef with Eq::{equal, not_equal}

pub extend CanvasTypeIntDef with Hash::{hash_combine, hash}

pub extend CanvasTypeIntDef with Show::{output, to_string}

pub impl @debug.Debug for CanvasTypeIntDef with to_repr(self) {
  @debug.Repr::opaque_("CanvasTypeIntDef", @debug.Repr::literal(self.0.to_string()))
}

pub extend CanvasTypeIntDef with @debug.Debug::{to_repr}

pub(open) trait IsCanvasTypeIntDef {
  as_canvas_type_int_def(Self) -> CanvasTypeIntDef
}

pub impl IsCanvasTypeIntDef for CanvasTypeIntDef with as_canvas_type_int_def(self) {
  self
}

pub extend CanvasTypeIntDef with IsCanvasTypeIntDef::{as_canvas_type_int_def}

pub impl @JavaLang.IsObject for CanvasTypeIntDef with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend CanvasTypeIntDef with @JavaLang.IsObject::{as_object}

pub impl @JavaLangAnnotation.IsAnnotation for CanvasTypeIntDef with as_annotation(self) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

pub extend CanvasTypeIntDef with @JavaLangAnnotation.IsAnnotation::{as_annotation}

pub fn[T : @JniRuntime.JavaObject] CanvasTypeIntDef::cast(obj : T) -> CanvasTypeIntDef? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.wear.watchface.CanvasTypeIntDef.annotationType`.
pub fn CanvasTypeIntDef::implement(annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?) -> CanvasTypeIntDef raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"androidx/wear/watchface/CanvasTypeIntDef"], (__sig, _args) => {
    if __sig == "annotationType()Ljava/lang/Class;" {
      match annotation_type() {
        None => None
        Some(__v) => Some(__v.as_jobject())
      }
    } else {
      None
    }
  })
  CanvasTypeIntDef::from_jobject(__proxy)
}

