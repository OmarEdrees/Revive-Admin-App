// DO NOT EDIT. This is code generated via package:easy_localization/generate.dart

// ignore_for_file: prefer_single_quotes, avoid_renaming_method_parameters, constant_identifier_names

import 'dart:ui';

import 'package:easy_localization/easy_localization.dart' show AssetLoader;

class CodegenLoader extends AssetLoader{
  const CodegenLoader();

  @override
  Future<Map<String, dynamic>?> load(String path, Locale locale) {
    return Future.value(mapLocales[locale.toString()]);
  }

  static const Map<String,dynamic> _ar = {
  "Splash": {
    "Revive": "إعادة التدوير",
    "changeLanguage": "AR"
  },
  "requests": {
    "Requests": "الطلبات",
    "Pending": "قيد الانتظار",
    "Accepted": "مقبول",
    "SelectRequest": "اختر حالة الطلب",
    "AssignTo": "تعيين لشركة",
    "Reject": "رفض",
    "CompanyName": "اسم الشركة",
    "SelectCompany": "اختر الشركة",
    "NoCompanies": "لا توجد شركات متاحة",
    "Send": "إرسال",
    "NoRequests": "لا توجد طلبات"
  },
  "request_details": {
    "CategoryName": "اسم الفئة",
    "ProductName": "اسم المنتج",
    "ProductQuantity": "كمية المنتج",
    "ProductPrice": "سعر المنتج",
    "UserName": "اسم المستخدم",
    "CompanyName": "اسم الشركة",
    "NotAssign": "غير معين",
    "CompanyRecive": "الشركة استلمت الطلب",
    "Yes": "نعم",
    "No": "لا"
  }
};
static const Map<String,dynamic> _en = {
  "Splash": {
    "Revive": "Revive",
    "changeLanguage": "EN"
  },
  "requests": {
    "Requests": "Requests",
    "Pending": "Pending",
    "Accepted": "Accepted",
    "SelectRequest": "Select Request Status",
    "AssignTo": "Assign to Company",
    "Reject": "Reject",
    "CompanyName": "Company Name",
    "SelectCompany": "Select Company",
    "NoCompanies": "No Companies Available",
    "Send": "Send",
    "NoRequests": "No Requests Found"
  },
  "request_details": {
    "CategoryName": "Category Name",
    "ProductName": "Product Name",
    "ProductQuantity": "Product Quantity",
    "ProductPrice": "Product Price",
    "UserName": "User Name",
    "CompanyName": "Company Name",
    "NotAssign": "Not Assign",
    "CompanyRecive": "Company Recive Request",
    "Yes": "Yes",
    "No": "No"
  }
};
static const Map<String, Map<String,dynamic>> mapLocales = {"ar": _ar, "en": _en};
}
