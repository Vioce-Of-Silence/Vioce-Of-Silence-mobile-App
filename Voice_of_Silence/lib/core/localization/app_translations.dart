import 'package:get/get.dart';

class AppTransactions extends Translations{

  @override
  // TODO: implement keys
  Map<String, Map<String, String>> get keys => {
   'en_US' : {
  // Common
  'submit': 'Submit',
  'cancel': 'Cancel',

  // Auth
  'Login': 'Login',
  'Register': 'Register',
  'logout': 'Logout',
  'Email': 'Email',
  'Password': 'Password',
  'forgot Password': 'Forgot Password?',
  'First Name': 'First Name',
  'Last Name': 'Last Name',
  'Phone': 'Phone ',


  // Language
  'language': 'Language',



       "onboarding_title_1": "Welcome To,\nVoice of Silenc",
       "onboarding_desc_1": "• A smart glove that turns finger movements into letters and voice.",

       "onboarding_title_2": "Wear the,\nSmart Glove",
       "onboarding_desc_2": "• The glove detects each finger movement using built-in sensors",

       "onboarding_title_3": "Voice\nOf,\nGesture",
       "onboarding_desc_3": "• One move.\n. One letter. \n. One voice.",
  },

   "ar_EG" :{
    // Common
    'Submit': 'تأكيد',
    'cancel': 'إلغاء',
     'Get Started' : 'البدء',
     "Name" : "الاسم",

    // Auth
    'Login': 'تسجيل الدخول',
     "Next" : "التالي",
    'Register': 'إنشاء حساب',
    'logout': 'تسجيل الخروج',
    'Email': 'البريد الإلكتروني',
    'Password': 'كلمة المرور',
    'Forget Password?': 'نسيت كلمة المرور؟',
     'First Name': 'الاسم الأول',
    'Last Name': 'اسم العائلة',
    'Sign up': 'إنشاء حساب',
    'Sign in': 'تسجيل الدخول',
     'Phone' : 'رقم الهاتف',
     'Create account' : 'إنشاء حساب',
     'Please enter your email' : 'يرجى إدخال البريد الإلكتروني',
     'Please enter a valid email' : 'يرجى إدخال بريد إلكتروني صالح',
     'Please enter your password' : 'يرجى إدخال كلمة المرور',
     'Password must be at least 6 characters' : 'يجب أن تكون كلمة المرور 6 أحرف على الأقل',
     'Reset Password' : 'إعادة تعيين كلمة المرور',
     'We will send you an email to reset password.' : 'سنرسل لك بريدًا إلكترونيًا لإعادة تعيين كلمة المرور.',
     'Email Sent' : 'تم إرسال البريد الإلكتروني',
     'We\'ve sent you an email with a link to update your password.': 'لقد أرسلنا لك بريدًا إلكترونيًا يحتوي على رابط لتحديث كلمة المرور الخاصة بك.',

    // Auth Titles & Descriptions
    'login_title': 'مرحباً بعودتك',
    'login_desc': 'سجل الدخول للمتابعة',
    'register_title': 'إنشاء حساب جديد',
    'register_desc': 'سجل للبدء',
     'Please fill this form to complete login process' : 'يرجى ملء هذا النموذج لإكمال عملية تسجيل الدخول',
     'Please enter a form to continue the register' : 'يرجى إدخال نموذج للمتابعة في التسجيل',
     "Confirm password": "تأكيد كلمة المرور",
     "Confirm Password": "تأكيد كلمة المرور",
     "Create Account" : "انشاء حساب",
     "Enter your email" : "أدخل بريدك الإلكتروني",
     "Enter your password" : "أدخل كلمة المرور الخاصة بك",
     "Don't have an account?" : "ليس لديك حساب؟ ",
     "Already have an account?" : "هل لديك حساب؟ ",
     "Sign Up" : "إنشاء حساب",
     "Log in": "تسجيل الدخول",
     "Enter your name" : "أدخل اسمك",
     "Good Morning" : "صباح الخير",
     "Welcome back John!" : "مرحبًا بعودتك جون!",
     "Bluetooth is Off" : "البلوتوث مغلق",
     "Please turn on Bluetooth to connect to Smart Glove" : "يرجى تشغيل البلوتوث للاتصال بالقفاز الذكي",
     "Retry" : "إعادة المحاولة",
     "Smart Glove Status" : "حالة القفاز الذكي",
     "Disconnected" : "غير متصل",
      "Connected" : "متصل",
     "Connecting": "جارٍ الاتصال",
     "Reconnect" : "إعادة الاتصال",
     "Battery" : "البطارية",
     "Resent Translations" : "الترجمات القديمة",
    // Validation
    'field_required': 'هذا الحقل مطلوب',
    'invalid_email': 'البريد الإلكتروني غير صحيح',
    'password_too_short': 'كلمة المرور يجب أن تكون 6 أحرف على الأقل',
    'passwords_dont_match': 'كلمات المرور غير متطابقة',
     "Tap to start translation" : "اضغط لبدء الترجمة",
     "Start Translation" : "ابدأ الترجمة",
      "Quick Phrases" : "عبارات سريعة",
     "Hello" : "مرحبا",
      "Thank you" : "شكرا لك",
      "Yes" : "نعم",
      "No" : "لا",
      "Help" : "المساعدة",
     "Search here": "ابحث هنا",
     "All" : "الكل",
      "Favorites" : "المفضلة",
     "Today" : "اليوم",
     "This Week" : "هذا الأسبوع",
     "Voice Settings": "إعدادات الصوت",
     "Volume": "الصوت",
     "Speech Rate" : "معدل الكلام",
     "Device" : "الجهاز",
     "Auto-connect" : "الاتصال التلقائي",
    "Vibrate Feedback" : "اهتزاز الاستجابة",
     "App Preference" : "تفضيلات التطبيق",
      "Dark Mode" : "الوضع الداكن",
      "Notifications" : "الإشعارات",
     "Privacy" : "الخصوصية",
     "Manage" : "إدارة",
     "John Doe" : "جون دو",
     "Primary User": "المستخدم الأساسي",
      "Edit Profile" : "تعديل الملف الشخصي",
     "Hours Used" : "الساعات المستخدمة",
     "Gestures" : "الإيماءات",
     "Translations": "الترجمات",
     "Custom Gestures": "الإيماءات المخصصة",
     "Export Data" : "تصدير البيانات",
     "Logout" : "تسجيل الخروج",
     "Language" : "اللغة",
     "Favorite" : "المفضلة",



    // Language
    'language': 'اللغة',
     "Home": "الرئيسية",
     "Profile": "الملف الشخصي",
     "Settings": "الإعدادات",
     "History": "السجل",
     "Translate": "الترجمات",

     ///onboarding
     "onboarding_title_1": "مرحبًا بك في،\nVoice of Silence",
     "onboarding_desc_1": "• قفاز ذكي يحوّل حركات الأصابع إلى حروف وصوت.",

     "onboarding_title_2": "ارتدِ،\nالقفاز الذكي",
     "onboarding_desc_2": "• يكتشف القفاز كل حركة للأصابع باستخدام حساسات مدمجة.",

     "onboarding_title_3": "صوت \nالاشارة",
     "onboarding_desc_3": "• حركة واحدة.\n• حرف واحد.\n• صوت واحد.",


     "Notification": "الإشعارات",

     "Logout" : "تسجيل الخروج",
     "Are you sure you want to logout?" : "هل أنت متأكد أنك تريد تسجيل الخروج؟",
     "Cancel" : "إلغاء",

  },
  };
}