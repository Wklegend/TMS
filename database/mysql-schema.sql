-- مكتب وليد (TMS) — قاعدة بيانات MySQL 8 مطابقة لملف Google Sheets
-- مولَّد من تعريف واحد (dbgen/schema.py) مع سكربت الشيت وقاموس البيانات، فتبقى الثلاثة متطابقة.
-- التسمية: snake_case، جداول بصيغة الجمع، مفتاح أساسي id، مفاتيح أجنبية *_id، أعمدة تدقيق created_at/updated_at، جداول مرجعية lk_*.
SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

CREATE TABLE `lk_task_status` (
  `code` VARCHAR(20) NOT NULL COMMENT 'الرمز',
  `name_ar` VARCHAR(120) NOT NULL COMMENT 'الاسم بالعربية',
  `name_en` VARCHAR(120) NOT NULL COMMENT 'الاسم بالإنجليزية',
  `sort_order` SMALLINT NULL COMMENT 'الترتيب',
  PRIMARY KEY (`code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='حالات المهام والتكليفات';

INSERT INTO `lk_task_status` (`code`,`name_ar`,`name_en`,`sort_order`) VALUES ('todo','لم تبدأ','Not started',1), ('doing','قيد التنفيذ','In progress',2), ('hold','متوقفة','On hold',3), ('done','مكتملة','Completed',4), ('cancel','ملغاة','Cancelled',5);

CREATE TABLE `lk_priority` (
  `code` VARCHAR(20) NOT NULL COMMENT 'الرمز',
  `name_ar` VARCHAR(120) NOT NULL COMMENT 'الاسم بالعربية',
  `name_en` VARCHAR(120) NOT NULL COMMENT 'الاسم بالإنجليزية',
  `sort_order` SMALLINT NULL COMMENT 'الترتيب',
  PRIMARY KEY (`code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='الأولويات';

INSERT INTO `lk_priority` (`code`,`name_ar`,`name_en`,`sort_order`) VALUES ('p1','حرجة','Critical',1), ('p2','عالية','High',2), ('p3','متوسطة','Medium',3), ('p4','منخفضة','Low',4);

CREATE TABLE `lk_project_status` (
  `code` VARCHAR(20) NOT NULL COMMENT 'الرمز',
  `name_ar` VARCHAR(120) NOT NULL COMMENT 'الاسم بالعربية',
  `name_en` VARCHAR(120) NOT NULL COMMENT 'الاسم بالإنجليزية',
  `sort_order` SMALLINT NULL COMMENT 'الترتيب',
  PRIMARY KEY (`code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='حالات المشاريع';

INSERT INTO `lk_project_status` (`code`,`name_ar`,`name_en`,`sort_order`) VALUES ('planned','مخطط','Planned',1), ('active','نشط','Active',2), ('hold','متوقف','On hold',3), ('done','مكتمل','Completed',4), ('cancel','ملغى','Cancelled',5);

CREATE TABLE `lk_course_status` (
  `code` VARCHAR(20) NOT NULL COMMENT 'الرمز',
  `name_ar` VARCHAR(120) NOT NULL COMMENT 'الاسم بالعربية',
  `name_en` VARCHAR(120) NOT NULL COMMENT 'الاسم بالإنجليزية',
  `sort_order` SMALLINT NULL COMMENT 'الترتيب',
  PRIMARY KEY (`code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='حالات الدورات';

INSERT INTO `lk_course_status` (`code`,`name_ar`,`name_en`,`sort_order`) VALUES ('planned','مخطط لها','Planned',1), ('open','التسجيل مفتوح','Registration open',2), ('running','قيد التنفيذ','Running',3), ('done','منفذة','Delivered',4), ('cancel','ملغاة','Cancelled',5);

CREATE TABLE `lk_idea_stage` (
  `code` VARCHAR(20) NOT NULL COMMENT 'الرمز',
  `name_ar` VARCHAR(120) NOT NULL COMMENT 'الاسم بالعربية',
  `name_en` VARCHAR(120) NOT NULL COMMENT 'الاسم بالإنجليزية',
  `sort_order` SMALLINT NULL COMMENT 'الترتيب',
  PRIMARY KEY (`code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='مراحل الأفكار';

INSERT INTO `lk_idea_stage` (`code`,`name_ar`,`name_en`,`sort_order`) VALUES ('new','جديدة','New',1), ('review','قيد الدراسة','Under review',2), ('accepted','مقبولة','Accepted',3), ('pilot','مشروع تجريبي','Pilot project',4), ('rejected','مستبعدة','Rejected',5);

CREATE TABLE `lk_person_kind` (
  `code` VARCHAR(20) NOT NULL COMMENT 'الرمز',
  `name_ar` VARCHAR(120) NOT NULL COMMENT 'الاسم بالعربية',
  `name_en` VARCHAR(120) NOT NULL COMMENT 'الاسم بالإنجليزية',
  `sort_order` SMALLINT NULL COMMENT 'الترتيب',
  PRIMARY KEY (`code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='أنواع الأشخاص';

INSERT INTO `lk_person_kind` (`code`,`name_ar`,`name_en`,`sort_order`) VALUES ('employee','موظف','Employee',1), ('trainer','مدرب','Trainer',2), ('trainee','متدرب','Trainee',3);

CREATE TABLE `lk_dept_status` (
  `code` VARCHAR(20) NOT NULL COMMENT 'الرمز',
  `name_ar` VARCHAR(120) NOT NULL COMMENT 'الاسم بالعربية',
  `name_en` VARCHAR(120) NOT NULL COMMENT 'الاسم بالإنجليزية',
  `sort_order` SMALLINT NULL COMMENT 'الترتيب',
  PRIMARY KEY (`code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='حالة القسم';

INSERT INTO `lk_dept_status` (`code`,`name_ar`,`name_en`,`sort_order`) VALUES ('active','فعال','Active',1), ('inactive','غير فعال','Inactive',2);

CREATE TABLE `lk_partner_kind` (
  `code` VARCHAR(20) NOT NULL COMMENT 'الرمز',
  `name_ar` VARCHAR(120) NOT NULL COMMENT 'الاسم بالعربية',
  `name_en` VARCHAR(120) NOT NULL COMMENT 'الاسم بالإنجليزية',
  `sort_order` SMALLINT NULL COMMENT 'الترتيب',
  PRIMARY KEY (`code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='أنواع جهات دعم واعتماد التدريب';

INSERT INTO `lk_partner_kind` (`code`,`name_ar`,`name_en`,`sort_order`) VALUES ('institute','معهد تدريب','Training institute',1), ('accreditor','جهة اعتماد','Accreditation body',2), ('evaluator','جهة تقويم','Evaluation body',3);

CREATE TABLE `lk_partner_status` (
  `code` VARCHAR(20) NOT NULL COMMENT 'الرمز',
  `name_ar` VARCHAR(120) NOT NULL COMMENT 'الاسم بالعربية',
  `name_en` VARCHAR(120) NOT NULL COMMENT 'الاسم بالإنجليزية',
  `sort_order` SMALLINT NULL COMMENT 'الترتيب',
  PRIMARY KEY (`code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='حالة الجهة';

INSERT INTO `lk_partner_status` (`code`,`name_ar`,`name_en`,`sort_order`) VALUES ('active','نشطة','Active',1), ('pending','قيد التعاقد','Pending',2), ('suspended','موقوفة','Suspended',3), ('ended','منتهية','Ended',4);

CREATE TABLE `lk_duty_status` (
  `code` VARCHAR(20) NOT NULL COMMENT 'الرمز',
  `name_ar` VARCHAR(120) NOT NULL COMMENT 'الاسم بالعربية',
  `name_en` VARCHAR(120) NOT NULL COMMENT 'الاسم بالإنجليزية',
  `sort_order` SMALLINT NULL COMMENT 'الترتيب',
  PRIMARY KEY (`code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='التواجد على رأس العمل';

INSERT INTO `lk_duty_status` (`code`,`name_ar`,`name_en`,`sort_order`) VALUES ('on','على رأس العمل','On duty',1), ('off','ليس على رأس العمل','Not on duty',2);

CREATE TABLE `lk_role` (
  `code` VARCHAR(20) NOT NULL COMMENT 'الرمز',
  `name_ar` VARCHAR(120) NOT NULL COMMENT 'الاسم بالعربية',
  `name_en` VARCHAR(120) NOT NULL COMMENT 'الاسم بالإنجليزية',
  `sort_order` SMALLINT NULL COMMENT 'الترتيب',
  PRIMARY KEY (`code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='الأدوار في الهيكل التنظيمي';

INSERT INTO `lk_role` (`code`,`name_ar`,`name_en`,`sort_order`) VALUES ('manager','مدير','Manager',1), ('head','رئيس قسم','Head of department',2), ('employee','موظف','Employee',3);

CREATE TABLE `lk_visibility` (
  `code` VARCHAR(20) NOT NULL COMMENT 'الرمز',
  `name_ar` VARCHAR(120) NOT NULL COMMENT 'الاسم بالعربية',
  `name_en` VARCHAR(120) NOT NULL COMMENT 'الاسم بالإنجليزية',
  `sort_order` SMALLINT NULL COMMENT 'الترتيب',
  PRIMARY KEY (`code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='ظهور المهمة';

INSERT INTO `lk_visibility` (`code`,`name_ar`,`name_en`,`sort_order`) VALUES ('auto','حسب الهيكل التنظيمي','By org structure',1), ('private','شخصية','Personal',2), ('shared','مشتركة مع رئيس القسم','Shared with head',3);

CREATE TABLE `lk_reminder_when` (
  `code` VARCHAR(20) NOT NULL COMMENT 'الرمز',
  `name_ar` VARCHAR(120) NOT NULL COMMENT 'الاسم بالعربية',
  `name_en` VARCHAR(120) NOT NULL COMMENT 'الاسم بالإنجليزية',
  `sort_order` SMALLINT NULL COMMENT 'الترتيب',
  PRIMARY KEY (`code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='توقيت التذكير';

INSERT INTO `lk_reminder_when` (`code`,`name_ar`,`name_en`,`sort_order`) VALUES ('before','قبل الموعد','Before deadline',1), ('on','يوم الموعد','On due date',2), ('after','يوميًا بعد التأخر','Daily when overdue',3);

CREATE TABLE `lk_reminder_unit` (
  `code` VARCHAR(20) NOT NULL COMMENT 'الرمز',
  `name_ar` VARCHAR(120) NOT NULL COMMENT 'الاسم بالعربية',
  `name_en` VARCHAR(120) NOT NULL COMMENT 'الاسم بالإنجليزية',
  `sort_order` SMALLINT NULL COMMENT 'الترتيب',
  PRIMARY KEY (`code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='وحدات التذكير';

INSERT INTO `lk_reminder_unit` (`code`,`name_ar`,`name_en`,`sort_order`) VALUES ('h','ساعة','Hour',1), ('d','يوم','Day',2), ('w','أسبوع','Week',3);

CREATE TABLE `lk_channel` (
  `code` VARCHAR(20) NOT NULL COMMENT 'الرمز',
  `name_ar` VARCHAR(120) NOT NULL COMMENT 'الاسم بالعربية',
  `name_en` VARCHAR(120) NOT NULL COMMENT 'الاسم بالإنجليزية',
  `sort_order` SMALLINT NULL COMMENT 'الترتيب',
  PRIMARY KEY (`code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='قنوات التذكير';

INSERT INTO `lk_channel` (`code`,`name_ar`,`name_en`,`sort_order`) VALUES ('site','داخل الموقع','In app',1), ('email','البريد','Email',2), ('whatsapp','واتساب','WhatsApp',3), ('calendar','التقويم','Calendar',4);

CREATE TABLE `departments` (
  `id` VARCHAR(64) NOT NULL COMMENT 'رمز القسم — المفتاح الأساسي (مثل TT)',
  `name` VARCHAR(190) NOT NULL COMMENT 'رمز القسم (يساوي id) المستخدم في المهام والتقارير',
  `name_ar` VARCHAR(190) NULL COMMENT 'اسم القسم بالعربية',
  `name_en` VARCHAR(190) NULL COMMENT 'اسم القسم بالإنجليزية',
  `head_id` VARCHAR(64) NULL COMMENT 'رئيس القسم',
  `parent_id` VARCHAR(64) NULL COMMENT 'القسم الرئيسي الذي يتبع له (رمزه)',
  `status` VARCHAR(20) NULL COMMENT 'حالة القسم (فارغ = فعال)',
  `icon` VARCHAR(40) NULL COMMENT 'أيقونة القسم (فارغ = تلقائية من الاسم)',
  `description` TEXT NULL COMMENT 'وصف القسم',
  `source` VARCHAR(190) NULL COMMENT 'مصدر السجل',
  `created_at` DATETIME NULL COMMENT 'تاريخ الإنشاء (UTC)',
  `updated_at` DATETIME NULL COMMENT 'تاريخ آخر تعديل (UTC)',
  `extra_json` JSON NULL COMMENT 'حقول إضافية غير مُعرّفة في الأعمدة (للحفاظ على كل البيانات)',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_departments_name` (`name`),
  UNIQUE KEY `uq_departments_name_ar` (`name_ar`),
  UNIQUE KEY `uq_departments_name_en` (`name_en`),
  KEY `ix_departments_head_id` (`head_id`),
  KEY `ix_departments_parent_id` (`parent_id`),
  KEY `ix_departments_status` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='الأقسام والجهات';

CREATE TABLE `people` (
  `id` VARCHAR(64) NOT NULL COMMENT 'المعرّف',
  `code` VARCHAR(20) NULL COMMENT 'الرمز الظاهر (E-1)',
  `full_name` VARCHAR(190) NOT NULL COMMENT 'الاسم',
  `kind` VARCHAR(20) NULL COMMENT 'النوع',
  `role` VARCHAR(20) NULL COMMENT 'الدور في الهيكل',
  `department_id` VARCHAR(64) NULL COMMENT 'القسم',
  `reports_to_id` VARCHAR(64) NULL COMMENT 'يتبع لـ',
  `job_title` VARCHAR(190) NULL COMMENT 'الوظيفة',
  `admin_title` VARCHAR(190) NULL COMMENT 'وظيفة إدارية أخرى',
  `duty_status` VARCHAR(20) NULL COMMENT 'على رأس العمل أم لا',
  `duty_note` VARCHAR(300) NULL COMMENT 'سبب عدم التواجد / حتى تاريخ',
  `cert_folder_url` VARCHAR(1000) NULL COMMENT 'رابط مجلد الشهادات المشترك (Google Drive أو OneDrive)',
  `specialization` VARCHAR(190) NULL COMMENT 'التخصص',
  `email` VARCHAR(190) NULL COMMENT 'البريد الإلكتروني',
  `phone` VARCHAR(40) NULL COMMENT 'الجوال',
  `account_id` VARCHAR(64) NULL COMMENT 'معرّف حساب الدخول المرتبط',
  `perms_json` JSON NULL COMMENT 'ما يُسمح للموظف بتحديثه',
  `notes` TEXT NULL COMMENT 'ملاحظات',
  `source` VARCHAR(190) NULL COMMENT 'مصدر السجل',
  `created_at` DATETIME NULL COMMENT 'تاريخ الإنشاء (UTC)',
  `updated_at` DATETIME NULL COMMENT 'تاريخ آخر تعديل (UTC)',
  `extra_json` JSON NULL COMMENT 'حقول إضافية غير مُعرّفة في الأعمدة (للحفاظ على كل البيانات)',
  PRIMARY KEY (`id`),
  KEY `ix_people_code` (`code`),
  KEY `ix_people_kind` (`kind`),
  KEY `ix_people_role` (`role`),
  KEY `ix_people_department_id` (`department_id`),
  KEY `ix_people_reports_to_id` (`reports_to_id`),
  KEY `ix_people_duty_status` (`duty_status`),
  KEY `ix_people_account_id` (`account_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='الأشخاص (موظفون ومدربون ومتدربون)';

CREATE TABLE `person_subjects` (
  `person_id` VARCHAR(64) NOT NULL COMMENT 'العنصر الأب',
  `seq` SMALLINT NOT NULL COMMENT 'الترتيب',
  `subject` VARCHAR(190) NOT NULL COMMENT 'مادة يستطيع تدريبها',
  PRIMARY KEY (`person_id`,`seq`),
  KEY `ix_person_subjects_person_id` (`person_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='تابع لجدول people';

CREATE TABLE `person_certificates` (
  `person_id` VARCHAR(64) NOT NULL COMMENT 'العنصر الأب',
  `seq` SMALLINT NULL COMMENT 'الترتيب',
  `id` VARCHAR(64) NOT NULL COMMENT 'المعرّف',
  `name` VARCHAR(300) NULL COMMENT 'اسم الشهادة',
  `issuer` VARCHAR(190) NULL COMMENT 'الجهة المانحة',
  `issued_on` DATE NULL COMMENT 'تاريخ الحصول',
  `expires_on` DATE NULL COMMENT 'تاريخ الانتهاء',
  `url` VARCHAR(1000) NULL COMMENT 'رابط الشهادة (Google Drive أو OneDrive)',
  PRIMARY KEY (`id`),
  KEY `ix_person_certificates_person_id` (`person_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='تابع لجدول people';

CREATE TABLE `projects` (
  `id` VARCHAR(64) NOT NULL COMMENT 'المعرّف',
  `code` VARCHAR(20) NULL COMMENT 'الرمز (P-1)',
  `name` VARCHAR(300) NOT NULL COMMENT 'اسم المشروع',
  `goal` TEXT NULL COMMENT 'الهدف',
  `scope` TEXT NULL COMMENT 'النطاق',
  `status` VARCHAR(20) NULL COMMENT 'الحالة',
  `owner_id` VARCHAR(64) NULL COMMENT 'المسؤول',
  `department_id` VARCHAR(64) NULL COMMENT 'القسم',
  `start_date` DATE NULL COMMENT 'تاريخ البدء',
  `due_date` DATE NULL COMMENT 'موعد التسليم',
  `manual_progress` TINYINT NULL COMMENT 'نسبة إنجاز يدوية',
  `from_idea_id` VARCHAR(64) NULL COMMENT 'الفكرة الأصلية',
  `notes` TEXT NULL COMMENT 'ملاحظات',
  `custom_json` JSON NULL COMMENT 'الحقول المخصصة',
  `created_at` DATETIME NULL COMMENT 'تاريخ الإنشاء (UTC)',
  `updated_at` DATETIME NULL COMMENT 'تاريخ آخر تعديل (UTC)',
  `extra_json` JSON NULL COMMENT 'حقول إضافية غير مُعرّفة في الأعمدة (للحفاظ على كل البيانات)',
  PRIMARY KEY (`id`),
  KEY `ix_projects_code` (`code`),
  KEY `ix_projects_status` (`status`),
  KEY `ix_projects_owner_id` (`owner_id`),
  KEY `ix_projects_department_id` (`department_id`),
  KEY `ix_projects_due_date` (`due_date`),
  KEY `ix_projects_from_idea_id` (`from_idea_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='المشاريع';

CREATE TABLE `project_phases` (
  `project_id` VARCHAR(64) NOT NULL COMMENT 'العنصر الأب',
  `seq` SMALLINT NULL COMMENT 'الترتيب',
  `id` VARCHAR(64) NOT NULL COMMENT 'المعرّف',
  `name` VARCHAR(300) NULL COMMENT 'المرحلة',
  `due_date` DATE NULL COMMENT 'الموعد',
  `is_done` BOOLEAN NULL COMMENT 'منجزة',
  PRIMARY KEY (`id`),
  KEY `ix_project_phases_project_id` (`project_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='تابع لجدول projects';

CREATE TABLE `project_deliverables` (
  `project_id` VARCHAR(64) NOT NULL COMMENT 'العنصر الأب',
  `seq` SMALLINT NULL COMMENT 'الترتيب',
  `id` VARCHAR(64) NOT NULL COMMENT 'المعرّف',
  `name` VARCHAR(300) NULL COMMENT 'المخرج',
  `is_done` BOOLEAN NULL COMMENT 'سُلّم',
  PRIMARY KEY (`id`),
  KEY `ix_project_deliverables_project_id` (`project_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='تابع لجدول projects';

CREATE TABLE `project_kpis` (
  `project_id` VARCHAR(64) NOT NULL COMMENT 'العنصر الأب',
  `seq` SMALLINT NULL COMMENT 'الترتيب',
  `id` VARCHAR(64) NOT NULL COMMENT 'المعرّف',
  `name` VARCHAR(300) NULL COMMENT 'المؤشر',
  `target` VARCHAR(120) NULL COMMENT 'المستهدف',
  `actual` VARCHAR(120) NULL COMMENT 'المتحقق',
  PRIMARY KEY (`id`),
  KEY `ix_project_kpis_project_id` (`project_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='تابع لجدول projects';

CREATE TABLE `courses` (
  `id` VARCHAR(64) NOT NULL COMMENT 'المعرّف',
  `code` VARCHAR(20) NULL COMMENT 'الرمز (C-1)',
  `title` VARCHAR(300) NOT NULL COMMENT 'عنوان الدورة',
  `program` VARCHAR(190) NULL COMMENT 'البرنامج التدريبي',
  `goals` TEXT NULL COMMENT 'الأهداف',
  `audience` VARCHAR(300) NULL COMMENT 'الفئة المستهدفة',
  `trainer_id` VARCHAR(64) NULL COMMENT 'المدرب',
  `department_id` VARCHAR(64) NULL COMMENT 'القسم المنظم',
  `status` VARCHAR(20) NULL COMMENT 'الحالة',
  `start_date` DATE NULL COMMENT 'تاريخ البدء',
  `end_date` DATE NULL COMMENT 'تاريخ الانتهاء',
  `start_time` TIME NULL COMMENT 'الوقت',
  `seats` SMALLINT NULL COMMENT 'عدد المقاعد',
  `location` VARCHAR(300) NULL COMMENT 'المكان',
  `meeting_url` VARCHAR(1000) NULL COMMENT 'رابط الحضور عن بُعد',
  `notes` TEXT NULL COMMENT 'ملاحظات',
  `created_at` DATETIME NULL COMMENT 'تاريخ الإنشاء (UTC)',
  `updated_at` DATETIME NULL COMMENT 'تاريخ آخر تعديل (UTC)',
  `extra_json` JSON NULL COMMENT 'حقول إضافية غير مُعرّفة في الأعمدة (للحفاظ على كل البيانات)',
  PRIMARY KEY (`id`),
  KEY `ix_courses_code` (`code`),
  KEY `ix_courses_trainer_id` (`trainer_id`),
  KEY `ix_courses_department_id` (`department_id`),
  KEY `ix_courses_status` (`status`),
  KEY `ix_courses_start_date` (`start_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='الدورات والبرامج التدريبية';

CREATE TABLE `course_prep_items` (
  `course_id` VARCHAR(64) NOT NULL COMMENT 'العنصر الأب',
  `seq` SMALLINT NULL COMMENT 'الترتيب',
  `id` VARCHAR(64) NOT NULL COMMENT 'المعرّف',
  `item_key` VARCHAR(40) NULL COMMENT 'نوع البند',
  `label` VARCHAR(300) NULL COMMENT 'البند',
  `due_date` DATE NULL COMMENT 'الموعد',
  `is_done` BOOLEAN NULL COMMENT 'منجز',
  `done_at` DATETIME NULL COMMENT 'تاريخ الإنجاز',
  `is_manual` BOOLEAN NULL COMMENT 'موعد معدل يدويًا',
  PRIMARY KEY (`id`),
  KEY `ix_course_prep_items_course_id` (`course_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='تابع لجدول courses';

CREATE TABLE `course_enrollments` (
  `course_id` VARCHAR(64) NOT NULL COMMENT 'العنصر الأب',
  `seq` SMALLINT NOT NULL COMMENT 'الترتيب',
  `person_id` VARCHAR(64) NULL COMMENT 'المتدرب',
  `is_registered` BOOLEAN NULL COMMENT 'مسجل',
  `attended` BOOLEAN NULL COMMENT 'حضر',
  `completed` BOOLEAN NULL COMMENT 'أكمل',
  `rating` TINYINT NULL COMMENT 'التقييم 1-5',
  `note` TEXT NULL COMMENT 'ملاحظة',
  PRIMARY KEY (`course_id`,`seq`),
  KEY `ix_course_enrollments_course_id` (`course_id`),
  KEY `ix_course_enrollments_person_id` (`person_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='تابع لجدول courses';

CREATE TABLE `tasks` (
  `id` VARCHAR(64) NOT NULL COMMENT 'المعرّف',
  `code` VARCHAR(20) NULL COMMENT 'الرمز (T-1)',
  `title` VARCHAR(300) NOT NULL COMMENT 'عنوان المهمة',
  `description` TEXT NULL COMMENT 'الوصف',
  `status` VARCHAR(20) NULL COMMENT 'الحالة («متأخرة» تُحسب ولا تُخزَّن)',
  `priority` VARCHAR(4) NULL COMMENT 'الأولوية',
  `assignee_id` VARCHAR(64) NULL COMMENT 'المسؤول',
  `department_id` VARCHAR(64) NULL COMMENT 'القسم',
  `start_date` DATE NULL COMMENT 'تاريخ البدء',
  `due_date` DATE NULL COMMENT 'الموعد النهائي',
  `due_time` TIME NULL COMMENT 'وقت الموعد',
  `progress` TINYINT NULL COMMENT 'نسبة الإنجاز %',
  `blockers` TEXT NULL COMMENT 'العوائق',
  `next_step` TEXT NULL COMMENT 'الخطوة التالية',
  `project_id` VARCHAR(64) NULL COMMENT 'المشروع',
  `course_id` VARCHAR(64) NULL COMMENT 'الدورة',
  `idea_id` VARCHAR(64) NULL COMMENT 'الفكرة',
  `parent_task_id` VARCHAR(64) NULL COMMENT 'المهمة الأم',
  `visibility` VARCHAR(20) NULL COMMENT 'من يرى المهمة',
  `reminder_mode` VARCHAR(20) NULL COMMENT 'وضع التذكير (default/custom/off)',
  `completed_at` DATETIME NULL COMMENT 'تاريخ الإكمال',
  `last_update_at` DATETIME NULL COMMENT 'آخر تحديث للعمل',
  `created_by_id` VARCHAR(64) NULL COMMENT 'أنشأها',
  `source` VARCHAR(300) NULL COMMENT 'المصدر',
  `import_batch_id` VARCHAR(64) NULL COMMENT 'دفعة الاستيراد',
  `excel_no` VARCHAR(20) NULL COMMENT 'رقم المهمة في Excel',
  `year` VARCHAR(10) NULL COMMENT 'السنة',
  `month` VARCHAR(20) NULL COMMENT 'الشهر',
  `custom_json` JSON NULL COMMENT 'الحقول المخصصة',
  `raw_import_json` JSON NULL COMMENT 'صف Excel الأصلي كما استُورد',
  `created_at` DATETIME NULL COMMENT 'تاريخ الإنشاء (UTC)',
  `updated_at` DATETIME NULL COMMENT 'تاريخ آخر تعديل (UTC)',
  `extra_json` JSON NULL COMMENT 'حقول إضافية غير مُعرّفة في الأعمدة (للحفاظ على كل البيانات)',
  PRIMARY KEY (`id`),
  KEY `ix_tasks_code` (`code`),
  KEY `ix_tasks_status` (`status`),
  KEY `ix_tasks_priority` (`priority`),
  KEY `ix_tasks_assignee_id` (`assignee_id`),
  KEY `ix_tasks_department_id` (`department_id`),
  KEY `ix_tasks_due_date` (`due_date`),
  KEY `ix_tasks_project_id` (`project_id`),
  KEY `ix_tasks_course_id` (`course_id`),
  KEY `ix_tasks_idea_id` (`idea_id`),
  KEY `ix_tasks_parent_task_id` (`parent_task_id`),
  KEY `ix_tasks_visibility` (`visibility`),
  KEY `ix_tasks_created_by_id` (`created_by_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='المهام';

CREATE TABLE `task_dependencies` (
  `task_id` VARCHAR(64) NOT NULL COMMENT 'العنصر الأب',
  `seq` SMALLINT NOT NULL COMMENT 'الترتيب',
  `depends_on_task_id` VARCHAR(64) NULL COMMENT 'المهمة التي تعتمد عليها',
  PRIMARY KEY (`task_id`,`seq`),
  KEY `ix_task_dependencies_task_id` (`task_id`),
  KEY `ix_task_dependencies_depends_on_task_id` (`depends_on_task_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='تابع لجدول tasks';

CREATE TABLE `task_reminders` (
  `task_id` VARCHAR(64) NOT NULL COMMENT 'العنصر الأب',
  `seq` SMALLINT NULL COMMENT 'الترتيب',
  `id` VARCHAR(64) NOT NULL COMMENT 'المعرّف',
  `when_type` VARCHAR(10) NULL COMMENT 'التوقيت',
  `offset_value` SMALLINT NULL COMMENT 'العدد',
  `offset_unit` VARCHAR(2) NULL COMMENT 'الوحدة',
  `channels` VARCHAR(100) NULL COMMENT 'القنوات (مفصولة بفاصلة)',
  `recipient` VARCHAR(20) NULL COMMENT 'المستلم',
  PRIMARY KEY (`id`),
  KEY `ix_task_reminders_task_id` (`task_id`),
  KEY `ix_task_reminders_when_type` (`when_type`),
  KEY `ix_task_reminders_offset_unit` (`offset_unit`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='تابع لجدول tasks';

CREATE TABLE `assignments` (
  `id` VARCHAR(64) NOT NULL COMMENT 'المعرّف',
  `code` VARCHAR(20) NULL COMMENT 'الرمز (A-1)',
  `title` VARCHAR(300) NOT NULL COMMENT 'عنوان التكليف',
  `expected_outcome` TEXT NULL COMMENT 'النتيجة المتوقعة',
  `due_date` DATE NULL COMMENT 'الموعد النهائي',
  `priority` VARCHAR(4) NULL COMMENT 'الأولوية',
  `status` VARCHAR(20) NULL COMMENT 'الحالة',
  `needs_approval` BOOLEAN NULL COMMENT 'يتطلب موافقة المدير',
  `project_id` VARCHAR(64) NULL COMMENT 'المشروع',
  `course_id` VARCHAR(64) NULL COMMENT 'الدورة',
  `note` TEXT NULL COMMENT 'ملاحظة للموظف',
  `completed_at` DATETIME NULL COMMENT 'تاريخ الإغلاق',
  `created_at` DATETIME NULL COMMENT 'تاريخ الإنشاء (UTC)',
  `updated_at` DATETIME NULL COMMENT 'تاريخ آخر تعديل (UTC)',
  `extra_json` JSON NULL COMMENT 'حقول إضافية غير مُعرّفة في الأعمدة (للحفاظ على كل البيانات)',
  PRIMARY KEY (`id`),
  KEY `ix_assignments_code` (`code`),
  KEY `ix_assignments_due_date` (`due_date`),
  KEY `ix_assignments_priority` (`priority`),
  KEY `ix_assignments_status` (`status`),
  KEY `ix_assignments_project_id` (`project_id`),
  KEY `ix_assignments_course_id` (`course_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='تكليفات الموظفين';

CREATE TABLE `assignment_assignees` (
  `assignment_id` VARCHAR(64) NOT NULL COMMENT 'العنصر الأب',
  `seq` SMALLINT NOT NULL COMMENT 'الترتيب',
  `person_id` VARCHAR(64) NULL COMMENT 'الموظف المكلف',
  `seen_at` DATETIME NULL COMMENT 'آخر اطلاع للمدير',
  `approval_status` VARCHAR(20) NULL COMMENT 'اعتماد المدير (approved/returned)',
  `approval_at` DATETIME NULL COMMENT 'تاريخ الاعتماد',
  `reply_text` TEXT NULL COMMENT 'رد المدير',
  `reply_at` DATETIME NULL COMMENT 'تاريخ الرد',
  PRIMARY KEY (`assignment_id`,`seq`),
  KEY `ix_assignment_assignees_assignment_id` (`assignment_id`),
  KEY `ix_assignment_assignees_person_id` (`person_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='تابع لجدول assignments';

CREATE TABLE `assignment_links` (
  `assignment_id` VARCHAR(64) NOT NULL COMMENT 'العنصر الأب',
  `seq` SMALLINT NULL COMMENT 'الترتيب',
  `id` VARCHAR(64) NOT NULL COMMENT 'المعرّف',
  `title` VARCHAR(300) NULL COMMENT 'عنوان المرجع',
  `url` VARCHAR(1000) NULL COMMENT 'الرابط',
  PRIMARY KEY (`id`),
  KEY `ix_assignment_links_assignment_id` (`assignment_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='تابع لجدول assignments';

CREATE TABLE `ideas` (
  `id` VARCHAR(64) NOT NULL COMMENT 'المعرّف',
  `code` VARCHAR(20) NULL COMMENT 'الرمز (I-1)',
  `title` VARCHAR(300) NOT NULL COMMENT 'عنوان الفكرة',
  `problem` TEXT NULL COMMENT 'المشكلة',
  `beneficiaries` TEXT NULL COMMENT 'الفئة المستفيدة',
  `solution` TEXT NULL COMMENT 'الحل المقترح',
  `value_proposition` TEXT NULL COMMENT 'القيمة',
  `assumptions` TEXT NULL COMMENT 'الافتراضات',
  `risks` TEXT NULL COMMENT 'المخاطر',
  `next_step` TEXT NULL COMMENT 'الخطوة التالية',
  `impact` TINYINT NULL COMMENT 'الأثر 1-5',
  `effort` TINYINT NULL COMMENT 'الجهد 1-5',
  `cost` TINYINT NULL COMMENT 'التكلفة 1-5',
  `ease` TINYINT NULL COMMENT 'سهولة التنفيذ 1-5',
  `stage` VARCHAR(20) NULL COMMENT 'المرحلة',
  `project_id` VARCHAR(64) NULL COMMENT 'المشروع التجريبي',
  `source` VARCHAR(40) NULL COMMENT 'المصدر (ai = مقترحة آليًا)',
  `notes` TEXT NULL COMMENT 'ملاحظات',
  `created_at` DATETIME NULL COMMENT 'تاريخ الإنشاء (UTC)',
  `updated_at` DATETIME NULL COMMENT 'تاريخ آخر تعديل (UTC)',
  `extra_json` JSON NULL COMMENT 'حقول إضافية غير مُعرّفة في الأعمدة (للحفاظ على كل البيانات)',
  PRIMARY KEY (`id`),
  KEY `ix_ideas_code` (`code`),
  KEY `ix_ideas_stage` (`stage`),
  KEY `ix_ideas_project_id` (`project_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='الأفكار والابتكار';

CREATE TABLE `idea_links` (
  `idea_id` VARCHAR(64) NOT NULL COMMENT 'العنصر الأب',
  `seq` SMALLINT NULL COMMENT 'الترتيب',
  `id` VARCHAR(64) NOT NULL COMMENT 'المعرّف',
  `title` VARCHAR(300) NULL COMMENT 'عنوان المرجع',
  `url` VARCHAR(1000) NULL COMMENT 'الرابط',
  PRIMARY KEY (`id`),
  KEY `ix_idea_links_idea_id` (`idea_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='تابع لجدول ideas';

CREATE TABLE `strategic_themes` (
  `id` VARCHAR(64) NOT NULL COMMENT 'المعرّف',
  `code` VARCHAR(20) NULL COMMENT 'الرمز (TH-1)',
  `name` VARCHAR(300) NOT NULL COMMENT 'اسم المحور',
  `description` TEXT NULL COMMENT 'الوصف',
  `owner_id` VARCHAR(64) NULL COMMENT 'مسؤول المحور',
  `sort_order` SMALLINT NULL COMMENT 'الترتيب',
  `created_at` DATETIME NULL COMMENT 'تاريخ الإنشاء (UTC)',
  `updated_at` DATETIME NULL COMMENT 'تاريخ آخر تعديل (UTC)',
  `extra_json` JSON NULL COMMENT 'حقول إضافية غير مُعرّفة في الأعمدة (للحفاظ على كل البيانات)',
  PRIMARY KEY (`id`),
  KEY `ix_strategic_themes_code` (`code`),
  KEY `ix_strategic_themes_owner_id` (`owner_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='المحاور الاستراتيجية (Themes)';

CREATE TABLE `strategic_goals` (
  `id` VARCHAR(64) NOT NULL COMMENT 'المعرّف',
  `code` VARCHAR(20) NULL COMMENT 'الرمز (G-1)',
  `theme_id` VARCHAR(64) NOT NULL COMMENT 'المحور',
  `name` VARCHAR(300) NOT NULL COMMENT 'الهدف',
  `description` TEXT NULL COMMENT 'الوصف',
  `indicator` VARCHAR(300) NULL COMMENT 'مؤشر قياس الهدف',
  `target` VARCHAR(120) NULL COMMENT 'المستهدف',
  `sort_order` SMALLINT NULL COMMENT 'الترتيب',
  `created_at` DATETIME NULL COMMENT 'تاريخ الإنشاء (UTC)',
  `updated_at` DATETIME NULL COMMENT 'تاريخ آخر تعديل (UTC)',
  `extra_json` JSON NULL COMMENT 'حقول إضافية غير مُعرّفة في الأعمدة (للحفاظ على كل البيانات)',
  PRIMARY KEY (`id`),
  KEY `ix_strategic_goals_code` (`code`),
  KEY `ix_strategic_goals_theme_id` (`theme_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='الأهداف الاستراتيجية';

CREATE TABLE `strategic_initiatives` (
  `id` VARCHAR(64) NOT NULL COMMENT 'المعرّف',
  `code` VARCHAR(20) NULL COMMENT 'الرمز (IN-1)',
  `goal_id` VARCHAR(64) NOT NULL COMMENT 'الهدف',
  `name` VARCHAR(300) NOT NULL COMMENT 'المبادرة',
  `description` TEXT NULL COMMENT 'الوصف',
  `owner_id` VARCHAR(64) NULL COMMENT 'المسؤول',
  `department_id` VARCHAR(64) NULL COMMENT 'القسم',
  `status` VARCHAR(20) NULL COMMENT 'الحالة',
  `start_date` DATE NULL COMMENT 'البداية',
  `due_date` DATE NULL COMMENT 'النهاية المخططة',
  `progress` TINYINT NULL COMMENT 'نسبة الإنجاز 0-100',
  `progress_note` TEXT NULL COMMENT 'ملاحظة الإنجاز',
  `project_id` VARCHAR(64) NULL COMMENT 'المشروع المرتبط',
  `created_at` DATETIME NULL COMMENT 'تاريخ الإنشاء (UTC)',
  `updated_at` DATETIME NULL COMMENT 'تاريخ آخر تعديل (UTC)',
  `extra_json` JSON NULL COMMENT 'حقول إضافية غير مُعرّفة في الأعمدة (للحفاظ على كل البيانات)',
  PRIMARY KEY (`id`),
  KEY `ix_strategic_initiatives_code` (`code`),
  KEY `ix_strategic_initiatives_goal_id` (`goal_id`),
  KEY `ix_strategic_initiatives_owner_id` (`owner_id`),
  KEY `ix_strategic_initiatives_department_id` (`department_id`),
  KEY `ix_strategic_initiatives_status` (`status`),
  KEY `ix_strategic_initiatives_project_id` (`project_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='المبادرات الاستراتيجية';

CREATE TABLE `initiative_evidence` (
  `initiative_id` VARCHAR(64) NOT NULL COMMENT 'العنصر الأب',
  `seq` SMALLINT NULL COMMENT 'الترتيب',
  `id` VARCHAR(64) NOT NULL COMMENT 'المعرّف',
  `title` VARCHAR(300) NULL COMMENT 'الدليل',
  `url` VARCHAR(1000) NULL COMMENT 'الرابط',
  `note` TEXT NULL COMMENT 'ملاحظة',
  `added_on` DATE NULL COMMENT 'التاريخ',
  PRIMARY KEY (`id`),
  KEY `ix_initiative_evidence_initiative_id` (`initiative_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='تابع لجدول strategic_initiatives';

CREATE TABLE `partners` (
  `id` VARCHAR(64) NOT NULL COMMENT 'المعرّف',
  `code` VARCHAR(20) NULL COMMENT 'الرمز (IS-1 / AC-1 / EV-1)',
  `kind` VARCHAR(20) NULL COMMENT 'النوع (معهد/اعتماد/تقويم)',
  `name` VARCHAR(300) NOT NULL COMMENT 'الاسم',
  `name_en` VARCHAR(300) NULL COMMENT 'الاسم بالإنجليزية',
  `sector` VARCHAR(40) NULL COMMENT 'القطاع (حكومي/أهلي/دولي/غير ربحي)',
  `status` VARCHAR(20) NULL COMMENT 'الحالة',
  `city` VARCHAR(120) NULL COMMENT 'المدينة',
  `address` VARCHAR(500) NULL COMMENT 'العنوان',
  `map_url` VARCHAR(1000) NULL COMMENT 'رابط الموقع على الخريطة',
  `website` VARCHAR(1000) NULL COMMENT 'الموقع الإلكتروني',
  `contact_name` VARCHAR(190) NULL COMMENT 'مسؤول التواصل',
  `contact_role` VARCHAR(190) NULL COMMENT 'صفة مسؤول التواصل',
  `phone` VARCHAR(40) NULL COMMENT 'الهاتف',
  `email` VARCHAR(190) NULL COMMENT 'البريد',
  `agreement_no` VARCHAR(80) NULL COMMENT 'رقم الاتفاقية / الاعتماد / الترخيص',
  `valid_from` DATE NULL COMMENT 'بداية السريان',
  `valid_to` DATE NULL COMMENT 'نهاية السريان',
  `department_id` VARCHAR(64) NULL COMMENT 'القسم المتابع',
  `owner_id` VARCHAR(64) NULL COMMENT 'المسؤول في الإدارة',
  `scope` TEXT NULL COMMENT 'المجالات / نطاق الاعتماد / نوع التقويم',
  `rating` TINYINT NULL COMMENT 'التقييم 1-5',
  `last_review` DATE NULL COMMENT 'آخر زيارة / تقويم',
  `next_review` DATE NULL COMMENT 'الزيارة / التقويم القادم',
  `score` TINYINT NULL COMMENT 'نتيجة آخر تقويم %',
  `notes` TEXT NULL COMMENT 'ملاحظات',
  `created_at` DATETIME NULL COMMENT 'تاريخ الإنشاء (UTC)',
  `updated_at` DATETIME NULL COMMENT 'تاريخ آخر تعديل (UTC)',
  `extra_json` JSON NULL COMMENT 'حقول إضافية غير مُعرّفة في الأعمدة (للحفاظ على كل البيانات)',
  PRIMARY KEY (`id`),
  KEY `ix_partners_code` (`code`),
  KEY `ix_partners_kind` (`kind`),
  KEY `ix_partners_status` (`status`),
  KEY `ix_partners_valid_to` (`valid_to`),
  KEY `ix_partners_department_id` (`department_id`),
  KEY `ix_partners_owner_id` (`owner_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='جهات دعم واعتماد التدريب (معاهد التدريب، جهات الاعتماد، جهات التقويم)';

CREATE TABLE `partner_documents` (
  `partner_id` VARCHAR(64) NOT NULL COMMENT 'العنصر الأب',
  `seq` SMALLINT NULL COMMENT 'الترتيب',
  `id` VARCHAR(64) NOT NULL COMMENT 'المعرّف',
  `title` VARCHAR(300) NULL COMMENT 'المستند',
  `url` VARCHAR(1000) NULL COMMENT 'الرابط',
  `doc_date` DATE NULL COMMENT 'التاريخ',
  PRIMARY KEY (`id`),
  KEY `ix_partner_documents_partner_id` (`partner_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='تابع لجدول partners';

CREATE TABLE `partner_requirements` (
  `partner_id` VARCHAR(64) NOT NULL COMMENT 'العنصر الأب',
  `seq` SMALLINT NULL COMMENT 'الترتيب',
  `id` VARCHAR(64) NOT NULL COMMENT 'المعرّف',
  `item` VARCHAR(500) NULL COMMENT 'المتطلب / البند',
  `done` TINYINT(1) NULL COMMENT 'مستوفى',
  PRIMARY KEY (`id`),
  KEY `ix_partner_requirements_partner_id` (`partner_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='تابع لجدول partners';

CREATE TABLE `app_users` (
  `id` VARCHAR(64) NOT NULL COMMENT 'المعرّف (owner للمدير، p_<الشخص> لبقية الحسابات)',
  `email` VARCHAR(190) NULL COMMENT 'البريد (اسم المستخدم)',
  `phone` VARCHAR(40) NULL COMMENT 'الجوال (يصلح اسم مستخدم، وهو كلمة المرور الافتراضية)',
  `person_id` VARCHAR(64) NULL COMMENT 'الشخص المرتبط',
  `display_name` VARCHAR(190) NULL COMMENT 'الاسم',
  `role` VARCHAR(20) NULL COMMENT 'الدور في مصفوفة الصلاحيات (admin/head/employee/trainer)',
  `is_owner` TINYINT(1) NULL COMMENT 'مدير المنصة',
  `pass_hash` VARCHAR(128) NULL COMMENT 'بصمة كلمة المرور SHA-256 مع ملح (لا تُحفظ كلمة المرور نفسها)',
  `pass_salt` VARCHAR(64) NULL COMMENT 'الملح',
  `disabled` TINYINT(1) NULL COMMENT 'الحساب موقوف',
  `last_login` DATETIME NULL COMMENT 'آخر دخول',
  `created_at` DATETIME NULL COMMENT 'تاريخ الإنشاء (UTC)',
  `updated_at` DATETIME NULL COMMENT 'تاريخ آخر تعديل (UTC)',
  `extra_json` JSON NULL COMMENT 'حقول إضافية غير مُعرّفة في الأعمدة (للحفاظ على كل البيانات)',
  PRIMARY KEY (`id`),
  KEY `ix_app_users_email` (`email`),
  KEY `ix_app_users_phone` (`phone`),
  KEY `ix_app_users_person_id` (`person_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='حسابات الدخول (المستخدمون وكلمات المرور المشفّرة) — لتسجيل الدخول من أي جهاز';

CREATE TABLE `files` (
  `id` VARCHAR(64) NOT NULL COMMENT 'المعرّف',
  `code` VARCHAR(20) NULL COMMENT 'الرمز (F-1)',
  `name` VARCHAR(300) NOT NULL COMMENT 'اسم الملف',
  `mime_type` VARCHAR(120) NULL COMMENT 'النوع',
  `size_bytes` BIGINT NULL COMMENT 'الحجم بالبايت',
  `storage` VARCHAR(20) NULL COMMENT 'مكان الحفظ (drive/drive-link/link)',
  `drive_file_id` VARCHAR(120) NULL COMMENT 'معرّف الملف في Drive',
  `url` VARCHAR(1000) NULL COMMENT 'الرابط',
  `folder_path` VARCHAR(500) NULL COMMENT 'مسار المجلد',
  `entity_type` VARCHAR(40) NULL COMMENT 'نوع العنصر المرتبط',
  `entity_id` VARCHAR(64) NULL COMMENT 'العنصر المرتبط',
  `visibility` VARCHAR(20) NULL COMMENT 'مستوى الوصول',
  `visibility_label` VARCHAR(120) NULL COMMENT 'وصف مستوى الوصول',
  `checked_at` DATETIME NULL COMMENT 'آخر تحقق من الصلاحيات',
  `uploaded_at` DATETIME NULL COMMENT 'تاريخ الرفع',
  `created_at` DATETIME NULL COMMENT 'تاريخ الإنشاء (UTC)',
  `updated_at` DATETIME NULL COMMENT 'تاريخ آخر تعديل (UTC)',
  `extra_json` JSON NULL COMMENT 'حقول إضافية غير مُعرّفة في الأعمدة (للحفاظ على كل البيانات)',
  PRIMARY KEY (`id`),
  KEY `ix_files_code` (`code`),
  KEY `ix_files_entity_type` (`entity_type`),
  KEY `ix_files_entity_id` (`entity_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='الملفات';

CREATE TABLE `links` (
  `id` VARCHAR(64) NOT NULL COMMENT 'المعرّف',
  `code` VARCHAR(20) NULL COMMENT 'الرمز (L-1)',
  `title` VARCHAR(300) NOT NULL COMMENT 'العنوان',
  `url` VARCHAR(1000) NOT NULL COMMENT 'الرابط',
  `description` TEXT NULL COMMENT 'الوصف',
  `category` VARCHAR(120) NULL COMMENT 'التصنيف',
  `entity_type` VARCHAR(40) NULL COMMENT 'نوع العنصر المرتبط',
  `entity_id` VARCHAR(64) NULL COMMENT 'العنصر المرتبط',
  `created_at` DATETIME NULL COMMENT 'تاريخ الإنشاء (UTC)',
  `updated_at` DATETIME NULL COMMENT 'تاريخ آخر تعديل (UTC)',
  `extra_json` JSON NULL COMMENT 'حقول إضافية غير مُعرّفة في الأعمدة (للحفاظ على كل البيانات)',
  PRIMARY KEY (`id`),
  KEY `ix_links_code` (`code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='الروابط المهمة';

CREATE TABLE `summaries` (
  `id` VARCHAR(64) NOT NULL COMMENT 'المعرّف',
  `code` VARCHAR(20) NULL COMMENT 'الرمز (S-1)',
  `title` VARCHAR(300) NOT NULL COMMENT 'العنوان',
  `period` VARCHAR(20) NULL COMMENT 'الفترة (week/month/custom/ai)',
  `range_start` DATE NULL COMMENT 'بداية الفترة',
  `range_end` DATE NULL COMMENT 'نهاية الفترة',
  `kind` VARCHAR(10) NULL COMMENT 'data = من البيانات، ai = مسودة ذكاء اصطناعي',
  `body` MEDIUMTEXT NULL COMMENT 'النص',
  `created_at` DATETIME NULL COMMENT 'تاريخ الإنشاء (UTC)',
  `updated_at` DATETIME NULL COMMENT 'تاريخ آخر تعديل (UTC)',
  `extra_json` JSON NULL COMMENT 'حقول إضافية غير مُعرّفة في الأعمدة (للحفاظ على كل البيانات)',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='ملخصات المتابعة';

CREATE TABLE `activity_log` (
  `id` VARCHAR(80) NOT NULL COMMENT 'المعرّف',
  `entity_type` VARCHAR(40) NOT NULL COMMENT 'نوع العنصر',
  `entity_id` VARCHAR(64) NOT NULL COMMENT 'العنصر',
  `seq` INT NULL COMMENT 'الترتيب',
  `logged_at` DATETIME NULL COMMENT 'الوقت',
  `message` TEXT NULL COMMENT 'التغيير',
  PRIMARY KEY (`id`),
  KEY `ix_activity_log_entity_type` (`entity_type`),
  KEY `ix_activity_log_entity_id` (`entity_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='سجل التغييرات لكل العناصر';

CREATE TABLE `app_settings` (
  `setting_key` VARCHAR(64) NOT NULL COMMENT 'المفتاح (settings/notif/backup/imports/strategy/platform = بيانات المنصة: المعهد والمدير والتواصل والترخيص)',
  `value_json` JSON NOT NULL COMMENT 'القيمة',
  `updated_at` DATETIME NULL COMMENT 'آخر تعديل',
  PRIMARY KEY (`setting_key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='الإعدادات والبيانات العامة';

CREATE TABLE `users` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `person_id` VARCHAR(64) NULL COMMENT 'الشخص المرتبط',
  `name` VARCHAR(190) NOT NULL,
  `email` VARCHAR(190) NOT NULL,
  `password` VARCHAR(255) NOT NULL,
  `remember_token` VARCHAR(100) NULL,
  `created_at` TIMESTAMP NULL, `updated_at` TIMESTAMP NULL,
  PRIMARY KEY (`id`), UNIQUE KEY `uq_users_email` (`email`), KEY `ix_users_person_id` (`person_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='حسابات الدخول (Laravel)';

-- المفاتيح الأجنبية
-- إطار الحوكمة وإدارة الجودة (2026-11-01)
CREATE TABLE `lk_gov_kind` (
  `code` VARCHAR(20) NOT NULL COMMENT 'الرمز',
  `name_ar` VARCHAR(120) NOT NULL COMMENT 'الاسم بالعربية',
  `name_en` VARCHAR(120) NOT NULL COMMENT 'الاسم بالإنجليزية',
  `sort_order` SMALLINT NULL COMMENT 'الترتيب',
  PRIMARY KEY (`code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='أنواع وثائق الحوكمة والجودة';
INSERT INTO `lk_gov_kind` (`code`,`name_ar`,`name_en`,`sort_order`) VALUES ('policy','سياسة','Policy',1), ('manual','دليل','Manual',2), ('procedure','إجراء','Procedure',3), ('external','مرجع خارجي','External reference',4);

CREATE TABLE `lk_gov_status` (
  `code` VARCHAR(20) NOT NULL COMMENT 'الرمز',
  `name_ar` VARCHAR(120) NOT NULL COMMENT 'الاسم بالعربية',
  `name_en` VARCHAR(120) NOT NULL COMMENT 'الاسم بالإنجليزية',
  `sort_order` SMALLINT NULL COMMENT 'الترتيب',
  PRIMARY KEY (`code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='حالات وثائق الحوكمة';
INSERT INTO `lk_gov_status` (`code`,`name_ar`,`name_en`,`sort_order`) VALUES ('draft','مسودة','Draft',1), ('approved','معتمدة','Approved',2), ('review','قيد المراجعة','Under review',3), ('obsolete','ملغاة','Obsolete',4);

CREATE TABLE `gov_docs` (
  `id` VARCHAR(64) NOT NULL COMMENT 'المعرّف',
  `code` VARCHAR(20) NULL COMMENT 'الرمز (POL-1، MAN-1، PRO-1، EXT-1)',
  `kind` VARCHAR(20) NOT NULL COMMENT 'النوع: سياسة، دليل، إجراء، مرجع خارجي',
  `title` VARCHAR(300) NOT NULL COMMENT 'عنوان الوثيقة',
  `title_en` VARCHAR(300) NULL COMMENT 'العنوان بالإنجليزية',
  `ref_no` VARCHAR(80) NULL COMMENT 'رقم الوثيقة',
  `version` VARCHAR(20) NULL COMMENT 'رقم الإصدار',
  `status` VARCHAR(20) NULL COMMENT 'الحالة',
  `department_id` VARCHAR(64) NULL COMMENT 'القسم المالك',
  `owner_id` VARCHAR(64) NULL COMMENT 'المسؤول عن الوثيقة',
  `issuer` VARCHAR(190) NULL COMMENT 'الجهة المصدرة (للمراجع الخارجية)',
  `standard_ref` VARCHAR(300) NULL COMMENT 'المعيار أو البند المرتبط (مثل ISO 9001 بند 7.5)',
  `issued_on` DATE NULL COMMENT 'تاريخ الإصدار/الاعتماد',
  `review_on` DATE NULL COMMENT 'موعد المراجعة القادمة',
  `source_url` VARCHAR(1000) NULL COMMENT 'رابط المصدر',
  `drive_file_id` VARCHAR(120) NULL COMMENT 'معرّف الملف في Google Drive (مجلد TMQS)',
  `file_url` VARCHAR(1000) NULL COMMENT 'رابط الملف في Drive',
  `file_name` VARCHAR(300) NULL COMMENT 'اسم الملف',
  `mime_type` VARCHAR(120) NULL COMMENT 'نوع الملف',
  `size_bytes` BIGINT NULL COMMENT 'حجم الملف',
  `summary` TEXT NULL COMMENT 'الملخص',
  `summary_kind` VARCHAR(10) NULL COMMENT 'مصدر الملخص: ai = الذكاء الاصطناعي (مسودة)، auto = مقتطفات آلية',
  `keywords` VARCHAR(1000) NULL COMMENT 'الكلمات المفتاحية',
  `text_chars` INT NULL COMMENT 'عدد أحرف النص المفهرس',
  `text_chunks` INT NULL COMMENT 'عدد أجزاء النص في gov_chunks',
  `notes` TEXT NULL COMMENT 'ملاحظات',
  `created_at` DATETIME NULL COMMENT 'تاريخ الإنشاء (UTC)',
  `updated_at` DATETIME NULL COMMENT 'تاريخ آخر تعديل (UTC)',
  `extra_json` JSON NULL COMMENT 'حقول إضافية غير مُعرّفة في الأعمدة (للحفاظ على كل البيانات)',
  PRIMARY KEY (`id`),
  KEY `ix_gov_docs_code` (`code`),
  KEY `ix_gov_docs_kind` (`kind`),
  KEY `ix_gov_docs_status` (`status`),
  KEY `ix_gov_docs_department_id` (`department_id`),
  KEY `ix_gov_docs_owner_id` (`owner_id`),
  KEY `ix_gov_docs_review_on` (`review_on`),
  FULLTEXT KEY `ft_gov_docs` (`title`,`summary`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='إطار الحوكمة وإدارة الجودة (السياسات والأدلة والإجراءات والنماذج والمراجع الخارجية)';

CREATE TABLE `gov_chunks` (
  `gov_id` VARCHAR(64) NOT NULL COMMENT 'الوثيقة (حذف متتالٍ)',
  `seq` INT NOT NULL COMMENT 'ترتيب الجزء',
  `text` MEDIUMTEXT NULL COMMENT 'نص الوثيقة المستخرج (حتى 20,000 حرف لكل صف) — قاعدة المعرفة',
  `updated_at` DATETIME NULL COMMENT 'تاريخ الفهرسة',
  PRIMARY KEY (`gov_id`,`seq`),
  FULLTEXT KEY `ft_gov_chunks_text` (`text`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='قاعدة المعرفة: نص وثائق الحوكمة والجودة مقسمًا إلى أجزاء للبحث والتلخيص';

-- سجل العمليات + جداول مرجعية للأدوار ومشاركة الملفات والملخصات (2026-11-01)
CREATE TABLE `lk_operation` (
  `code` VARCHAR(20) NOT NULL COMMENT 'الرمز',
  `name_ar` VARCHAR(120) NOT NULL COMMENT 'الاسم بالعربية',
  `name_en` VARCHAR(120) NOT NULL COMMENT 'الاسم بالإنجليزية',
  `sort_order` SMALLINT NULL COMMENT 'الترتيب',
  PRIMARY KEY (`code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='أنواع العمليات في سجل العمليات';
INSERT INTO `lk_operation` (`code`,`name_ar`,`name_en`,`sort_order`) VALUES ('move','نقل','Move',1), ('delete','حذف','Delete',2), ('transfer','تحويل عمل','Work transfer',3), ('remove','إزالة من قسم','Removed from department',4), ('left','ترك العمل','Left work',5), ('complete_claim','إبلاغ بالإكمال','Completion reported',6), ('not_done','إبلاغ بعدم الإكمال','Reported not done',7), ('approve','اعتماد إكمال','Completion approved',8), ('reject','رفض إكمال','Completion rejected',9), ('delete_request','طلب حذف','Delete requested',10), ('delete_reject','رفض طلب حذف','Delete request rejected',11), ('rename','تغيير رمز/اسم','Rename / recode',12), ('import','استيراد','Import',13);

CREATE TABLE `lk_access_role` (
  `code` VARCHAR(20) NOT NULL COMMENT 'الرمز',
  `name_ar` VARCHAR(120) NOT NULL COMMENT 'الاسم بالعربية',
  `name_en` VARCHAR(120) NOT NULL COMMENT 'الاسم بالإنجليزية',
  `sort_order` SMALLINT NULL COMMENT 'الترتيب',
  PRIMARY KEY (`code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='أدوار الحسابات في مصفوفة الصلاحيات';
INSERT INTO `lk_access_role` (`code`,`name_ar`,`name_en`,`sort_order`) VALUES ('admin','مدير النظام','System admin',1), ('head','رئيس قسم','Head of department',2), ('employee','موظف','Employee',3), ('trainer','مدرب','Trainer',4);

CREATE TABLE `lk_file_visibility` (
  `code` VARCHAR(20) NOT NULL COMMENT 'الرمز',
  `name_ar` VARCHAR(120) NOT NULL COMMENT 'الاسم بالعربية',
  `name_en` VARCHAR(120) NOT NULL COMMENT 'الاسم بالإنجليزية',
  `sort_order` SMALLINT NULL COMMENT 'الترتيب',
  PRIMARY KEY (`code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='مستوى مشاركة الملف في Drive';
INSERT INTO `lk_file_visibility` (`code`,`name_ar`,`name_en`,`sort_order`) VALUES ('private','خاص','Private',1), ('shared','مشترك مع أشخاص','Shared with people',2), ('domain','داخل الجهة','Organisation',3), ('public','عام بالرابط','Anyone with the link',4);

CREATE TABLE `lk_summary_kind` (
  `code` VARCHAR(20) NOT NULL COMMENT 'الرمز',
  `name_ar` VARCHAR(120) NOT NULL COMMENT 'الاسم بالعربية',
  `name_en` VARCHAR(120) NOT NULL COMMENT 'الاسم بالإنجليزية',
  `sort_order` SMALLINT NULL COMMENT 'الترتيب',
  PRIMARY KEY (`code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='أنواع الملخصات';
INSERT INTO `lk_summary_kind` (`code`,`name_ar`,`name_en`,`sort_order`) VALUES ('data','من البيانات','From data',1), ('ai','بالذكاء الاصطناعي (مسودة)','AI draft',2), ('manual','يدوي','Manual',3);

CREATE TABLE `operations_log` (
  `id` VARCHAR(64) NOT NULL COMMENT 'المعرّف',
  `op` VARCHAR(20) NOT NULL COMMENT 'العملية (نقل، حذف، تحويل، اعتماد…)',
  `entity_type` VARCHAR(40) NULL COMMENT 'نوع العنصر (tasks، people، depts…)',
  `entity_id` VARCHAR(64) NULL COMMENT 'معرّف العنصر (قد يكون محذوفًا)',
  `entity_label` VARCHAR(300) NULL COMMENT 'وصف العنصر وقت العملية',
  `from_value` VARCHAR(300) NULL COMMENT 'من',
  `to_value` VARCHAR(300) NULL COMMENT 'إلى',
  `details` TEXT NULL COMMENT 'التفاصيل والسبب',
  `by_person_id` VARCHAR(64) NULL COMMENT 'المنفّذ',
  `by_name` VARCHAR(190) NULL COMMENT 'اسم المنفّذ وقت العملية',
  `logged_at` DATETIME NOT NULL COMMENT 'وقت العملية (UTC)',
  `updated_at` DATETIME NULL COMMENT 'تاريخ آخر تعديل (UTC)',
  `extra_json` JSON NULL COMMENT 'حقول إضافية غير مُعرّفة في الأعمدة (للحفاظ على كل البيانات)',
  PRIMARY KEY (`id`),
  KEY `ix_operations_log_op` (`op`),
  KEY `ix_operations_log_entity` (`entity_type`,`entity_id`),
  KEY `ix_operations_log_by_person_id` (`by_person_id`),
  KEY `ix_operations_log_logged_at` (`logged_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='سجل العمليات: كل نقل وتحويل وحذف واعتماد — لا يُحذف من المنصة';

-- PMS — نظام إدارة الأداء (2026-12-12)
CREATE TABLE `pms_job_profiles` (
  `id` VARCHAR(64) NOT NULL COMMENT 'المعرّف',
  `code` VARCHAR(20) NULL COMMENT 'الرمز (JP-1)',
  `title` VARCHAR(190) NULL COMMENT 'المسمى الوظيفي',
  `title_en` VARCHAR(190) NULL COMMENT 'المسمى بالإنجليزية',
  `aliases` VARCHAR(1000) NULL COMMENT 'مسميات مطابقة في سجل الموظف (مثل مدرب، Trainer)',
  `department_id` VARCHAR(64) NULL COMMENT 'القسم',
  `job_code` VARCHAR(190) NULL COMMENT 'رمز الوظيفة (مثل JD03012)',
  `job_grade` VARCHAR(190) NULL COMMENT 'الدرجة الوظيفية',
  `job_class` VARCHAR(190) NULL COMMENT 'فئة الوظيفة',
  `reports_to` VARCHAR(190) NULL COMMENT 'يرفع إلى',
  `jd_version` VARCHAR(190) NULL COMMENT 'إصدار الوصف الوظيفي',
  `revised_on` DATE NULL COMMENT 'تاريخ المراجعة',
  `purpose` TEXT NULL COMMENT 'الغرض من الوظيفة',
  `jd_file_url` VARCHAR(1000) NULL COMMENT 'رابط ملف الوصف الوظيفي الأصلي (Drive)',
  `jd_file_id` VARCHAR(190) NULL COMMENT 'معرّف الملف في Drive',
  `created_at` DATETIME NULL COMMENT 'تاريخ الإنشاء (UTC)',
  `updated_at` DATETIME NULL COMMENT 'تاريخ آخر تعديل (UTC)',
  `extra_json` JSON NULL COMMENT 'باقي الوصف الوظيفي والكفاءات المطلوبة والأهداف ومعايير الأداء',
  PRIMARY KEY (`id`),
  KEY `ix_pms_job_profiles_code` (`code`),
  KEY `ix_pms_job_profiles_title` (`title`),
  KEY `ix_pms_job_profiles_department_id` (`department_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='PMS — الملفات الوظيفية (الوصف الوظيفي والكفاءات والأهداف لكل مسمى)';

CREATE TABLE `pms_appraisals` (
  `id` VARCHAR(64) NOT NULL COMMENT 'المعرّف',
  `code` VARCHAR(20) NULL COMMENT 'الرمز (PA-1)',
  `person_id` VARCHAR(64) NULL COMMENT 'الموظف',
  `profile_id` VARCHAR(64) NULL COMMENT 'الملف الوظيفي المستخدم',
  `department_id` VARCHAR(64) NULL COMMENT 'قسم الموظف وقت التقييم',
  `year` INT NULL COMMENT 'سنة التقييم',
  `period_from` DATE NULL COMMENT 'بداية فترة التقييم',
  `period_to` DATE NULL COMMENT 'نهاية فترة التقييم',
  `status` VARCHAR(190) NULL COMMENT 'الحالة: draft مسودة، employee لدى الموظف، approved معتمد',
  `evaluator_id` VARCHAR(64) NULL COMMENT 'المقيّم (رئيس القسم أو مدير التدريب)',
  `competency_score` DECIMAL(6,2) NULL COMMENT 'درجة الكفاءات',
  `objectives_score` DECIMAL(6,2) NULL COMMENT 'درجة الأهداف',
  `total_score` DECIMAL(6,2) NULL COMMENT 'الدرجة الكلية من 100',
  `band` VARCHAR(190) NULL COMMENT 'فئة الأداء',
  `submitted_at` DATETIME NULL COMMENT 'وقت الإرسال للموظف',
  `acknowledged_at` DATETIME NULL COMMENT 'وقت اطلاع الموظف',
  `approved_at` DATETIME NULL COMMENT 'وقت الاعتماد',
  `approved_by` VARCHAR(64) NULL COMMENT 'المعتمِد',
  `export_url` VARCHAR(1000) NULL COMMENT 'رابط آخر نسخة Google Doc',
  `created_at` DATETIME NULL COMMENT 'تاريخ الإنشاء (UTC)',
  `updated_at` DATETIME NULL COMMENT 'تاريخ آخر تعديل (UTC)',
  `extra_json` JSON NULL COMMENT 'التقييمات والأهداف والتعليقات',
  PRIMARY KEY (`id`),
  KEY `ix_pms_appraisals_code` (`code`),
  KEY `ix_pms_appraisals_person_id` (`person_id`),
  KEY `ix_pms_appraisals_profile_id` (`profile_id`),
  KEY `ix_pms_appraisals_department_id` (`department_id`),
  KEY `ix_pms_appraisals_year` (`year`),
  KEY `ix_pms_appraisals_status` (`status`),
  KEY `ix_pms_appraisals_evaluator_id` (`evaluator_id`),
  UNIQUE KEY `uq_pms_appraisals_person_year` (`person_id`,`year`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='PMS — تقييمات أداء الموظفين';


ALTER TABLE `departments` ADD CONSTRAINT `fk_departments_head_id` FOREIGN KEY (`head_id`) REFERENCES `people` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;
ALTER TABLE `departments` ADD CONSTRAINT `fk_departments_status` FOREIGN KEY (`status`) REFERENCES `lk_dept_status` (`code`) ON DELETE SET NULL ON UPDATE CASCADE;
ALTER TABLE `people` ADD CONSTRAINT `fk_people_kind` FOREIGN KEY (`kind`) REFERENCES `lk_person_kind` (`code`) ON DELETE SET NULL ON UPDATE CASCADE;
ALTER TABLE `people` ADD CONSTRAINT `fk_people_role` FOREIGN KEY (`role`) REFERENCES `lk_role` (`code`) ON DELETE SET NULL ON UPDATE CASCADE;
ALTER TABLE `people` ADD CONSTRAINT `fk_people_department_id` FOREIGN KEY (`department_id`) REFERENCES `departments` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;
ALTER TABLE `people` ADD CONSTRAINT `fk_people_reports_to_id` FOREIGN KEY (`reports_to_id`) REFERENCES `people` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;
ALTER TABLE `people` ADD CONSTRAINT `fk_people_duty_status` FOREIGN KEY (`duty_status`) REFERENCES `lk_duty_status` (`code`) ON DELETE SET NULL ON UPDATE CASCADE;
ALTER TABLE `person_subjects` ADD CONSTRAINT `fk_person_subjects_person_id` FOREIGN KEY (`person_id`) REFERENCES `people` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
ALTER TABLE `person_certificates` ADD CONSTRAINT `fk_person_certificates_person_id` FOREIGN KEY (`person_id`) REFERENCES `people` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
ALTER TABLE `projects` ADD CONSTRAINT `fk_projects_status` FOREIGN KEY (`status`) REFERENCES `lk_project_status` (`code`) ON DELETE SET NULL ON UPDATE CASCADE;
ALTER TABLE `projects` ADD CONSTRAINT `fk_projects_owner_id` FOREIGN KEY (`owner_id`) REFERENCES `people` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;
ALTER TABLE `projects` ADD CONSTRAINT `fk_projects_department_id` FOREIGN KEY (`department_id`) REFERENCES `departments` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;
ALTER TABLE `projects` ADD CONSTRAINT `fk_projects_from_idea_id` FOREIGN KEY (`from_idea_id`) REFERENCES `ideas` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;
ALTER TABLE `project_phases` ADD CONSTRAINT `fk_project_phases_project_id` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
ALTER TABLE `project_deliverables` ADD CONSTRAINT `fk_project_deliverables_project_id` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
ALTER TABLE `project_kpis` ADD CONSTRAINT `fk_project_kpis_project_id` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
ALTER TABLE `courses` ADD CONSTRAINT `fk_courses_trainer_id` FOREIGN KEY (`trainer_id`) REFERENCES `people` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;
ALTER TABLE `courses` ADD CONSTRAINT `fk_courses_department_id` FOREIGN KEY (`department_id`) REFERENCES `departments` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;
ALTER TABLE `courses` ADD CONSTRAINT `fk_courses_status` FOREIGN KEY (`status`) REFERENCES `lk_course_status` (`code`) ON DELETE SET NULL ON UPDATE CASCADE;
ALTER TABLE `course_prep_items` ADD CONSTRAINT `fk_course_prep_items_course_id` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
ALTER TABLE `course_enrollments` ADD CONSTRAINT `fk_course_enrollments_course_id` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
ALTER TABLE `course_enrollments` ADD CONSTRAINT `fk_course_enrollments_person_id` FOREIGN KEY (`person_id`) REFERENCES `people` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;
ALTER TABLE `tasks` ADD CONSTRAINT `fk_tasks_status` FOREIGN KEY (`status`) REFERENCES `lk_task_status` (`code`) ON DELETE SET NULL ON UPDATE CASCADE;
ALTER TABLE `tasks` ADD CONSTRAINT `fk_tasks_priority` FOREIGN KEY (`priority`) REFERENCES `lk_priority` (`code`) ON DELETE SET NULL ON UPDATE CASCADE;
ALTER TABLE `tasks` ADD CONSTRAINT `fk_tasks_assignee_id` FOREIGN KEY (`assignee_id`) REFERENCES `people` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;
ALTER TABLE `tasks` ADD CONSTRAINT `fk_tasks_department_id` FOREIGN KEY (`department_id`) REFERENCES `departments` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;
ALTER TABLE `tasks` ADD CONSTRAINT `fk_tasks_project_id` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;
ALTER TABLE `tasks` ADD CONSTRAINT `fk_tasks_course_id` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;
ALTER TABLE `tasks` ADD CONSTRAINT `fk_tasks_idea_id` FOREIGN KEY (`idea_id`) REFERENCES `ideas` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;
ALTER TABLE `tasks` ADD CONSTRAINT `fk_tasks_parent_task_id` FOREIGN KEY (`parent_task_id`) REFERENCES `tasks` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;
ALTER TABLE `tasks` ADD CONSTRAINT `fk_tasks_visibility` FOREIGN KEY (`visibility`) REFERENCES `lk_visibility` (`code`) ON DELETE SET NULL ON UPDATE CASCADE;
ALTER TABLE `tasks` ADD CONSTRAINT `fk_tasks_created_by_id` FOREIGN KEY (`created_by_id`) REFERENCES `people` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;
ALTER TABLE `task_dependencies` ADD CONSTRAINT `fk_task_dependencies_task_id` FOREIGN KEY (`task_id`) REFERENCES `tasks` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
ALTER TABLE `task_dependencies` ADD CONSTRAINT `fk_task_dependencies_depends_on_task_id` FOREIGN KEY (`depends_on_task_id`) REFERENCES `tasks` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;
ALTER TABLE `task_reminders` ADD CONSTRAINT `fk_task_reminders_task_id` FOREIGN KEY (`task_id`) REFERENCES `tasks` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
ALTER TABLE `task_reminders` ADD CONSTRAINT `fk_task_reminders_when_type` FOREIGN KEY (`when_type`) REFERENCES `lk_reminder_when` (`code`) ON DELETE SET NULL ON UPDATE CASCADE;
ALTER TABLE `task_reminders` ADD CONSTRAINT `fk_task_reminders_offset_unit` FOREIGN KEY (`offset_unit`) REFERENCES `lk_reminder_unit` (`code`) ON DELETE SET NULL ON UPDATE CASCADE;
ALTER TABLE `assignments` ADD CONSTRAINT `fk_assignments_priority` FOREIGN KEY (`priority`) REFERENCES `lk_priority` (`code`) ON DELETE SET NULL ON UPDATE CASCADE;
ALTER TABLE `assignments` ADD CONSTRAINT `fk_assignments_status` FOREIGN KEY (`status`) REFERENCES `lk_task_status` (`code`) ON DELETE SET NULL ON UPDATE CASCADE;
ALTER TABLE `assignments` ADD CONSTRAINT `fk_assignments_project_id` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;
ALTER TABLE `assignments` ADD CONSTRAINT `fk_assignments_course_id` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;
ALTER TABLE `assignment_assignees` ADD CONSTRAINT `fk_assignment_assignees_assignment_id` FOREIGN KEY (`assignment_id`) REFERENCES `assignments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
ALTER TABLE `assignment_assignees` ADD CONSTRAINT `fk_assignment_assignees_person_id` FOREIGN KEY (`person_id`) REFERENCES `people` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;
ALTER TABLE `assignment_links` ADD CONSTRAINT `fk_assignment_links_assignment_id` FOREIGN KEY (`assignment_id`) REFERENCES `assignments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
ALTER TABLE `ideas` ADD CONSTRAINT `fk_ideas_stage` FOREIGN KEY (`stage`) REFERENCES `lk_idea_stage` (`code`) ON DELETE SET NULL ON UPDATE CASCADE;
ALTER TABLE `ideas` ADD CONSTRAINT `fk_ideas_project_id` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;
ALTER TABLE `idea_links` ADD CONSTRAINT `fk_idea_links_idea_id` FOREIGN KEY (`idea_id`) REFERENCES `ideas` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
ALTER TABLE `strategic_themes` ADD CONSTRAINT `fk_strategic_themes_owner_id` FOREIGN KEY (`owner_id`) REFERENCES `people` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;
ALTER TABLE `strategic_goals` ADD CONSTRAINT `fk_strategic_goals_theme_id` FOREIGN KEY (`theme_id`) REFERENCES `strategic_themes` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
ALTER TABLE `strategic_initiatives` ADD CONSTRAINT `fk_strategic_initiatives_goal_id` FOREIGN KEY (`goal_id`) REFERENCES `strategic_goals` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
ALTER TABLE `strategic_initiatives` ADD CONSTRAINT `fk_strategic_initiatives_owner_id` FOREIGN KEY (`owner_id`) REFERENCES `people` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;
ALTER TABLE `strategic_initiatives` ADD CONSTRAINT `fk_strategic_initiatives_department_id` FOREIGN KEY (`department_id`) REFERENCES `departments` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;
ALTER TABLE `strategic_initiatives` ADD CONSTRAINT `fk_strategic_initiatives_status` FOREIGN KEY (`status`) REFERENCES `lk_task_status` (`code`) ON DELETE SET NULL ON UPDATE CASCADE;
ALTER TABLE `strategic_initiatives` ADD CONSTRAINT `fk_strategic_initiatives_project_id` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;
ALTER TABLE `initiative_evidence` ADD CONSTRAINT `fk_initiative_evidence_initiative_id` FOREIGN KEY (`initiative_id`) REFERENCES `strategic_initiatives` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
ALTER TABLE `partners` ADD CONSTRAINT `fk_partners_kind` FOREIGN KEY (`kind`) REFERENCES `lk_partner_kind` (`code`) ON DELETE SET NULL ON UPDATE CASCADE;
ALTER TABLE `partners` ADD CONSTRAINT `fk_partners_status` FOREIGN KEY (`status`) REFERENCES `lk_partner_status` (`code`) ON DELETE SET NULL ON UPDATE CASCADE;
ALTER TABLE `partners` ADD CONSTRAINT `fk_partners_department_id` FOREIGN KEY (`department_id`) REFERENCES `departments` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;
ALTER TABLE `partners` ADD CONSTRAINT `fk_partners_owner_id` FOREIGN KEY (`owner_id`) REFERENCES `people` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;
ALTER TABLE `partner_documents` ADD CONSTRAINT `fk_partner_documents_partner_id` FOREIGN KEY (`partner_id`) REFERENCES `partners` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
ALTER TABLE `partner_requirements` ADD CONSTRAINT `fk_partner_requirements_partner_id` FOREIGN KEY (`partner_id`) REFERENCES `partners` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
ALTER TABLE `app_users` ADD CONSTRAINT `fk_app_users_person_id` FOREIGN KEY (`person_id`) REFERENCES `people` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;
ALTER TABLE `users` ADD CONSTRAINT `fk_users_person_id` FOREIGN KEY (`person_id`) REFERENCES `people` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

ALTER TABLE `gov_docs` ADD CONSTRAINT `fk_gov_docs_kind` FOREIGN KEY (`kind`) REFERENCES `lk_gov_kind` (`code`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `gov_docs` ADD CONSTRAINT `fk_gov_docs_status` FOREIGN KEY (`status`) REFERENCES `lk_gov_status` (`code`) ON DELETE SET NULL ON UPDATE CASCADE;
ALTER TABLE `gov_docs` ADD CONSTRAINT `fk_gov_docs_department_id` FOREIGN KEY (`department_id`) REFERENCES `departments` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;
ALTER TABLE `gov_docs` ADD CONSTRAINT `fk_gov_docs_owner_id` FOREIGN KEY (`owner_id`) REFERENCES `people` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;
ALTER TABLE `gov_chunks` ADD CONSTRAINT `fk_gov_chunks_gov_id` FOREIGN KEY (`gov_id`) REFERENCES `gov_docs` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `operations_log` ADD CONSTRAINT `fk_operations_log_op` FOREIGN KEY (`op`) REFERENCES `lk_operation` (`code`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `operations_log` ADD CONSTRAINT `fk_operations_log_by_person_id` FOREIGN KEY (`by_person_id`) REFERENCES `people` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;
ALTER TABLE `app_users` ADD CONSTRAINT `fk_app_users_role` FOREIGN KEY (`role`) REFERENCES `lk_access_role` (`code`) ON DELETE SET NULL ON UPDATE CASCADE;
ALTER TABLE `files` ADD CONSTRAINT `fk_files_visibility` FOREIGN KEY (`visibility`) REFERENCES `lk_file_visibility` (`code`) ON DELETE SET NULL ON UPDATE CASCADE;
ALTER TABLE `summaries` ADD CONSTRAINT `fk_summaries_kind` FOREIGN KEY (`kind`) REFERENCES `lk_summary_kind` (`code`) ON DELETE SET NULL ON UPDATE CASCADE;

ALTER TABLE `departments` ADD CONSTRAINT `fk_departments_parent_id` FOREIGN KEY (`parent_id`) REFERENCES `departments` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

ALTER TABLE `pms_job_profiles` ADD CONSTRAINT `fk_pms_job_profiles_department_id` FOREIGN KEY (`department_id`) REFERENCES `departments` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;
ALTER TABLE `pms_appraisals` ADD CONSTRAINT `fk_pms_appraisals_person_id` FOREIGN KEY (`person_id`) REFERENCES `people` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;
ALTER TABLE `pms_appraisals` ADD CONSTRAINT `fk_pms_appraisals_evaluator_id` FOREIGN KEY (`evaluator_id`) REFERENCES `people` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;
ALTER TABLE `pms_appraisals` ADD CONSTRAINT `fk_pms_appraisals_profile_id` FOREIGN KEY (`profile_id`) REFERENCES `pms_job_profiles` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;
ALTER TABLE `pms_appraisals` ADD CONSTRAINT `fk_pms_appraisals_department_id` FOREIGN KEY (`department_id`) REFERENCES `departments` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- البريد: مراسلات المهام «(QTMS) العنوان» وسجل كل رسالة (2026-12-19، الطلب 115)
CREATE TABLE `mail_log` (
  `id` VARCHAR(64) NOT NULL COMMENT 'المعرّف',
  `kind` VARCHAR(20) NOT NULL COMMENT 'النوع: task_new، task_update، task_closed، daily، test',
  `task_id` VARCHAR(64) NULL COMMENT 'المهمة (لرسائل المهام)',
  `task_code` VARCHAR(40) NULL COMMENT 'رمز المهمة وقت الإرسال',
  `thread_key` VARCHAR(80) NULL COMMENT 'سلسلة المراسلة',
  `gmail_thread_id` VARCHAR(64) NULL COMMENT 'معرّف المحادثة في Gmail',
  `gmail_message_id` VARCHAR(64) NULL COMMENT 'معرّف الرسالة في Gmail',
  `rfc_message_id` VARCHAR(255) NULL COMMENT 'ترويسة Message-ID',
  `to_emails` TEXT NULL COMMENT 'إلى',
  `cc_emails` TEXT NULL COMMENT 'نسخة إلى',
  `to_person_id` VARCHAR(64) NULL COMMENT 'المستلم الرئيسي',
  `subject` VARCHAR(255) NULL COMMENT 'الموضوع',
  `summary` TEXT NULL COMMENT 'ملخص المحتوى (ما تغيّر / عدد المهام)',
  `status` VARCHAR(20) NOT NULL COMMENT 'sent، failed، skipped',
  `error` TEXT NULL COMMENT 'سبب الفشل أو التخطي',
  `sent_at` DATETIME NOT NULL COMMENT 'وقت الإرسال',
  `sender` VARCHAR(190) NULL COMMENT 'الحساب المرسِل',
  `triggered_by` VARCHAR(190) NULL COMMENT 'من أجرى التغيير',
  PRIMARY KEY (`id`),
  KEY `ix_mail_log_kind` (`kind`),
  KEY `ix_mail_log_task_id` (`task_id`),
  KEY `ix_mail_log_thread_key` (`thread_key`),
  KEY `ix_mail_log_status` (`status`),
  KEY `ix_mail_log_sent_at` (`sent_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='سجل البريد: كل رسالة أرسلتها المنصة (تحديثات المهام، المتابعة اليومية، التجارب)';
CREATE TABLE `mail_threads` (
  `task_id` VARCHAR(64) NOT NULL COMMENT 'المهمة',
  `thread_key` VARCHAR(80) NOT NULL COMMENT 'معرّف السلسلة',
  `subject` VARCHAR(255) NOT NULL COMMENT 'الموضوع الثابت «(QTMS) العنوان»',
  `gmail_thread_id` VARCHAR(64) NULL COMMENT 'معرّف المحادثة في Gmail',
  `first_rfc_id` VARCHAR(255) NULL COMMENT 'Message-ID لأول رسالة',
  `last_rfc_id` VARCHAR(255) NULL COMMENT 'Message-ID لآخر رسالة',
  `status` VARCHAR(10) NOT NULL COMMENT 'open أو closed',
  `messages` INT NOT NULL COMMENT 'عدد الرسائل',
  `opened_at` DATETIME NOT NULL COMMENT 'وقت الفتح',
  `last_sent_at` DATETIME NULL COMMENT 'آخر رسالة',
  `closed_at` DATETIME NULL COMMENT 'وقت الإغلاق',
  `close_reason` VARCHAR(20) NULL COMMENT 'done، cancel، deleted، manual',
  `closed_by` VARCHAR(190) NULL COMMENT 'من أغلقها (للإغلاق اليدوي)',
  PRIMARY KEY (`thread_key`),
  KEY `ix_mail_threads_task_id_status` (`task_id`,`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='مراسلات المهام: سلسلة بريد واحدة لكل مهمة حتى تُغلق';
CREATE TABLE `mail_outbox` (
  `id` VARCHAR(64) NOT NULL COMMENT 'المعرّف',
  `task_id` VARCHAR(64) NOT NULL COMMENT 'المهمة',
  `kind` VARCHAR(20) NOT NULL COMMENT 'created، updated، deleted',
  `changes_json` TEXT NULL COMMENT 'الحقول التي تغيّرت [{f,a,b}]',
  `notes_json` TEXT NULL COMMENT 'ما أُضيف إلى سجل المهمة',
  `snapshot_json` TEXT NULL COMMENT 'بيانات المهمة وقت التغيير',
  `by_person_id` VARCHAR(64) NULL COMMENT 'من غيّر',
  `by_name` VARCHAR(190) NULL COMMENT 'اسمه',
  `queued_at` DATETIME NOT NULL COMMENT 'وقت التغيير',
  `status` VARCHAR(20) NOT NULL COMMENT 'pending، sending، sent، failed، skipped',
  `attempts` INT NOT NULL COMMENT 'عدد المحاولات',
  `processed_at` DATETIME NULL COMMENT 'وقت المعالجة',
  `mail_log_id` VARCHAR(64) NULL COMMENT 'الرسالة التي حملت التغيير',
  `error` TEXT NULL COMMENT 'السبب',
  PRIMARY KEY (`id`),
  KEY `ix_mail_outbox_status` (`status`),
  KEY `ix_mail_outbox_task_id` (`task_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='صندوق صادر تحديثات المهام: التغييرات بانتظار الإرسال';
ALTER TABLE `mail_log` ADD CONSTRAINT `fk_mail_log_task_id` FOREIGN KEY (`task_id`) REFERENCES `tasks` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;
ALTER TABLE `mail_log` ADD CONSTRAINT `fk_mail_log_to_person_id` FOREIGN KEY (`to_person_id`) REFERENCES `people` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;
ALTER TABLE `mail_threads` ADD CONSTRAINT `fk_mail_threads_task_id` FOREIGN KEY (`task_id`) REFERENCES `tasks` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
ALTER TABLE `mail_outbox` ADD CONSTRAINT `fk_mail_outbox_task_id` FOREIGN KEY (`task_id`) REFERENCES `tasks` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

SET FOREIGN_KEY_CHECKS = 1;
