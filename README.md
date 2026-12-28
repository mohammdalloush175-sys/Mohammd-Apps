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

استخدم Firebase CLI بحساب مخوّل. تأكد أن الهدف `portfolio` يشير إلى `mohammd-apps` فقط. لا توجد آلية نشر تلقائي عند رفع الكود.

```sh
firebase hosting:channel:deploy portal-check --only portfolio --project kanasta-7ecdf --expires 7d
```

قارن المعاينة بالموقع الحالي واختبر صفحات التطبيقات وروابط التنزيل وبيانات الإصدارات وروابط الصداقة قبل ترقية النسخة المختبرة إلى الموقع الحي.

```sh
firebase hosting:clone mohammd-apps:portal-check mohammd-apps:live --project kanasta-7ecdf
```

قبل كل نشر تحقق من أن ملفات التحديث لا تعيد المستخدمين إلى إصدار أقدم. يمكن استعادة الإصدار السابق من سجل Firebase Hosting.
