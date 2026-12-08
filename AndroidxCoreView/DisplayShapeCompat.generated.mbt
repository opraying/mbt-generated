///|
/// Compatibility class for representing the physical shape of a display.
/// Docs: <https://developer.android.com/reference/androidx/core/view/DisplayShapeCompat>
/// java: androidx.core.view.DisplayShapeCompat
pub struct DisplayShapeCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DisplayShapeCompat with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DisplayShapeCompat with fn from_jobject(obj) {
  DisplayShapeCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for DisplayShapeCompat with fn static_class_name() {
  Some(b"androidx/core/view/DisplayShapeCompat")
}

///|
pub impl Eq for DisplayShapeCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DisplayShapeCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DisplayShapeCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DisplayShapeCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DisplayShapeCompat with Eq::{equal, not_equal}

///|
pub extend DisplayShapeCompat with Hash::{hash_combine, hash}

///|
pub extend DisplayShapeCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for DisplayShapeCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DisplayShapeCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DisplayShapeCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsDisplayShapeCompat {
  fn as_display_shape_compat(Self) -> DisplayShapeCompat
}

///|
pub impl IsDisplayShapeCompat for DisplayShapeCompat with fn as_display_shape_compat(
  self,
) {
  self
}

///|
pub extend DisplayShapeCompat with IsDisplayShapeCompat::{
  as_display_shape_compat,
}

///|
pub impl @JavaLang.IsObject for DisplayShapeCompat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DisplayShapeCompat with @JavaLang.IsObject::{as_object}

///|
let m_display_shape_compat__create : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/DisplayShapeCompat", b"create", b"(Ljava/lang/String;FII)Landroidx/core/view/DisplayShapeCompat;",
  true,
)

///|
/// Creates a `DisplayShapeCompat` from an SVG path specification string.
/// Docs: <https://developer.android.com/reference/androidx/core/view/DisplayShapeCompat#create(java.lang.String,%20float,%20int,%20int)>
pub fn DisplayShapeCompat::create(
  spec : String,
  physical_pixel_display_size_ratio : Float,
  display_width : Int32,
  display_height : Int32,
) -> DisplayShapeCompat {
  let args = m_display_shape_compat__create.borrow_args(4)
  args.set_string(0, spec)
  args.set_f32(1, physical_pixel_display_size_ratio)
  args.set_i32(2, display_width)
  args.set_i32(3, display_height)
  let value = m_display_shape_compat__create.invoke_static_obj(args)
  args.drop_locals()
  m_display_shape_compat__create.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      DisplayShapeCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DisplayShapeCompat::from_jobject(obj)
  }
}

///|
let m_display_shape_compat__create_int_int_bool_int_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/DisplayShapeCompat", b"create", b"(IIZIIII)Landroidx/core/view/DisplayShapeCompat;",
  true,
)

///|
/// Creates a `DisplayShapeCompat` representing a rectangle with potentially rounded corners or a circular shape.
/// Docs: <https://developer.android.com/reference/androidx/core/view/DisplayShapeCompat#create(int,%20int,%20boolean,%20int,%20int,%20int,%20int)>
pub fn DisplayShapeCompat::create_int_int_bool_int_int_int_int(
  display_width : Int32,
  display_height : Int32,
  is_circular : Bool,
  top_left_radius : Int32,
  top_right_radius : Int32,
  bottom_right_radius : Int32,
  bottom_left_radius : Int32,
) -> DisplayShapeCompat {
  let args = m_display_shape_compat__create_int_int_bool_int_int_int_int.borrow_args(
    7,
  )
  args.set_i32(0, display_width)
  args.set_i32(1, display_height)
  args.set_bool(2, is_circular)
  args.set_i32(3, top_left_radius)
  args.set_i32(4, top_right_radius)
  args.set_i32(5, bottom_right_radius)
  args.set_i32(6, bottom_left_radius)
  let value = m_display_shape_compat__create_int_int_bool_int_int_int_int.invoke_static_obj(
    args,
  )
  m_display_shape_compat__create_int_int_bool_int_int_int_int.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      DisplayShapeCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DisplayShapeCompat::from_jobject(obj)
  }
}

///|
let m_display_shape_compat__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/DisplayShapeCompat", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/DisplayShapeCompat#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] DisplayShapeCompat::equals(
  self : DisplayShapeCompat,
  o : T?,
) -> Bool {
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_display_shape_compat__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_display_shape_compat__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/DisplayShapeCompat", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/DisplayShapeCompat#hashCode()>
pub fn DisplayShapeCompat::hash_code(self : DisplayShapeCompat) -> Int32 {
  let value = m_display_shape_compat__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_display_shape_compat__path : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/DisplayShapeCompat", b"getPath", b"()Landroid/graphics/Path;",
  false,
)

///|
/// Returns a `Path` of the display shape.
/// Docs: <https://developer.android.com/reference/androidx/core/view/DisplayShapeCompat#getPath()>
pub fn DisplayShapeCompat::path(
  self : DisplayShapeCompat,
) -> @AndroidGraphics.Path {
  let value = m_display_shape_compat__path.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Path::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Path::from_jobject(obj)
  }
}

///|
let m_display_shape_compat__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/DisplayShapeCompat", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/DisplayShapeCompat#toString()>
pub fn DisplayShapeCompat::to_string_(self : DisplayShapeCompat) -> String {
  let value = m_display_shape_compat__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DisplayShapeCompat::cast(
  obj : T,
) -> DisplayShapeCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
