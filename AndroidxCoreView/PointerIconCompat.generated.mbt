///|
/// Helper for accessing features in `PointerIcon` in a backwards compatible fashion.
/// Docs: <https://developer.android.com/reference/androidx/core/view/PointerIconCompat>
/// java: androidx.core.view.PointerIconCompat
pub struct PointerIconCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PointerIconCompat with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PointerIconCompat with fn from_jobject(obj) {
  PointerIconCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for PointerIconCompat with fn static_class_name() {
  Some(b"androidx/core/view/PointerIconCompat")
}

///|
pub impl Eq for PointerIconCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PointerIconCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PointerIconCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PointerIconCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PointerIconCompat with Eq::{equal, not_equal}

///|
pub extend PointerIconCompat with Hash::{hash_combine, hash}

///|
pub extend PointerIconCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for PointerIconCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PointerIconCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PointerIconCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsPointerIconCompat {
  fn as_pointer_icon_compat(Self) -> PointerIconCompat
}

///|
pub impl IsPointerIconCompat for PointerIconCompat with fn as_pointer_icon_compat(
  self,
) {
  self
}

///|
pub extend PointerIconCompat with IsPointerIconCompat::{as_pointer_icon_compat}

///|
pub impl @JavaLang.IsObject for PointerIconCompat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PointerIconCompat with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/PointerIconCompat#TYPE_ALIAS>
pub const PointerIconCompat_TYPE_ALIAS : Int32 = 1010

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/PointerIconCompat#TYPE_ALL_SCROLL>
pub const PointerIconCompat_TYPE_ALL_SCROLL : Int32 = 1013

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/PointerIconCompat#TYPE_ARROW>
pub const PointerIconCompat_TYPE_ARROW : Int32 = 1000

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/PointerIconCompat#TYPE_CELL>
pub const PointerIconCompat_TYPE_CELL : Int32 = 1006

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/PointerIconCompat#TYPE_CONTEXT_MENU>
pub const PointerIconCompat_TYPE_CONTEXT_MENU : Int32 = 1001

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/PointerIconCompat#TYPE_COPY>
pub const PointerIconCompat_TYPE_COPY : Int32 = 1011

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/PointerIconCompat#TYPE_CROSSHAIR>
pub const PointerIconCompat_TYPE_CROSSHAIR : Int32 = 1007

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/PointerIconCompat#TYPE_DEFAULT>
pub const PointerIconCompat_TYPE_DEFAULT : Int32 = 1000

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/PointerIconCompat#TYPE_GRAB>
pub const PointerIconCompat_TYPE_GRAB : Int32 = 1020

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/PointerIconCompat#TYPE_GRABBING>
pub const PointerIconCompat_TYPE_GRABBING : Int32 = 1021

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/PointerIconCompat#TYPE_HAND>
pub const PointerIconCompat_TYPE_HAND : Int32 = 1002

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/PointerIconCompat#TYPE_HELP>
pub const PointerIconCompat_TYPE_HELP : Int32 = 1003

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/PointerIconCompat#TYPE_HORIZONTAL_DOUBLE_ARROW>
pub const PointerIconCompat_TYPE_HORIZONTAL_DOUBLE_ARROW : Int32 = 1014

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/PointerIconCompat#TYPE_NO_DROP>
pub const PointerIconCompat_TYPE_NO_DROP : Int32 = 1012

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/PointerIconCompat#TYPE_NULL>
pub const PointerIconCompat_TYPE_NULL : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/PointerIconCompat#TYPE_TEXT>
pub const PointerIconCompat_TYPE_TEXT : Int32 = 1008

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/PointerIconCompat#TYPE_TOP_LEFT_DIAGONAL_DOUBLE_ARROW>
pub const PointerIconCompat_TYPE_TOP_LEFT_DIAGONAL_DOUBLE_ARROW : Int32 = 1017

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/PointerIconCompat#TYPE_TOP_RIGHT_DIAGONAL_DOUBLE_ARROW>
pub const PointerIconCompat_TYPE_TOP_RIGHT_DIAGONAL_DOUBLE_ARROW : Int32 = 1016

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/PointerIconCompat#TYPE_VERTICAL_DOUBLE_ARROW>
pub const PointerIconCompat_TYPE_VERTICAL_DOUBLE_ARROW : Int32 = 1015

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/PointerIconCompat#TYPE_VERTICAL_TEXT>
pub const PointerIconCompat_TYPE_VERTICAL_TEXT : Int32 = 1009

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/PointerIconCompat#TYPE_WAIT>
pub const PointerIconCompat_TYPE_WAIT : Int32 = 1004

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/PointerIconCompat#TYPE_ZOOM_IN>
pub const PointerIconCompat_TYPE_ZOOM_IN : Int32 = 1018

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/PointerIconCompat#TYPE_ZOOM_OUT>
pub const PointerIconCompat_TYPE_ZOOM_OUT : Int32 = 1019

///|
let m_pointer_icon_compat__create : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/PointerIconCompat", b"create", b"(Landroid/graphics/Bitmap;FF)Landroidx/core/view/PointerIconCompat;",
  true,
)

///|
/// Creates a custom pointer from the given bitmap and hotspot information.
/// Docs: <https://developer.android.com/reference/androidx/core/view/PointerIconCompat#create(android.graphics.Bitmap,%20float,%20float)>
pub fn[T : @AndroidGraphics.IsBitmap] PointerIconCompat::create(
  bitmap : T,
  hot_spot_x : Float,
  hot_spot_y : Float,
) -> PointerIconCompat {
  let args = m_pointer_icon_compat__create.borrow_args(3)
  let held0 = bitmap.as_bitmap().as_jobject()
  args.set_obj(0, held0)
  args.set_f32(1, hot_spot_x)
  args.set_f32(2, hot_spot_y)
  let value = m_pointer_icon_compat__create.invoke_static_obj(args)
  m_pointer_icon_compat__create.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      PointerIconCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PointerIconCompat::from_jobject(obj)
  }
}

///|
let m_pointer_icon_compat__get_system_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/PointerIconCompat", b"getSystemIcon", b"(Landroid/content/Context;I)Landroidx/core/view/PointerIconCompat;",
  true,
)

///|
/// Gets a system pointer icon for the given style.
/// Docs: <https://developer.android.com/reference/androidx/core/view/PointerIconCompat#getSystemIcon(android.content.Context,%20int)>
pub fn[T : @AndroidContent.IsContext] PointerIconCompat::get_system_icon(
  context : T,
  style : Int32,
) -> PointerIconCompat {
  let args = m_pointer_icon_compat__get_system_icon.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, style)
  let value = m_pointer_icon_compat__get_system_icon.invoke_static_obj(args)
  m_pointer_icon_compat__get_system_icon.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      PointerIconCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PointerIconCompat::from_jobject(obj)
  }
}

///|
let m_pointer_icon_compat__load : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/PointerIconCompat", b"load", b"(Landroid/content/res/Resources;I)Landroidx/core/view/PointerIconCompat;",
  true,
)

///|
/// Loads a custom pointer icon from an XML resource.
/// Docs: <https://developer.android.com/reference/androidx/core/view/PointerIconCompat#load(android.content.res.Resources,%20int)>
pub fn[T : @AndroidContentRes.IsResources] PointerIconCompat::load(
  resources : T,
  resource_id : Int32,
) -> PointerIconCompat {
  let args = m_pointer_icon_compat__load.borrow_args(2)
  let held0 = resources.as_resources().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, resource_id)
  let value = m_pointer_icon_compat__load.invoke_static_obj(args)
  m_pointer_icon_compat__load.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      PointerIconCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PointerIconCompat::from_jobject(obj)
  }
}

///|
let m_pointer_icon_compat__pointer_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/PointerIconCompat", b"getPointerIcon", b"()Ljava/lang/Object;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/PointerIconCompat#getPointerIcon()>
pub fn PointerIconCompat::pointer_icon(
  self : PointerIconCompat,
) -> @JavaLang.Object? {
  let value = m_pointer_icon_compat__pointer_icon.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] PointerIconCompat::cast(
  obj : T,
) -> PointerIconCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
