# My Life V3 • Windows aur Vercel

## Windows par shuru karein

1. ZIP par right-click > Extract All. Naya folder D:\MyLife-V3 rakhein. Purana project aur .env.local alag safe rakhein.
2. https://nodejs.org se Node.js 24 install karein. START-WINDOWS.bat double click karein. Pehli dafa internet se packages install honge. Window khuli rakhein.
3. Browser kholne se pehle .env.local mein neeche wali teen Supabase settings zaroor dalein. Guest access band hai. Settings save karke window band karein aur launcher phir se chalayein. Terminal ka Local link kholein, aam tor par http://localhost:3000 .
4. VS Code mein wohi folder kholein jahan package.json hai. Agar pehle se usi folder mein hain to dobara cd na karein. Manual commands alag alag chalti hain.

```powershell
Set-Location D:\MyLife-V3
Test-Path .\package.json
npm.cmd ci
npm.cmd run dev
```

Test-Path ka result True ho. Launcher ya manual commands mein se ek tareeqa use karein. Local server stop karne ke liye Ctrl+C. Code editable hai. Dashboard app/page.tsx, design app/globals.css, forms app/ui.tsx, features app/tools.tsx aur server app/api/[action]/route.ts mein hain.

## Email account aur data

Agar launcher nahi chalaya to .env.example ko copy karke .env.local naam dein. Har line mein = ke baad value dalein. Example file, ZIP, public repo ya screenshot mein secrets na dalein. Pehle share hui keys replace karein. Database password change karein to purani deployment ki settings bhi update karein.

Ek hi Supabase project se yeh teen values lein.

- NEXT_PUBLIC_SUPABASE_URL — Project URL jo https se shuru hota hai.
- NEXT_PUBLIC_SUPABASE_PUBLISHABLE_KEY — Settings > API Keys ki publishable key. Secret ya service_role key yahan bilkul na dalein.
- DATABASE_URL — Connect > Transaction pooler > URI, port 6543. Host aur username bilkul copy karein. [YOUR-PASSWORD] ko brackets samet database password se replace karein. Password ke special characters URL-encode karein, poori URI encode na karein. TLS ke liye agar query pehle se nahi hai to end par ?sslmode=require lagayein. Variable mein underscore hai. Sirf server par rakhein.

Supabase Authentication mein Email provider enable karein. URL Configuration mein Site URL live site rakhein aur Redirect URLs mein ye chaar entries apne domain ke hisaab se add karein.

- http://localhost:3000/
- http://localhost:3000/?reset=1
- https://YOUR-SITE.vercel.app/
- https://YOUR-SITE.vercel.app/?reset=1

Agar port alag ho to local links bhi update karein. Confirmation aur reset ke default email templates mein confirmation link rehne dein. Team se bahar email bhejne ke liye Supabase Authentication mein apna SMTP configure aur sender verify karein. Register > verify email > login > profile save > logout > Forgot password se naya link test karein. Email delivery aur link expiry provider par depend karte hain.

Pehli authenticated request mylife schema mein dashboard_v2 aur counters_v2 banati hai. Database role ko pehli baar schema aur tables create karne ki permission chahiye. Is schema ko Data API mein expose na karein. Purane custom login accounts aur records automatically migrate nahi honge. Agar Supabase Auth mein pehle se account hai to us se sign in karein. Naya profile alag banega.

Agar aapki live site ab bhi https://mylife-opal.vercel.app hai to Site URL https://mylife-opal.vercel.app aur redirects https://mylife-opal.vercel.app/ aur https://mylife-opal.vercel.app/?reset=1 rakhein. Dusra domain hai to usay use karein. Old deployment ya localhost wala link live email mein aaye to Supabase URL Configuration aur email templates check karein.

Optional code login fallback ke liye Supabase Confirm signup aur Reset password ke email templates mein existing link ke neeche <p>Your verification code is {{ .Token }}</p> add karein. Link ya code mein se ek use karein. Email request ke baad usi page par Received an email code? open karein. Password reset ke liye Forgot password se pehle request bhejein. Email mein code aur link dono private hain.

## Connection check

- Terminal mein npm.cmd run check chalayein. Ye .env.local mein configured Supabase Auth settings, database ka SELECT 1 aur AI model list check karta hai. Email send, medical data upload ya AI answer generate nahi karta.
- Vercel Build Logs mein [My Life] CHECK search karein. Build sirf variable names aur format check karta hai. Local .env.local Vercel settings mein dobara deni hoti hai.
- Signed in, but your health records could not load ka matlab Auth ke baad database step fail hua. ENOTFOUND mein Connect se fresh transaction pooler URI copy karein. 28P01 mein password check karein. Auth aur database same project ke hon. Network restrictions bhi check karein.
- Assistant mein sirf tool guide dikhay to adult profile aur AI_API_KEY check karein. HTTP 429 quota ya rate limit ho sakti hai. HTTP 404 mein AI_MODEL override hata kar dobara deploy karein. Key kabhi client variable mein na daalein.
- Appointments confirmed visits ke reminders hain. Hospital booking service nahi hai. Visit summary mein Print se PDF ban sakta hai. Read aloud dabane se screen par records ki awaaz sunai de sakti hai. Private jagah par use karein.

## Services

- GOOGLE_PLACES_API_KEY — Google Cloud mein Places API (New) enable karein. Server key isi API tak restrict karein. Billing aur quota check karein. Pakistan city aur specialty ke liye in-app search login ke baad. Maps link bhi available hai.
- AI_API_KEY — Google AI Studio ki nayi private key. App available text models mein se Flash model khud dhundti hai. Agar model aapke project mein available na ho to AI_MODEL naam ki optional setting mein supported text model ID dalein. Sirf adult fictional educational examples. Sawal aur pichle do chat turns Google ko bheje jate hain. Profile aur health records automatic share nahi hote. Asli patient data mat bhejein.
- OPENFDA_API_KEY — optional. Sign in ke baad Medicine look-up mein US brand ya generic ingredient se search karein. Formula optional hai. Product select karke label dekhein. Compare medicines mein ingredient, strength, form aur route match hote hain. Directory US ki hai, Pakistan ke tamam brands aur saare alternatives nahi milenge. Search pehle 40 products aur comparison pehle 100 candidates tak hai. Match se interchangeability prove nahi hoti. Prescription, dose aur medicine change pharmacist ya doctor se verify karein.

## Vercel

Pehle separate Vercel project mein test karein. Extracted source ko private Git repository mein upload karein, .env.local, .next aur node_modules upload na karein. Vercel mein repo import karein. Root directory woh ho jahan package.json hai. Next.js preset, Node.js 24 aur default build command use karein. Settings > Environment Variables mein har Key aur Value alag paste karein. Value mein sirf value ho, key= ya quotes nahi. Production select karein. Preview ke liye alag test settings rakhein. Save ke baad nayi deployment banayein. Local changes ke baad bhi dev server restart karein.

ENOTFOUND aaye to Supabase ka pooler host aur project status check karein. Login chale magar data save na ho to DATABASE_URL aur Vercel logs check karein. API limit par ruk kar provider quota check karein. npm test type check aur 8 tests chalata hai. npm run build production build banata hai.

## Daily plan

- Edit profile mein birth date, theme, nutrition reference, life stage, food preference aur step length check karein. Gender badalne par default reference badalta hai, isay alag edit kar sakte hain. Allergy field note hai. Food ideas allergy check nahi karte.
- Walk tracker phone HTTPS par permission ke saath page visible rakh kar chalayein. Sensor aur distance estimates hain. Stop karke save hone dein. Manual total purana daily total replace karta hai.
- Medicine schedule mein prescription se timings likhein. Stock aur per-dose units ek hi unit mein rakhein. My schedule mein Taken select karne se stock kam hota hai. Skipped se nahi. Naye prescription ko alag record banayein. Purani quantity edit karne se stock dobara calculate hota hai.
- Meal planner mein check box on karke save karein. My care plans mein daily time select karein. Reminders & voice mein language aur device voice set karke test karein. Spoken alert ke liye page active hona chahiye. Privacy ke liye alert generic hai.
- App band ho to Download calendar (.ics) ko phone calendar mein import karein. Pehle alert test karein. Schedule change par purani calendar copy remove karke dobara import karein. Calendar automatic sync nahi karta.
- Optional background push ke liye npm run alert-keys ek baar private terminal mein chalayein. Chaar output values .env.local aur Vercel mein dalein. VAPID_SUBJECT mein apna mailto address rakhein. Redeploy karein. Authenticated HTTPS par push enable karein. Private scheduler se har minute GET https://YOUR-SITE.vercel.app/api/tick chalayein. Header Authorization ki value Bearer YOUR_CRON_SECRET rakhein. Secret URL mein na dalein. Har minute ki scheduling hosting plan mein supported honi chahiye. Scheduler included nahi hai. Ek account par ek background device. Shared phone par logout se pehle push off karein. Time zone change par profile save karein.

## Scope aur references

Pehle test accounts aur banawati records se verify karein. Real health records ke liye clinical, privacy aur security review baqi hai. Child profile adult caregiver manage kare. Health score, blood tests ya disease diagnosis assume na karein. BMI aur estimated blood volume limited adult reference hain. Reminder delivery guaranteed nahi hai. Zaroori medicines ke liye independent alarm rakhein. Emergency mein local emergency service se rabta karein.

- https://supabase.com/docs/guides/auth/passwords
- https://supabase.com/docs/guides/auth/auth-smtp
- https://supabase.com/docs/guides/database/connecting-to-postgres
- https://developers.google.com/maps/documentation/places/web-service/text-search
- https://ai.google.dev/gemini-api/terms
- https://open.fda.gov/apis/drug/ndc/
- https://open.fda.gov/apis/drug/label/
- https://ods.od.nih.gov/factsheets/list-all/
- https://www.who.int/news-room/fact-sheets/detail/healthy-diet
- https://www.cdc.gov/bmi/adult-calculator/bmi-categories.html
- App mein nutrient, care aur estimate ke saath bhi reference links diye hain.
