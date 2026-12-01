# تحليل نظام NEWDMS

## حدود التحليل

هذا المستند مبني على كود ASP.NET Web Forms وملفات الـ XSD والاستعلامات الموجودة بالمشروع. تعذر الوصول إلى Oracle وقت التحليل بسبب `ORA-12541: no listener`، لذلك أسماء الجداول والإجراءات مؤكدة من الاستدعاءات، لكن العلاقات والـ constraints وأنواع الأعمدة لا تعتبر DDL نهائيًا. لاستخراج الـ Schema الحقيقي شغّل `database_schema_export.sql` بحساب مالك الـ schema.

## ملخص البزنس

النظام هو نظام إدارة عيادات أسنان متعدد الفروع. دورة العمل الأساسية تبدأ بإنشاء ملف المريض، ثم حجز الموعد وتأكيد حضوره، ثم عمل الطبيب لخطة العلاج والخدمات وطلبات المعمل، وبعدها إصدار الفواتير والتحصيل، وأخيرًا التقارير المالية والإدارية.

```text
Patient registration
        |
        v
Appointment / call center ----> SMS and follow-up
        |
        v
Reception check-in and patient file
        |
        v
Doctor consultation -> treatment plan -> rendered services -> lab request
        |                                                    |
        +-------------------------+--------------------------+
                                  v
                         Billing / insurance
                                  |
                                  v
                    Collection / advance account
                                  |
                                  v
                  Accounting and management reports
```

## الوحدات والشاشات

### تسجيل الدخول والصلاحيات

- `Login.aspx`: دخول الموظفين وتكوين بيانات الـ session مثل الموظف والفرع.
- `AccessDeny.aspx`: منع الدخول عند عدم وجود صلاحية.
- `Admin/Security/UsersPage.aspx`: إدارة المستخدمين.
- `Admin/Security/GroupsPage.aspx`: مجموعات المستخدمين.
- `Admin/Security/AddScreens.aspx`: تعريف الشاشات داخل نظام الصلاحيات.
- `Admin/Security/AuthorityPage.aspx`: ربط المجموعات أو الموظفين بصلاحيات الشاشات.
- `Admin/Security/Profile.aspx`: ملف المستخدم.

التحكم في الوصول يعتمد على المستخدم، المجموعة، الشاشة والفرع، مع حفظ هوية المستخدم في Session لاستخدامها في حقول الإنشاء والتعديل.

### الاستقبال وملف المريض والمواعيد

- `Appointment/PatientFile.aspx` و`PatientFileClick.aspx`: إنشاء وتعديل ملف المريض، بيانات الاتصال، الرقم المدني، الجنسية، الجنس، الحالة الاجتماعية، مصدر التعرف على العيادة، والعنوان والتاريخ الطبي.
- `Appointment/Registration.aspx`: تسجيل وصول المرضى ومتابعة قائمة الاستقبال.
- `Appointment/AddAppointment.aspx`: حجز موعد لطبيب مع التاريخ والمدة وطبيعة الموعد وطريقة التسجيل.
- `Appointment/EditAppointments.aspx`: تعديل الموعد أو حالته أو سبب الإلغاء.
- `Appointment/QuickAppt.aspx`: حجز سريع.
- `Appointment/QuickSearch.aspx`: بحث سريع عن المرضى.
- `Appointment/ApptDatePicker.aspx`: عرض الأوقات المتاحة.
- `Appointment/Call_staff.aspx`: متابعة المكالمات المرتبطة بالمواعيد.
- `Appointment/SMS.aspx` و`SMSCustom.aspx`: رسائل المواعيد ورسائل مخصصة.
- `Appointment/transferPatientB.aspx`: نقل المريض أو معاملته بين الفروع.
- `Appointment/UploadDocTable.aspx`: رفع مستندات الهوية والتأمين والجراحة وملفات إضافية.
- `Patient_Tablet_register.aspx` و`Patient_Tablet_Confirm.aspx`: تسجيل المريض ذاتيًا من جهاز لوحي ثم مراجعة واعتماد التسجيل.
- `FreeOpenFile.aspx`: حالات فتح الملف المجاني.

قواعد ملحوظة من الكود: منع أو كشف تكرار الرقم المدني والموبايل، التحقق من المريض الجديد/القديم، التحقق من تعارض الموعد، دعم أنواع مرضى ومصادر حجز متعددة، وتسجيل سبب الإلغاء وحالة المكالمة.

### الكول سنتر

شاشات `CallCenter/C_*` هي نسخ موجهة لموظف الكول سنتر من إنشاء ملف المريض والبحث والحجز السريع وإضافة/تعديل الموعد. تحفظ طريقة التسجيل وتفاصيل المكالمة، وبالتالي يمكن فصل حجوزات الكول سنتر عن حجوزات الاستقبال في التقارير.

### الطبيب والعلاج

- `Doctors/DoctorsAppointment.aspx`: قائمة مواعيد الطبيب والدخول إلى حالة المريض.
- `Doctors/Consultation_Popup.aspx`: بيانات الاستشارة والفحص.
- `Doctors/TreatmentPlan.aspx`: خطة العلاج المقترحة للمريض.
- `Doctors/TreatmentList.aspx` و`choosetreat.aspx`: اختيار بنود العلاج.
- `Doctors/TServiceRendered.aspx`: تسجيل الخدمات التي تم تنفيذها فعليًا.
- `Doctors/AddFavTreatment.aspx`: العلاجات المفضلة للطبيب لتسريع الإدخال.
- `Doctors/DoctorLabRequest.aspx`: طلب عمل من المعمل ومتابعة حالته.
- `Doctors/declarations.aspx`: إقرارات المريض الطبية أو العلاجية والتوقيعات.
- `Doctors/Techevaluation.aspx`: تقييم الفني أو عمل المعمل.
- `Doctors/CommissionForEveryDr.aspx`: عمولات الطبيب.
- `Doctors/UserNameForComm.aspx`: اختيار أو تحديد الطبيب المستخدم في حساب العمولة.

الفرق البزنس المهم هو أن خطة العلاج تمثل المقترح، بينما الخدمة المنفذة هي التي تدخل في الفوترة والاستحقاق والعمولة.

### الفواتير والتحصيل

- `Billing/CashierPage.aspx`: الشاشة المركزية للكاشير؛ تعرض الفواتير والمدفوع وغير المدفوع والمستقبلي، وتنفذ التحصيل.
- `Billing/PayBills.aspx`: سداد الفواتير.
- `Billing/DiscountBill.aspx`: تطبيق الخصم وفق الصلاحيات.
- `Billing/InsuranceBill.aspx`: فوترة مريض التأمين.
- `Billing/insuranceCompanyCashier.aspx`: حسابات وتحصيل شركات التأمين.
- `Billing/InsuranceCompanies_popup.aspx`: اختيار شركة التأمين.
- `Billing/Advance_cashier.aspx`: إنشاء أو استخدام رصيد مقدم للمريض.
- `Billing/Recharges_cashire.aspx`: شحن أو إعادة شحن الرصيد.
- `Billing/Funder_cashier.aspx`: معاملات جهة ممولة.
- `Billing/gamayaCard.aspx`: بطاقة أو برنامج جمعية.
- `Billing/QuickSearchUnpaid.aspx`: بحث سريع عن المبالغ غير المسددة.

الحساب المقدم يحتفظ برصيد للمريض، وكل حركة عليه يفترض أن تسجل في سجل حركات مستقل. توجد أيضًا فواتير علاج، معمل، تأمين وإعادة شحن، ولكل نوع تقارير طباعة وتاريخ سداد.

### المعمل

- `Lab/LabRequestsDoctots.aspx`: طلبات الأطباء المرسلة للمعمل.
- `Lab/PhotoLab.aspx`: صور الحالة أو العمل المعملي.
- `Lab/PrintReadyTryFilter.aspx`: الأعمال الجاهزة للتجربة أو التسليم والطباعة.
- `Lab/LabModel.aspx`: الصفحة الرئيسية لوحدة المعمل.
- `Accounting/FinishLab.aspx`: اعتماد انتهاء العمل أو تسويته محاسبيًا.

### الحسابات والإدارة المالية

- `Accounting/A_Service_Rendered.aspx`: مراجعة الخدمات المنفذة.
- `Accounting/Bill_control.aspx`: رقابة الفواتير وتعديلاتها.
- `Accounting/fixAdvance.aspx`: معالجة أو تسوية الحسابات المقدمة.
- `Accounting/FinishLab.aspx`: إقفال أعمال المعمل.
- `Manager/M_Bill_control.aspx`: رقابة فواتير على مستوى المدير.
- `Manager/ResetAdvancePatien.aspx`: تسوية رصيد مقدم مع تسجيل الرصيد قبل وبعد الحركة.

التقارير تشمل المبيعات، المتحصلات، دخل الطبيب، عمولات الأطباء، تكاليف الأطباء، التأمين المستحق، الملفات المجانية، وتاريخ فواتير المريض.

### الإعدادات والبيانات المرجعية

- `Admin/BranchScr.aspx`: الفروع.
- `Admin/DeviceScr.aspx`: الأجهزة المستخدمة أو المحجوزة مع الموعد.
- `Admin/TreatmentsCategories.aspx`: تصنيفات العلاج.
- `Admin/Treatments.aspx`: تعريف العلاجات والأسعار أو الأكواد.
- `Admin/InsuranceCompany.aspx`: شركات التأمين.
- `Admin/InsurCategories.aspx`: فئات التأمين.
- `Admin/InsuranceProcedures.aspx` و`PriceProcedure.aspx` و`Treatmentspopup.aspx`: ربط إجراءات التأمين بالعلاجات وأسعارها.
- `Admin/OffersIns.aspx`: عروض التأمين.
- `Admin/LabOperation.aspx`: عمليات المعمل.
- `Admin/LabTechnician.aspx`: فنيّو المعمل.
- `Manager/DoctorSchedule.aspx` و`ModifyS_chedule.aspx`: جداول الأطباء وتعديلها.

## أهم كيانات قاعدة البيانات المؤكدة من الكود

| الكيان | الغرض |
|---|---|
| `PATIENT_FILE` | الملف الرئيسي للمريض والبيانات الطبية والديموغرافية |
| `APPOINTMENT` | الموعد والطبيب والفرع والحالة والمدة ومصدر التسجيل |
| `PATIENT_FILE_DOCUMENTS` | مستندات المريض المرفوعة |
| `PATIENT_FILE_TABLET` | طلبات التسجيل الواردة من الجهاز اللوحي |
| `PATIENT_ADVANCE_ACCOUNT` | حساب الرصيد المقدم للمريض |
| `ACCOUNT_INFO` | سجل حركات الرصيد قبل وبعد كل معاملة |
| `INSURANCE_PROCEDURE` | إجراءات أو تغطيات التأمين |
| `INSURANCE_PROCEDURE_PRICES` | أسعار وربط إجراءات التأمين بالعلاج |

كما توجد كيانات للعلاج والخطط والخدمات والفواتير والمدفوعات والمعمل والفروع والموظفين والصلاحيات، لكن أسماءها وعلاقاتها النهائية يجب أخذها من تصدير Oracle الفعلي.

## تقارير النظام

- ملفات جديدة، مرضى جدد، ملفات جديدة مع موعد، وإحصائيات المرضى.
- مواعيد الأطباء وجداولهم وتاريخ المريض.
- المبيعات القديمة والجديدة والمبالغ المحصلة.
- دخل وعمولة وتكلفة الطبيب.
- فواتير العلاج والمعمل والتأمين وإعادة الشحن والرصيد المقدم.
- تاريخ الفواتير المدفوعة وغير المدفوعة للمريض.
- أعياد ميلاد المرضى وحالات التقويم.

## ملاحظات تقنية ومخاطر بزنس

1. يوجد SQL مبني بدمج النصوص في عدة شاشات، بما فيها بيانات المرضى والمواعيد؛ يجب تحويله إلى bind parameters لتجنب SQL injection وأخطاء علامات الاقتباس.
2. منطق البزنس موزع بين code-behind وStored Procedures؛ لا يمكن توثيق القواعد المالية والحالات بالكامل قبل تصدير كود الإجراءات من Oracle.
3. كثير من الحالات مخزنة كقيم نصية أو رقمية (`STATUS`, `CALL_STATUS`, `REGISTERED_WAY`)؛ يلزم قاموس بيانات يوضح معنى كل قيمة.
4. حقول التدقيق موجودة بصورة متكررة مثل `CREATED_BY`, `CREATED_DATE`, `UPDATED_BY`, `UPDATED_DATE` ويجب الحفاظ عليها عند أي إعادة بناء.
5. النظام متعدد الفروع، لذا `BRANCH_NO` جزء أساسي في العزل والتقارير والصلاحيات.

## المطلوب لإكمال Reverse Engineering بدقة 100%

1. تشغيل `database_schema_export.sql` على Oracle وإضافة الملف الناتج `NEWDMS_SCHEMA_DDL.sql` للمشروع.
2. استخراج بيانات lookup فقط للحالات والأنواع بدون بيانات مرضى.
3. مقارنة الـ Stored Procedures مع استدعاءاتها في الشاشات.
4. بناء ERD من المفاتيح الأساسية والخارجية الفعلية، ثم توثيق دورة كل نوع فاتورة وحالات الموعد.

