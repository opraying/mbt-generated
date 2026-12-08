///|
/// Docs: <https://developer.android.com/reference/android/graphics/Region>
/// java: android.graphics.Region
pub struct Region(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Region with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Region with fn from_jobject(obj) {
  Region(obj)
}

///|
pub impl @JniRuntime.JavaObject for Region with fn static_class_name() {
  Some(b"android/graphics/Region")
}

///|
pub impl Eq for Region with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Region with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Region with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Region with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Region with Eq::{equal, not_equal}

///|
pub extend Region with Hash::{hash_combine, hash}

///|
pub extend Region with Show::{output, to_string}

///|
pub impl @debug.Debug for Region with fn to_repr(self) {
  @debug.Repr::opaque_("Region", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Region with @debug.Debug::{to_repr}

///|
pub(open) trait IsRegion {
  fn as_region(Self) -> Region
}

///|
pub impl IsRegion for Region with fn as_region(self) {
  self
}

///|
pub extend Region with IsRegion::{as_region}

///|
pub impl @AndroidOs.IsParcelable for Region with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend Region with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for Region with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Region with @JavaLang.IsObject::{as_object}

///|
let f_region__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/Region", b"CREATOR", b"Landroid/os/Parcelable$Creator;", true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/graphics/Region;>;
/// Docs: <https://developer.android.com/reference/android/graphics/Region#CREATOR>
pub fn Region::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_region__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
let m_region__boundary_path : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Region", b"getBoundaryPath", b"()Landroid/graphics/Path;", false,
)

///|
/// Return the boundary of the region as a new Path.
/// Docs: <https://developer.android.com/reference/android/graphics/Region#getBoundaryPath()>
pub fn Region::boundary_path(self : Region) -> Path {
  let value = m_region__boundary_path.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Path::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Path::from_jobject(obj)
  }
}

///|
let m_region__bounds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Region", b"getBounds", b"()Landroid/graphics/Rect;", false,
)

///|
/// Return a new Rect set to the bounds of the region.
/// Docs: <https://developer.android.com/reference/android/graphics/Region#getBounds()>
pub fn Region::bounds(self : Region) -> Rect {
  let value = m_region__bounds.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Rect::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Rect::from_jobject(obj)
  }
}

///|
let m_region__contains : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Region", b"contains", b"(II)Z", false,
)

///|
/// Return true if the region contains the specified point
/// Docs: <https://developer.android.com/reference/android/graphics/Region#contains(int,%20int)>
pub fn Region::contains(self : Region, x : Int32, y : Int32) -> Bool {
  let args = m_region__contains.borrow_args(2)
  args.set_i32(0, x)
  args.set_i32(1, y)
  let value = m_region__contains.invoke_bool(self.0, args)
  m_region__contains.release_args()
  value
}

///|
let m_region__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Region", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Region#describeContents()>
pub fn Region::describe_contents(self : Region) -> Int32 {
  let value = m_region__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_region__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Region", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Region#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Region::equals(self : Region, obj : T) -> Bool {
  let value = m_region__equals.invoke_bool_obj(
    self.0,
    obj.as_object().as_jobject(),
  )
  value
}

///|
let m_region__finalize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Region", b"finalize", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Region#finalize()>
pub fn Region::finalize(self : Region) -> Unit raise @JniRuntime.JniError {
  m_region__finalize.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_region__get_boundary_path : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Region", b"getBoundaryPath", b"(Landroid/graphics/Path;)Z",
  false,
)

///|
/// Set the path to the boundary of the region.
/// Docs: <https://developer.android.com/reference/android/graphics/Region#getBoundaryPath(android.graphics.Path)>
pub fn[T : IsPath] Region::get_boundary_path(self : Region, path : T) -> Bool {
  let value = m_region__get_boundary_path.invoke_bool_obj(
    self.0,
    path.as_path().as_jobject(),
  )
  value
}

///|
let m_region__get_bounds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Region", b"getBounds", b"(Landroid/graphics/Rect;)Z", false,
)

///|
/// Set the Rect to the bounds of the region.
/// Docs: <https://developer.android.com/reference/android/graphics/Region#getBounds(android.graphics.Rect)>
pub fn[T : IsRect] Region::get_bounds(self : Region, r : T) -> Bool {
  let value = m_region__get_bounds.invoke_bool_obj(
    self.0,
    r.as_rect().as_jobject(),
  )
  value
}

///|
let m_region__is_complex : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Region", b"isComplex", b"()Z", false,
)

///|
/// Return true if the region contains more than one rectangle
/// Docs: <https://developer.android.com/reference/android/graphics/Region#isComplex()>
pub fn Region::is_complex(self : Region) -> Bool {
  let value = m_region__is_complex.invoke_bool_0(self.0)
  value
}

///|
let m_region__is_empty : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Region", b"isEmpty", b"()Z", false,
)

///|
/// Return true if this region is empty
/// Docs: <https://developer.android.com/reference/android/graphics/Region#isEmpty()>
pub fn Region::is_empty(self : Region) -> Bool {
  let value = m_region__is_empty.invoke_bool_0(self.0)
  value
}

///|
let m_region__is_rect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Region", b"isRect", b"()Z", false,
)

///|
/// Return true if the region contains a single rectangle
/// Docs: <https://developer.android.com/reference/android/graphics/Region#isRect()>
pub fn Region::is_rect(self : Region) -> Bool {
  let value = m_region__is_rect.invoke_bool_0(self.0)
  value
}

///|
let m_region__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Region", b"<init>", b"()V", false,
)

///|
/// Create an empty region
/// Docs: <https://developer.android.com/reference/android/graphics/Region#Region()>
pub fn Region::new() -> Region {
  let made = m_region__new.invoke_new_0()
  match made {
    Some(obj) => Region::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Region::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_region__new_int_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Region", b"<init>", b"(IIII)V", false,
)

///|
/// Return a region set to the specified rectangle
/// Docs: <https://developer.android.com/reference/android/graphics/Region#Region(int,%20int,%20int,%20int)>
pub fn Region::new_int_int_int_int(
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Region {
  let args = m_region__new_int_int_int_int.borrow_args(4)
  args.set_i32(0, left)
  args.set_i32(1, top)
  args.set_i32(2, right)
  args.set_i32(3, bottom)
  let made = m_region__new_int_int_int_int.invoke_new(args)
  m_region__new_int_int_int_int.release_args()
  match made {
    Some(obj) => Region::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Region::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_region__new_rect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Region", b"<init>", b"(Landroid/graphics/Rect;)V", false,
)

///|
/// Return a region set to the specified rectangle
/// Docs: <https://developer.android.com/reference/android/graphics/Region#Region(android.graphics.Rect)>
pub fn[T : IsRect] Region::new_rect(r : T) -> Region {
  let made = m_region__new_rect.invoke_new_obj(r.as_rect().as_jobject())
  match made {
    Some(obj) => Region::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Region::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_region__new_region : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Region", b"<init>", b"(Landroid/graphics/Region;)V", false,
)

///|
/// Return a copy of the specified region
/// Docs: <https://developer.android.com/reference/android/graphics/Region#Region(android.graphics.Region)>
pub fn[T : IsRegion] Region::new_region(region : T) -> Region {
  let made = m_region__new_region.invoke_new_obj(
    region.as_region().as_jobject(),
  )
  match made {
    Some(obj) => Region::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Region::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_region__op : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Region", b"op", b"(Landroid/graphics/Rect;Landroid/graphics/Region$Op;)Z",
  false,
)

///|
/// Perform the specified Op on this region and the specified rect.
/// Docs: <https://developer.android.com/reference/android/graphics/Region#op(android.graphics.Rect,%20android.graphics.Region.Op)>
pub fn[T0 : IsRect, T1 : IsRegion_Op] Region::op(
  self : Region,
  r : T0,
  op : T1,
) -> Bool {
  let args = m_region__op.borrow_args(2)
  let held0 = r.as_rect().as_jobject()
  args.set_obj(0, held0)
  let held1 = op.as_region_op().as_jobject()
  args.set_obj(1, held1)
  let value = m_region__op.invoke_bool(self.0, args)
  m_region__op.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_region__op_int_int_int_int_op : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Region", b"op", b"(IIIILandroid/graphics/Region$Op;)Z", false,
)

///|
/// Perform the specified Op on this region and the specified rect.
/// Docs: <https://developer.android.com/reference/android/graphics/Region#op(int,%20int,%20int,%20int,%20android.graphics.Region.Op)>
pub fn[T : IsRegion_Op] Region::op_int_int_int_int_op(
  self : Region,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
  op : T,
) -> Bool {
  let args = m_region__op_int_int_int_int_op.borrow_args(5)
  args.set_i32(0, left)
  args.set_i32(1, top)
  args.set_i32(2, right)
  args.set_i32(3, bottom)
  let held4 = op.as_region_op().as_jobject()
  args.set_obj(4, held4)
  let value = m_region__op_int_int_int_int_op.invoke_bool(self.0, args)
  m_region__op_int_int_int_int_op.release_args()
  @JniRuntime.keepalive(held4)
  value
}

///|
let m_region__op_region_op : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Region", b"op", b"(Landroid/graphics/Rect;Landroid/graphics/Region;Landroid/graphics/Region$Op;)Z",
  false,
)

///|
/// Set this region to the result of performing the Op on the specified rect and region.
/// Docs: <https://developer.android.com/reference/android/graphics/Region#op(android.graphics.Rect,%20android.graphics.Region,%20android.graphics.Region.Op)>
pub fn[T0 : IsRect, T1 : IsRegion, T2 : IsRegion_Op] Region::op_region_op(
  self : Region,
  rect : T0,
  region : T1,
  op : T2,
) -> Bool {
  let args = m_region__op_region_op.borrow_args(3)
  let held0 = rect.as_rect().as_jobject()
  args.set_obj(0, held0)
  let held1 = region.as_region().as_jobject()
  args.set_obj(1, held1)
  let held2 = op.as_region_op().as_jobject()
  args.set_obj(2, held2)
  let value = m_region__op_region_op.invoke_bool(self.0, args)
  m_region__op_region_op.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_region__op_region_op_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Region", b"op", b"(Landroid/graphics/Region;Landroid/graphics/Region$Op;)Z",
  false,
)

///|
/// Perform the specified Op on this region and the specified region.
/// Docs: <https://developer.android.com/reference/android/graphics/Region#op(android.graphics.Region,%20android.graphics.Region.Op)>
pub fn[T0 : IsRegion, T1 : IsRegion_Op] Region::op_region_op_bool(
  self : Region,
  region : T0,
  op : T1,
) -> Bool {
  let args = m_region__op_region_op_bool.borrow_args(2)
  let held0 = region.as_region().as_jobject()
  args.set_obj(0, held0)
  let held1 = op.as_region_op().as_jobject()
  args.set_obj(1, held1)
  let value = m_region__op_region_op_bool.invoke_bool(self.0, args)
  m_region__op_region_op_bool.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_region__op_region_region_op : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Region", b"op", b"(Landroid/graphics/Region;Landroid/graphics/Region;Landroid/graphics/Region$Op;)Z",
  false,
)

///|
/// Set this region to the result of performing the Op on the specified regions.
/// Docs: <https://developer.android.com/reference/android/graphics/Region#op(android.graphics.Region,%20android.graphics.Region,%20android.graphics.Region.Op)>
pub fn[T0 : IsRegion, T1 : IsRegion, T2 : IsRegion_Op] Region::op_region_region_op(
  self : Region,
  region1 : T0,
  region2 : T1,
  op : T2,
) -> Bool {
  let args = m_region__op_region_region_op.borrow_args(3)
  let held0 = region1.as_region().as_jobject()
  args.set_obj(0, held0)
  let held1 = region2.as_region().as_jobject()
  args.set_obj(1, held1)
  let held2 = op.as_region_op().as_jobject()
  args.set_obj(2, held2)
  let value = m_region__op_region_region_op.invoke_bool(self.0, args)
  m_region__op_region_region_op.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_region__quick_contains : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Region", b"quickContains", b"(Landroid/graphics/Rect;)Z", false,
)

///|
/// Return true if the region is a single rectangle (not complex) and it contains the specified rectangle.
/// Docs: <https://developer.android.com/reference/android/graphics/Region#quickContains(android.graphics.Rect)>
pub fn[T : IsRect] Region::quick_contains(self : Region, r : T) -> Bool {
  let value = m_region__quick_contains.invoke_bool_obj(
    self.0,
    r.as_rect().as_jobject(),
  )
  value
}

///|
let m_region__quick_contains_int_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Region", b"quickContains", b"(IIII)Z", false,
)

///|
/// Return true if the region is a single rectangle (not complex) and it contains the specified rectangle.
/// Docs: <https://developer.android.com/reference/android/graphics/Region#quickContains(int,%20int,%20int,%20int)>
pub fn Region::quick_contains_int_int_int_int(
  self : Region,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Bool {
  let args = m_region__quick_contains_int_int_int_int.borrow_args(4)
  args.set_i32(0, left)
  args.set_i32(1, top)
  args.set_i32(2, right)
  args.set_i32(3, bottom)
  let value = m_region__quick_contains_int_int_int_int.invoke_bool(self.0, args)
  m_region__quick_contains_int_int_int_int.release_args()
  value
}

///|
let m_region__quick_reject : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Region", b"quickReject", b"(Landroid/graphics/Rect;)Z", false,
)

///|
/// Return true if the region is empty, or if the specified rectangle does not intersect the region.
/// Docs: <https://developer.android.com/reference/android/graphics/Region#quickReject(android.graphics.Rect)>
pub fn[T : IsRect] Region::quick_reject(self : Region, r : T) -> Bool {
  let value = m_region__quick_reject.invoke_bool_obj(
    self.0,
    r.as_rect().as_jobject(),
  )
  value
}

///|
let m_region__quick_reject_int_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Region", b"quickReject", b"(IIII)Z", false,
)

///|
/// Return true if the region is empty, or if the specified rectangle does not intersect the region.
/// Docs: <https://developer.android.com/reference/android/graphics/Region#quickReject(int,%20int,%20int,%20int)>
pub fn Region::quick_reject_int_int_int_int(
  self : Region,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Bool {
  let args = m_region__quick_reject_int_int_int_int.borrow_args(4)
  args.set_i32(0, left)
  args.set_i32(1, top)
  args.set_i32(2, right)
  args.set_i32(3, bottom)
  let value = m_region__quick_reject_int_int_int_int.invoke_bool(self.0, args)
  m_region__quick_reject_int_int_int_int.release_args()
  value
}

///|
let m_region__quick_reject_region : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Region", b"quickReject", b"(Landroid/graphics/Region;)Z", false,
)

///|
/// Return true if the region is empty, or if the specified region does not intersect the region.
/// Docs: <https://developer.android.com/reference/android/graphics/Region#quickReject(android.graphics.Region)>
pub fn[T : IsRegion] Region::quick_reject_region(
  self : Region,
  rgn : T,
) -> Bool {
  let value = m_region__quick_reject_region.invoke_bool_obj(
    self.0,
    rgn.as_region().as_jobject(),
  )
  value
}

///|
let m_region__set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Region", b"set", b"(Landroid/graphics/Rect;)Z", false,
)

///|
/// Set the region to the specified rectangle
/// Docs: <https://developer.android.com/reference/android/graphics/Region#set(android.graphics.Rect)>
pub fn[T : IsRect] Region::set(self : Region, r : T) -> Bool {
  let value = m_region__set.invoke_bool_obj(self.0, r.as_rect().as_jobject())
  value
}

///|
let m_region__set_empty : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Region", b"setEmpty", b"()V", false,
)

///|
/// Set the region to the empty region
/// Docs: <https://developer.android.com/reference/android/graphics/Region#setEmpty()>
pub fn Region::set_empty(self : Region) -> Unit {
  m_region__set_empty.invoke_void_0(self.0)
}

///|
let m_region__set_int_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Region", b"set", b"(IIII)Z", false,
)

///|
/// Set the region to the specified rectangle
/// Docs: <https://developer.android.com/reference/android/graphics/Region#set(int,%20int,%20int,%20int)>
pub fn Region::set_int_int_int_int(
  self : Region,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Bool {
  let args = m_region__set_int_int_int_int.borrow_args(4)
  args.set_i32(0, left)
  args.set_i32(1, top)
  args.set_i32(2, right)
  args.set_i32(3, bottom)
  let value = m_region__set_int_int_int_int.invoke_bool(self.0, args)
  m_region__set_int_int_int_int.release_args()
  value
}

///|
let m_region__set_path : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Region", b"setPath", b"(Landroid/graphics/Path;Landroid/graphics/Region;)Z",
  false,
)

///|
/// Set the region to the area described by the path and clip.
/// Docs: <https://developer.android.com/reference/android/graphics/Region#setPath(android.graphics.Path,%20android.graphics.Region)>
pub fn[T0 : IsPath, T1 : IsRegion] Region::set_path(
  self : Region,
  path : T0,
  clip : T1,
) -> Bool {
  let args = m_region__set_path.borrow_args(2)
  let held0 = path.as_path().as_jobject()
  args.set_obj(0, held0)
  let held1 = clip.as_region().as_jobject()
  args.set_obj(1, held1)
  let value = m_region__set_path.invoke_bool(self.0, args)
  m_region__set_path.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_region__set_region : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Region", b"set", b"(Landroid/graphics/Region;)Z", false,
)

///|
/// Set the region to the specified region.
/// Docs: <https://developer.android.com/reference/android/graphics/Region#set(android.graphics.Region)>
pub fn[T : IsRegion] Region::set_region(self : Region, region : T) -> Bool {
  let value = m_region__set_region.invoke_bool_obj(
    self.0,
    region.as_region().as_jobject(),
  )
  value
}

///|
let m_region__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Region", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Region#toString()>
pub fn Region::to_string_(self : Region) -> String? {
  let value = m_region__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_region__translate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Region", b"translate", b"(II)V", false,
)

///|
/// Translate the region by [dx, dy].
/// Docs: <https://developer.android.com/reference/android/graphics/Region#translate(int,%20int)>
pub fn Region::translate(self : Region, dx : Int32, dy : Int32) -> Unit {
  m_region__translate.invoke_void_i32_i32(self.0, dx, dy)
}

///|
let m_region__translate_region : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Region", b"translate", b"(IILandroid/graphics/Region;)V", false,
)

///|
/// Set the dst region to the result of translating this region by [dx, dy].
/// Docs: <https://developer.android.com/reference/android/graphics/Region#translate(int,%20int,%20android.graphics.Region)>
pub fn[T : IsRegion] Region::translate_region(
  self : Region,
  dx : Int32,
  dy : Int32,
  dst : T,
) -> Unit {
  let args = m_region__translate_region.borrow_args(3)
  args.set_i32(0, dx)
  args.set_i32(1, dy)
  let held2 = dst.as_region().as_jobject()
  args.set_obj(2, held2)
  m_region__translate_region.invoke_void(self.0, args)
  m_region__translate_region.release_args()
  @JniRuntime.keepalive(held2)
}

///|
let m_region__union : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Region", b"union", b"(Landroid/graphics/Rect;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Region#union(android.graphics.Rect)>
pub fn[T : IsRect] Region::union(self : Region, r : T) -> Bool {
  let value = m_region__union.invoke_bool_obj(self.0, r.as_rect().as_jobject())
  value
}

///|
let m_region__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Region", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Write the region and its pixels to the parcel.
/// Docs: <https://developer.android.com/reference/android/graphics/Region#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] Region::write_to_parcel(
  self : Region,
  p : T,
  flags : Int32,
) -> Unit {
  m_region__write_to_parcel.invoke_void_obj_i32(
    self.0,
    p.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] Region::cast(obj : T) -> Region? {
  @JniRuntime.cast(obj.as_jobject())
}
