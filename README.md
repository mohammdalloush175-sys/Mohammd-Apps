# تطبيقات ومواقع محمد

[زيارة المنصة](https://mohammd-apps.web.app/apps/)

موقع ثابت يعرض تطبيقات Android ومواقع محمد. ملفات APK تبقى في GitHub Releases للمشاريع المعنية.

## التطوير

الفرع الرئيسي `main`. ملفات العرض في `hosting/apps/`. احتفظ بمجلد `hosting` كاملاً عند النشر لأن صفحة كنستا ومسارات الصداقة والتحديثات موجودة أيضاً في الجذر.

- `/apps/` — قائمة التطبيقات والمواقع
- `/download` و`/update.json` — صفحة تنزيل كنستا وبيانات الإصدار
- `/friend/**` و`/.well-known/assetlinks.json` — روابط الصداقة وAndroid App Links
- `/apps/masarifi-pro/update.json` — بيانات تحديث مصاريفي

## المعاينة والنشر

استخدم Firebase CLI بحساب مخوّل. تأكد أن الهدف `portfolio` يشير إلى `mohammd-apps` فقط. يشغّل GitHub Actions الفحص عند الدفع إلى `main`. لتفعيل المعاينة اضبط متغيّري المستودع `GCP_WORKLOAD_IDENTITY_PROVIDER` و`GCP_SERVICE_ACCOUNT` بعد تقييد هوية Google بالمستودع رقم `1515624710` والفرع `refs/heads/main` وملف العمل `.github/workflows/hosting.yml`. لا تستخدم مفاتيح JSON.

تم ربط المستودع باستخدام Workload Identity Federation والتحقق من المعاينة. التشغيل اليدوي يختبر المعاينة فقط. متغيّر `FIREBASE_LIVE_ENABLED=true` يفعّل النشر التلقائي عند الدفع إلى `main` بعد نجاح الاختبارات. احذف المتغير لإيقاف النشر الحي. قناة `portal-ci` مخصصة للأتمتة حصراً.\n\nلإضافة تطبيق جديد، عدّل صفحة `hosting/apps/index.html` وأضف ملفات صفحة التطبيق وأيقونته ضمن `hosting/apps/`. ارفع الإصدار في GitHub Releases لمستودع التطبيق، وحدّث روابط التنزيل وبيانات الإصدار هنا عند الحاجة. لا تُعدّل إعدادات استضافة كنستا أو بيانات Firebase الخاصة بالتطبيقات.

للمعاينة اليدوية من الطرفية

```sh
firebase hosting:channel:deploy portal-check --only portfolio --project kanasta-7ecdf --expires 7d
```

قارن المعاينة بالموقع الحالي واختبر صفحات التطبيقات وروابط التنزيل وبيانات الإصدارات وروابط الصداقة قبل ترقية النسخة المختبرة إلى الموقع الحي.

```sh
firebase hosting:clone mohammd-apps:portal-check mohammd-apps:live --project kanasta-7ecdf
```

قبل كل نشر تحقق من أن ملفات التحديث لا تعيد المستخدمين إلى إصدار أقدم. يمكن استعادة الإصدار السابق من سجل Firebase Hosting.
