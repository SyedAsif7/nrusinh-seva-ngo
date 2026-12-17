// ============================================================================
// Nrusinh Seva Pratishthan Parbhani — Shared Supabase & CMS Configuration
// ============================================================================
// SETUP INSTRUCTIONS:
// 1. Create a free project at https://supabase.com
// 2. Run supabase-schema.sql in the Supabase SQL Editor
// 3. Go to Project Settings -> API and paste your Project URL and anon public key below
// 4. Go to Authentication -> Users -> Add User to create your Admin login
// 5. Ensure Row Level Security (RLS) is enabled (included in supabase-schema.sql)
//    so anyone can READ public data, while only authenticated admins can WRITE.
// ============================================================================

const SUPABASE_URL = 'https://ybkxbztqvvojisncvrvy.supabase.co';
const SUPABASE_ANON_KEY = 'sb_publishable_DfwSY43nM7c8BJd_-ZUUWg__x4uG_OD';
const STORAGE_BUCKET = 'ngo-media';

function isSupabaseConfigured() {
  return (
    SUPABASE_URL &&
    SUPABASE_ANON_KEY &&
    !SUPABASE_URL.includes('YOUR_SUPABASE_URL') &&
    !SUPABASE_ANON_KEY.includes('YOUR_SUPABASE_ANON_KEY')
  );
}

function initSupabase() {
  if (!isSupabaseConfigured() || typeof window.supabase === 'undefined') {
    return null;
  }
  return window.supabase.createClient(SUPABASE_URL, SUPABASE_ANON_KEY);
}

// Graceful fallback data used when Supabase is not yet configured or offline
const DEFAULT_CMS_DATA = {
  settings: {
    logo_url: './image_54cec4.jpg',
    tagline_en: 'Empowering Lives Through Skills, Self-Reliance, and Sustainable Livelihoods.',
    tagline_mr: 'कौशल्य, स्वावलंबन आणि शाश्वत उपजीविकेद्वारे जीवन सक्षम करणे.',
    phone: '+91 9673330044',
    email: 'krishnapaul1770@gmail.com',
    address: 'At Kakde Nagar, Parbhani, Maharashtra – 431401',
    reg_no: 'Parbhani/0000068/2025',
    reg_date: '28 February 2025',
    pan_no: 'AAFTN0487P',
    darpan_id: 'MH/2025/0856473',
    cert_12a: '',
    cert_80g: '',
    cert_csr1: '',
    bank_account_name: 'Nrusinh Seva Pratishthan Parbhani',
    bank_name: '[Bank Name Placeholder]',
    bank_account_no: '[Account Number Placeholder]',
    bank_ifsc: '[IFSC Code Placeholder]',
    upi_id: '[upi-id@bank Placeholder]',
    qr_url: ''
  },
  hero_slides: [
    {
      id: 1,
      sort_order: 1,
      is_active: true,
      image_url: './images/hero-1.jpg',
      fallback_url: 'https://images.unsplash.com/photo-1594608661623-aa0bd3a69d98?auto=format&fit=crop&w=1800&q=80',
      badge_en: 'Women Skill Enhancement',
      badge_mr: 'महिला कौशल्य विकास',
      title_en: 'Empowering Rural Women for Self-Reliance',
      title_mr: 'ग्रामीण महिलांना स्वावलंबनासाठी सक्षम करणे',
      subtitle_en: 'Equipping women across Parbhani with tailoring, garment construction, handicrafts, and Self-Help Group (SHG) micro-entrepreneurship.',
      subtitle_mr: 'परभणीतील महिलांना शिवणकाम, वस्त्रनिर्मिती, हस्तकला आणि बचत गट (SHG) सूक्ष्म-उद्योजकतेचे प्रशिक्षण.'
    },
    {
      id: 2,
      sort_order: 2,
      is_active: true,
      image_url: './images/hero-2.jpg',
      fallback_url: 'https://images.unsplash.com/photo-1509062522246-3755977927d7?auto=format&fit=crop&w=1800&q=80',
      badge_en: 'Digital Literacy & Youth Skilling',
      badge_mr: 'डिजिटल साक्षरता व युवा कौशल्य',
      title_en: 'Bridging the Digital Divide in Parbhani',
      title_mr: 'परभणीतील डिजिटल दरी दूर करणे',
      subtitle_en: "Rural girls' computer labs, digital financial literacy, and MPSC/UPSC & defense pre-recruitment guidance for ambitious youth.",
      subtitle_mr: 'ग्रामीण मुलींसाठी संगणक प्रयोगशाळा, डिजिटल आर्थिक साक्षरता आणि MPSC/UPSC व संरक्षण भरती मार्गदर्शन.'
    },
    {
      id: 3,
      sort_order: 3,
      is_active: true,
      image_url: './images/hero-3.jpg',
      fallback_url: 'https://images.unsplash.com/photo-1500937386664-56d1dfef3854?auto=format&fit=crop&w=1800&q=80',
      badge_en: 'Sustainable Agriculture & Health',
      badge_mr: 'शाश्वत शेती व सामुदायिक आरोग्य',
      title_en: 'Building Stronger, Greener Rural Communities',
      title_mr: 'सशक्त आणि हरित ग्रामीण समाज घडवणे',
      subtitle_en: 'Promoting organic farming, Jal Shivar water conservation, Vriksharopan tree plantation, and accessible rural medical camps.',
      subtitle_mr: 'सेंद्रिय शेती, जल शिवार जलसंधारण, वृक्षारोपण मोहीम आणि ग्रामीण आरोग्य तपासणी शिबिरे.'
    }
  ],
  reach_metrics: [
    { id: 1, sort_order: 1, target_value: 1000, suffix: '+', label_en: 'Total Beneficiaries', label_mr: 'एकूण लाभार्थी' },
    { id: 2, sort_order: 2, target_value: 52, suffix: '', label_en: 'Villages Covered', label_mr: 'गावांमध्ये पोहोच' },
    { id: 3, sort_order: 3, target_value: 500, suffix: '+', label_en: 'Women Empowered', label_mr: 'सक्षम महिला' },
    { id: 4, sort_order: 4, target_value: 200, suffix: '+', label_en: 'Children Supported in Education', label_mr: 'शिक्षण सहाय्यित मुले' },
    { id: 5, sort_order: 5, target_value: 350, suffix: '+', label_en: 'Volunteers', label_mr: 'स्वयंसेवक' },
    { id: 6, sort_order: 6, target_value: 42, suffix: '+', label_en: 'Projects Executed', label_mr: 'पूर्ण प्रकल्प' },
    { id: 7, sort_order: 7, target_value: 15, suffix: '', label_en: 'Schools Supported', label_mr: 'सहाय्यित शाळा' },
    { id: 8, sort_order: 8, target_value: 10, suffix: '', label_en: 'Computers for Girls', label_mr: 'मुलींसाठी संगणक' },
    { id: 9, sort_order: 9, target_value: 5, suffix: '+', label_en: 'Health & Hygiene Initiatives', label_mr: 'आरोग्य व स्वच्छता उपक्रम' }
  ]
};
