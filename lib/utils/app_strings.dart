enum AppLanguage { english, tamil, hindi }

class AppStrings {
  static const Map<String, Map<AppLanguage, String>> _localizedValues = {
    // Dashboard Components
    'daily_expenser': {
      AppLanguage.english: 'Daily Expenser',
      AppLanguage.tamil: 'தினசரி செலவழிக்கப்பவர்',
      AppLanguage.hindi: 'दैनिक व्ययकर्ता',
    },
    'dashboard': {
      AppLanguage.english: 'Dashboard',
      AppLanguage.tamil: 'முகப்புப்பலகை',
      AppLanguage.hindi: 'डैशबोर्ड',
    },
    'total_income': {
      AppLanguage.english: 'Total Income',
      AppLanguage.tamil: 'மொத்த வருமானம்',
      AppLanguage.hindi: 'कुल आय',
    },
    'total_expenses': {
      AppLanguage.english: 'Total Expenses',
      AppLanguage.tamil: 'மொத்த செலவுகள்',
      AppLanguage.hindi: 'कुल खर्च',
    },
    'budget_forecast': {
      AppLanguage.english: 'Budget Forecast',
      AppLanguage.tamil: 'பட்ஜெட் நிலவரம்',
      AppLanguage.hindi: 'बजट स्थिति',
    },
    'recent_transactions': {
      AppLanguage.english: 'Recent Transactions',
      AppLanguage.tamil: 'சமீபத்திய பரிவர்த்தனைகள்',
      AppLanguage.hindi: 'हाल के लेनदेन',
    },
    'no_transactions_yet': {
      AppLanguage.english: 'No transactions yet.',
      AppLanguage.tamil: 'பரிவர்த்தனைகள் ஏதுமில்லை.',
      AppLanguage.hindi: 'अभी तक कोई लेनदेन नहीं।',
    },
    'no_data': {
      AppLanguage.english: 'No data.',
      AppLanguage.tamil: 'தரவு இல்லை.',
      AppLanguage.hindi: 'कोई डेटा नहीं।',
    },
    'monthly_accumulation': {
      AppLanguage.english: 'Monthly Accumulation',
      AppLanguage.tamil: 'மாதாந்திர குவிப்பு',
      AppLanguage.hindi: 'मासिक संचय',
    },
    'yearly_accumulation': {
      AppLanguage.english: 'Yearly Accumulation',
      AppLanguage.tamil: 'ஆண்டு குவிப்பு',
      AppLanguage.hindi: 'वार्षिक संचय',
    },
    'total_accumulated_timeline': {
      AppLanguage.english: 'Total Accumulated Timeline',
      AppLanguage.tamil: 'மொத்தக் குவிப்பு காலக்கோடு',
      AppLanguage.hindi: 'कुल संचित ट्रेंडीन',
    },

    // Budget Limits & Alerts
    'limit_amount': {
      AppLanguage.english: 'Limit Amount',
      AppLanguage.tamil: 'வரம்பு தொகை',
      AppLanguage.hindi: 'सीमा राशि',
    },
    'set_limit_for': {
      AppLanguage.english: 'Set Limit for',
      AppLanguage.tamil: 'வரம்பு அமைக்கவும்:',
      AppLanguage.hindi: 'सीमा सेट करें:',
    },
    'limit_exceeded': {
      AppLanguage.english: 'Limit Exceeded!',
      AppLanguage.tamil: 'வரம்பு மீறப்பட்டது!',
      AppLanguage.hindi: 'सीमा पार हो गई!',
    },
    'high_burn_rate': {
      AppLanguage.english: 'High Burn Rate',
      AppLanguage.tamil: 'அதிக செலவீனம்',
      AppLanguage.hindi: 'अधिक खर्च',
    },
    'on_track': {
      AppLanguage.english: 'On Track',
      AppLanguage.tamil: 'சரியான பாதையில்',
      AppLanguage.hindi: 'सही रास्ते पर',
    },

    // Filter Modes
    'daily': {
      AppLanguage.english: 'Daily',
      AppLanguage.tamil: 'தினமும்',
      AppLanguage.hindi: 'दैनिक',
    },
    'monthly': {
      AppLanguage.english: 'Monthly',
      AppLanguage.tamil: 'மாதாந்திர',
      AppLanguage.hindi: 'मासिक',
    },
    'yearly': {
      AppLanguage.english: 'Yearly',
      AppLanguage.tamil: 'ஆண்டு',
      AppLanguage.hindi: 'वार्षिक',
    },

    // Categories
    'All': {
      AppLanguage.english: 'All',
      AppLanguage.tamil: 'அனைத்தும்',
      AppLanguage.hindi: 'सभी',
    },
    'Food': {
      AppLanguage.english: 'Food',
      AppLanguage.tamil: 'உணவு',
      AppLanguage.hindi: 'भोजन',
    },
    'Snacks': {
      AppLanguage.english: 'Snacks',
      AppLanguage.tamil: 'சிற்றுண்டி',
      AppLanguage.hindi: 'नाश्ता',
    },
    'Transport': {
      AppLanguage.english: 'Transport',
      AppLanguage.tamil: 'போக்குவரத்து',
      AppLanguage.hindi: 'यातायात',
    },
    'Outing': {
      AppLanguage.english: 'Outing',
      AppLanguage.tamil: 'வெளியேறுதல்',
      AppLanguage.hindi: 'घूमना',
    },
    'Shopping': {
      AppLanguage.english: 'Shopping',
      AppLanguage.tamil: 'ஷாப்பிங்',
      AppLanguage.hindi: 'खरीदारी',
    },
    'Housing': {
      AppLanguage.english: 'Housing',
      AppLanguage.tamil: 'வீடு',
      AppLanguage.hindi: 'आवास',
    },
    'Utilities': {
      AppLanguage.english: 'Utilities',
      AppLanguage.tamil: 'பயன்பாடுகள்',
      AppLanguage.hindi: 'उपयोगिताएँ',
    },
    'Salary': {
      AppLanguage.english: 'Salary',
      AppLanguage.tamil: 'சம்பளம்',
      AppLanguage.hindi: 'वेतन',
    },
    'Income': {
      AppLanguage.english: 'Income',
      AppLanguage.tamil: 'வருமானம்',
      AppLanguage.hindi: 'आय',
    },
    'Expense': {
      AppLanguage.english: 'Expense',
      AppLanguage.tamil: 'செலவு',
      AppLanguage.hindi: 'खर्च',
    },

    // Actions & Buttons
    'save': {
      AppLanguage.english: 'Save',
      AppLanguage.tamil: 'சேமி',
      AppLanguage.hindi: 'सहेजें',
    },
    'cancel': {
      AppLanguage.english: 'Cancel',
      AppLanguage.tamil: 'ரத்துசெய்',
      AppLanguage.hindi: 'रद्द करें',
    },
    'add_transaction': {
      AppLanguage.english: 'Add Transaction',
      AppLanguage.tamil: 'பரிவர்த்தனை சேர்',
      AppLanguage.hindi: 'लेनदेन जोड़ें',
    },
    'edit_transaction': {
      AppLanguage.english: 'Edit Transaction',
      AppLanguage.tamil: 'பரிவர்த்தனை திருத்து',
      AppLanguage.hindi: 'लेनदेन संपादित करें',
    },
    
    // Form Inputs
    'amount': {
      AppLanguage.english: 'Amount',
      AppLanguage.tamil: 'தொகை',
      AppLanguage.hindi: 'राशि',
    },
    'description': {
      AppLanguage.english: 'Description',
      AppLanguage.tamil: 'விளக்கம்',
      AppLanguage.hindi: 'विवरण',
    },
    'category': {
      AppLanguage.english: 'Category',
      AppLanguage.tamil: 'வகை',
      AppLanguage.hindi: 'श्रेणी',
    },
    'select_date': {
      AppLanguage.english: 'Select Date',
      AppLanguage.tamil: 'தேதியைத் தேர்ந்தெடுக்கவும்',
      AppLanguage.hindi: 'तारीख चुनें',
    },

    'save_transaction': {
      AppLanguage.english: 'Save Transaction',
      AppLanguage.tamil: 'பரிவர்த்தனையை சேமி',
      AppLanguage.hindi: 'लेनदेन सहेजें',
    },
    'choose_date': {
      AppLanguage.english: 'Choose Date',
      AppLanguage.tamil: 'தேதியைத் தேர்ந்தெடு',
      AppLanguage.hindi: 'तारीख चुनें',
    },
    'user_settings': {
      AppLanguage.english: 'User Settings',
      AppLanguage.tamil: 'பயனர் அமைப்புகள்',
      AppLanguage.hindi: 'उपयोगकर्ता सेटिंग्स',
    },
    'dark_mode': {
      AppLanguage.english: 'Dark Mode',
      AppLanguage.tamil: 'இருண்ட பயன்முறை',
      AppLanguage.hindi: 'डार्क मोड',
    },
    'font_size': {
      AppLanguage.english: 'Font Size',
      AppLanguage.tamil: 'எழுத்துரு அளவு',
      AppLanguage.hindi: 'फ़ॉन्ट आकार',
    },
    'language': {
      AppLanguage.english: 'Language',
      AppLanguage.tamil: 'மொழி',
      AppLanguage.hindi: 'भाषा',
    },
    'small_font': {
      AppLanguage.english: 'Small Font',
      AppLanguage.tamil: 'சிறிய எழுத்துரு',
      AppLanguage.hindi: 'छोटा फ़ॉन्ट',
    },
    'medium_font': {
      AppLanguage.english: 'Medium Font',
      AppLanguage.tamil: 'நடுத்தர எழுத்துரு',
      AppLanguage.hindi: 'मध्यम फ़ॉन्ट',
    },
    'large_font': {
      AppLanguage.english: 'Large Font',
      AppLanguage.tamil: 'பெரிய எழுத்துரு',
      AppLanguage.hindi: 'बड़ा फ़ॉन्ट',
    },

    'edit': {
      AppLanguage.english: 'Edit',
      AppLanguage.tamil: 'திருத்து',
      AppLanguage.hindi: 'संपादित करें',
    },
    'delete': {
      AppLanguage.english: 'Delete',
      AppLanguage.tamil: 'அழி',
      AppLanguage.hindi: 'हटाएं',
    },
  };

  static String get(AppLanguage lang, String key) {
    if (!_localizedValues.containsKey(key)) {
      return key; // return key as fallback so errors are noticeable graphically
    }
    return _localizedValues[key]![lang] ?? key;
  }
}
