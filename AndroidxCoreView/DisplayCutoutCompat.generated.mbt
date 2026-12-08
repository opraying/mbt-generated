///|
/// Represents the area of the display that is not functional for displaying content.
/// Docs: <https://developer.android.com/reference/androidx/core/view/DisplayCutoutCompat>
/// java: androidx.core.view.DisplayCutoutCompat
pub struct DisplayCutoutCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DisplayCutoutCompat with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DisplayCutoutCompat with fn from_jobject(
  obj,
) {
  DisplayCutoutCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for DisplayCutoutCompat with fn static_class_name() {
  Some(b"androidx/core/view/DisplayCutoutCompat")
}

///|
pub impl Eq for DisplayCutoutCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DisplayCutoutCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DisplayCutoutCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DisplayCutoutCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DisplayCutoutCompat with Eq::{equal, not_equal}

///|
pub extend DisplayCutoutCompat with Hash::{hash_combine, hash}

///|
pub extend DisplayCutoutCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for DisplayCutoutCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DisplayCutoutCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DisplayCutoutCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsDisplayCutoutCompat {
  fn as_display_cutout_compat(Self) -> DisplayCutoutCompat
}

///|
pub impl IsDisplayCutoutCompat for DisplayCutoutCompat with fn as_display_cutout_compat(
  self,
) {
  self
}

///|
pub extend DisplayCutoutCompat with IsDisplayCutoutCompat::{
  as_display_cutout_compat,
}

///|
pub impl @JavaLang.IsObject for DisplayCutoutCompat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DisplayCutoutCompat with @JavaLang.IsObject::{as_object}

///|
let m_display_cutout_compat__bounding_rects : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/DisplayCutoutCompat", b"getBoundingRects", b"()Ljava/util/List;",
  false,
)

///|
/// Returns a list of `Rect`s, each of which is the bounding rectangle for a non-functional area on the display.
/// signature: ()Ljava/util/List<Landroid/graphics/Rect;>;
/// Docs: <https://developer.android.com/reference/androidx/core/view/DisplayCutoutCompat#getBoundingRects()>
pub fn DisplayCutoutCompat::bounding_rects(
  self : DisplayCutoutCompat,
) -> @JavaUtil.List[@AndroidGraphics.Rect] {
  let value = m_display_cutout_compat__bounding_rects.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_display_cutout_compat__cutout_path : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/DisplayCutoutCompat", b"getCutoutPath", b"()Landroid/graphics/Path;",
  false,
)

///|
/// Returns a Path that contains the cutout paths of all sides on the display.
/// Docs: <https://developer.android.com/reference/androidx/core/view/DisplayCutoutCompat#getCutoutPath()>
pub fn DisplayCutoutCompat::cutout_path(
  self : DisplayCutoutCompat,
) -> @AndroidGraphics.Path? {
  let value = m_display_cutout_compat__cutout_path.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Path::from_jobject(obj))
  }
}

///|
let m_display_cutout_compat__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/DisplayCutoutCompat", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/DisplayCutoutCompat#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] DisplayCutoutCompat::equals(
  self : DisplayCutoutCompat,
  o : T,
) -> Bool {
  let value = m_display_cutout_compat__equals.invoke_bool_obj(
    self.0,
    o.as_object().as_jobject(),
  )
  value
}

///|
let m_display_cutout_compat__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/DisplayCutoutCompat", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/DisplayCutoutCompat#hashCode()>
pub fn DisplayCutoutCompat::hash_code(self : DisplayCutoutCompat) -> Int32 {
  let value = m_display_cutout_compat__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_display_cutout_compat__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/DisplayCutoutCompat", b"<init>", b"(Landroid/graphics/Rect;Ljava/util/List;)V",
  false,
)

///|
/// Creates a DisplayCutout instance.
/// signature: (Landroid/graphics/Rect;Ljava/util/List<Landroid/graphics/Rect;>;)V
/// Docs: <https://developer.android.com/reference/androidx/core/view/DisplayCutoutCompat#DisplayCutoutCompat(android.graphics.Rect,%20java.util.List)>
pub fn[T0 : @AndroidGraphics.IsRect, T1 : @JavaUtil.IsList] DisplayCutoutCompat::new(
  safe_insets : T0?,
  bounding_rects : T1?,
) -> DisplayCutoutCompat {
  let args = m_display_cutout_compat__new.borrow_args(2)
  let held0 = match safe_insets {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_rect().as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = match bounding_rects {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_list().as_jobject()
  }
  args.set_obj(1, held1)
  let made = m_display_cutout_compat__new.invoke_new(args)
  m_display_cutout_compat__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => DisplayCutoutCompat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DisplayCutoutCompat::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_display_cutout_compat__new_insets_rect_rect_rect_rect_insets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/DisplayCutoutCompat", b"<init>", b"(Landroidx/core/graphics/Insets;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroidx/core/graphics/Insets;)V",
  false,
)

///|
/// Creates a DisplayCutout instance.
/// Docs: <https://developer.android.com/reference/androidx/core/view/DisplayCutoutCompat#DisplayCutoutCompat(androidx.core.graphics.Insets,%20android.graphics.Rect,%20android.graphics.Rect,%20android.graphics.Rect,%20android.graphics.Rect,%20androidx.core.graphics.Insets)>
pub fn[
  T0 : @AndroidxCoreGraphics.IsInsets,
  T1 : @AndroidGraphics.IsRect,
  T2 : @AndroidGraphics.IsRect,
  T3 : @AndroidGraphics.IsRect,
  T4 : @AndroidGraphics.IsRect,
  T5 : @AndroidxCoreGraphics.IsInsets,
] DisplayCutoutCompat::new_insets_rect_rect_rect_rect_insets(
  safe_insets : T0,
  bound_left : T1?,
  bound_top : T2?,
  bound_right : T3?,
  bound_bottom : T4?,
  waterfall_insets : T5,
) -> DisplayCutoutCompat {
  let args = m_display_cutout_compat__new_insets_rect_rect_rect_rect_insets.borrow_args(
    6,
  )
  let held0 = safe_insets.as_insets().as_jobject()
  args.set_obj(0, held0)
  let held1 = match bound_left {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_rect().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = match bound_top {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_rect().as_jobject()
  }
  args.set_obj(2, held2)
  let held3 = match bound_right {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_rect().as_jobject()
  }
  args.set_obj(3, held3)
  let held4 = match bound_bottom {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_rect().as_jobject()
  }
  args.set_obj(4, held4)
  let held5 = waterfall_insets.as_insets().as_jobject()
  args.set_obj(5, held5)
  let made = m_display_cutout_compat__new_insets_rect_rect_rect_rect_insets.invoke_new(
    args,
  )
  m_display_cutout_compat__new_insets_rect_rect_rect_rect_insets.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
  match made {
    Some(obj) => DisplayCutoutCompat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DisplayCutoutCompat::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_display_cutout_compat__new_insets_rect_rect_rect_rect_insets_path : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/DisplayCutoutCompat", b"<init>", b"(Landroidx/core/graphics/Insets;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroidx/core/graphics/Insets;Landroid/graphics/Path;)V",
  false,
)

///|
/// Creates a DisplayCutout instance.
/// Docs: <https://developer.android.com/reference/androidx/core/view/DisplayCutoutCompat#DisplayCutoutCompat(androidx.core.graphics.Insets,%20android.graphics.Rect,%20android.graphics.Rect,%20android.graphics.Rect,%20android.graphics.Rect,%20androidx.core.graphics.Insets,%20android.graphics.Path)>
pub fn[
  T0 : @AndroidxCoreGraphics.IsInsets,
  T1 : @AndroidGraphics.IsRect,
  T2 : @AndroidGraphics.IsRect,
  T3 : @AndroidGraphics.IsRect,
  T4 : @AndroidGraphics.IsRect,
  T5 : @AndroidxCoreGraphics.IsInsets,
  T6 : @AndroidGraphics.IsPath,
] DisplayCutoutCompat::new_insets_rect_rect_rect_rect_insets_path(
  safe_insets : T0,
  bound_left : T1?,
  bound_top : T2?,
  bound_right : T3?,
  bound_bottom : T4?,
  waterfall_insets : T5,
  cutout_path : T6?,
) -> DisplayCutoutCompat {
  let args = m_display_cutout_compat__new_insets_rect_rect_rect_rect_insets_path.borrow_args(
    7,
  )
  let held0 = safe_insets.as_insets().as_jobject()
  args.set_obj(0, held0)
  let held1 = match bound_left {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_rect().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = match bound_top {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_rect().as_jobject()
  }
  args.set_obj(2, held2)
  let held3 = match bound_right {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_rect().as_jobject()
  }
  args.set_obj(3, held3)
  let held4 = match bound_bottom {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_rect().as_jobject()
  }
  args.set_obj(4, held4)
  let held5 = waterfall_insets.as_insets().as_jobject()
  args.set_obj(5, held5)
  let held6 = match cutout_path {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_path().as_jobject()
  }
  args.set_obj(6, held6)
  let made = m_display_cutout_compat__new_insets_rect_rect_rect_rect_insets_path.invoke_new(
    args,
  )
  m_display_cutout_compat__new_insets_rect_rect_rect_rect_insets_path.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
  @JniRuntime.keepalive(held6)
  match made {
    Some(obj) => DisplayCutoutCompat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DisplayCutoutCompat::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_display_cutout_compat__safe_inset_bottom : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/DisplayCutoutCompat", b"getSafeInsetBottom", b"()I", false,
)

///|
/// Returns the inset from the bottom which avoids the display cutout in pixels.
/// Docs: <https://developer.android.com/reference/androidx/core/view/DisplayCutoutCompat#getSafeInsetBottom()>
pub fn DisplayCutoutCompat::safe_inset_bottom(
  self : DisplayCutoutCompat,
) -> Int32 {
  let value = m_display_cutout_compat__safe_inset_bottom.invoke_i32_0(self.0)
  value
}

///|
let m_display_cutout_compat__safe_inset_left : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/DisplayCutoutCompat", b"getSafeInsetLeft", b"()I", false,
)

///|
/// Returns the inset from the left which avoids the display cutout in pixels.
/// Docs: <https://developer.android.com/reference/androidx/core/view/DisplayCutoutCompat#getSafeInsetLeft()>
pub fn DisplayCutoutCompat::safe_inset_left(
  self : DisplayCutoutCompat,
) -> Int32 {
  let value = m_display_cutout_compat__safe_inset_left.invoke_i32_0(self.0)
  value
}

///|
let m_display_cutout_compat__safe_inset_right : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/DisplayCutoutCompat", b"getSafeInsetRight", b"()I", false,
)

///|
/// Returns the inset from the right which avoids the display cutout in pixels.
/// Docs: <https://developer.android.com/reference/androidx/core/view/DisplayCutoutCompat#getSafeInsetRight()>
pub fn DisplayCutoutCompat::safe_inset_right(
  self : DisplayCutoutCompat,
) -> Int32 {
  let value = m_display_cutout_compat__safe_inset_right.invoke_i32_0(self.0)
  value
}

///|
let m_display_cutout_compat__safe_inset_top : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/DisplayCutoutCompat", b"getSafeInsetTop", b"()I", false,
)

///|
/// Returns the inset from the top which avoids the display cutout in pixels.
/// Docs: <https://developer.android.com/reference/androidx/core/view/DisplayCutoutCompat#getSafeInsetTop()>
pub fn DisplayCutoutCompat::safe_inset_top(self : DisplayCutoutCompat) -> Int32 {
  let value = m_display_cutout_compat__safe_inset_top.invoke_i32_0(self.0)
  value
}

///|
let m_display_cutout_compat__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/DisplayCutoutCompat", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/DisplayCutoutCompat#toString()>
pub fn DisplayCutoutCompat::to_string_(self : DisplayCutoutCompat) -> String {
  let value = m_display_cutout_compat__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_display_cutout_compat__waterfall_insets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/DisplayCutoutCompat", b"getWaterfallInsets", b"()Landroidx/core/graphics/Insets;",
  false,
)

///|
/// Returns the insets representing the curved areas of a waterfall display.
/// Docs: <https://developer.android.com/reference/androidx/core/view/DisplayCutoutCompat#getWaterfallInsets()>
pub fn DisplayCutoutCompat::waterfall_insets(
  self : DisplayCutoutCompat,
) -> @AndroidxCoreGraphics.Insets {
  let value = m_display_cutout_compat__waterfall_insets.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxCoreGraphics.Insets::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidxCoreGraphics.Insets::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DisplayCutoutCompat::cast(
  obj : T,
) -> DisplayCutoutCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
