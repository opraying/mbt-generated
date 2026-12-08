///|
/// Represents the area of the display that is not functional for displaying content.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/DisplayCutout>
/// java: android.view.DisplayCutout
pub struct DisplayCutout(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DisplayCutout with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DisplayCutout with fn from_jobject(obj) {
  DisplayCutout(obj)
}

///|
pub impl @JniRuntime.JavaObject for DisplayCutout with fn static_class_name() {
  Some(b"android/view/DisplayCutout")
}

///|
pub impl Eq for DisplayCutout with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DisplayCutout with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DisplayCutout with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DisplayCutout with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DisplayCutout with Eq::{equal, not_equal}

///|
pub extend DisplayCutout with Hash::{hash_combine, hash}

///|
pub extend DisplayCutout with Show::{output, to_string}

///|
pub impl @debug.Debug for DisplayCutout with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DisplayCutout",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DisplayCutout with @debug.Debug::{to_repr}

///|
pub(open) trait IsDisplayCutout {
  fn as_display_cutout(Self) -> DisplayCutout
}

///|
pub impl IsDisplayCutout for DisplayCutout with fn as_display_cutout(self) {
  self
}

///|
pub extend DisplayCutout with IsDisplayCutout::{as_display_cutout}

///|
pub impl @JavaLang.IsObject for DisplayCutout with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DisplayCutout with @JavaLang.IsObject::{as_object}

///|
let m_display_cutout__bounding_rect_bottom : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/DisplayCutout", b"getBoundingRectBottom", b"()Landroid/graphics/Rect;",
  false,
)

///|
/// Returns a bounding rectangle for a non-functional area on the display which is located on the bottom of the screen.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/DisplayCutout#getBoundingRectBottom()>
pub fn DisplayCutout::bounding_rect_bottom(
  self : DisplayCutout,
) -> @AndroidGraphics.Rect raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_display_cutout__bounding_rect_bottom.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Rect::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Rect::from_jobject(obj)
  }
}

///|
pub fn DisplayCutout::bounding_rect_bottom_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_display_cutout__bounding_rect_left : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/DisplayCutout", b"getBoundingRectLeft", b"()Landroid/graphics/Rect;",
  false,
)

///|
/// Returns a bounding rectangle for a non-functional area on the display which is located on the left of the screen.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/DisplayCutout#getBoundingRectLeft()>
pub fn DisplayCutout::bounding_rect_left(
  self : DisplayCutout,
) -> @AndroidGraphics.Rect raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_display_cutout__bounding_rect_left.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Rect::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Rect::from_jobject(obj)
  }
}

///|
pub fn DisplayCutout::bounding_rect_left_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_display_cutout__bounding_rect_right : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/DisplayCutout", b"getBoundingRectRight", b"()Landroid/graphics/Rect;",
  false,
)

///|
/// Returns a bounding rectangle for a non-functional area on the display which is located on the right of the screen.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/DisplayCutout#getBoundingRectRight()>
pub fn DisplayCutout::bounding_rect_right(
  self : DisplayCutout,
) -> @AndroidGraphics.Rect raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_display_cutout__bounding_rect_right.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Rect::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Rect::from_jobject(obj)
  }
}

///|
pub fn DisplayCutout::bounding_rect_right_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_display_cutout__bounding_rect_top : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/DisplayCutout", b"getBoundingRectTop", b"()Landroid/graphics/Rect;",
  false,
)

///|
/// Returns a bounding rectangle for a non-functional area on the display which is located on the top of the screen.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/DisplayCutout#getBoundingRectTop()>
pub fn DisplayCutout::bounding_rect_top(
  self : DisplayCutout,
) -> @AndroidGraphics.Rect raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_display_cutout__bounding_rect_top.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Rect::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Rect::from_jobject(obj)
  }
}

///|
pub fn DisplayCutout::bounding_rect_top_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_display_cutout__bounding_rects : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/DisplayCutout", b"getBoundingRects", b"()Ljava/util/List;", false,
)

///|
/// Returns a list of `Rect`s, each of which is the bounding rectangle for a non-functional area on the display.
/// signature: ()Ljava/util/List<Landroid/graphics/Rect;>;
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/DisplayCutout#getBoundingRects()>
pub fn DisplayCutout::bounding_rects(
  self : DisplayCutout,
) -> @JavaUtil.List[@AndroidGraphics.Rect] raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_display_cutout__bounding_rects.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn DisplayCutout::bounding_rects_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_display_cutout__cutout_path : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/DisplayCutout", b"getCutoutPath", b"()Landroid/graphics/Path;",
  false,
)

///|
/// Returns a `Path` that contains the cutout paths of all sides on the display.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/DisplayCutout#getCutoutPath()>
pub fn DisplayCutout::cutout_path(
  self : DisplayCutout,
) -> @AndroidGraphics.Path? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_display_cutout__cutout_path.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Path::from_jobject(obj))
  }
}

///|
pub fn DisplayCutout::cutout_path_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_display_cutout__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/DisplayCutout", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/DisplayCutout#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] DisplayCutout::equals(
  self : DisplayCutout,
  o : T?,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_display_cutout__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
pub fn DisplayCutout::equals_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_display_cutout__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/DisplayCutout", b"hashCode", b"()I", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/DisplayCutout#hashCode()>
pub fn DisplayCutout::hash_code(
  self : DisplayCutout,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_display_cutout__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn DisplayCutout::hash_code_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_display_cutout__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/DisplayCutout", b"<init>", b"(Landroid/graphics/Rect;Ljava/util/List;)V",
  false,
)

///|
/// Creates a DisplayCutout instance.
/// signature: (Landroid/graphics/Rect;Ljava/util/List<Landroid/graphics/Rect;>;)V
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/DisplayCutout#DisplayCutout(android.graphics.Rect,%20java.util.List)>
pub fn[T0 : @AndroidGraphics.IsRect, T1 : @JavaUtil.IsList] DisplayCutout::new(
  safe_insets : T0?,
  bounding_rects : T1?,
) -> DisplayCutout raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_display_cutout__new.borrow_args(2)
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
  let made = m_display_cutout__new.invoke_new(args)
  m_display_cutout__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => DisplayCutout::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DisplayCutout::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn DisplayCutout::new_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_display_cutout__new_insets_rect_rect_rect_rect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/DisplayCutout", b"<init>", b"(Landroid/graphics/Insets;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Rect;)V",
  false,
)

///|
/// Creates a DisplayCutout instance.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/DisplayCutout#DisplayCutout(android.graphics.Insets,%20android.graphics.Rect,%20android.graphics.Rect,%20android.graphics.Rect,%20android.graphics.Rect)>
pub fn[
  T0 : @AndroidGraphics.IsInsets,
  T1 : @AndroidGraphics.IsRect,
  T2 : @AndroidGraphics.IsRect,
  T3 : @AndroidGraphics.IsRect,
  T4 : @AndroidGraphics.IsRect,
] DisplayCutout::new_insets_rect_rect_rect_rect(
  safe_insets : T0,
  bound_left : T1?,
  bound_top : T2?,
  bound_right : T3?,
  bound_bottom : T4?,
) -> DisplayCutout raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_display_cutout__new_insets_rect_rect_rect_rect.borrow_args(5)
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
  let made = m_display_cutout__new_insets_rect_rect_rect_rect.invoke_new(args)
  m_display_cutout__new_insets_rect_rect_rect_rect.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  match made {
    Some(obj) => DisplayCutout::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DisplayCutout::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn DisplayCutout::new_insets_rect_rect_rect_rect_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_display_cutout__new_insets_rect_rect_rect_rect_insets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/DisplayCutout", b"<init>", b"(Landroid/graphics/Insets;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Insets;)V",
  false,
)

///|
/// Creates a DisplayCutout instance.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/DisplayCutout#DisplayCutout(android.graphics.Insets,%20android.graphics.Rect,%20android.graphics.Rect,%20android.graphics.Rect,%20android.graphics.Rect,%20android.graphics.Insets)>
pub fn[
  T0 : @AndroidGraphics.IsInsets,
  T1 : @AndroidGraphics.IsRect,
  T2 : @AndroidGraphics.IsRect,
  T3 : @AndroidGraphics.IsRect,
  T4 : @AndroidGraphics.IsRect,
  T5 : @AndroidGraphics.IsInsets,
] DisplayCutout::new_insets_rect_rect_rect_rect_insets(
  safe_insets : T0,
  bound_left : T1?,
  bound_top : T2?,
  bound_right : T3?,
  bound_bottom : T4?,
  waterfall_insets : T5,
) -> DisplayCutout raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_display_cutout__new_insets_rect_rect_rect_rect_insets.borrow_args(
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
  let made = m_display_cutout__new_insets_rect_rect_rect_rect_insets.invoke_new(
    args,
  )
  m_display_cutout__new_insets_rect_rect_rect_rect_insets.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
  match made {
    Some(obj) => DisplayCutout::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DisplayCutout::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn DisplayCutout::new_insets_rect_rect_rect_rect_insets_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_display_cutout__safe_inset_bottom : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/DisplayCutout", b"getSafeInsetBottom", b"()I", false,
)

///|
/// Returns the inset from the bottom which avoids the display cutout in pixels.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/DisplayCutout#getSafeInsetBottom()>
pub fn DisplayCutout::safe_inset_bottom(
  self : DisplayCutout,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_display_cutout__safe_inset_bottom.invoke_i32_0(self.0)
  value
}

///|
pub fn DisplayCutout::safe_inset_bottom_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_display_cutout__safe_inset_left : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/DisplayCutout", b"getSafeInsetLeft", b"()I", false,
)

///|
/// Returns the inset from the left which avoids the display cutout in pixels.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/DisplayCutout#getSafeInsetLeft()>
pub fn DisplayCutout::safe_inset_left(
  self : DisplayCutout,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_display_cutout__safe_inset_left.invoke_i32_0(self.0)
  value
}

///|
pub fn DisplayCutout::safe_inset_left_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_display_cutout__safe_inset_right : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/DisplayCutout", b"getSafeInsetRight", b"()I", false,
)

///|
/// Returns the inset from the right which avoids the display cutout in pixels.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/DisplayCutout#getSafeInsetRight()>
pub fn DisplayCutout::safe_inset_right(
  self : DisplayCutout,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_display_cutout__safe_inset_right.invoke_i32_0(self.0)
  value
}

///|
pub fn DisplayCutout::safe_inset_right_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_display_cutout__safe_inset_top : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/DisplayCutout", b"getSafeInsetTop", b"()I", false,
)

///|
/// Returns the inset from the top which avoids the display cutout in pixels.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/DisplayCutout#getSafeInsetTop()>
pub fn DisplayCutout::safe_inset_top(
  self : DisplayCutout,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_display_cutout__safe_inset_top.invoke_i32_0(self.0)
  value
}

///|
pub fn DisplayCutout::safe_inset_top_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_display_cutout__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/DisplayCutout", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/DisplayCutout#toString()>
pub fn DisplayCutout::to_string_(
  self : DisplayCutout,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_display_cutout__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn DisplayCutout::to_string__available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_display_cutout__waterfall_insets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/DisplayCutout", b"getWaterfallInsets", b"()Landroid/graphics/Insets;",
  false,
)

///|
/// Returns the insets representing the curved areas of a waterfall display.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/DisplayCutout#getWaterfallInsets()>
pub fn DisplayCutout::waterfall_insets(
  self : DisplayCutout,
) -> @AndroidGraphics.Insets raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_display_cutout__waterfall_insets.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Insets::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Insets::from_jobject(obj)
  }
}

///|
pub fn DisplayCutout::waterfall_insets_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] DisplayCutout::cast(
  obj : T,
) -> DisplayCutout? {
  @JniRuntime.cast(obj.as_jobject())
}
