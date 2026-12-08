///|
/// A set of path-related utility methods.
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/PathUtils>
/// java: androidx.core.graphics.PathUtils
pub struct PathUtils(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PathUtils with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PathUtils with fn from_jobject(obj) {
  PathUtils(obj)
}

///|
pub impl @JniRuntime.JavaObject for PathUtils with fn static_class_name() {
  Some(b"androidx/core/graphics/PathUtils")
}

///|
pub impl Eq for PathUtils with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PathUtils with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PathUtils with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PathUtils with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PathUtils with Eq::{equal, not_equal}

///|
pub extend PathUtils with Hash::{hash_combine, hash}

///|
pub extend PathUtils with Show::{output, to_string}

///|
pub impl @debug.Debug for PathUtils with fn to_repr(self) {
  @debug.Repr::opaque_("PathUtils", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend PathUtils with @debug.Debug::{to_repr}

///|
pub(open) trait IsPathUtils {
  fn as_path_utils(Self) -> PathUtils
}

///|
pub impl IsPathUtils for PathUtils with fn as_path_utils(self) {
  self
}

///|
pub extend PathUtils with IsPathUtils::{as_path_utils}

///|
pub impl @JavaLang.IsObject for PathUtils with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PathUtils with @JavaLang.IsObject::{as_object}

///|
let m_path_utils__flatten : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/PathUtils", b"flatten", b"(Landroid/graphics/Path;)Ljava/util/Collection;",
  true,
)

///|
/// Flattens (or approximate) a `Path` with a series of line segments using a 0.5 pixel error.
/// signature: (Landroid/graphics/Path;)Ljava/util/Collection<Landroidx/core/graphics/PathSegment;>;
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/PathUtils#flatten(android.graphics.Path)>
pub fn[T : @AndroidGraphics.IsPath] PathUtils::flatten(
  path : T,
) -> @JavaUtil.Collection[PathSegment] {
  let value = m_path_utils__flatten.invoke_static_obj_obj(
    path.as_path().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Collection::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Collection::from_jobject(obj)
  }
}

///|
let m_path_utils__flatten_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/PathUtils", b"flatten", b"(Landroid/graphics/Path;F)Ljava/util/Collection;",
  true,
)

///|
/// Flattens (or approximate) a `Path` with a series of line segments.
/// signature: (Landroid/graphics/Path;F)Ljava/util/Collection<Landroidx/core/graphics/PathSegment;>;
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/PathUtils#flatten(android.graphics.Path,%20float)>
pub fn[T : @AndroidGraphics.IsPath] PathUtils::flatten_float(
  path : T,
  error : Float,
) -> @JavaUtil.Collection[PathSegment] {
  let args = m_path_utils__flatten_float.borrow_args(2)
  let held0 = path.as_path().as_jobject()
  args.set_obj(0, held0)
  args.set_f32(1, error)
  let value = m_path_utils__flatten_float.invoke_static_obj(args)
  m_path_utils__flatten_float.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Collection::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Collection::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] PathUtils::cast(obj : T) -> PathUtils? {
  @JniRuntime.cast(obj.as_jobject())
}
