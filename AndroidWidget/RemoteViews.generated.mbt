/// A class that describes a view hierarchy that can be displayed in another process.
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews>
/// java: android.widget.RemoteViews
pub struct RemoteViews(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for RemoteViews with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for RemoteViews with from_jobject(obj) {
  RemoteViews(obj)
}

pub impl @JniRuntime.JavaObject for RemoteViews with static_class_name() {
  Some(b"android/widget/RemoteViews")
}

pub impl Eq for RemoteViews with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for RemoteViews with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for RemoteViews with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend RemoteViews with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend RemoteViews with Eq::{equal, not_equal}

pub extend RemoteViews with Hash::{hash_combine, hash}

pub extend RemoteViews with Show::{output, to_string}

pub impl @debug.Debug for RemoteViews with to_repr(self) {
  @debug.Repr::opaque_("RemoteViews", @debug.Repr::literal(self.0.to_string()))
}

pub extend RemoteViews with @debug.Debug::{to_repr}

pub(open) trait IsRemoteViews {
  as_remote_views(Self) -> RemoteViews
}

pub impl IsRemoteViews for RemoteViews with as_remote_views(self) {
  self
}

pub extend RemoteViews with IsRemoteViews::{as_remote_views}

pub impl @AndroidOs.IsParcelable for RemoteViews with as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

pub extend RemoteViews with @AndroidOs.IsParcelable::{as_parcelable}

pub impl @AndroidView.IsLayoutInflater_Filter for RemoteViews with as_layout_inflater_filter(self) {
  @AndroidView.LayoutInflater_Filter::from_jobject(self.0)
}

pub extend RemoteViews with @AndroidView.IsLayoutInflater_Filter::{as_layout_inflater_filter}

pub impl @JavaLang.IsObject for RemoteViews with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend RemoteViews with @JavaLang.IsObject::{as_object}

let f_remote_views__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(b"android/widget/RemoteViews", b"CREATOR", b"Landroid/os/Parcelable$Creator;", true)
/// signature: Landroid/os/Parcelable$Creator<Landroid/widget/RemoteViews;>;
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#CREATOR>
pub fn RemoteViews::get_creator() -> @AndroidOs.Parcelable_Creator[@JniRuntime.JObject] {
  match f_remote_views__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#EXTRA_CHECKED>
pub const RemoteViews_EXTRA_CHECKED : String = "android.widget.extra.CHECKED"

/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#EXTRA_SHARED_ELEMENT_BOUNDS>
pub const RemoteViews_EXTRA_SHARED_ELEMENT_BOUNDS : String = "android.widget.extra.SHARED_ELEMENT_BOUNDS"

/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#MARGIN_BOTTOM>
pub const RemoteViews_MARGIN_BOTTOM : Int = 3

/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#MARGIN_END>
pub const RemoteViews_MARGIN_END : Int = 5

/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#MARGIN_LEFT>
pub const RemoteViews_MARGIN_LEFT : Int = 0

/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#MARGIN_RIGHT>
pub const RemoteViews_MARGIN_RIGHT : Int = 2

/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#MARGIN_START>
pub const RemoteViews_MARGIN_START : Int = 4

/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#MARGIN_TOP>
pub const RemoteViews_MARGIN_TOP : Int = 1

let m_remote_views__add_stable_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"addStableView", b"(ILandroid/widget/RemoteViews;I)V", false)
/// Equivalent to calling `ViewGroup#addView(View)` after inflating the given `RemoteViews`.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#addStableView(int,%20android.widget.RemoteViews,%20int)>
pub fn[T : IsRemoteViews] RemoteViews::add_stable_view(self : RemoteViews, view_id : Int, nested_view : T, stable_id : Int) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_remote_views__add_stable_view.borrow_args(3)
  args.set_i32(0, view_id)
  let held1 = nested_view.as_remote_views().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, stable_id)
  m_remote_views__add_stable_view.invoke_void(self.0, args)
  m_remote_views__add_stable_view.release_args()
  @JniRuntime.keepalive(held1)
}
pub fn RemoteViews::add_stable_view_available() -> Bool {
  @JniRuntime.api_available(31)
}

let m_remote_views__add_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"addView", b"(ILandroid/widget/RemoteViews;)V", false)
/// Equivalent to calling `ViewGroup#addView(View)` after inflating the given `RemoteViews`.
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#addView(int,%20android.widget.RemoteViews)>
pub fn[T : IsRemoteViews] RemoteViews::add_view(self : RemoteViews, view_id : Int, nested_view : T) -> Unit {
  let args = m_remote_views__add_view.borrow_args(2)
  args.set_i32(0, view_id)
  let held1 = nested_view.as_remote_views().as_jobject()
  args.set_obj(1, held1)
  m_remote_views__add_view.invoke_void(self.0, args)
  m_remote_views__add_view.release_args()
  @JniRuntime.keepalive(held1)
}

let m_remote_views__apply : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"apply", b"(Landroid/content/Context;Landroid/view/ViewGroup;)Landroid/view/View;", false)
/// Inflates the view hierarchy represented by this object and applies all of the actions.
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#apply(android.content.Context,%20android.view.ViewGroup)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidView.IsViewGroup] RemoteViews::apply(self : RemoteViews, context : T0, parent : T1) -> @AndroidView.View? {
  let args = m_remote_views__apply.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = parent.as_view_group().as_jobject()
  args.set_obj(1, held1)
  let value = m_remote_views__apply.invoke_obj(self.0, args)
  m_remote_views__apply.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

let m_remote_views__clone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"clone", b"()Landroid/widget/RemoteViews;", false)
/// Returns a deep copy of the RemoteViews object.
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#clone()>
pub fn RemoteViews::clone(self : RemoteViews) -> RemoteViews? {
  let value = m_remote_views__clone.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(RemoteViews::from_jobject(obj))
  }
}

let m_remote_views__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"describeContents", b"()I", false)
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#describeContents()>
pub fn RemoteViews::describe_contents(self : RemoteViews) -> Int {
  let value = m_remote_views__describe_contents.invoke_i32_0(self.0)
  value
}

let m_remote_views__get_package : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"getPackage", b"()Ljava/lang/String;", false)
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#getPackage()>
pub fn RemoteViews::get_package(self : RemoteViews) -> String? {
  let value = m_remote_views__get_package.invoke_string_0(self.0)
  value
}

let m_remote_views__layout_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"getLayoutId", b"()I", false)
/// Returns the layout id of the root layout associated with this RemoteViews.
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#getLayoutId()>
pub fn RemoteViews::layout_id(self : RemoteViews) -> Int {
  let value = m_remote_views__layout_id.invoke_i32_0(self.0)
  value
}

let m_remote_views__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"<init>", b"(Landroid/os/Parcel;)V", false)
/// Reads a RemoteViews object from a parcel.
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#RemoteViews(android.os.Parcel)>
pub fn[T : @AndroidOs.IsParcel] RemoteViews::new(parcel : T) -> RemoteViews {
  let made = m_remote_views__new.invoke_new_obj(parcel.as_parcel().as_jobject())
  match made {
    Some(obj) => RemoteViews::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RemoteViews::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_remote_views__new_draw_instructions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"<init>", b"(Landroid/widget/RemoteViews$DrawInstructions;)V", false)
/// Instantiates a RemoteViews object using `DrawInstructions`, which serves as an alternative to XML layout.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#RemoteViews(android.widget.RemoteViews.DrawInstructions)>
pub fn[T : IsRemoteViews_DrawInstructions] RemoteViews::new_draw_instructions(draw_instructions : T) -> RemoteViews raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let made = m_remote_views__new_draw_instructions.invoke_new_obj(draw_instructions.as_remote_views_draw_instructions().as_jobject())
  match made {
    Some(obj) => RemoteViews::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RemoteViews::from_jobject(@JniRuntime.null_object())
    }
  }
}
pub fn RemoteViews::new_draw_instructions_available() -> Bool {
  @JniRuntime.api_available(35)
}

let m_remote_views__new_map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"<init>", b"(Ljava/util/Map;)V", false)
/// Create a new RemoteViews object that will inflate the layout with the closest size specification.
/// signature: (Ljava/util/Map<Landroid/util/SizeF;Landroid/widget/RemoteViews;>;)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#RemoteViews(java.util.Map)>
pub fn[T : @JavaUtil.IsMap] RemoteViews::new_map(remote_views : T) -> RemoteViews raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let made = m_remote_views__new_map.invoke_new_obj(remote_views.as_map().as_jobject())
  match made {
    Some(obj) => RemoteViews::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RemoteViews::from_jobject(@JniRuntime.null_object())
    }
  }
}
pub fn RemoteViews::new_map_available() -> Bool {
  @JniRuntime.api_available(31)
}

let m_remote_views__new_remote_views : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"<init>", b"(Landroid/widget/RemoteViews;)V", false)
/// Creates a copy of another RemoteViews.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#RemoteViews(android.widget.RemoteViews)>
pub fn[T : IsRemoteViews] RemoteViews::new_remote_views(src : T) -> RemoteViews raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let made = m_remote_views__new_remote_views.invoke_new_obj(src.as_remote_views().as_jobject())
  match made {
    Some(obj) => RemoteViews::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RemoteViews::from_jobject(@JniRuntime.null_object())
    }
  }
}
pub fn RemoteViews::new_remote_views_available() -> Bool {
  @JniRuntime.api_available(28)
}

let m_remote_views__new_remote_views_remote_views : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"<init>", b"(Landroid/widget/RemoteViews;Landroid/widget/RemoteViews;)V", false)
/// Create a new RemoteViews object that will inflate as the specified landspace or portrait RemoteViews, depending on the current configuration.
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#RemoteViews(android.widget.RemoteViews,%20android.widget.RemoteViews)>
pub fn[T0 : IsRemoteViews, T1 : IsRemoteViews] RemoteViews::new_remote_views_remote_views(landscape : T0, portrait : T1) -> RemoteViews {
  let args = m_remote_views__new_remote_views_remote_views.borrow_args(2)
  let held0 = landscape.as_remote_views().as_jobject()
  args.set_obj(0, held0)
  let held1 = portrait.as_remote_views().as_jobject()
  args.set_obj(1, held1)
  let made = m_remote_views__new_remote_views_remote_views.invoke_new(args)
  m_remote_views__new_remote_views_remote_views.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => RemoteViews::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RemoteViews::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_remote_views__new_string_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"<init>", b"(Ljava/lang/String;I)V", false)
/// Create a new RemoteViews object that will display the views contained in the specified layout file.
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#RemoteViews(java.lang.String,%20int)>
pub fn RemoteViews::new_string_int(package_name : String, layout_id : Int) -> RemoteViews {
  let args = m_remote_views__new_string_int.borrow_args(2)
  args.set_string(0, package_name)
  args.set_i32(1, layout_id)
  let made = m_remote_views__new_string_int.invoke_new(args)
  args.drop_locals()
  m_remote_views__new_string_int.release_args()
  match made {
    Some(obj) => RemoteViews::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RemoteViews::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_remote_views__new_string_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"<init>", b"(Ljava/lang/String;II)V", false)
/// Create a new RemoteViews object that will display the views contained in the specified layout file and change the id of the root view to the specified one.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#RemoteViews(java.lang.String,%20int,%20int)>
pub fn RemoteViews::new_string_int_int(package_name : String, layout_id : Int, view_id : Int) -> RemoteViews raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_remote_views__new_string_int_int.borrow_args(3)
  args.set_string(0, package_name)
  args.set_i32(1, layout_id)
  args.set_i32(2, view_id)
  let made = m_remote_views__new_string_int_int.invoke_new(args)
  args.drop_locals()
  m_remote_views__new_string_int_int.release_args()
  match made {
    Some(obj) => RemoteViews::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RemoteViews::from_jobject(@JniRuntime.null_object())
    }
  }
}
pub fn RemoteViews::new_string_int_int_available() -> Bool {
  @JniRuntime.api_available(31)
}

let m_remote_views__on_load_class : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"onLoadClass", b"(Ljava/lang/Class;)Z", false)
/// Used to restrict the views which can be inflated
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#onLoadClass(java.lang.Class)>
pub fn[T : @JavaLang.IsClass] RemoteViews::on_load_class(self : RemoteViews, clazz : T) -> Bool {
  let value = m_remote_views__on_load_class.invoke_bool_obj(self.0, clazz.as_class().as_jobject())
  value
}

let m_remote_views__reapply : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"reapply", b"(Landroid/content/Context;Landroid/view/View;)V", false)
/// Applies all of the actions to the provided view.
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#reapply(android.content.Context,%20android.view.View)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidView.IsView] RemoteViews::reapply(self : RemoteViews, context : T0, v : T1) -> Unit {
  let args = m_remote_views__reapply.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = v.as_view().as_jobject()
  args.set_obj(1, held1)
  m_remote_views__reapply.invoke_void(self.0, args)
  m_remote_views__reapply.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

let m_remote_views__remove_all_views : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"removeAllViews", b"(I)V", false)
/// Equivalent to calling `ViewGroup#removeAllViews()`.
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#removeAllViews(int)>
pub fn RemoteViews::remove_all_views(self : RemoteViews, view_id : Int) -> Unit {
  m_remote_views__remove_all_views.invoke_void_i32(self.0, view_id)
}

let m_remote_views__set_accessibility_traversal_after : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"setAccessibilityTraversalAfter", b"(II)V", false)
/// Equivalent to calling `android.view.View#setAccessibilityTraversalAfter(int)`.
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#setAccessibilityTraversalAfter(int,%20int)>
pub fn RemoteViews::set_accessibility_traversal_after(self : RemoteViews, view_id : Int, next_id : Int) -> Unit {
  let args = m_remote_views__set_accessibility_traversal_after.borrow_args(2)
  args.set_i32(0, view_id)
  args.set_i32(1, next_id)
  m_remote_views__set_accessibility_traversal_after.invoke_void(self.0, args)
  m_remote_views__set_accessibility_traversal_after.release_args()
}

let m_remote_views__set_accessibility_traversal_before : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"setAccessibilityTraversalBefore", b"(II)V", false)
/// Equivalent to calling `android.view.View#setAccessibilityTraversalBefore(int)`.
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#setAccessibilityTraversalBefore(int,%20int)>
pub fn RemoteViews::set_accessibility_traversal_before(self : RemoteViews, view_id : Int, next_id : Int) -> Unit {
  let args = m_remote_views__set_accessibility_traversal_before.borrow_args(2)
  args.set_i32(0, view_id)
  args.set_i32(1, next_id)
  m_remote_views__set_accessibility_traversal_before.invoke_void(self.0, args)
  m_remote_views__set_accessibility_traversal_before.release_args()
}

let m_remote_views__set_bitmap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"setBitmap", b"(ILjava/lang/String;Landroid/graphics/Bitmap;)V", false)
/// Call a method taking one Bitmap on a view in the layout for this RemoteViews.
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#setBitmap(int,%20java.lang.String,%20android.graphics.Bitmap)>
pub fn[T : @AndroidGraphics.IsBitmap] RemoteViews::set_bitmap(self : RemoteViews, view_id : Int, method_name : String, value : T) -> Unit {
  let args = m_remote_views__set_bitmap.borrow_args(3)
  args.set_i32(0, view_id)
  args.set_string(1, method_name)
  let held2 = value.as_bitmap().as_jobject()
  args.set_obj(2, held2)
  m_remote_views__set_bitmap.invoke_void(self.0, args)
  args.drop_locals()
  m_remote_views__set_bitmap.release_args()
  @JniRuntime.keepalive(held2)
}

let m_remote_views__set_blend_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"setBlendMode", b"(ILjava/lang/String;Landroid/graphics/BlendMode;)V", false)
/// Call a method taking one BlendMode on a view in the layout for this RemoteViews.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#setBlendMode(int,%20java.lang.String,%20android.graphics.BlendMode)>
pub fn[T : @AndroidGraphics.IsBlendMode] RemoteViews::set_blend_mode(self : RemoteViews, view_id : Int, method_name : String, value : T?) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_remote_views__set_blend_mode.borrow_args(3)
  args.set_i32(0, view_id)
  args.set_string(1, method_name)
  let held2 = match value {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_blend_mode().as_jobject()
  }
  args.set_obj(2, held2)
  m_remote_views__set_blend_mode.invoke_void(self.0, args)
  args.drop_locals()
  m_remote_views__set_blend_mode.release_args()
  @JniRuntime.keepalive(held2)
}
pub fn RemoteViews::set_blend_mode_available() -> Bool {
  @JniRuntime.api_available(31)
}

let m_remote_views__set_boolean : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"setBoolean", b"(ILjava/lang/String;Z)V", false)
/// Call a method taking one boolean on a view in the layout for this RemoteViews.
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#setBoolean(int,%20java.lang.String,%20boolean)>
pub fn RemoteViews::set_boolean(self : RemoteViews, view_id : Int, method_name : String, value : Bool) -> Unit {
  let args = m_remote_views__set_boolean.borrow_args(3)
  args.set_i32(0, view_id)
  args.set_string(1, method_name)
  args.set_bool(2, value)
  m_remote_views__set_boolean.invoke_void(self.0, args)
  args.drop_locals()
  m_remote_views__set_boolean.release_args()
}

let m_remote_views__set_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"setBundle", b"(ILjava/lang/String;Landroid/os/Bundle;)V", false)
/// Call a method taking one Bundle on a view in the layout for this RemoteViews.
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#setBundle(int,%20java.lang.String,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] RemoteViews::set_bundle(self : RemoteViews, view_id : Int, method_name : String, value : T) -> Unit {
  let args = m_remote_views__set_bundle.borrow_args(3)
  args.set_i32(0, view_id)
  args.set_string(1, method_name)
  let held2 = value.as_bundle().as_jobject()
  args.set_obj(2, held2)
  m_remote_views__set_bundle.invoke_void(self.0, args)
  args.drop_locals()
  m_remote_views__set_bundle.release_args()
  @JniRuntime.keepalive(held2)
}

let m_remote_views__set_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"setByte", b"(ILjava/lang/String;B)V", false)
/// Call a method taking one byte on a view in the layout for this RemoteViews.
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#setByte(int,%20java.lang.String,%20byte)>
pub fn RemoteViews::set_byte(self : RemoteViews, view_id : Int, method_name : String, value : Byte) -> Unit {
  let args = m_remote_views__set_byte.borrow_args(3)
  args.set_i32(0, view_id)
  args.set_string(1, method_name)
  args.set_byte(2, value)
  m_remote_views__set_byte.invoke_void(self.0, args)
  args.drop_locals()
  m_remote_views__set_byte.release_args()
}

let m_remote_views__set_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"setChar", b"(ILjava/lang/String;C)V", false)
/// Call a method taking one char on a view in the layout for this RemoteViews.
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#setChar(int,%20java.lang.String,%20char)>
pub fn RemoteViews::set_char(self : RemoteViews, view_id : Int, method_name : String, value : UInt16) -> Unit {
  let args = m_remote_views__set_char.borrow_args(3)
  args.set_i32(0, view_id)
  args.set_string(1, method_name)
  args.set_u16(2, value)
  m_remote_views__set_char.invoke_void(self.0, args)
  args.drop_locals()
  m_remote_views__set_char.release_args()
}

let m_remote_views__set_char_sequence : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"setCharSequence", b"(ILjava/lang/String;Ljava/lang/CharSequence;)V", false)
/// Call a method taking one CharSequence on a view in the layout for this RemoteViews.
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#setCharSequence(int,%20java.lang.String,%20java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] RemoteViews::set_char_sequence(self : RemoteViews, view_id : Int, method_name : String, value : T) -> Unit {
  let args = m_remote_views__set_char_sequence.borrow_args(3)
  args.set_i32(0, view_id)
  args.set_string(1, method_name)
  let held2 = value.to_char_sequence()
  args.set_obj(2, held2)
  m_remote_views__set_char_sequence.invoke_void(self.0, args)
  args.drop_locals()
  m_remote_views__set_char_sequence.release_args()
  @JniRuntime.keepalive(held2)
}

let m_remote_views__set_char_sequence_attr : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"setCharSequenceAttr", b"(ILjava/lang/String;I)V", false)
/// Call a method taking one CharSequence on a view in the layout for this RemoteViews.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#setCharSequenceAttr(int,%20java.lang.String,%20int)>
pub fn RemoteViews::set_char_sequence_attr(self : RemoteViews, view_id : Int, method_name : String, string_attribute : Int) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_remote_views__set_char_sequence_attr.borrow_args(3)
  args.set_i32(0, view_id)
  args.set_string(1, method_name)
  args.set_i32(2, string_attribute)
  m_remote_views__set_char_sequence_attr.invoke_void(self.0, args)
  args.drop_locals()
  m_remote_views__set_char_sequence_attr.release_args()
}
pub fn RemoteViews::set_char_sequence_attr_available() -> Bool {
  @JniRuntime.api_available(31)
}

let m_remote_views__set_char_sequence_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"setCharSequence", b"(ILjava/lang/String;I)V", false)
/// Call a method taking one CharSequence on a view in the layout for this RemoteViews.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#setCharSequence(int,%20java.lang.String,%20int)>
pub fn RemoteViews::set_char_sequence_int(self : RemoteViews, view_id : Int, method_name : String, string_resource : Int) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_remote_views__set_char_sequence_int.borrow_args(3)
  args.set_i32(0, view_id)
  args.set_string(1, method_name)
  args.set_i32(2, string_resource)
  m_remote_views__set_char_sequence_int.invoke_void(self.0, args)
  args.drop_locals()
  m_remote_views__set_char_sequence_int.release_args()
}
pub fn RemoteViews::set_char_sequence_int_available() -> Bool {
  @JniRuntime.api_available(31)
}

let m_remote_views__set_chronometer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"setChronometer", b"(IJLjava/lang/String;Z)V", false)
/// Equivalent to calling `Chronometer#setBase Chronometer.setBase`, `Chronometer#setFormat Chronometer.setFormat`, and `Chronometer#start Chronometer.start()` or `Chronometer#stop Chronometer.stop()`.
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#setChronometer(int,%20long,%20java.lang.String,%20boolean)>
pub fn RemoteViews::set_chronometer(self : RemoteViews, view_id : Int, base : Int64, format : String, started : Bool) -> Unit {
  let args = m_remote_views__set_chronometer.borrow_args(4)
  args.set_i32(0, view_id)
  args.set_i64(1, base)
  args.set_string(2, format)
  args.set_bool(3, started)
  m_remote_views__set_chronometer.invoke_void(self.0, args)
  args.drop_locals()
  m_remote_views__set_chronometer.release_args()
}

let m_remote_views__set_chronometer_count_down : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"setChronometerCountDown", b"(IZ)V", false)
/// Equivalent to calling `Chronometer#setCountDown(boolean) Chronometer.setCountDown` on the chronometer with the given viewId.
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#setChronometerCountDown(int,%20boolean)>
pub fn RemoteViews::set_chronometer_count_down(self : RemoteViews, view_id : Int, is_count_down : Bool) -> Unit {
  let args = m_remote_views__set_chronometer_count_down.borrow_args(2)
  args.set_i32(0, view_id)
  args.set_bool(1, is_count_down)
  m_remote_views__set_chronometer_count_down.invoke_void(self.0, args)
  m_remote_views__set_chronometer_count_down.release_args()
}

let m_remote_views__set_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"setColor", b"(ILjava/lang/String;I)V", false)
/// Call a method taking one int, a color, on a view in the layout for this RemoteViews.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#setColor(int,%20java.lang.String,%20int)>
pub fn RemoteViews::set_color(self : RemoteViews, view_id : Int, method_name : String, color_resource : Int) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_remote_views__set_color.borrow_args(3)
  args.set_i32(0, view_id)
  args.set_string(1, method_name)
  args.set_i32(2, color_resource)
  m_remote_views__set_color.invoke_void(self.0, args)
  args.drop_locals()
  m_remote_views__set_color.release_args()
}
pub fn RemoteViews::set_color_available() -> Bool {
  @JniRuntime.api_available(31)
}

let m_remote_views__set_color_attr : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"setColorAttr", b"(ILjava/lang/String;I)V", false)
/// Call a method taking one int, a color, on a view in the layout for this RemoteViews.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#setColorAttr(int,%20java.lang.String,%20int)>
pub fn RemoteViews::set_color_attr(self : RemoteViews, view_id : Int, method_name : String, color_attribute : Int) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_remote_views__set_color_attr.borrow_args(3)
  args.set_i32(0, view_id)
  args.set_string(1, method_name)
  args.set_i32(2, color_attribute)
  m_remote_views__set_color_attr.invoke_void(self.0, args)
  args.drop_locals()
  m_remote_views__set_color_attr.release_args()
}
pub fn RemoteViews::set_color_attr_available() -> Bool {
  @JniRuntime.api_available(31)
}

let m_remote_views__set_color_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"setColorInt", b"(ILjava/lang/String;II)V", false)
/// Call a method taking one int, a color, on a view in the layout for this RemoteViews.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#setColorInt(int,%20java.lang.String,%20int,%20int)>
pub fn RemoteViews::set_color_int(self : RemoteViews, view_id : Int, method_name : String, not_night : Int, night : Int) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_remote_views__set_color_int.borrow_args(4)
  args.set_i32(0, view_id)
  args.set_string(1, method_name)
  args.set_i32(2, not_night)
  args.set_i32(3, night)
  m_remote_views__set_color_int.invoke_void(self.0, args)
  args.drop_locals()
  m_remote_views__set_color_int.release_args()
}
pub fn RemoteViews::set_color_int_available() -> Bool {
  @JniRuntime.api_available(31)
}

let m_remote_views__set_color_state_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"setColorStateList", b"(ILjava/lang/String;Landroid/content/res/ColorStateList;)V", false)
/// Call a method taking one ColorStateList on a view in the layout for this RemoteViews.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#setColorStateList(int,%20java.lang.String,%20android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] RemoteViews::set_color_state_list(self : RemoteViews, view_id : Int, method_name : String, value : T?) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_remote_views__set_color_state_list.borrow_args(3)
  args.set_i32(0, view_id)
  args.set_string(1, method_name)
  let held2 = match value {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_color_state_list().as_jobject()
  }
  args.set_obj(2, held2)
  m_remote_views__set_color_state_list.invoke_void(self.0, args)
  args.drop_locals()
  m_remote_views__set_color_state_list.release_args()
  @JniRuntime.keepalive(held2)
}
pub fn RemoteViews::set_color_state_list_available() -> Bool {
  @JniRuntime.api_available(31)
}

let m_remote_views__set_color_state_list_attr : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"setColorStateListAttr", b"(ILjava/lang/String;I)V", false)
/// Call a method taking one ColorStateList on a view in the layout for this RemoteViews.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#setColorStateListAttr(int,%20java.lang.String,%20int)>
pub fn RemoteViews::set_color_state_list_attr(self : RemoteViews, view_id : Int, method_name : String, color_attr : Int) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_remote_views__set_color_state_list_attr.borrow_args(3)
  args.set_i32(0, view_id)
  args.set_string(1, method_name)
  args.set_i32(2, color_attr)
  m_remote_views__set_color_state_list_attr.invoke_void(self.0, args)
  args.drop_locals()
  m_remote_views__set_color_state_list_attr.release_args()
}
pub fn RemoteViews::set_color_state_list_attr_available() -> Bool {
  @JniRuntime.api_available(31)
}

let m_remote_views__set_color_state_list_color_state_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"setColorStateList", b"(ILjava/lang/String;Landroid/content/res/ColorStateList;Landroid/content/res/ColorStateList;)V", false)
/// Call a method taking one ColorStateList on a view in the layout for this RemoteViews.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#setColorStateList(int,%20java.lang.String,%20android.content.res.ColorStateList,%20android.content.res.ColorStateList)>
pub fn[T2 : @AndroidContentRes.IsColorStateList, T3 : @AndroidContentRes.IsColorStateList] RemoteViews::set_color_state_list_color_state_list(self : RemoteViews, view_id : Int, method_name : String, not_night : T2?, night : T3?) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_remote_views__set_color_state_list_color_state_list.borrow_args(4)
  args.set_i32(0, view_id)
  args.set_string(1, method_name)
  let held2 = match not_night {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_color_state_list().as_jobject()
  }
  args.set_obj(2, held2)
  let held3 = match night {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_color_state_list().as_jobject()
  }
  args.set_obj(3, held3)
  m_remote_views__set_color_state_list_color_state_list.invoke_void(self.0, args)
  args.drop_locals()
  m_remote_views__set_color_state_list_color_state_list.release_args()
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
}
pub fn RemoteViews::set_color_state_list_color_state_list_available() -> Bool {
  @JniRuntime.api_available(31)
}

let m_remote_views__set_color_state_list_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"setColorStateList", b"(ILjava/lang/String;I)V", false)
/// Call a method taking one ColorStateList on a view in the layout for this RemoteViews.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#setColorStateList(int,%20java.lang.String,%20int)>
pub fn RemoteViews::set_color_state_list_int(self : RemoteViews, view_id : Int, method_name : String, color_resource : Int) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_remote_views__set_color_state_list_int.borrow_args(3)
  args.set_i32(0, view_id)
  args.set_string(1, method_name)
  args.set_i32(2, color_resource)
  m_remote_views__set_color_state_list_int.invoke_void(self.0, args)
  args.drop_locals()
  m_remote_views__set_color_state_list_int.release_args()
}
pub fn RemoteViews::set_color_state_list_int_available() -> Bool {
  @JniRuntime.api_available(31)
}

let m_remote_views__set_compound_button_checked : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"setCompoundButtonChecked", b"(IZ)V", false)
/// Equivalent to calling `android.widget.CompoundButton#setChecked(boolean)`.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#setCompoundButtonChecked(int,%20boolean)>
pub fn RemoteViews::set_compound_button_checked(self : RemoteViews, view_id : Int, checked : Bool) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_remote_views__set_compound_button_checked.borrow_args(2)
  args.set_i32(0, view_id)
  args.set_bool(1, checked)
  m_remote_views__set_compound_button_checked.invoke_void(self.0, args)
  m_remote_views__set_compound_button_checked.release_args()
}
pub fn RemoteViews::set_compound_button_checked_available() -> Bool {
  @JniRuntime.api_available(31)
}

let m_remote_views__set_content_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"setContentDescription", b"(ILjava/lang/CharSequence;)V", false)
/// Equivalent to calling View.setContentDescription(CharSequence).
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#setContentDescription(int,%20java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] RemoteViews::set_content_description(self : RemoteViews, view_id : Int, content_description : T) -> Unit {
  let args = m_remote_views__set_content_description.borrow_args(2)
  args.set_i32(0, view_id)
  let held1 = content_description.to_char_sequence()
  args.set_obj(1, held1)
  m_remote_views__set_content_description.invoke_void(self.0, args)
  m_remote_views__set_content_description.release_args()
  @JniRuntime.keepalive(held1)
}

let m_remote_views__set_displayed_child : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"setDisplayedChild", b"(II)V", false)
/// Equivalent to calling `AdapterViewAnimator#setDisplayedChild(int)`
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#setDisplayedChild(int,%20int)>
pub fn RemoteViews::set_displayed_child(self : RemoteViews, view_id : Int, child_index : Int) -> Unit {
  let args = m_remote_views__set_displayed_child.borrow_args(2)
  args.set_i32(0, view_id)
  args.set_i32(1, child_index)
  m_remote_views__set_displayed_child.invoke_void(self.0, args)
  m_remote_views__set_displayed_child.release_args()
}

let m_remote_views__set_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"setDouble", b"(ILjava/lang/String;D)V", false)
/// Call a method taking one double on a view in the layout for this RemoteViews.
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#setDouble(int,%20java.lang.String,%20double)>
pub fn RemoteViews::set_double(self : RemoteViews, view_id : Int, method_name : String, value : Double) -> Unit {
  let args = m_remote_views__set_double.borrow_args(3)
  args.set_i32(0, view_id)
  args.set_string(1, method_name)
  args.set_f64(2, value)
  m_remote_views__set_double.invoke_void(self.0, args)
  args.drop_locals()
  m_remote_views__set_double.release_args()
}

let m_remote_views__set_empty_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"setEmptyView", b"(II)V", false)
/// Equivalent to calling `AdapterView#setEmptyView(View)`
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#setEmptyView(int,%20int)>
pub fn RemoteViews::set_empty_view(self : RemoteViews, view_id : Int, empty_view_id : Int) -> Unit {
  let args = m_remote_views__set_empty_view.borrow_args(2)
  args.set_i32(0, view_id)
  args.set_i32(1, empty_view_id)
  m_remote_views__set_empty_view.invoke_void(self.0, args)
  m_remote_views__set_empty_view.release_args()
}

let m_remote_views__set_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"setFloat", b"(ILjava/lang/String;F)V", false)
/// Call a method taking one float on a view in the layout for this RemoteViews.
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#setFloat(int,%20java.lang.String,%20float)>
pub fn RemoteViews::set_float(self : RemoteViews, view_id : Int, method_name : String, value : Float) -> Unit {
  let args = m_remote_views__set_float.borrow_args(3)
  args.set_i32(0, view_id)
  args.set_string(1, method_name)
  args.set_f32(2, value)
  m_remote_views__set_float.invoke_void(self.0, args)
  args.drop_locals()
  m_remote_views__set_float.release_args()
}

let m_remote_views__set_float_dimen : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"setFloatDimen", b"(ILjava/lang/String;I)V", false)
/// Call a method taking one float, a size in pixels, on a view in the layout for this RemoteViews.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#setFloatDimen(int,%20java.lang.String,%20int)>
pub fn RemoteViews::set_float_dimen(self : RemoteViews, view_id : Int, method_name : String, dimen_resource : Int) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_remote_views__set_float_dimen.borrow_args(3)
  args.set_i32(0, view_id)
  args.set_string(1, method_name)
  args.set_i32(2, dimen_resource)
  m_remote_views__set_float_dimen.invoke_void(self.0, args)
  args.drop_locals()
  m_remote_views__set_float_dimen.release_args()
}
pub fn RemoteViews::set_float_dimen_available() -> Bool {
  @JniRuntime.api_available(31)
}

let m_remote_views__set_float_dimen_attr : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"setFloatDimenAttr", b"(ILjava/lang/String;I)V", false)
/// Call a method taking one float, a size in pixels, on a view in the layout for this RemoteViews.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#setFloatDimenAttr(int,%20java.lang.String,%20int)>
pub fn RemoteViews::set_float_dimen_attr(self : RemoteViews, view_id : Int, method_name : String, dimen_attr : Int) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_remote_views__set_float_dimen_attr.borrow_args(3)
  args.set_i32(0, view_id)
  args.set_string(1, method_name)
  args.set_i32(2, dimen_attr)
  m_remote_views__set_float_dimen_attr.invoke_void(self.0, args)
  args.drop_locals()
  m_remote_views__set_float_dimen_attr.release_args()
}
pub fn RemoteViews::set_float_dimen_attr_available() -> Bool {
  @JniRuntime.api_available(31)
}

let m_remote_views__set_float_dimen_float_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"setFloatDimen", b"(ILjava/lang/String;FI)V", false)
/// Call a method taking one float, a size in pixels, on a view in the layout for this RemoteViews.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#setFloatDimen(int,%20java.lang.String,%20float,%20int)>
pub fn RemoteViews::set_float_dimen_float_int(self : RemoteViews, view_id : Int, method_name : String, value : Float, unit : Int) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_remote_views__set_float_dimen_float_int.borrow_args(4)
  args.set_i32(0, view_id)
  args.set_string(1, method_name)
  args.set_f32(2, value)
  args.set_i32(3, unit)
  m_remote_views__set_float_dimen_float_int.invoke_void(self.0, args)
  args.drop_locals()
  m_remote_views__set_float_dimen_float_int.release_args()
}
pub fn RemoteViews::set_float_dimen_float_int_available() -> Bool {
  @JniRuntime.api_available(31)
}

let m_remote_views__set_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"setIcon", b"(ILjava/lang/String;Landroid/graphics/drawable/Icon;)V", false)
/// Call a method taking one Icon on a view in the layout for this RemoteViews.
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#setIcon(int,%20java.lang.String,%20android.graphics.drawable.Icon)>
pub fn[T : @AndroidGraphicsDrawable.IsIcon] RemoteViews::set_icon(self : RemoteViews, view_id : Int, method_name : String, value : T) -> Unit {
  let args = m_remote_views__set_icon.borrow_args(3)
  args.set_i32(0, view_id)
  args.set_string(1, method_name)
  let held2 = value.as_icon().as_jobject()
  args.set_obj(2, held2)
  m_remote_views__set_icon.invoke_void(self.0, args)
  args.drop_locals()
  m_remote_views__set_icon.release_args()
  @JniRuntime.keepalive(held2)
}

let m_remote_views__set_icon_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"setIcon", b"(ILjava/lang/String;Landroid/graphics/drawable/Icon;Landroid/graphics/drawable/Icon;)V", false)
/// Call a method taking one Icon on a view in the layout for this RemoteViews.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#setIcon(int,%20java.lang.String,%20android.graphics.drawable.Icon,%20android.graphics.drawable.Icon)>
pub fn[T2 : @AndroidGraphicsDrawable.IsIcon, T3 : @AndroidGraphicsDrawable.IsIcon] RemoteViews::set_icon_icon(self : RemoteViews, view_id : Int, method_name : String, not_night : T2?, night : T3?) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_remote_views__set_icon_icon.borrow_args(4)
  args.set_i32(0, view_id)
  args.set_string(1, method_name)
  let held2 = match not_night {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_icon().as_jobject()
  }
  args.set_obj(2, held2)
  let held3 = match night {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_icon().as_jobject()
  }
  args.set_obj(3, held3)
  m_remote_views__set_icon_icon.invoke_void(self.0, args)
  args.drop_locals()
  m_remote_views__set_icon_icon.release_args()
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
}
pub fn RemoteViews::set_icon_icon_available() -> Bool {
  @JniRuntime.api_available(31)
}

let m_remote_views__set_image_view_bitmap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"setImageViewBitmap", b"(ILandroid/graphics/Bitmap;)V", false)
/// Equivalent to calling `ImageView#setImageBitmap(Bitmap)`
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#setImageViewBitmap(int,%20android.graphics.Bitmap)>
pub fn[T : @AndroidGraphics.IsBitmap] RemoteViews::set_image_view_bitmap(self : RemoteViews, view_id : Int, bitmap : T) -> Unit {
  let args = m_remote_views__set_image_view_bitmap.borrow_args(2)
  args.set_i32(0, view_id)
  let held1 = bitmap.as_bitmap().as_jobject()
  args.set_obj(1, held1)
  m_remote_views__set_image_view_bitmap.invoke_void(self.0, args)
  m_remote_views__set_image_view_bitmap.release_args()
  @JniRuntime.keepalive(held1)
}

let m_remote_views__set_image_view_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"setImageViewIcon", b"(ILandroid/graphics/drawable/Icon;)V", false)
/// Equivalent to calling `ImageView#setImageIcon(Icon)`
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#setImageViewIcon(int,%20android.graphics.drawable.Icon)>
pub fn[T : @AndroidGraphicsDrawable.IsIcon] RemoteViews::set_image_view_icon(self : RemoteViews, view_id : Int, icon : T) -> Unit {
  let args = m_remote_views__set_image_view_icon.borrow_args(2)
  args.set_i32(0, view_id)
  let held1 = icon.as_icon().as_jobject()
  args.set_obj(1, held1)
  m_remote_views__set_image_view_icon.invoke_void(self.0, args)
  m_remote_views__set_image_view_icon.release_args()
  @JniRuntime.keepalive(held1)
}

let m_remote_views__set_image_view_resource : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"setImageViewResource", b"(II)V", false)
/// Equivalent to calling `ImageView#setImageResource(int)`
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#setImageViewResource(int,%20int)>
pub fn RemoteViews::set_image_view_resource(self : RemoteViews, view_id : Int, src_id : Int) -> Unit {
  let args = m_remote_views__set_image_view_resource.borrow_args(2)
  args.set_i32(0, view_id)
  args.set_i32(1, src_id)
  m_remote_views__set_image_view_resource.invoke_void(self.0, args)
  m_remote_views__set_image_view_resource.release_args()
}

let m_remote_views__set_image_view_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"setImageViewUri", b"(ILandroid/net/Uri;)V", false)
/// Equivalent to calling `ImageView#setImageURI(Uri)`
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#setImageViewUri(int,%20android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] RemoteViews::set_image_view_uri(self : RemoteViews, view_id : Int, uri : T) -> Unit {
  let args = m_remote_views__set_image_view_uri.borrow_args(2)
  args.set_i32(0, view_id)
  let held1 = uri.as_uri().as_jobject()
  args.set_obj(1, held1)
  m_remote_views__set_image_view_uri.invoke_void(self.0, args)
  m_remote_views__set_image_view_uri.release_args()
  @JniRuntime.keepalive(held1)
}

let m_remote_views__set_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"setInt", b"(ILjava/lang/String;I)V", false)
/// Call a method taking one int on a view in the layout for this RemoteViews.
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#setInt(int,%20java.lang.String,%20int)>
pub fn RemoteViews::set_int(self : RemoteViews, view_id : Int, method_name : String, value : Int) -> Unit {
  let args = m_remote_views__set_int.borrow_args(3)
  args.set_i32(0, view_id)
  args.set_string(1, method_name)
  args.set_i32(2, value)
  m_remote_views__set_int.invoke_void(self.0, args)
  args.drop_locals()
  m_remote_views__set_int.release_args()
}

let m_remote_views__set_int_dimen : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"setIntDimen", b"(ILjava/lang/String;I)V", false)
/// Call a method taking one int, a size in pixels, on a view in the layout for this RemoteViews.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#setIntDimen(int,%20java.lang.String,%20int)>
pub fn RemoteViews::set_int_dimen(self : RemoteViews, view_id : Int, method_name : String, dimen_resource : Int) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_remote_views__set_int_dimen.borrow_args(3)
  args.set_i32(0, view_id)
  args.set_string(1, method_name)
  args.set_i32(2, dimen_resource)
  m_remote_views__set_int_dimen.invoke_void(self.0, args)
  args.drop_locals()
  m_remote_views__set_int_dimen.release_args()
}
pub fn RemoteViews::set_int_dimen_available() -> Bool {
  @JniRuntime.api_available(31)
}

let m_remote_views__set_int_dimen_attr : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"setIntDimenAttr", b"(ILjava/lang/String;I)V", false)
/// Call a method taking one int, a size in pixels, on a view in the layout for this RemoteViews.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#setIntDimenAttr(int,%20java.lang.String,%20int)>
pub fn RemoteViews::set_int_dimen_attr(self : RemoteViews, view_id : Int, method_name : String, dimen_attr : Int) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_remote_views__set_int_dimen_attr.borrow_args(3)
  args.set_i32(0, view_id)
  args.set_string(1, method_name)
  args.set_i32(2, dimen_attr)
  m_remote_views__set_int_dimen_attr.invoke_void(self.0, args)
  args.drop_locals()
  m_remote_views__set_int_dimen_attr.release_args()
}
pub fn RemoteViews::set_int_dimen_attr_available() -> Bool {
  @JniRuntime.api_available(31)
}

let m_remote_views__set_int_dimen_float_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"setIntDimen", b"(ILjava/lang/String;FI)V", false)
/// Call a method taking one int, a size in pixels, on a view in the layout for this RemoteViews.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#setIntDimen(int,%20java.lang.String,%20float,%20int)>
pub fn RemoteViews::set_int_dimen_float_int(self : RemoteViews, view_id : Int, method_name : String, value : Float, unit : Int) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_remote_views__set_int_dimen_float_int.borrow_args(4)
  args.set_i32(0, view_id)
  args.set_string(1, method_name)
  args.set_f32(2, value)
  args.set_i32(3, unit)
  m_remote_views__set_int_dimen_float_int.invoke_void(self.0, args)
  args.drop_locals()
  m_remote_views__set_int_dimen_float_int.release_args()
}
pub fn RemoteViews::set_int_dimen_float_int_available() -> Bool {
  @JniRuntime.api_available(31)
}

let m_remote_views__set_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"setIntent", b"(ILjava/lang/String;Landroid/content/Intent;)V", false)
/// Call a method taking one Intent on a view in the layout for this RemoteViews.
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#setIntent(int,%20java.lang.String,%20android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] RemoteViews::set_intent(self : RemoteViews, view_id : Int, method_name : String, value : T) -> Unit {
  let args = m_remote_views__set_intent.borrow_args(3)
  args.set_i32(0, view_id)
  args.set_string(1, method_name)
  let held2 = value.as_intent().as_jobject()
  args.set_obj(2, held2)
  m_remote_views__set_intent.invoke_void(self.0, args)
  args.drop_locals()
  m_remote_views__set_intent.release_args()
  @JniRuntime.keepalive(held2)
}

let m_remote_views__set_label_for : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"setLabelFor", b"(II)V", false)
/// Equivalent to calling `View#setLabelFor(int)`.
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#setLabelFor(int,%20int)>
pub fn RemoteViews::set_label_for(self : RemoteViews, view_id : Int, labeled_id : Int) -> Unit {
  let args = m_remote_views__set_label_for.borrow_args(2)
  args.set_i32(0, view_id)
  args.set_i32(1, labeled_id)
  m_remote_views__set_label_for.invoke_void(self.0, args)
  m_remote_views__set_label_for.release_args()
}

let m_remote_views__set_light_background_layout_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"setLightBackgroundLayoutId", b"(I)V", false)
/// Provides an alternate layout ID, which can be used to inflate this view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#setLightBackgroundLayoutId(int)>
pub fn RemoteViews::set_light_background_layout_id(self : RemoteViews, layout_id : Int) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_remote_views__set_light_background_layout_id.invoke_void_i32(self.0, layout_id)
}
pub fn RemoteViews::set_light_background_layout_id_available() -> Bool {
  @JniRuntime.api_available(29)
}

let m_remote_views__set_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"setLong", b"(ILjava/lang/String;J)V", false)
/// Call a method taking one long on a view in the layout for this RemoteViews.
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#setLong(int,%20java.lang.String,%20long)>
pub fn RemoteViews::set_long(self : RemoteViews, view_id : Int, method_name : String, value : Int64) -> Unit {
  let args = m_remote_views__set_long.borrow_args(3)
  args.set_i32(0, view_id)
  args.set_string(1, method_name)
  args.set_i64(2, value)
  m_remote_views__set_long.invoke_void(self.0, args)
  args.drop_locals()
  m_remote_views__set_long.release_args()
}

let m_remote_views__set_on_checked_change_response : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"setOnCheckedChangeResponse", b"(ILandroid/widget/RemoteViews$RemoteResponse;)V", false)
/// Equivalent to calling `android.widget.CompoundButton#setOnCheckedChangeListener(` android.widget.CompoundButton.OnCheckedChangeListener)} to launch the provided `RemoteResponse`.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#setOnCheckedChangeResponse(int,%20android.widget.RemoteViews.RemoteResponse)>
pub fn[T : IsRemoteViews_RemoteResponse] RemoteViews::set_on_checked_change_response(self : RemoteViews, view_id : Int, response : T) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_remote_views__set_on_checked_change_response.borrow_args(2)
  args.set_i32(0, view_id)
  let held1 = response.as_remote_views_remote_response().as_jobject()
  args.set_obj(1, held1)
  m_remote_views__set_on_checked_change_response.invoke_void(self.0, args)
  m_remote_views__set_on_checked_change_response.release_args()
  @JniRuntime.keepalive(held1)
}
pub fn RemoteViews::set_on_checked_change_response_available() -> Bool {
  @JniRuntime.api_available(31)
}

let m_remote_views__set_on_click_fill_in_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"setOnClickFillInIntent", b"(ILandroid/content/Intent;)V", false)
/// When using collections (eg.
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#setOnClickFillInIntent(int,%20android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] RemoteViews::set_on_click_fill_in_intent(self : RemoteViews, view_id : Int, fill_in_intent : T) -> Unit {
  let args = m_remote_views__set_on_click_fill_in_intent.borrow_args(2)
  args.set_i32(0, view_id)
  let held1 = fill_in_intent.as_intent().as_jobject()
  args.set_obj(1, held1)
  m_remote_views__set_on_click_fill_in_intent.invoke_void(self.0, args)
  m_remote_views__set_on_click_fill_in_intent.release_args()
  @JniRuntime.keepalive(held1)
}

let m_remote_views__set_on_click_pending_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"setOnClickPendingIntent", b"(ILandroid/app/PendingIntent;)V", false)
/// Equivalent to calling `android.view.View#setOnClickListener(android.view.View.OnClickListener)` to launch the provided `PendingIntent`.
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#setOnClickPendingIntent(int,%20android.app.PendingIntent)>
pub fn RemoteViews::set_on_click_pending_intent(self : RemoteViews, view_id : Int, pending_intent : @JniRuntime.JObject) -> Unit {
  let args = m_remote_views__set_on_click_pending_intent.borrow_args(2)
  args.set_i32(0, view_id)
  let held1 = pending_intent.as_jobject()
  args.set_obj(1, held1)
  m_remote_views__set_on_click_pending_intent.invoke_void(self.0, args)
  m_remote_views__set_on_click_pending_intent.release_args()
  @JniRuntime.keepalive(held1)
}

let m_remote_views__set_on_click_response : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"setOnClickResponse", b"(ILandroid/widget/RemoteViews$RemoteResponse;)V", false)
/// Equivalent of calling `android.view.View#setOnClickListener(android.view.View.OnClickListener)` to launch the provided `RemoteResponse`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#setOnClickResponse(int,%20android.widget.RemoteViews.RemoteResponse)>
pub fn[T : IsRemoteViews_RemoteResponse] RemoteViews::set_on_click_response(self : RemoteViews, view_id : Int, response : T) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_remote_views__set_on_click_response.borrow_args(2)
  args.set_i32(0, view_id)
  let held1 = response.as_remote_views_remote_response().as_jobject()
  args.set_obj(1, held1)
  m_remote_views__set_on_click_response.invoke_void(self.0, args)
  m_remote_views__set_on_click_response.release_args()
  @JniRuntime.keepalive(held1)
}
pub fn RemoteViews::set_on_click_response_available() -> Bool {
  @JniRuntime.api_available(29)
}

let m_remote_views__set_on_stylus_handwriting_pending_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"setOnStylusHandwritingPendingIntent", b"(ILandroid/app/PendingIntent;)V", false)
/// Equivalent to calling `View#setHandwritingDelegatorCallback(Runnable)` to send the provided `PendingIntent`.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#setOnStylusHandwritingPendingIntent(int,%20android.app.PendingIntent)>
pub fn RemoteViews::set_on_stylus_handwriting_pending_intent(self : RemoteViews, view_id : Int, pending_intent : @JniRuntime.JObject?) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_remote_views__set_on_stylus_handwriting_pending_intent.borrow_args(2)
  args.set_i32(0, view_id)
  let held1 = match pending_intent {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_jobject()
  }
  args.set_obj(1, held1)
  m_remote_views__set_on_stylus_handwriting_pending_intent.invoke_void(self.0, args)
  m_remote_views__set_on_stylus_handwriting_pending_intent.release_args()
  @JniRuntime.keepalive(held1)
}
pub fn RemoteViews::set_on_stylus_handwriting_pending_intent_available() -> Bool {
  @JniRuntime.api_available(35)
}

let m_remote_views__set_pending_intent_template : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"setPendingIntentTemplate", b"(ILandroid/app/PendingIntent;)V", false)
/// When using collections (eg.
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#setPendingIntentTemplate(int,%20android.app.PendingIntent)>
pub fn RemoteViews::set_pending_intent_template(self : RemoteViews, view_id : Int, pending_intent_template : @JniRuntime.JObject) -> Unit {
  let args = m_remote_views__set_pending_intent_template.borrow_args(2)
  args.set_i32(0, view_id)
  let held1 = pending_intent_template.as_jobject()
  args.set_obj(1, held1)
  m_remote_views__set_pending_intent_template.invoke_void(self.0, args)
  m_remote_views__set_pending_intent_template.release_args()
  @JniRuntime.keepalive(held1)
}

let m_remote_views__set_progress_bar : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"setProgressBar", b"(IIIZ)V", false)
/// Equivalent to calling `ProgressBar#setMax ProgressBar.setMax`, `ProgressBar#setProgress ProgressBar.setProgress`, and `ProgressBar#setIndeterminate ProgressBar.setIndeterminate` If
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#setProgressBar(int,%20int,%20int,%20boolean)>
pub fn RemoteViews::set_progress_bar(self : RemoteViews, view_id : Int, max : Int, progress : Int, indeterminate : Bool) -> Unit {
  let args = m_remote_views__set_progress_bar.borrow_args(4)
  args.set_i32(0, view_id)
  args.set_i32(1, max)
  args.set_i32(2, progress)
  args.set_bool(3, indeterminate)
  m_remote_views__set_progress_bar.invoke_void(self.0, args)
  m_remote_views__set_progress_bar.release_args()
}

let m_remote_views__set_radio_group_checked : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"setRadioGroupChecked", b"(II)V", false)
/// Equivalent to calling `android.widget.RadioGroup#check(int)`.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#setRadioGroupChecked(int,%20int)>
pub fn RemoteViews::set_radio_group_checked(self : RemoteViews, view_id : Int, checked_id : Int) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_remote_views__set_radio_group_checked.borrow_args(2)
  args.set_i32(0, view_id)
  args.set_i32(1, checked_id)
  m_remote_views__set_radio_group_checked.invoke_void(self.0, args)
  m_remote_views__set_radio_group_checked.release_args()
}
pub fn RemoteViews::set_radio_group_checked_available() -> Bool {
  @JniRuntime.api_available(31)
}

let m_remote_views__set_relative_scroll_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"setRelativeScrollPosition", b"(II)V", false)
/// Equivalent to calling `ListView#smoothScrollByOffset(int)`.
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#setRelativeScrollPosition(int,%20int)>
pub fn RemoteViews::set_relative_scroll_position(self : RemoteViews, view_id : Int, offset : Int) -> Unit {
  let args = m_remote_views__set_relative_scroll_position.borrow_args(2)
  args.set_i32(0, view_id)
  args.set_i32(1, offset)
  m_remote_views__set_relative_scroll_position.invoke_void(self.0, args)
  m_remote_views__set_relative_scroll_position.release_args()
}

let m_remote_views__set_remote_adapter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"setRemoteAdapter", b"(IILandroid/content/Intent;)V", false)
/// Equivalent to calling `android.widget.AbsListView#setRemoteViewsAdapter(Intent)`.
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#setRemoteAdapter(int,%20int,%20android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] RemoteViews::set_remote_adapter(self : RemoteViews, app_widget_id : Int, view_id : Int, intent : T) -> Unit {
  let args = m_remote_views__set_remote_adapter.borrow_args(3)
  args.set_i32(0, app_widget_id)
  args.set_i32(1, view_id)
  let held2 = intent.as_intent().as_jobject()
  args.set_obj(2, held2)
  m_remote_views__set_remote_adapter.invoke_void(self.0, args)
  m_remote_views__set_remote_adapter.release_args()
  @JniRuntime.keepalive(held2)
}

let m_remote_views__set_remote_adapter_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"setRemoteAdapter", b"(ILandroid/content/Intent;)V", false)
/// Equivalent to calling `android.widget.AbsListView#setRemoteViewsAdapter(Intent)`.
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#setRemoteAdapter(int,%20android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] RemoteViews::set_remote_adapter_intent(self : RemoteViews, view_id : Int, intent : T) -> Unit {
  let args = m_remote_views__set_remote_adapter_intent.borrow_args(2)
  args.set_i32(0, view_id)
  let held1 = intent.as_intent().as_jobject()
  args.set_obj(1, held1)
  m_remote_views__set_remote_adapter_intent.invoke_void(self.0, args)
  m_remote_views__set_remote_adapter_intent.release_args()
  @JniRuntime.keepalive(held1)
}

let m_remote_views__set_remote_adapter_remote_collection_items : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"setRemoteAdapter", b"(ILandroid/widget/RemoteViews$RemoteCollectionItems;)V", false)
/// Creates a simple Adapter for the viewId specified.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#setRemoteAdapter(int,%20android.widget.RemoteViews.RemoteCollectionItems)>
pub fn[T : IsRemoteViews_RemoteCollectionItems] RemoteViews::set_remote_adapter_remote_collection_items(self : RemoteViews, view_id : Int, items : T) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_remote_views__set_remote_adapter_remote_collection_items.borrow_args(2)
  args.set_i32(0, view_id)
  let held1 = items.as_remote_views_remote_collection_items().as_jobject()
  args.set_obj(1, held1)
  m_remote_views__set_remote_adapter_remote_collection_items.invoke_void(self.0, args)
  m_remote_views__set_remote_adapter_remote_collection_items.release_args()
  @JniRuntime.keepalive(held1)
}
pub fn RemoteViews::set_remote_adapter_remote_collection_items_available() -> Bool {
  @JniRuntime.api_available(31)
}

let m_remote_views__set_scroll_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"setScrollPosition", b"(II)V", false)
/// Equivalent to calling `ListView#smoothScrollToPosition(int)`.
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#setScrollPosition(int,%20int)>
pub fn RemoteViews::set_scroll_position(self : RemoteViews, view_id : Int, position : Int) -> Unit {
  let args = m_remote_views__set_scroll_position.borrow_args(2)
  args.set_i32(0, view_id)
  args.set_i32(1, position)
  m_remote_views__set_scroll_position.invoke_void(self.0, args)
  m_remote_views__set_scroll_position.release_args()
}

let m_remote_views__set_short : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"setShort", b"(ILjava/lang/String;S)V", false)
/// Call a method taking one short on a view in the layout for this RemoteViews.
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#setShort(int,%20java.lang.String,%20short)>
pub fn RemoteViews::set_short(self : RemoteViews, view_id : Int, method_name : String, value : Int16) -> Unit {
  let args = m_remote_views__set_short.borrow_args(3)
  args.set_i32(0, view_id)
  args.set_string(1, method_name)
  args.set_i16(2, value)
  m_remote_views__set_short.invoke_void(self.0, args)
  args.drop_locals()
  m_remote_views__set_short.release_args()
}

let m_remote_views__set_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"setString", b"(ILjava/lang/String;Ljava/lang/String;)V", false)
/// Call a method taking one String on a view in the layout for this RemoteViews.
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#setString(int,%20java.lang.String,%20java.lang.String)>
pub fn RemoteViews::set_string(self : RemoteViews, view_id : Int, method_name : String, value : String) -> Unit {
  let args = m_remote_views__set_string.borrow_args(3)
  args.set_i32(0, view_id)
  args.set_string(1, method_name)
  args.set_string(2, value)
  m_remote_views__set_string.invoke_void(self.0, args)
  args.drop_locals()
  m_remote_views__set_string.release_args()
}

let m_remote_views__set_text_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"setTextColor", b"(II)V", false)
/// Equivalent to calling `android.widget.TextView#setTextColor(int)`.
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#setTextColor(int,%20int)>
pub fn RemoteViews::set_text_color(self : RemoteViews, view_id : Int, color : Int) -> Unit {
  let args = m_remote_views__set_text_color.borrow_args(2)
  args.set_i32(0, view_id)
  args.set_i32(1, color)
  m_remote_views__set_text_color.invoke_void(self.0, args)
  m_remote_views__set_text_color.release_args()
}

let m_remote_views__set_text_view_compound_drawables : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"setTextViewCompoundDrawables", b"(IIIII)V", false)
/// Equivalent to calling `TextView#setCompoundDrawablesWithIntrinsicBounds(int, int, int, int)`.
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#setTextViewCompoundDrawables(int,%20int,%20int,%20int,%20int)>
pub fn RemoteViews::set_text_view_compound_drawables(self : RemoteViews, view_id : Int, left : Int, top : Int, right : Int, bottom : Int) -> Unit {
  let args = m_remote_views__set_text_view_compound_drawables.borrow_args(5)
  args.set_i32(0, view_id)
  args.set_i32(1, left)
  args.set_i32(2, top)
  args.set_i32(3, right)
  args.set_i32(4, bottom)
  m_remote_views__set_text_view_compound_drawables.invoke_void(self.0, args)
  m_remote_views__set_text_view_compound_drawables.release_args()
}

let m_remote_views__set_text_view_compound_drawables_relative : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"setTextViewCompoundDrawablesRelative", b"(IIIII)V", false)
/// Equivalent to calling TextView#setCompoundDrawablesRelativeWithIntrinsicBounds(int, int, int, int)}.
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#setTextViewCompoundDrawablesRelative(int,%20int,%20int,%20int,%20int)>
pub fn RemoteViews::set_text_view_compound_drawables_relative(self : RemoteViews, view_id : Int, start : Int, top : Int, end : Int, bottom : Int) -> Unit {
  let args = m_remote_views__set_text_view_compound_drawables_relative.borrow_args(5)
  args.set_i32(0, view_id)
  args.set_i32(1, start)
  args.set_i32(2, top)
  args.set_i32(3, end)
  args.set_i32(4, bottom)
  m_remote_views__set_text_view_compound_drawables_relative.invoke_void(self.0, args)
  m_remote_views__set_text_view_compound_drawables_relative.release_args()
}

let m_remote_views__set_text_view_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"setTextViewText", b"(ILjava/lang/CharSequence;)V", false)
/// Equivalent to calling `TextView#setText(CharSequence)`
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#setTextViewText(int,%20java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] RemoteViews::set_text_view_text(self : RemoteViews, view_id : Int, text : T) -> Unit {
  let args = m_remote_views__set_text_view_text.borrow_args(2)
  args.set_i32(0, view_id)
  let held1 = text.to_char_sequence()
  args.set_obj(1, held1)
  m_remote_views__set_text_view_text.invoke_void(self.0, args)
  m_remote_views__set_text_view_text.release_args()
  @JniRuntime.keepalive(held1)
}

let m_remote_views__set_text_view_text_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"setTextViewTextSize", b"(IIF)V", false)
/// Equivalent to calling `TextView#setTextSize(int, float)`
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#setTextViewTextSize(int,%20int,%20float)>
pub fn RemoteViews::set_text_view_text_size(self : RemoteViews, view_id : Int, units : Int, size : Float) -> Unit {
  let args = m_remote_views__set_text_view_text_size.borrow_args(3)
  args.set_i32(0, view_id)
  args.set_i32(1, units)
  args.set_f32(2, size)
  m_remote_views__set_text_view_text_size.invoke_void(self.0, args)
  m_remote_views__set_text_view_text_size.release_args()
}

let m_remote_views__set_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"setUri", b"(ILjava/lang/String;Landroid/net/Uri;)V", false)
/// Call a method taking one Uri on a view in the layout for this RemoteViews.
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#setUri(int,%20java.lang.String,%20android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] RemoteViews::set_uri(self : RemoteViews, view_id : Int, method_name : String, value : T) -> Unit {
  let args = m_remote_views__set_uri.borrow_args(3)
  args.set_i32(0, view_id)
  args.set_string(1, method_name)
  let held2 = value.as_uri().as_jobject()
  args.set_obj(2, held2)
  m_remote_views__set_uri.invoke_void(self.0, args)
  args.drop_locals()
  m_remote_views__set_uri.release_args()
  @JniRuntime.keepalive(held2)
}

let m_remote_views__set_view_layout_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"setViewLayoutHeight", b"(IFI)V", false)
/// Equivalent to setting `android.view.ViewGroup.LayoutParams#height` except that you may provide the value in any dimension units.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#setViewLayoutHeight(int,%20float,%20int)>
pub fn RemoteViews::set_view_layout_height(self : RemoteViews, view_id : Int, height : Float, units : Int) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_remote_views__set_view_layout_height.borrow_args(3)
  args.set_i32(0, view_id)
  args.set_f32(1, height)
  args.set_i32(2, units)
  m_remote_views__set_view_layout_height.invoke_void(self.0, args)
  m_remote_views__set_view_layout_height.release_args()
}
pub fn RemoteViews::set_view_layout_height_available() -> Bool {
  @JniRuntime.api_available(31)
}

let m_remote_views__set_view_layout_height_attr : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"setViewLayoutHeightAttr", b"(II)V", false)
/// Equivalent to setting `android.view.ViewGroup.LayoutParams#height` with the value of the given attribute in the current theme.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#setViewLayoutHeightAttr(int,%20int)>
pub fn RemoteViews::set_view_layout_height_attr(self : RemoteViews, view_id : Int, height_attr : Int) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_remote_views__set_view_layout_height_attr.borrow_args(2)
  args.set_i32(0, view_id)
  args.set_i32(1, height_attr)
  m_remote_views__set_view_layout_height_attr.invoke_void(self.0, args)
  m_remote_views__set_view_layout_height_attr.release_args()
}
pub fn RemoteViews::set_view_layout_height_attr_available() -> Bool {
  @JniRuntime.api_available(31)
}

let m_remote_views__set_view_layout_height_dimen : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"setViewLayoutHeightDimen", b"(II)V", false)
/// Equivalent to setting `android.view.ViewGroup.LayoutParams#height` with the result of `Resources#getDimensionPixelSize(int)`.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#setViewLayoutHeightDimen(int,%20int)>
pub fn RemoteViews::set_view_layout_height_dimen(self : RemoteViews, view_id : Int, height_dimen : Int) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_remote_views__set_view_layout_height_dimen.borrow_args(2)
  args.set_i32(0, view_id)
  args.set_i32(1, height_dimen)
  m_remote_views__set_view_layout_height_dimen.invoke_void(self.0, args)
  m_remote_views__set_view_layout_height_dimen.release_args()
}
pub fn RemoteViews::set_view_layout_height_dimen_available() -> Bool {
  @JniRuntime.api_available(31)
}

let m_remote_views__set_view_layout_margin : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"setViewLayoutMargin", b"(IIFI)V", false)
/// Equivalent to calling `MarginLayoutParams#setMarginEnd`.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#setViewLayoutMargin(int,%20int,%20float,%20int)>
pub fn RemoteViews::set_view_layout_margin(self : RemoteViews, view_id : Int, type_ : Int, value : Float, units : Int) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_remote_views__set_view_layout_margin.borrow_args(4)
  args.set_i32(0, view_id)
  args.set_i32(1, type_)
  args.set_f32(2, value)
  args.set_i32(3, units)
  m_remote_views__set_view_layout_margin.invoke_void(self.0, args)
  m_remote_views__set_view_layout_margin.release_args()
}
pub fn RemoteViews::set_view_layout_margin_available() -> Bool {
  @JniRuntime.api_available(31)
}

let m_remote_views__set_view_layout_margin_attr : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"setViewLayoutMarginAttr", b"(III)V", false)
/// Equivalent to calling `MarginLayoutParams#setMarginEnd`.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#setViewLayoutMarginAttr(int,%20int,%20int)>
pub fn RemoteViews::set_view_layout_margin_attr(self : RemoteViews, view_id : Int, type_ : Int, attr : Int) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_remote_views__set_view_layout_margin_attr.borrow_args(3)
  args.set_i32(0, view_id)
  args.set_i32(1, type_)
  args.set_i32(2, attr)
  m_remote_views__set_view_layout_margin_attr.invoke_void(self.0, args)
  m_remote_views__set_view_layout_margin_attr.release_args()
}
pub fn RemoteViews::set_view_layout_margin_attr_available() -> Bool {
  @JniRuntime.api_available(31)
}

let m_remote_views__set_view_layout_margin_dimen : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"setViewLayoutMarginDimen", b"(III)V", false)
/// Equivalent to calling `MarginLayoutParams#setMarginEnd`.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#setViewLayoutMarginDimen(int,%20int,%20int)>
pub fn RemoteViews::set_view_layout_margin_dimen(self : RemoteViews, view_id : Int, type_ : Int, dimen : Int) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_remote_views__set_view_layout_margin_dimen.borrow_args(3)
  args.set_i32(0, view_id)
  args.set_i32(1, type_)
  args.set_i32(2, dimen)
  m_remote_views__set_view_layout_margin_dimen.invoke_void(self.0, args)
  m_remote_views__set_view_layout_margin_dimen.release_args()
}
pub fn RemoteViews::set_view_layout_margin_dimen_available() -> Bool {
  @JniRuntime.api_available(31)
}

let m_remote_views__set_view_layout_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"setViewLayoutWidth", b"(IFI)V", false)
/// Equivalent to setting `android.view.ViewGroup.LayoutParams#width` except that you may provide the value in any dimension units.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#setViewLayoutWidth(int,%20float,%20int)>
pub fn RemoteViews::set_view_layout_width(self : RemoteViews, view_id : Int, width : Float, units : Int) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_remote_views__set_view_layout_width.borrow_args(3)
  args.set_i32(0, view_id)
  args.set_f32(1, width)
  args.set_i32(2, units)
  m_remote_views__set_view_layout_width.invoke_void(self.0, args)
  m_remote_views__set_view_layout_width.release_args()
}
pub fn RemoteViews::set_view_layout_width_available() -> Bool {
  @JniRuntime.api_available(31)
}

let m_remote_views__set_view_layout_width_attr : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"setViewLayoutWidthAttr", b"(II)V", false)
/// Equivalent to setting `android.view.ViewGroup.LayoutParams#width` with the value of the given attribute in the current theme.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#setViewLayoutWidthAttr(int,%20int)>
pub fn RemoteViews::set_view_layout_width_attr(self : RemoteViews, view_id : Int, width_attr : Int) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_remote_views__set_view_layout_width_attr.borrow_args(2)
  args.set_i32(0, view_id)
  args.set_i32(1, width_attr)
  m_remote_views__set_view_layout_width_attr.invoke_void(self.0, args)
  m_remote_views__set_view_layout_width_attr.release_args()
}
pub fn RemoteViews::set_view_layout_width_attr_available() -> Bool {
  @JniRuntime.api_available(31)
}

let m_remote_views__set_view_layout_width_dimen : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"setViewLayoutWidthDimen", b"(II)V", false)
/// Equivalent to setting `android.view.ViewGroup.LayoutParams#width` with the result of `Resources#getDimensionPixelSize(int)`.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#setViewLayoutWidthDimen(int,%20int)>
pub fn RemoteViews::set_view_layout_width_dimen(self : RemoteViews, view_id : Int, width_dimen : Int) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_remote_views__set_view_layout_width_dimen.borrow_args(2)
  args.set_i32(0, view_id)
  args.set_i32(1, width_dimen)
  m_remote_views__set_view_layout_width_dimen.invoke_void(self.0, args)
  m_remote_views__set_view_layout_width_dimen.release_args()
}
pub fn RemoteViews::set_view_layout_width_dimen_available() -> Bool {
  @JniRuntime.api_available(31)
}

let m_remote_views__set_view_outline_preferred_radius : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"setViewOutlinePreferredRadius", b"(IFI)V", false)
/// Sets an OutlineProvider on the view whose corner radius is a dimension calculated using `TypedValue#applyDimension(int, float, DisplayMetrics)`.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#setViewOutlinePreferredRadius(int,%20float,%20int)>
pub fn RemoteViews::set_view_outline_preferred_radius(self : RemoteViews, view_id : Int, radius : Float, units : Int) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_remote_views__set_view_outline_preferred_radius.borrow_args(3)
  args.set_i32(0, view_id)
  args.set_f32(1, radius)
  args.set_i32(2, units)
  m_remote_views__set_view_outline_preferred_radius.invoke_void(self.0, args)
  m_remote_views__set_view_outline_preferred_radius.release_args()
}
pub fn RemoteViews::set_view_outline_preferred_radius_available() -> Bool {
  @JniRuntime.api_available(31)
}

let m_remote_views__set_view_outline_preferred_radius_attr : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"setViewOutlinePreferredRadiusAttr", b"(II)V", false)
/// Sets an OutlineProvider on the view whose corner radius is a dimension attribute with `attrId`.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#setViewOutlinePreferredRadiusAttr(int,%20int)>
pub fn RemoteViews::set_view_outline_preferred_radius_attr(self : RemoteViews, view_id : Int, attr_id : Int) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_remote_views__set_view_outline_preferred_radius_attr.borrow_args(2)
  args.set_i32(0, view_id)
  args.set_i32(1, attr_id)
  m_remote_views__set_view_outline_preferred_radius_attr.invoke_void(self.0, args)
  m_remote_views__set_view_outline_preferred_radius_attr.release_args()
}
pub fn RemoteViews::set_view_outline_preferred_radius_attr_available() -> Bool {
  @JniRuntime.api_available(31)
}

let m_remote_views__set_view_outline_preferred_radius_dimen : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"setViewOutlinePreferredRadiusDimen", b"(II)V", false)
/// Sets an OutlineProvider on the view whose corner radius is a dimension resource with `resId`.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#setViewOutlinePreferredRadiusDimen(int,%20int)>
pub fn RemoteViews::set_view_outline_preferred_radius_dimen(self : RemoteViews, view_id : Int, res_id : Int) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_remote_views__set_view_outline_preferred_radius_dimen.borrow_args(2)
  args.set_i32(0, view_id)
  args.set_i32(1, res_id)
  m_remote_views__set_view_outline_preferred_radius_dimen.invoke_void(self.0, args)
  m_remote_views__set_view_outline_preferred_radius_dimen.release_args()
}
pub fn RemoteViews::set_view_outline_preferred_radius_dimen_available() -> Bool {
  @JniRuntime.api_available(31)
}

let m_remote_views__set_view_padding : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"setViewPadding", b"(IIIII)V", false)
/// Equivalent to calling `android.view.View#setPadding(int, int, int, int)`.
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#setViewPadding(int,%20int,%20int,%20int,%20int)>
pub fn RemoteViews::set_view_padding(self : RemoteViews, view_id : Int, left : Int, top : Int, right : Int, bottom : Int) -> Unit {
  let args = m_remote_views__set_view_padding.borrow_args(5)
  args.set_i32(0, view_id)
  args.set_i32(1, left)
  args.set_i32(2, top)
  args.set_i32(3, right)
  args.set_i32(4, bottom)
  m_remote_views__set_view_padding.invoke_void(self.0, args)
  m_remote_views__set_view_padding.release_args()
}

let m_remote_views__set_view_visibility : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"setViewVisibility", b"(II)V", false)
/// Equivalent to calling `View#setVisibility(int)`
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#setViewVisibility(int,%20int)>
pub fn RemoteViews::set_view_visibility(self : RemoteViews, view_id : Int, visibility : Int) -> Unit {
  let args = m_remote_views__set_view_visibility.borrow_args(2)
  args.set_i32(0, view_id)
  args.set_i32(1, visibility)
  m_remote_views__set_view_visibility.invoke_void(self.0, args)
  m_remote_views__set_view_visibility.release_args()
}

let m_remote_views__show_next : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"showNext", b"(I)V", false)
/// Equivalent to calling `AdapterViewAnimator#showNext()`
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#showNext(int)>
pub fn RemoteViews::show_next(self : RemoteViews, view_id : Int) -> Unit {
  m_remote_views__show_next.invoke_void_i32(self.0, view_id)
}

let m_remote_views__show_previous : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"showPrevious", b"(I)V", false)
/// Equivalent to calling `AdapterViewAnimator#showPrevious()`
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#showPrevious(int)>
pub fn RemoteViews::show_previous(self : RemoteViews, view_id : Int) -> Unit {
  m_remote_views__show_previous.invoke_void_i32(self.0, view_id)
}

let m_remote_views__view_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"getViewId", b"()I", false)
/// Get the ID of the top-level view of the XML layout, if set using `RemoteViews#RemoteViews(String, int, int)`.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#getViewId()>
pub fn RemoteViews::view_id(self : RemoteViews) -> Int raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_remote_views__view_id.invoke_i32_0(self.0)
  value
}
pub fn RemoteViews::view_id_available() -> Bool {
  @JniRuntime.api_available(31)
}

let m_remote_views__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/widget/RemoteViews", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false)
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] RemoteViews::write_to_parcel(self : RemoteViews, dest : T, flags : Int) -> Unit {
  let args = m_remote_views__write_to_parcel.borrow_args(2)
  let held0 = dest.as_parcel().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, flags)
  m_remote_views__write_to_parcel.invoke_void(self.0, args)
  m_remote_views__write_to_parcel.release_args()
  @JniRuntime.keepalive(held0)
}

pub fn[T : @JniRuntime.JavaObject] RemoteViews::cast(obj : T) -> RemoteViews? {
  @JniRuntime.cast(obj.as_jobject())
}

