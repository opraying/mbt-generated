///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/ProtoLayoutExperimental>
/// java: androidx.wear.protolayout.expression.ProtoLayoutExperimental
pub struct ProtoLayoutExperimental(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ProtoLayoutExperimental with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ProtoLayoutExperimental with fn from_jobject(
  obj,
) {
  ProtoLayoutExperimental(obj)
}

///|
pub impl @JniRuntime.JavaObject for ProtoLayoutExperimental with fn static_class_name() {
  Some(b"androidx/wear/protolayout/expression/ProtoLayoutExperimental")
}

///|
pub impl Eq for ProtoLayoutExperimental with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ProtoLayoutExperimental with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ProtoLayoutExperimental with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ProtoLayoutExperimental with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ProtoLayoutExperimental with Eq::{equal, not_equal}

///|
pub extend ProtoLayoutExperimental with Hash::{hash_combine, hash}

///|
pub extend ProtoLayoutExperimental with Show::{output, to_string}

///|
pub impl @debug.Debug for ProtoLayoutExperimental with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ProtoLayoutExperimental",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ProtoLayoutExperimental with @debug.Debug::{to_repr}

///|
pub(open) trait IsProtoLayoutExperimental {
  fn as_proto_layout_experimental(Self) -> ProtoLayoutExperimental
}

///|
pub impl IsProtoLayoutExperimental for ProtoLayoutExperimental with fn as_proto_layout_experimental(
  self,
) {
  self
}

///|
pub extend ProtoLayoutExperimental with IsProtoLayoutExperimental::{
  as_proto_layout_experimental,
}

///|
pub impl @JavaLang.IsObject for ProtoLayoutExperimental with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ProtoLayoutExperimental with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLangAnnotation.IsAnnotation for ProtoLayoutExperimental with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend ProtoLayoutExperimental with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] ProtoLayoutExperimental::cast(
  obj : T,
) -> ProtoLayoutExperimental? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.wear.protolayout.expression.ProtoLayoutExperimental.annotationType`.
pub fn ProtoLayoutExperimental::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> ProtoLayoutExperimental raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/wear/protolayout/expression/ProtoLayoutExperimental"],
    (__sig, _args) => {
      if __sig == "annotationType()Ljava/lang/Class;" {
        match annotation_type() {
          None => None
          Some(__v) => Some(__v.as_jobject())
        }
      } else {
        None
      }
    },
  )
  ProtoLayoutExperimental::from_jobject(__proxy)
}
