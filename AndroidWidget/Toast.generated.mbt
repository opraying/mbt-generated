///|
/// A toast is a view containing a quick little message for the user.
/// Docs: <https://developer.android.com/reference/android/widget/Toast>
/// java: android.widget.Toast
pub struct Toast(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Toast with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Toast with fn from_jobject(obj) {
  Toast(obj)
}

///|
pub impl @JniRuntime.JavaObject for Toast with fn static_class_name() {
  Some(b"android/widget/Toast")
}

///|
pub impl Eq for Toast with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Toast with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Toast with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Toast with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Toast with Eq::{equal, not_equal}

///|
pub extend Toast with Hash::{hash_combine, hash}

///|
pub extend Toast with Show::{output, to_string}

///|
pub impl @debug.Debug for Toast with fn to_repr(self) {
  @debug.Repr::opaque_("Toast", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Toast with @debug.Debug::{to_repr}

///|
pub(open) trait IsToast {
  fn as_toast(Self) -> Toast
}

///|
pub impl IsToast for Toast with fn as_toast(self) {
  self
}

///|
pub extend Toast with IsToast::{as_toast}

///|
pub impl @JavaLang.IsObject for Toast with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Toast with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/widget/Toast#LENGTH_LONG>
pub const Toast_LENGTH_LONG : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/widget/Toast#LENGTH_SHORT>
pub const Toast_LENGTH_SHORT : Int32 = 0

///|
let m_toast__add_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Toast", b"addCallback", b"(Landroid/widget/Toast$Callback;)V",
  false,
)

///|
/// Adds a callback to be notified when the toast is shown or hidden.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/Toast#addCallback(android.widget.Toast.Callback)>
pub fn[T : IsToast_Callback] Toast::add_callback(
  self : Toast,
  callback : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_toast__add_callback.invoke_void_obj(
    self.0,
    callback.as_toast_callback().as_jobject(),
  )
}

///|
pub fn Toast::add_callback_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_toast__cancel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Toast", b"cancel", b"()V", false,
)

///|
/// Close the view if it's showing, or don't show it if it isn't showing yet.
/// Docs: <https://developer.android.com/reference/android/widget/Toast#cancel()>
pub fn Toast::cancel(self : Toast) -> Unit {
  m_toast__cancel.invoke_void_0(self.0)
}

///|
let m_toast__duration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Toast", b"getDuration", b"()I", false,
)

///|
/// Return the duration.
/// Docs: <https://developer.android.com/reference/android/widget/Toast#getDuration()>
pub fn Toast::duration(self : Toast) -> Int32 {
  let value = m_toast__duration.invoke_i32_0(self.0)
  value
}

///|
let m_toast__gravity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Toast", b"getGravity", b"()I", false,
)

///|
/// Get the location at which the notification should appear on the screen.
/// Docs: <https://developer.android.com/reference/android/widget/Toast#getGravity()>
pub fn Toast::gravity(self : Toast) -> Int32 {
  let value = m_toast__gravity.invoke_i32_0(self.0)
  value
}

///|
let m_toast__horizontal_margin : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Toast", b"getHorizontalMargin", b"()F", false,
)

///|
/// Return the horizontal margin.
/// Docs: <https://developer.android.com/reference/android/widget/Toast#getHorizontalMargin()>
pub fn Toast::horizontal_margin(self : Toast) -> Float {
  let value = m_toast__horizontal_margin.invoke_f32_0(self.0)
  value
}

///|
let m_toast__make_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Toast", b"makeText", b"(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;",
  true,
)

///|
/// Make a standard toast that just contains text.
/// Docs: <https://developer.android.com/reference/android/widget/Toast#makeText(android.content.Context,%20java.lang.CharSequence,%20int)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @JavaLang.ToCharSequence] Toast::make_text(
  context : T0,
  text : T1,
  duration : Int32,
) -> Toast {
  let args = m_toast__make_text.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = text.to_char_sequence()
  args.set_obj(1, held1)
  args.set_i32(2, duration)
  let value = m_toast__make_text.invoke_static_obj(args)
  m_toast__make_text.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      Toast::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Toast::from_jobject(obj)
  }
}

///|
let m_toast__make_text_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Toast", b"makeText", b"(Landroid/content/Context;II)Landroid/widget/Toast;",
  true,
)

///|
/// Make a standard toast that just contains text from a resource.
/// Docs: <https://developer.android.com/reference/android/widget/Toast#makeText(android.content.Context,%20int,%20int)>
pub fn[T : @AndroidContent.IsContext] Toast::make_text_int_int(
  context : T,
  res_id : Int32,
  duration : Int32,
) -> Toast {
  let args = m_toast__make_text_int_int.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, res_id)
  args.set_i32(2, duration)
  let value = m_toast__make_text_int_int.invoke_static_obj(args)
  m_toast__make_text_int_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Toast::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Toast::from_jobject(obj)
  }
}

///|
let m_toast__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Toast", b"<init>", b"(Landroid/content/Context;)V", false,
)

///|
/// Construct an empty Toast object.
/// Docs: <https://developer.android.com/reference/android/widget/Toast#Toast(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] Toast::new(context : T) -> Toast {
  let made = m_toast__new.invoke_new_obj(context.as_context().as_jobject())
  match made {
    Some(obj) => Toast::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Toast::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_toast__remove_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Toast", b"removeCallback", b"(Landroid/widget/Toast$Callback;)V",
  false,
)

///|
/// Removes a callback previously added with `#addCallback(Callback)`.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/Toast#removeCallback(android.widget.Toast.Callback)>
pub fn[T : IsToast_Callback] Toast::remove_callback(
  self : Toast,
  callback : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_toast__remove_callback.invoke_void_obj(
    self.0,
    callback.as_toast_callback().as_jobject(),
  )
}

///|
pub fn Toast::remove_callback_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_toast__set_duration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Toast", b"setDuration", b"(I)V", false,
)

///|
/// Set how long to show the view for.
/// Docs: <https://developer.android.com/reference/android/widget/Toast#setDuration(int)>
pub fn Toast::set_duration(self : Toast, duration : Int32) -> Unit {
  m_toast__set_duration.invoke_void_i32(self.0, duration)
}

///|
let m_toast__set_gravity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Toast", b"setGravity", b"(III)V", false,
)

///|
/// Set the location at which the notification should appear on the screen.
/// Docs: <https://developer.android.com/reference/android/widget/Toast#setGravity(int,%20int,%20int)>
pub fn Toast::set_gravity(
  self : Toast,
  gravity : Int32,
  x_offset : Int32,
  y_offset : Int32,
) -> Unit {
  let args = m_toast__set_gravity.borrow_args(3)
  args.set_i32(0, gravity)
  args.set_i32(1, x_offset)
  args.set_i32(2, y_offset)
  m_toast__set_gravity.invoke_void(self.0, args)
  m_toast__set_gravity.release_args()
}

///|
let m_toast__set_margin : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Toast", b"setMargin", b"(FF)V", false,
)

///|
/// Set the margins of the view.
/// Docs: <https://developer.android.com/reference/android/widget/Toast#setMargin(float,%20float)>
pub fn Toast::set_margin(
  self : Toast,
  horizontal_margin : Float,
  vertical_margin : Float,
) -> Unit {
  m_toast__set_margin.invoke_void_f32_f32(
    self.0,
    horizontal_margin,
    vertical_margin,
  )
}

///|
let m_toast__set_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Toast", b"setText", b"(Ljava/lang/CharSequence;)V", false,
)

///|
/// Update the text in a Toast that was previously created using one of the makeText() methods.
/// Docs: <https://developer.android.com/reference/android/widget/Toast#setText(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] Toast::set_text(
  self : Toast,
  s : T,
) -> Unit {
  m_toast__set_text.invoke_void_obj(self.0, s.to_char_sequence())
}

///|
let m_toast__set_text_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Toast", b"setText", b"(I)V", false,
)

///|
/// Update the text in a Toast that was previously created using one of the makeText() methods.
/// Docs: <https://developer.android.com/reference/android/widget/Toast#setText(int)>
pub fn Toast::set_text_int(self : Toast, res_id : Int32) -> Unit {
  m_toast__set_text_int.invoke_void_i32(self.0, res_id)
}

///|
let m_toast__set_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Toast", b"setView", b"(Landroid/view/View;)V", false,
)

///|
/// Set the view to show.
/// Docs: <https://developer.android.com/reference/android/widget/Toast#setView(android.view.View)>
pub fn[T : @AndroidView.IsView] Toast::set_view(self : Toast, view : T) -> Unit {
  m_toast__set_view.invoke_void_obj(self.0, view.as_view().as_jobject())
}

///|
let m_toast__show : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Toast", b"show", b"()V", false,
)

///|
/// Show the view for the specified duration.
/// Docs: <https://developer.android.com/reference/android/widget/Toast#show()>
pub fn Toast::show(self : Toast) -> Unit {
  m_toast__show.invoke_void_0(self.0)
}

///|
let m_toast__vertical_margin : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Toast", b"getVerticalMargin", b"()F", false,
)

///|
/// Return the vertical margin.
/// Docs: <https://developer.android.com/reference/android/widget/Toast#getVerticalMargin()>
pub fn Toast::vertical_margin(self : Toast) -> Float {
  let value = m_toast__vertical_margin.invoke_f32_0(self.0)
  value
}

///|
let m_toast__view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Toast", b"getView", b"()Landroid/view/View;", false,
)

///|
/// Return the view.
/// Docs: <https://developer.android.com/reference/android/widget/Toast#getView()>
pub fn Toast::view(self : Toast) -> @AndroidView.View? {
  let value = m_toast__view.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
let m_toast__x_offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Toast", b"getXOffset", b"()I", false,
)

///|
/// Return the X offset in pixels to apply to the gravity's location.
/// Docs: <https://developer.android.com/reference/android/widget/Toast#getXOffset()>
pub fn Toast::x_offset(self : Toast) -> Int32 {
  let value = m_toast__x_offset.invoke_i32_0(self.0)
  value
}

///|
let m_toast__y_offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Toast", b"getYOffset", b"()I", false,
)

///|
/// Return the Y offset in pixels to apply to the gravity's location.
/// Docs: <https://developer.android.com/reference/android/widget/Toast#getYOffset()>
pub fn Toast::y_offset(self : Toast) -> Int32 {
  let value = m_toast__y_offset.invoke_i32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] Toast::cast(obj : T) -> Toast? {
  @JniRuntime.cast(obj.as_jobject())
}
