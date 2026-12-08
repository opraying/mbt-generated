///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/PathKt>
/// java: androidx.core.graphics.PathKt
pub struct PathKt(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PathKt with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PathKt with fn from_jobject(obj) {
  PathKt(obj)
}

///|
pub impl @JniRuntime.JavaObject for PathKt with fn static_class_name() {
  Some(b"androidx/core/graphics/PathKt")
}

///|
pub impl Eq for PathKt with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PathKt with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PathKt with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PathKt with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PathKt with Eq::{equal, not_equal}

///|
pub extend PathKt with Hash::{hash_combine, hash}

///|
pub extend PathKt with Show::{output, to_string}

///|
pub impl @debug.Debug for PathKt with fn to_repr(self) {
  @debug.Repr::opaque_("PathKt", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend PathKt with @debug.Debug::{to_repr}

///|
pub(open) trait IsPathKt {
  fn as_path_kt(Self) -> PathKt
}

///|
pub impl IsPathKt for PathKt with fn as_path_kt(self) {
  self
}

///|
pub extend PathKt with IsPathKt::{as_path_kt}

///|
pub impl @JavaLang.IsObject for PathKt with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PathKt with @JavaLang.IsObject::{as_object}

///|
let m_path_kt__and_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/PathKt", b"and", b"(Landroid/graphics/Path;Landroid/graphics/Path;)Landroid/graphics/Path;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/PathKt#and(android.graphics.Path,%20android.graphics.Path)>
pub fn[T0 : @AndroidGraphics.IsPath, T1 : @AndroidGraphics.IsPath] PathKt::and_(
  receiver : T0,
  p : T1,
) -> @AndroidGraphics.Path {
  let args = m_path_kt__and_.borrow_args(2)
  let held0 = receiver.as_path().as_jobject()
  args.set_obj(0, held0)
  let held1 = p.as_path().as_jobject()
  args.set_obj(1, held1)
  let value = m_path_kt__and_.invoke_static_obj(args)
  m_path_kt__and_.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Path::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Path::from_jobject(obj)
  }
}

///|
let m_path_kt__flatten : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/PathKt", b"flatten", b"(Landroid/graphics/Path;F)Ljava/lang/Iterable;",
  true,
)

///|
/// signature: (Landroid/graphics/Path;F)Ljava/lang/Iterable<Landroidx/core/graphics/PathSegment;>;
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/PathKt#flatten(android.graphics.Path,%20float)>
pub fn[T : @AndroidGraphics.IsPath] PathKt::flatten(
  receiver : T,
  error : Float,
) -> @JavaLang.Iterable[PathSegment] {
  let args = m_path_kt__flatten.borrow_args(2)
  let held0 = receiver.as_path().as_jobject()
  args.set_obj(0, held0)
  args.set_f32(1, error)
  let value = m_path_kt__flatten.invoke_static_obj(args)
  m_path_kt__flatten.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaLang.Iterable::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaLang.Iterable::from_jobject(obj)
  }
}

///|
let m_path_kt__minus : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/PathKt", b"minus", b"(Landroid/graphics/Path;Landroid/graphics/Path;)Landroid/graphics/Path;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/PathKt#minus(android.graphics.Path,%20android.graphics.Path)>
pub fn[T0 : @AndroidGraphics.IsPath, T1 : @AndroidGraphics.IsPath] PathKt::minus(
  receiver : T0,
  p : T1,
) -> @AndroidGraphics.Path {
  let args = m_path_kt__minus.borrow_args(2)
  let held0 = receiver.as_path().as_jobject()
  args.set_obj(0, held0)
  let held1 = p.as_path().as_jobject()
  args.set_obj(1, held1)
  let value = m_path_kt__minus.invoke_static_obj(args)
  m_path_kt__minus.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Path::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Path::from_jobject(obj)
  }
}

///|
let m_path_kt__or_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/PathKt", b"or", b"(Landroid/graphics/Path;Landroid/graphics/Path;)Landroid/graphics/Path;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/PathKt#or(android.graphics.Path,%20android.graphics.Path)>
pub fn[T0 : @AndroidGraphics.IsPath, T1 : @AndroidGraphics.IsPath] PathKt::or_(
  receiver : T0,
  p : T1,
) -> @AndroidGraphics.Path {
  let args = m_path_kt__or_.borrow_args(2)
  let held0 = receiver.as_path().as_jobject()
  args.set_obj(0, held0)
  let held1 = p.as_path().as_jobject()
  args.set_obj(1, held1)
  let value = m_path_kt__or_.invoke_static_obj(args)
  m_path_kt__or_.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Path::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Path::from_jobject(obj)
  }
}

///|
let m_path_kt__plus : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/PathKt", b"plus", b"(Landroid/graphics/Path;Landroid/graphics/Path;)Landroid/graphics/Path;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/PathKt#plus(android.graphics.Path,%20android.graphics.Path)>
pub fn[T0 : @AndroidGraphics.IsPath, T1 : @AndroidGraphics.IsPath] PathKt::plus(
  receiver : T0,
  p : T1,
) -> @AndroidGraphics.Path {
  let args = m_path_kt__plus.borrow_args(2)
  let held0 = receiver.as_path().as_jobject()
  args.set_obj(0, held0)
  let held1 = p.as_path().as_jobject()
  args.set_obj(1, held1)
  let value = m_path_kt__plus.invoke_static_obj(args)
  m_path_kt__plus.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Path::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Path::from_jobject(obj)
  }
}

///|
let m_path_kt__xor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/PathKt", b"xor", b"(Landroid/graphics/Path;Landroid/graphics/Path;)Landroid/graphics/Path;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/PathKt#xor(android.graphics.Path,%20android.graphics.Path)>
pub fn[T0 : @AndroidGraphics.IsPath, T1 : @AndroidGraphics.IsPath] PathKt::xor(
  receiver : T0,
  p : T1,
) -> @AndroidGraphics.Path {
  let args = m_path_kt__xor.borrow_args(2)
  let held0 = receiver.as_path().as_jobject()
  args.set_obj(0, held0)
  let held1 = p.as_path().as_jobject()
  args.set_obj(1, held1)
  let value = m_path_kt__xor.invoke_static_obj(args)
  m_path_kt__xor.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Path::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Path::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] PathKt::cast(obj : T) -> PathKt? {
  @JniRuntime.cast(obj.as_jobject())
}
