///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertController.AlertParams>
/// java: androidx.appcompat.app.AlertController$AlertParams
pub struct AlertController_AlertParams(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AlertController_AlertParams with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AlertController_AlertParams with fn from_jobject(
  obj,
) {
  AlertController_AlertParams(obj)
}

///|
pub impl @JniRuntime.JavaObject for AlertController_AlertParams with fn static_class_name() {
  Some(b"androidx/appcompat/app/AlertController$AlertParams")
}

///|
pub impl Eq for AlertController_AlertParams with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AlertController_AlertParams with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AlertController_AlertParams with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AlertController_AlertParams with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AlertController_AlertParams with Eq::{equal, not_equal}

///|
pub extend AlertController_AlertParams with Hash::{hash_combine, hash}

///|
pub extend AlertController_AlertParams with Show::{output, to_string}

///|
pub impl @debug.Debug for AlertController_AlertParams with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AlertController_AlertParams",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AlertController_AlertParams with @debug.Debug::{to_repr}

///|
pub(open) trait IsAlertController_AlertParams {
  fn as_alert_controller_alert_params(Self) -> AlertController_AlertParams
}

///|
pub impl IsAlertController_AlertParams for AlertController_AlertParams with fn as_alert_controller_alert_params(
  self,
) {
  self
}

///|
pub extend AlertController_AlertParams with IsAlertController_AlertParams::{
  as_alert_controller_alert_params,
}

///|
pub impl @JavaLang.IsObject for AlertController_AlertParams with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AlertController_AlertParams with @JavaLang.IsObject::{as_object}

///|
let f_alert_controller_alert_params__m_adapter : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/appcompat/app/AlertController$AlertParams", b"mAdapter", b"Landroid/widget/ListAdapter;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertController.AlertParams#mAdapter>
pub fn AlertController_AlertParams::get_m_adapter(
  self : AlertController_AlertParams,
) -> @AndroidWidget.ListAdapter? {
  match f_alert_controller_alert_params__m_adapter.get_obj(self.0) {
    None => None
    Some(obj) => Some(@AndroidWidget.ListAdapter::from_jobject(obj))
  }
}

///|
pub fn AlertController_AlertParams::set_m_adapter(
  self : AlertController_AlertParams,
  value : @AndroidWidget.ListAdapter,
) -> Unit {
  f_alert_controller_alert_params__m_adapter.set_obj(
    self.0,
    Some(value.as_jobject()),
  )
}

///|
let f_alert_controller_alert_params__m_cancelable : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/appcompat/app/AlertController$AlertParams", b"mCancelable", b"Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertController.AlertParams#mCancelable>
pub fn AlertController_AlertParams::get_m_cancelable(
  self : AlertController_AlertParams,
) -> Bool {
  f_alert_controller_alert_params__m_cancelable.get_bool(self.0)
}

///|
pub fn AlertController_AlertParams::set_m_cancelable(
  self : AlertController_AlertParams,
  value : Bool,
) -> Unit {
  f_alert_controller_alert_params__m_cancelable.set_bool(self.0, value)
}

///|
let f_alert_controller_alert_params__m_checked_item : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/appcompat/app/AlertController$AlertParams", b"mCheckedItem", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertController.AlertParams#mCheckedItem>
pub fn AlertController_AlertParams::get_m_checked_item(
  self : AlertController_AlertParams,
) -> Int32 {
  f_alert_controller_alert_params__m_checked_item.get_i32(self.0)
}

///|
pub fn AlertController_AlertParams::set_m_checked_item(
  self : AlertController_AlertParams,
  value : Int32,
) -> Unit {
  f_alert_controller_alert_params__m_checked_item.set_i32(self.0, value)
}

///|
let f_alert_controller_alert_params__m_checked_items : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/appcompat/app/AlertController$AlertParams", b"mCheckedItems", b"[Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertController.AlertParams#mCheckedItems>
pub fn AlertController_AlertParams::get_m_checked_items(
  self : AlertController_AlertParams,
) -> @JniRuntime.JBooleanArray? {
  match f_alert_controller_alert_params__m_checked_items.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JniRuntime.JBooleanArray::from_jobject(obj))
  }
}

///|
pub fn AlertController_AlertParams::set_m_checked_items(
  self : AlertController_AlertParams,
  value : @JniRuntime.JBooleanArray,
) -> Unit {
  f_alert_controller_alert_params__m_checked_items.set_obj(
    self.0,
    Some(value.as_jobject()),
  )
}

///|
let f_alert_controller_alert_params__m_context : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/appcompat/app/AlertController$AlertParams", b"mContext", b"Landroid/content/Context;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertController.AlertParams#mContext>
pub fn AlertController_AlertParams::get_m_context(
  self : AlertController_AlertParams,
) -> @AndroidContent.Context? {
  match f_alert_controller_alert_params__m_context.get_obj(self.0) {
    None => None
    Some(obj) => Some(@AndroidContent.Context::from_jobject(obj))
  }
}

///|
let f_alert_controller_alert_params__m_cursor : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/appcompat/app/AlertController$AlertParams", b"mCursor", b"Landroid/database/Cursor;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertController.AlertParams#mCursor>
pub fn AlertController_AlertParams::get_m_cursor(
  self : AlertController_AlertParams,
) -> @AndroidDatabase.Cursor? {
  match f_alert_controller_alert_params__m_cursor.get_obj(self.0) {
    None => None
    Some(obj) => Some(@AndroidDatabase.Cursor::from_jobject(obj))
  }
}

///|
pub fn AlertController_AlertParams::set_m_cursor(
  self : AlertController_AlertParams,
  value : @AndroidDatabase.Cursor,
) -> Unit {
  f_alert_controller_alert_params__m_cursor.set_obj(
    self.0,
    Some(value.as_jobject()),
  )
}

///|
let f_alert_controller_alert_params__m_custom_title_view : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/appcompat/app/AlertController$AlertParams", b"mCustomTitleView", b"Landroid/view/View;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertController.AlertParams#mCustomTitleView>
pub fn AlertController_AlertParams::get_m_custom_title_view(
  self : AlertController_AlertParams,
) -> @AndroidView.View? {
  match f_alert_controller_alert_params__m_custom_title_view.get_obj(self.0) {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
pub fn AlertController_AlertParams::set_m_custom_title_view(
  self : AlertController_AlertParams,
  value : @AndroidView.View,
) -> Unit {
  f_alert_controller_alert_params__m_custom_title_view.set_obj(
    self.0,
    Some(value.as_jobject()),
  )
}

///|
let f_alert_controller_alert_params__m_force_inverse_background : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/appcompat/app/AlertController$AlertParams", b"mForceInverseBackground",
  b"Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertController.AlertParams#mForceInverseBackground>
pub fn AlertController_AlertParams::get_m_force_inverse_background(
  self : AlertController_AlertParams,
) -> Bool {
  f_alert_controller_alert_params__m_force_inverse_background.get_bool(self.0)
}

///|
pub fn AlertController_AlertParams::set_m_force_inverse_background(
  self : AlertController_AlertParams,
  value : Bool,
) -> Unit {
  f_alert_controller_alert_params__m_force_inverse_background.set_bool(
    self.0,
    value,
  )
}

///|
let f_alert_controller_alert_params__m_icon : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/appcompat/app/AlertController$AlertParams", b"mIcon", b"Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertController.AlertParams#mIcon>
pub fn AlertController_AlertParams::get_m_icon(
  self : AlertController_AlertParams,
) -> @AndroidGraphicsDrawable.Drawable? {
  match f_alert_controller_alert_params__m_icon.get_obj(self.0) {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
pub fn AlertController_AlertParams::set_m_icon(
  self : AlertController_AlertParams,
  value : @AndroidGraphicsDrawable.Drawable,
) -> Unit {
  f_alert_controller_alert_params__m_icon.set_obj(
    self.0,
    Some(value.as_jobject()),
  )
}

///|
let f_alert_controller_alert_params__m_icon_attr_id : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/appcompat/app/AlertController$AlertParams", b"mIconAttrId", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertController.AlertParams#mIconAttrId>
pub fn AlertController_AlertParams::get_m_icon_attr_id(
  self : AlertController_AlertParams,
) -> Int32 {
  f_alert_controller_alert_params__m_icon_attr_id.get_i32(self.0)
}

///|
pub fn AlertController_AlertParams::set_m_icon_attr_id(
  self : AlertController_AlertParams,
  value : Int32,
) -> Unit {
  f_alert_controller_alert_params__m_icon_attr_id.set_i32(self.0, value)
}

///|
let f_alert_controller_alert_params__m_icon_id : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/appcompat/app/AlertController$AlertParams", b"mIconId", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertController.AlertParams#mIconId>
pub fn AlertController_AlertParams::get_m_icon_id(
  self : AlertController_AlertParams,
) -> Int32 {
  f_alert_controller_alert_params__m_icon_id.get_i32(self.0)
}

///|
pub fn AlertController_AlertParams::set_m_icon_id(
  self : AlertController_AlertParams,
  value : Int32,
) -> Unit {
  f_alert_controller_alert_params__m_icon_id.set_i32(self.0, value)
}

///|
let f_alert_controller_alert_params__m_inflater : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/appcompat/app/AlertController$AlertParams", b"mInflater", b"Landroid/view/LayoutInflater;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertController.AlertParams#mInflater>
pub fn AlertController_AlertParams::get_m_inflater(
  self : AlertController_AlertParams,
) -> @AndroidView.LayoutInflater? {
  match f_alert_controller_alert_params__m_inflater.get_obj(self.0) {
    None => None
    Some(obj) => Some(@AndroidView.LayoutInflater::from_jobject(obj))
  }
}

///|
let f_alert_controller_alert_params__m_is_checked_column : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/appcompat/app/AlertController$AlertParams", b"mIsCheckedColumn", b"Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertController.AlertParams#mIsCheckedColumn>
pub fn AlertController_AlertParams::get_m_is_checked_column(
  self : AlertController_AlertParams,
) -> String? {
  match f_alert_controller_alert_params__m_is_checked_column.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn AlertController_AlertParams::set_m_is_checked_column(
  self : AlertController_AlertParams,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_alert_controller_alert_params__m_is_checked_column.set_obj(
    self.0,
    Some(held),
  )
  @JniRuntime.keepalive(held)
}

///|
let f_alert_controller_alert_params__m_is_multi_choice : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/appcompat/app/AlertController$AlertParams", b"mIsMultiChoice", b"Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertController.AlertParams#mIsMultiChoice>
pub fn AlertController_AlertParams::get_m_is_multi_choice(
  self : AlertController_AlertParams,
) -> Bool {
  f_alert_controller_alert_params__m_is_multi_choice.get_bool(self.0)
}

///|
pub fn AlertController_AlertParams::set_m_is_multi_choice(
  self : AlertController_AlertParams,
  value : Bool,
) -> Unit {
  f_alert_controller_alert_params__m_is_multi_choice.set_bool(self.0, value)
}

///|
let f_alert_controller_alert_params__m_is_single_choice : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/appcompat/app/AlertController$AlertParams", b"mIsSingleChoice", b"Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertController.AlertParams#mIsSingleChoice>
pub fn AlertController_AlertParams::get_m_is_single_choice(
  self : AlertController_AlertParams,
) -> Bool {
  f_alert_controller_alert_params__m_is_single_choice.get_bool(self.0)
}

///|
pub fn AlertController_AlertParams::set_m_is_single_choice(
  self : AlertController_AlertParams,
  value : Bool,
) -> Unit {
  f_alert_controller_alert_params__m_is_single_choice.set_bool(self.0, value)
}

///|
let f_alert_controller_alert_params__m_items : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/appcompat/app/AlertController$AlertParams", b"mItems", b"[Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertController.AlertParams#mItems>
pub fn AlertController_AlertParams::get_m_items(
  self : AlertController_AlertParams,
) -> @JniRuntime.JObjectArray[@JavaLang.CharSequence]? {
  match f_alert_controller_alert_params__m_items.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn AlertController_AlertParams::set_m_items(
  self : AlertController_AlertParams,
  value : @JniRuntime.JObjectArray[@JavaLang.CharSequence],
) -> Unit {
  f_alert_controller_alert_params__m_items.set_obj(
    self.0,
    Some(value.as_jobject()),
  )
}

///|
let f_alert_controller_alert_params__m_label_column : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/appcompat/app/AlertController$AlertParams", b"mLabelColumn", b"Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertController.AlertParams#mLabelColumn>
pub fn AlertController_AlertParams::get_m_label_column(
  self : AlertController_AlertParams,
) -> String? {
  match f_alert_controller_alert_params__m_label_column.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn AlertController_AlertParams::set_m_label_column(
  self : AlertController_AlertParams,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_alert_controller_alert_params__m_label_column.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let f_alert_controller_alert_params__m_message : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/appcompat/app/AlertController$AlertParams", b"mMessage", b"Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertController.AlertParams#mMessage>
pub fn AlertController_AlertParams::get_m_message(
  self : AlertController_AlertParams,
) -> @JavaLang.CharSequence? {
  match f_alert_controller_alert_params__m_message.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
pub fn AlertController_AlertParams::set_m_message(
  self : AlertController_AlertParams,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_alert_controller_alert_params__m_message.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let f_alert_controller_alert_params__m_negative_button_icon : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/appcompat/app/AlertController$AlertParams", b"mNegativeButtonIcon",
  b"Landroid/graphics/drawable/Drawable;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertController.AlertParams#mNegativeButtonIcon>
pub fn AlertController_AlertParams::get_m_negative_button_icon(
  self : AlertController_AlertParams,
) -> @AndroidGraphicsDrawable.Drawable? {
  match
    f_alert_controller_alert_params__m_negative_button_icon.get_obj(self.0) {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
pub fn AlertController_AlertParams::set_m_negative_button_icon(
  self : AlertController_AlertParams,
  value : @AndroidGraphicsDrawable.Drawable,
) -> Unit {
  f_alert_controller_alert_params__m_negative_button_icon.set_obj(
    self.0,
    Some(value.as_jobject()),
  )
}

///|
let f_alert_controller_alert_params__m_negative_button_listener : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/appcompat/app/AlertController$AlertParams", b"mNegativeButtonListener",
  b"Landroid/content/DialogInterface$OnClickListener;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertController.AlertParams#mNegativeButtonListener>
pub fn AlertController_AlertParams::get_m_negative_button_listener(
  self : AlertController_AlertParams,
) -> @AndroidContent.DialogInterface_OnClickListener? {
  match
    f_alert_controller_alert_params__m_negative_button_listener.get_obj(self.0) {
    None => None
    Some(obj) =>
      Some(@AndroidContent.DialogInterface_OnClickListener::from_jobject(obj))
  }
}

///|
pub fn AlertController_AlertParams::set_m_negative_button_listener(
  self : AlertController_AlertParams,
  value : @AndroidContent.DialogInterface_OnClickListener,
) -> Unit {
  f_alert_controller_alert_params__m_negative_button_listener.set_obj(
    self.0,
    Some(value.as_jobject()),
  )
}

///|
let f_alert_controller_alert_params__m_negative_button_text : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/appcompat/app/AlertController$AlertParams", b"mNegativeButtonText",
  b"Ljava/lang/CharSequence;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertController.AlertParams#mNegativeButtonText>
pub fn AlertController_AlertParams::get_m_negative_button_text(
  self : AlertController_AlertParams,
) -> @JavaLang.CharSequence? {
  match
    f_alert_controller_alert_params__m_negative_button_text.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
pub fn AlertController_AlertParams::set_m_negative_button_text(
  self : AlertController_AlertParams,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_alert_controller_alert_params__m_negative_button_text.set_obj(
    self.0,
    Some(held),
  )
  @JniRuntime.keepalive(held)
}

///|
let f_alert_controller_alert_params__m_neutral_button_icon : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/appcompat/app/AlertController$AlertParams", b"mNeutralButtonIcon", b"Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertController.AlertParams#mNeutralButtonIcon>
pub fn AlertController_AlertParams::get_m_neutral_button_icon(
  self : AlertController_AlertParams,
) -> @AndroidGraphicsDrawable.Drawable? {
  match f_alert_controller_alert_params__m_neutral_button_icon.get_obj(self.0) {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
pub fn AlertController_AlertParams::set_m_neutral_button_icon(
  self : AlertController_AlertParams,
  value : @AndroidGraphicsDrawable.Drawable,
) -> Unit {
  f_alert_controller_alert_params__m_neutral_button_icon.set_obj(
    self.0,
    Some(value.as_jobject()),
  )
}

///|
let f_alert_controller_alert_params__m_neutral_button_listener : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/appcompat/app/AlertController$AlertParams", b"mNeutralButtonListener",
  b"Landroid/content/DialogInterface$OnClickListener;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertController.AlertParams#mNeutralButtonListener>
pub fn AlertController_AlertParams::get_m_neutral_button_listener(
  self : AlertController_AlertParams,
) -> @AndroidContent.DialogInterface_OnClickListener? {
  match
    f_alert_controller_alert_params__m_neutral_button_listener.get_obj(self.0) {
    None => None
    Some(obj) =>
      Some(@AndroidContent.DialogInterface_OnClickListener::from_jobject(obj))
  }
}

///|
pub fn AlertController_AlertParams::set_m_neutral_button_listener(
  self : AlertController_AlertParams,
  value : @AndroidContent.DialogInterface_OnClickListener,
) -> Unit {
  f_alert_controller_alert_params__m_neutral_button_listener.set_obj(
    self.0,
    Some(value.as_jobject()),
  )
}

///|
let f_alert_controller_alert_params__m_neutral_button_text : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/appcompat/app/AlertController$AlertParams", b"mNeutralButtonText", b"Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertController.AlertParams#mNeutralButtonText>
pub fn AlertController_AlertParams::get_m_neutral_button_text(
  self : AlertController_AlertParams,
) -> @JavaLang.CharSequence? {
  match f_alert_controller_alert_params__m_neutral_button_text.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
pub fn AlertController_AlertParams::set_m_neutral_button_text(
  self : AlertController_AlertParams,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_alert_controller_alert_params__m_neutral_button_text.set_obj(
    self.0,
    Some(held),
  )
  @JniRuntime.keepalive(held)
}

///|
let f_alert_controller_alert_params__m_on_cancel_listener : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/appcompat/app/AlertController$AlertParams", b"mOnCancelListener", b"Landroid/content/DialogInterface$OnCancelListener;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertController.AlertParams#mOnCancelListener>
pub fn AlertController_AlertParams::get_m_on_cancel_listener(
  self : AlertController_AlertParams,
) -> @AndroidContent.DialogInterface_OnCancelListener? {
  match f_alert_controller_alert_params__m_on_cancel_listener.get_obj(self.0) {
    None => None
    Some(obj) =>
      Some(@AndroidContent.DialogInterface_OnCancelListener::from_jobject(obj))
  }
}

///|
pub fn AlertController_AlertParams::set_m_on_cancel_listener(
  self : AlertController_AlertParams,
  value : @AndroidContent.DialogInterface_OnCancelListener,
) -> Unit {
  f_alert_controller_alert_params__m_on_cancel_listener.set_obj(
    self.0,
    Some(value.as_jobject()),
  )
}

///|
let f_alert_controller_alert_params__m_on_checkbox_click_listener : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/appcompat/app/AlertController$AlertParams", b"mOnCheckboxClickListener",
  b"Landroid/content/DialogInterface$OnMultiChoiceClickListener;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertController.AlertParams#mOnCheckboxClickListener>
pub fn AlertController_AlertParams::get_m_on_checkbox_click_listener(
  self : AlertController_AlertParams,
) -> @AndroidContent.DialogInterface_OnMultiChoiceClickListener? {
  match
    f_alert_controller_alert_params__m_on_checkbox_click_listener.get_obj(
      self.0,
    ) {
    None => None
    Some(obj) =>
      Some(
        @AndroidContent.DialogInterface_OnMultiChoiceClickListener::from_jobject(
          obj,
        ),
      )
  }
}

///|
pub fn AlertController_AlertParams::set_m_on_checkbox_click_listener(
  self : AlertController_AlertParams,
  value : @AndroidContent.DialogInterface_OnMultiChoiceClickListener,
) -> Unit {
  f_alert_controller_alert_params__m_on_checkbox_click_listener.set_obj(
    self.0,
    Some(value.as_jobject()),
  )
}

///|
let f_alert_controller_alert_params__m_on_click_listener : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/appcompat/app/AlertController$AlertParams", b"mOnClickListener", b"Landroid/content/DialogInterface$OnClickListener;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertController.AlertParams#mOnClickListener>
pub fn AlertController_AlertParams::get_m_on_click_listener(
  self : AlertController_AlertParams,
) -> @AndroidContent.DialogInterface_OnClickListener? {
  match f_alert_controller_alert_params__m_on_click_listener.get_obj(self.0) {
    None => None
    Some(obj) =>
      Some(@AndroidContent.DialogInterface_OnClickListener::from_jobject(obj))
  }
}

///|
pub fn AlertController_AlertParams::set_m_on_click_listener(
  self : AlertController_AlertParams,
  value : @AndroidContent.DialogInterface_OnClickListener,
) -> Unit {
  f_alert_controller_alert_params__m_on_click_listener.set_obj(
    self.0,
    Some(value.as_jobject()),
  )
}

///|
let f_alert_controller_alert_params__m_on_dismiss_listener : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/appcompat/app/AlertController$AlertParams", b"mOnDismissListener", b"Landroid/content/DialogInterface$OnDismissListener;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertController.AlertParams#mOnDismissListener>
pub fn AlertController_AlertParams::get_m_on_dismiss_listener(
  self : AlertController_AlertParams,
) -> @AndroidContent.DialogInterface_OnDismissListener? {
  match f_alert_controller_alert_params__m_on_dismiss_listener.get_obj(self.0) {
    None => None
    Some(obj) =>
      Some(@AndroidContent.DialogInterface_OnDismissListener::from_jobject(obj))
  }
}

///|
pub fn AlertController_AlertParams::set_m_on_dismiss_listener(
  self : AlertController_AlertParams,
  value : @AndroidContent.DialogInterface_OnDismissListener,
) -> Unit {
  f_alert_controller_alert_params__m_on_dismiss_listener.set_obj(
    self.0,
    Some(value.as_jobject()),
  )
}

///|
let f_alert_controller_alert_params__m_on_item_selected_listener : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/appcompat/app/AlertController$AlertParams", b"mOnItemSelectedListener",
  b"Landroid/widget/AdapterView$OnItemSelectedListener;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertController.AlertParams#mOnItemSelectedListener>
pub fn AlertController_AlertParams::get_m_on_item_selected_listener(
  self : AlertController_AlertParams,
) -> @AndroidWidget.AdapterView_OnItemSelectedListener? {
  match
    f_alert_controller_alert_params__m_on_item_selected_listener.get_obj(self.0) {
    None => None
    Some(obj) =>
      Some(@AndroidWidget.AdapterView_OnItemSelectedListener::from_jobject(obj))
  }
}

///|
pub fn AlertController_AlertParams::set_m_on_item_selected_listener(
  self : AlertController_AlertParams,
  value : @AndroidWidget.AdapterView_OnItemSelectedListener,
) -> Unit {
  f_alert_controller_alert_params__m_on_item_selected_listener.set_obj(
    self.0,
    Some(value.as_jobject()),
  )
}

///|
let f_alert_controller_alert_params__m_on_key_listener : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/appcompat/app/AlertController$AlertParams", b"mOnKeyListener", b"Landroid/content/DialogInterface$OnKeyListener;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertController.AlertParams#mOnKeyListener>
pub fn AlertController_AlertParams::get_m_on_key_listener(
  self : AlertController_AlertParams,
) -> @AndroidContent.DialogInterface_OnKeyListener? {
  match f_alert_controller_alert_params__m_on_key_listener.get_obj(self.0) {
    None => None
    Some(obj) =>
      Some(@AndroidContent.DialogInterface_OnKeyListener::from_jobject(obj))
  }
}

///|
pub fn AlertController_AlertParams::set_m_on_key_listener(
  self : AlertController_AlertParams,
  value : @AndroidContent.DialogInterface_OnKeyListener,
) -> Unit {
  f_alert_controller_alert_params__m_on_key_listener.set_obj(
    self.0,
    Some(value.as_jobject()),
  )
}

///|
let f_alert_controller_alert_params__m_on_prepare_list_view_listener : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/appcompat/app/AlertController$AlertParams", b"mOnPrepareListViewListener",
  b"Landroidx/appcompat/app/AlertController$AlertParams$OnPrepareListViewListener;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertController.AlertParams#mOnPrepareListViewListener>
pub fn AlertController_AlertParams::get_m_on_prepare_list_view_listener(
  self : AlertController_AlertParams,
) -> AlertController_AlertParams_OnPrepareListViewListener? {
  match
    f_alert_controller_alert_params__m_on_prepare_list_view_listener.get_obj(
      self.0,
    ) {
    None => None
    Some(obj) =>
      Some(
        AlertController_AlertParams_OnPrepareListViewListener::from_jobject(obj),
      )
  }
}

///|
pub fn AlertController_AlertParams::set_m_on_prepare_list_view_listener(
  self : AlertController_AlertParams,
  value : AlertController_AlertParams_OnPrepareListViewListener,
) -> Unit {
  f_alert_controller_alert_params__m_on_prepare_list_view_listener.set_obj(
    self.0,
    Some(value.as_jobject()),
  )
}

///|
let f_alert_controller_alert_params__m_positive_button_icon : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/appcompat/app/AlertController$AlertParams", b"mPositiveButtonIcon",
  b"Landroid/graphics/drawable/Drawable;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertController.AlertParams#mPositiveButtonIcon>
pub fn AlertController_AlertParams::get_m_positive_button_icon(
  self : AlertController_AlertParams,
) -> @AndroidGraphicsDrawable.Drawable? {
  match
    f_alert_controller_alert_params__m_positive_button_icon.get_obj(self.0) {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
pub fn AlertController_AlertParams::set_m_positive_button_icon(
  self : AlertController_AlertParams,
  value : @AndroidGraphicsDrawable.Drawable,
) -> Unit {
  f_alert_controller_alert_params__m_positive_button_icon.set_obj(
    self.0,
    Some(value.as_jobject()),
  )
}

///|
let f_alert_controller_alert_params__m_positive_button_listener : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/appcompat/app/AlertController$AlertParams", b"mPositiveButtonListener",
  b"Landroid/content/DialogInterface$OnClickListener;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertController.AlertParams#mPositiveButtonListener>
pub fn AlertController_AlertParams::get_m_positive_button_listener(
  self : AlertController_AlertParams,
) -> @AndroidContent.DialogInterface_OnClickListener? {
  match
    f_alert_controller_alert_params__m_positive_button_listener.get_obj(self.0) {
    None => None
    Some(obj) =>
      Some(@AndroidContent.DialogInterface_OnClickListener::from_jobject(obj))
  }
}

///|
pub fn AlertController_AlertParams::set_m_positive_button_listener(
  self : AlertController_AlertParams,
  value : @AndroidContent.DialogInterface_OnClickListener,
) -> Unit {
  f_alert_controller_alert_params__m_positive_button_listener.set_obj(
    self.0,
    Some(value.as_jobject()),
  )
}

///|
let f_alert_controller_alert_params__m_positive_button_text : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/appcompat/app/AlertController$AlertParams", b"mPositiveButtonText",
  b"Ljava/lang/CharSequence;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertController.AlertParams#mPositiveButtonText>
pub fn AlertController_AlertParams::get_m_positive_button_text(
  self : AlertController_AlertParams,
) -> @JavaLang.CharSequence? {
  match
    f_alert_controller_alert_params__m_positive_button_text.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
pub fn AlertController_AlertParams::set_m_positive_button_text(
  self : AlertController_AlertParams,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_alert_controller_alert_params__m_positive_button_text.set_obj(
    self.0,
    Some(held),
  )
  @JniRuntime.keepalive(held)
}

///|
let f_alert_controller_alert_params__m_recycle_on_measure : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/appcompat/app/AlertController$AlertParams", b"mRecycleOnMeasure", b"Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertController.AlertParams#mRecycleOnMeasure>
pub fn AlertController_AlertParams::get_m_recycle_on_measure(
  self : AlertController_AlertParams,
) -> Bool {
  f_alert_controller_alert_params__m_recycle_on_measure.get_bool(self.0)
}

///|
pub fn AlertController_AlertParams::set_m_recycle_on_measure(
  self : AlertController_AlertParams,
  value : Bool,
) -> Unit {
  f_alert_controller_alert_params__m_recycle_on_measure.set_bool(self.0, value)
}

///|
let f_alert_controller_alert_params__m_title : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/appcompat/app/AlertController$AlertParams", b"mTitle", b"Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertController.AlertParams#mTitle>
pub fn AlertController_AlertParams::get_m_title(
  self : AlertController_AlertParams,
) -> @JavaLang.CharSequence? {
  match f_alert_controller_alert_params__m_title.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
pub fn AlertController_AlertParams::set_m_title(
  self : AlertController_AlertParams,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_alert_controller_alert_params__m_title.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let f_alert_controller_alert_params__m_view : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/appcompat/app/AlertController$AlertParams", b"mView", b"Landroid/view/View;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertController.AlertParams#mView>
pub fn AlertController_AlertParams::get_m_view(
  self : AlertController_AlertParams,
) -> @AndroidView.View? {
  match f_alert_controller_alert_params__m_view.get_obj(self.0) {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
pub fn AlertController_AlertParams::set_m_view(
  self : AlertController_AlertParams,
  value : @AndroidView.View,
) -> Unit {
  f_alert_controller_alert_params__m_view.set_obj(
    self.0,
    Some(value.as_jobject()),
  )
}

///|
let f_alert_controller_alert_params__m_view_layout_res_id : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/appcompat/app/AlertController$AlertParams", b"mViewLayoutResId", b"I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertController.AlertParams#mViewLayoutResId>
pub fn AlertController_AlertParams::get_m_view_layout_res_id(
  self : AlertController_AlertParams,
) -> Int32 {
  f_alert_controller_alert_params__m_view_layout_res_id.get_i32(self.0)
}

///|
pub fn AlertController_AlertParams::set_m_view_layout_res_id(
  self : AlertController_AlertParams,
  value : Int32,
) -> Unit {
  f_alert_controller_alert_params__m_view_layout_res_id.set_i32(self.0, value)
}

///|
let f_alert_controller_alert_params__m_view_spacing_bottom : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/appcompat/app/AlertController$AlertParams", b"mViewSpacingBottom", b"I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertController.AlertParams#mViewSpacingBottom>
pub fn AlertController_AlertParams::get_m_view_spacing_bottom(
  self : AlertController_AlertParams,
) -> Int32 {
  f_alert_controller_alert_params__m_view_spacing_bottom.get_i32(self.0)
}

///|
pub fn AlertController_AlertParams::set_m_view_spacing_bottom(
  self : AlertController_AlertParams,
  value : Int32,
) -> Unit {
  f_alert_controller_alert_params__m_view_spacing_bottom.set_i32(self.0, value)
}

///|
let f_alert_controller_alert_params__m_view_spacing_left : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/appcompat/app/AlertController$AlertParams", b"mViewSpacingLeft", b"I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertController.AlertParams#mViewSpacingLeft>
pub fn AlertController_AlertParams::get_m_view_spacing_left(
  self : AlertController_AlertParams,
) -> Int32 {
  f_alert_controller_alert_params__m_view_spacing_left.get_i32(self.0)
}

///|
pub fn AlertController_AlertParams::set_m_view_spacing_left(
  self : AlertController_AlertParams,
  value : Int32,
) -> Unit {
  f_alert_controller_alert_params__m_view_spacing_left.set_i32(self.0, value)
}

///|
let f_alert_controller_alert_params__m_view_spacing_right : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/appcompat/app/AlertController$AlertParams", b"mViewSpacingRight", b"I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertController.AlertParams#mViewSpacingRight>
pub fn AlertController_AlertParams::get_m_view_spacing_right(
  self : AlertController_AlertParams,
) -> Int32 {
  f_alert_controller_alert_params__m_view_spacing_right.get_i32(self.0)
}

///|
pub fn AlertController_AlertParams::set_m_view_spacing_right(
  self : AlertController_AlertParams,
  value : Int32,
) -> Unit {
  f_alert_controller_alert_params__m_view_spacing_right.set_i32(self.0, value)
}

///|
let f_alert_controller_alert_params__m_view_spacing_specified : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/appcompat/app/AlertController$AlertParams", b"mViewSpacingSpecified",
  b"Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertController.AlertParams#mViewSpacingSpecified>
pub fn AlertController_AlertParams::get_m_view_spacing_specified(
  self : AlertController_AlertParams,
) -> Bool {
  f_alert_controller_alert_params__m_view_spacing_specified.get_bool(self.0)
}

///|
pub fn AlertController_AlertParams::set_m_view_spacing_specified(
  self : AlertController_AlertParams,
  value : Bool,
) -> Unit {
  f_alert_controller_alert_params__m_view_spacing_specified.set_bool(
    self.0,
    value,
  )
}

///|
let f_alert_controller_alert_params__m_view_spacing_top : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/appcompat/app/AlertController$AlertParams", b"mViewSpacingTop", b"I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertController.AlertParams#mViewSpacingTop>
pub fn AlertController_AlertParams::get_m_view_spacing_top(
  self : AlertController_AlertParams,
) -> Int32 {
  f_alert_controller_alert_params__m_view_spacing_top.get_i32(self.0)
}

///|
pub fn AlertController_AlertParams::set_m_view_spacing_top(
  self : AlertController_AlertParams,
  value : Int32,
) -> Unit {
  f_alert_controller_alert_params__m_view_spacing_top.set_i32(self.0, value)
}

///|
let m_alert_controller_alert_params__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AlertController$AlertParams", b"<init>", b"(Landroid/content/Context;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertController.AlertParams#AlertParams(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] AlertController_AlertParams::new(
  context : T,
) -> AlertController_AlertParams {
  let made = m_alert_controller_alert_params__new.invoke_new_obj(
    context.as_context().as_jobject(),
  )
  match made {
    Some(obj) => AlertController_AlertParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AlertController_AlertParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] AlertController_AlertParams::cast(
  obj : T,
) -> AlertController_AlertParams? {
  @JniRuntime.cast(obj.as_jobject())
}
