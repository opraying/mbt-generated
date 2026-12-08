///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Gles2TexturedTriangleList.Program.Companion>
/// java: androidx.wear.watchface.Gles2TexturedTriangleList$Program$Companion
pub struct Gles2TexturedTriangleList_Program_Companion(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Gles2TexturedTriangleList_Program_Companion with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Gles2TexturedTriangleList_Program_Companion with fn from_jobject(
  obj,
) {
  Gles2TexturedTriangleList_Program_Companion(obj)
}

///|
pub impl @JniRuntime.JavaObject for Gles2TexturedTriangleList_Program_Companion with fn static_class_name() {
  Some(b"androidx/wear/watchface/Gles2TexturedTriangleList$Program$Companion")
}

///|
pub impl Eq for Gles2TexturedTriangleList_Program_Companion with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for Gles2TexturedTriangleList_Program_Companion with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Gles2TexturedTriangleList_Program_Companion with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Gles2TexturedTriangleList_Program_Companion with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Gles2TexturedTriangleList_Program_Companion with Eq::{
  equal,
  not_equal,
}

///|
pub extend Gles2TexturedTriangleList_Program_Companion with Hash::{
  hash_combine,
  hash,
}

///|
pub extend Gles2TexturedTriangleList_Program_Companion with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for Gles2TexturedTriangleList_Program_Companion with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "Gles2TexturedTriangleList_Program_Companion",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Gles2TexturedTriangleList_Program_Companion with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsGles2TexturedTriangleList_Program_Companion {
  fn as_gles2textured_triangle_list_program_companion(Self) -> Gles2TexturedTriangleList_Program_Companion
}

///|
pub impl IsGles2TexturedTriangleList_Program_Companion for Gles2TexturedTriangleList_Program_Companion with fn as_gles2textured_triangle_list_program_companion(
  self,
) {
  self
}

///|
pub extend Gles2TexturedTriangleList_Program_Companion with IsGles2TexturedTriangleList_Program_Companion::{
  as_gles2textured_triangle_list_program_companion,
}

///|
pub impl @JavaLang.IsObject for Gles2TexturedTriangleList_Program_Companion with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Gles2TexturedTriangleList_Program_Companion with @JavaLang.IsObject::{
  as_object,
}

///|
pub fn[T : @JniRuntime.JavaObject] Gles2TexturedTriangleList_Program_Companion::cast(
  obj : T,
) -> Gles2TexturedTriangleList_Program_Companion? {
  @JniRuntime.cast(obj.as_jobject())
}
