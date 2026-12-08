///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface.IfdType>
/// java: androidx.exifinterface.media.ExifInterface$IfdType
pub struct ExifInterface_IfdType(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ExifInterface_IfdType with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ExifInterface_IfdType with fn from_jobject(
  obj,
) {
  ExifInterface_IfdType(obj)
}

///|
pub impl @JniRuntime.JavaObject for ExifInterface_IfdType with fn static_class_name() {
  Some(b"androidx/exifinterface/media/ExifInterface$IfdType")
}

///|
pub impl Eq for ExifInterface_IfdType with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ExifInterface_IfdType with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ExifInterface_IfdType with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ExifInterface_IfdType with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ExifInterface_IfdType with Eq::{equal, not_equal}

///|
pub extend ExifInterface_IfdType with Hash::{hash_combine, hash}

///|
pub extend ExifInterface_IfdType with Show::{output, to_string}

///|
pub impl @debug.Debug for ExifInterface_IfdType with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ExifInterface_IfdType",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ExifInterface_IfdType with @debug.Debug::{to_repr}

///|
pub(open) trait IsExifInterface_IfdType {
  fn as_exif_interface_ifd_type(Self) -> ExifInterface_IfdType
}

///|
pub impl IsExifInterface_IfdType for ExifInterface_IfdType with fn as_exif_interface_ifd_type(
  self,
) {
  self
}

///|
pub extend ExifInterface_IfdType with IsExifInterface_IfdType::{
  as_exif_interface_ifd_type,
}

///|
pub impl @JavaLang.IsObject for ExifInterface_IfdType with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ExifInterface_IfdType with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLangAnnotation.IsAnnotation for ExifInterface_IfdType with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend ExifInterface_IfdType with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] ExifInterface_IfdType::cast(
  obj : T,
) -> ExifInterface_IfdType? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.exifinterface.media.ExifInterface$IfdType.annotationType`.
pub fn ExifInterface_IfdType::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> ExifInterface_IfdType raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/exifinterface/media/ExifInterface$IfdType"],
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
  ExifInterface_IfdType::from_jobject(__proxy)
}
