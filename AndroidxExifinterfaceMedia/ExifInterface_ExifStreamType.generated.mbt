///|
/// Docs: <https://developer.android.com/reference/androidx/exifinterface/media/ExifInterface.ExifStreamType>
/// java: androidx.exifinterface.media.ExifInterface$ExifStreamType
pub struct ExifInterface_ExifStreamType(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ExifInterface_ExifStreamType with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ExifInterface_ExifStreamType with fn from_jobject(
  obj,
) {
  ExifInterface_ExifStreamType(obj)
}

///|
pub impl @JniRuntime.JavaObject for ExifInterface_ExifStreamType with fn static_class_name() {
  Some(b"androidx/exifinterface/media/ExifInterface$ExifStreamType")
}

///|
pub impl Eq for ExifInterface_ExifStreamType with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ExifInterface_ExifStreamType with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ExifInterface_ExifStreamType with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ExifInterface_ExifStreamType with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ExifInterface_ExifStreamType with Eq::{equal, not_equal}

///|
pub extend ExifInterface_ExifStreamType with Hash::{hash_combine, hash}

///|
pub extend ExifInterface_ExifStreamType with Show::{output, to_string}

///|
pub impl @debug.Debug for ExifInterface_ExifStreamType with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ExifInterface_ExifStreamType",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ExifInterface_ExifStreamType with @debug.Debug::{to_repr}

///|
pub(open) trait IsExifInterface_ExifStreamType {
  fn as_exif_interface_exif_stream_type(Self) -> ExifInterface_ExifStreamType
}

///|
pub impl IsExifInterface_ExifStreamType for ExifInterface_ExifStreamType with fn as_exif_interface_exif_stream_type(
  self,
) {
  self
}

///|
pub extend ExifInterface_ExifStreamType with IsExifInterface_ExifStreamType::{
  as_exif_interface_exif_stream_type,
}

///|
pub impl @JavaLang.IsObject for ExifInterface_ExifStreamType with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ExifInterface_ExifStreamType with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLangAnnotation.IsAnnotation for ExifInterface_ExifStreamType with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend ExifInterface_ExifStreamType with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] ExifInterface_ExifStreamType::cast(
  obj : T,
) -> ExifInterface_ExifStreamType? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.exifinterface.media.ExifInterface$ExifStreamType.annotationType`.
pub fn ExifInterface_ExifStreamType::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> ExifInterface_ExifStreamType raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/exifinterface/media/ExifInterface$ExifStreamType"],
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
  ExifInterface_ExifStreamType::from_jobject(__proxy)
}
