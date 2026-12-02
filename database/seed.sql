-- HomeHeal — East-City Hospital (Karachi East · Ahsanabad Scheme 33)
-- Expanded Synthetic Demonstration Seed Data for MySQL 8.0+
-- Fictional demonstration data only. Runtime Node backend also seeds the SQLite mirror automatically.

USE homeheal_east_city;

INSERT INTO hospital_settings (
  id, hospital_name, department_name, address, city, phone, support_email,
  latitude, longitude, service_radius_km, location_freshness_seconds, operating_hours, emergency_notice
) VALUES (
  1,
  'East-City Hospital',
  'Karachi East — Home Healthcare Coordination Unit',
  'Plot No. AS-11 1/2 Ahsanabad Co-operative society sector 2, Infront of mashriqi society, next to the bright nursing college, Ahsanabad 3 Ahsanabad scheme 33, Karachi, 07527',
  'Karachi',
  '+92-21-3688-0190',
  'homeheal@eastcity.org',
  25.0018000,
  67.1187000,
  18.00,
  900,
  '07:00 - 22:00 Daily',
  'HomeHeal supports scheduled, hospital-approved home nursing visits only. For acute emergencies, chest pain, severe bleeding, or breathing distress, call 1122 or visit East-City Hospital Emergency (Ahsanabad Scheme 33) immediately.'
) ON DUPLICATE KEY UPDATE
  hospital_name = VALUES(hospital_name),
  department_name = VALUES(department_name),
  address = VALUES(address),
  city = VALUES(city),
  phone = VALUES(phone),
  support_email = VALUES(support_email),
  latitude = VALUES(latitude),
  longitude = VALUES(longitude),
  service_radius_km = VALUES(service_radius_km),
  location_freshness_seconds = VALUES(location_freshness_seconds),
  operating_hours = VALUES(operating_hours),
  emergency_notice = VALUES(emergency_notice);

INSERT INTO approved_services (
  id, code, name, name_ur, category, description, description_ur,
  estimated_duration_mins, preparation_notes, requires_prescription_note, is_active
) VALUES
(1, 'SVC-INJ-01', 'Intramuscular & IV Injection Administration', 'انٹرا مسکولر اور آئی وی انجیکشن', 'Injections',
 'Scheduled administration of hospital-prescribed intramuscular or intravenous injections by a verified East-City Hospital nurse.',
 'ایسٹ سٹی ہسپتال کی تصدیق شدہ نرس کے ذریعے تجویز کردہ انجیکشن کی محفوظ فراہمی۔',
 25, 'Keep your East-City Hospital prescription slip and prescribed ampoules ready before nurse arrival.', 1, 1),
(2, 'SVC-IVD-02', 'IV Drip Setup & Infusion Monitoring', 'آئی وی ڈرپ سیٹ اپ اور نگرانی', 'Infusion Care',
 'Sterile intravenous cannula placement, prescribed fluid drip setup, and 45-minute vital sign observation at home.',
 'گھر پر جراثیم سے پاک آئی وی کینولا، ڈرپ سیٹ اپ اور 45 منٹ کی بنیادی نگرانی۔',
 55, 'Ensure prescribed IV fluids, infusion set, and a clean seated or resting area are available.', 1, 1),
(3, 'SVC-WND-03', 'Post-Surgical Wound Dressing & Care', 'سرجری کے بعد زخم کی ڈریسنگ', 'Wound Care',
 'Aseptic wound inspection, sterile saline cleansing, dressing replacement, and healing documentation.',
 'جراثیم سے پاک صفائی، نئی ڈریسنگ اور زخم کی حالت کا اندراج۔',
 40, 'Do not remove the existing bandage prior to nurse arrival unless instructed by your surgeon.', 0, 1),
(4, 'SVC-CAT-04', 'Foley Catheter Care & Sterile Flush', 'کیتھیٹر کی دیکھ بھال اور صفائی', 'Specialized Nursing',
 'Routine catheter hygiene, drainage bag replacement, and sterile normal-saline irrigation per hospital protocol.',
 'کیتھیٹر کی صفائی، بیگ کی تبدیلی اور ہسپتال کے اصولوں کے مطابق دیکھ بھال۔',
 35, 'Have spare sterile drainage bags and prescribed supplies accessible.', 1, 1),
(5, 'SVC-VIT-05', 'Post-Discharge Vitals & Glucose Check', 'بلڈ پریشر، نبض اور شوگر کی جانچ', 'Monitoring',
 'Blood pressure, pulse oximetry, temperature, respiratory rate, and capillary blood glucose check with coordination note.',
 'بلڈ پریشر، آکسیجن، درجہ حرارت اور شوگر کا معائنہ اور ریکارڈ۔',
 25, 'Rest quietly for 10 minutes prior to blood pressure measurement.', 0, 1),
(6, 'SVC-NEB-06', 'Nebulization & Respiratory Airway Support', 'نیبلائزیشن اور سانس کی دیکھ بھال', 'Respiratory Care',
 'Hospital-prescribed nebulizer bronchodilator session, oxygen saturation check, and airway clearance monitoring.',
 'ڈاکٹر کی ہدایت کے مطابق نیبلائزیشن، آکسیجن کی جانچ اور سانس کی دیکھ بھال۔',
 30, 'Keep prescribed nebulizer ampoules and inhalation chamber accessible near a power outlet.', 1, 1),
(7, 'SVC-NGT-07', 'Nasogastric (NG) Tube Care & Feeding Support', 'این جی ٹیوب کی دیکھ بھال اور خوراک کی رہنمائی', 'Specialized Nursing',
 'NG tube patency verification, dressing replacement, and safe enteral feeding protocol check at home.',
 'این جی ٹیوب کی جانچ، پٹی کی تبدیلی اور محفوظ خوراک کی فراہمی کی نگرانی۔',
 40, 'Have prescribed liquid nutrition, clean syringe, and lukewarm water ready.', 1, 1),
(8, 'SVC-SUT-08', 'Suture / Staple Removal & Incision Review', 'ٹانکے ہٹانا اور زخم کا معائنہ', 'Wound Care',
 'Sterile post-operative suture or surgical staple removal per East-City Hospital surgeon discharge advice.',
 'سرجن کی ہدایت کے مطابق جراثیم سے پاک طریقے سے ٹانکے ہٹانا اور زخم کی جانچ۔',
 30, 'Keep your surgical discharge summary stating the suture removal date ready for review.', 1, 1)
ON DUPLICATE KEY UPDATE
  name = VALUES(name),
  name_ur = VALUES(name_ur),
  description = VALUES(description);

-- Users (Admins, Doctors, Nurses, Patients in East-City Hospital Karachi East Zone)
INSERT INTO users (id, email, password_hash, full_name, phone, role, preferred_language, is_active) VALUES
(1, 'admin@eastcity.org', 'demo-scrypt-placeholder', 'Tariq Mahmood', '+92-300-5550101', 'admin', 'en', 1),
(2, 'dr.sara@eastcity.org', 'demo-scrypt-placeholder', 'Dr. Sara Khan', '+92-300-5550102', 'doctor', 'en', 1),
(3, 'nurse.ayesha@eastcity.org', 'demo-scrypt-placeholder', 'Nurse Ayesha Siddiqui', '+92-300-5550103', 'nurse', 'en', 1),
(4, 'nurse.bilal@eastcity.org', 'demo-scrypt-placeholder', 'Nurse Bilal Ahmed', '+92-300-5550104', 'nurse', 'roman_ur', 1),
(5, 'nurse.pending@eastcity.org', 'demo-scrypt-placeholder', 'Nurse Zainab Raza', '+92-300-5550105', 'nurse', 'ur', 1),
(6, 'patient.ali@example.com', 'demo-scrypt-placeholder', 'Ali Hassan', '+92-321-5550201', 'patient', 'en', 1),
(7, 'patient.fatima@example.com', 'demo-scrypt-placeholder', 'Fatima Noor', '+92-321-5550202', 'patient', 'ur', 1),
(8, 'admin.coord@eastcity.org', 'demo-scrypt-placeholder', 'Kamran Qureshi', '+92-300-5550106', 'admin', 'en', 1),
(9, 'dr.kamran@eastcity.org', 'demo-scrypt-placeholder', 'Dr. Kamran Farooq', '+92-300-5550107', 'doctor', 'en', 1),
(10, 'dr.mahira@eastcity.org', 'demo-scrypt-placeholder', 'Dr. Mahira Siddiqui', '+92-300-5550108', 'doctor', 'ur', 1),
(11, 'nurse.sana@eastcity.org', 'demo-scrypt-placeholder', 'Nurse Sana Mir', '+92-300-5550109', 'nurse', 'en', 1),
(12, 'nurse.hamza@eastcity.org', 'demo-scrypt-placeholder', 'Nurse Hamza Tariq', '+92-300-5550110', 'nurse', 'roman_ur', 1),
(13, 'nurse.hina@eastcity.org', 'demo-scrypt-placeholder', 'Nurse Hina Javed', '+92-300-5550111', 'nurse', 'en', 1),
(14, 'nurse.usman@eastcity.org', 'demo-scrypt-placeholder', 'Nurse Usman Ghani', '+92-300-5550112', 'nurse', 'roman_ur', 1),
(15, 'patient.zafar@example.com', 'demo-scrypt-placeholder', 'Zafar Iqbal', '+92-321-5550203', 'patient', 'roman_ur', 1),
(16, 'patient.ayesha.b@example.com', 'demo-scrypt-placeholder', 'Ayesha Begum', '+92-321-5550204', 'patient', 'ur', 1),
(17, 'patient.imran@example.com', 'demo-scrypt-placeholder', 'Imran Sheikh', '+92-321-5550205', 'patient', 'en', 1)
ON DUPLICATE KEY UPDATE full_name = VALUES(full_name);

INSERT INTO patient_profiles (
  user_id, date_of_birth, default_address, default_lat, default_lng,
  emergency_contact_name, emergency_contact_phone, mobility_notes
) VALUES
(6, '1978-04-12', 'House 22, Street 9, Mashriqi Society, Ahsanabad Sector 2, Scheme 33, Karachi', 25.0010000, 67.1165000, 'Sana Hassan', '+92-321-5550299', 'Post-discharge knee surgery recovery; ground-floor access opposite Mashriqi Society gate.'),
(7, '1965-09-03', 'Apartment 4B, Sector X, Gulshan-e-Maymar, Scheme 33, Karachi', 25.0180000, 67.1335000, 'Usman Noor', '+92-321-5550288', 'Elevator access available; ring bell twice.'),
(15, '1959-11-20', 'House 14, Street 3, Saadi Town, Scheme 33, Karachi', 24.9798000, 67.1512000, 'Bilal Zafar', '+92-333-5550301', 'COPD respiratory follow-up; elderly patient prefers morning window.'),
(16, '1971-06-15', 'Flat 302, Block B, Gulzar-e-Hijri Sector 15-A, Scheme 33, Karachi', 24.9642000, 67.1235000, 'Farhan Ali', '+92-334-5550302', 'Post-appendectomy suture review; Urdu-speaking household.'),
(17, '1984-02-28', 'Bungalow R-48, Sector Z, Gulshan-e-Maymar, Karachi', 25.0235000, 67.1360000, 'Nadia Imran', '+92-345-5550303', 'Home IV antibiotic course prescribed by East-City Hospital.')
ON DUPLICATE KEY UPDATE default_address = VALUES(default_address);

INSERT INTO doctor_profiles (
  user_id, pmdc_license, department, specialty, verification_status, verified_by, verified_at,
  verification_notes, availability_status, coordination_notes
) VALUES
(2, 'PMDC-48219-P', 'Internal Medicine & Transitional Care', 'Post-Discharge Coordination', 'approved', 1, CURRENT_TIMESTAMP, 'PMDC registry verified.', 'on_duty', 'Monitoring East-City Hospital Ahsanabad Scheme 33 post-surgical & infusion home care queue.'),
(9, 'PMDC-51904-S', 'Emergency & Acute Home Transition', 'Pulmonology & Infusion Oversight', 'approved', 1, CURRENT_TIMESTAMP, 'PMDC Sindh registry verified.', 'on_duty', 'Coordinating respiratory nebulization and IV therapy referrals in Scheme 33 & Gulshan-e-Maymar.'),
(10, 'PMDC-60312-S', 'Surgery & Geriatric Ward', 'Post-Operative Wound Care', 'approved', 8, CURRENT_TIMESTAMP, 'PMDC Sindh registry verified.', 'on_call', 'Reviewing suture removal and wound dressing follow-ups for Karachi East patients.')
ON DUPLICATE KEY UPDATE coordination_notes = VALUES(coordination_notes);

INSERT INTO nurse_profiles (
  user_id, license_number, specialization, years_experience,
  verification_status, verified_by, verified_at, verification_notes,
  is_available, is_online, location_consent_granted, location_consent_at,
  current_lat, current_lng, location_updated_at, fcm_token
) VALUES
(3, 'PNC-RN-77410', 'Infusion & Post-Surgical Nursing', 6, 'approved', 1, CURRENT_TIMESTAMP, 'Pakistan Nursing Council license & East-City Hospital badge verified.', 1, 1, 1, CURRENT_TIMESTAMP, 25.0032000, 67.1195000, CURRENT_TIMESTAMP, 'fcm-demo-nurse-ayesha'),
(4, 'PNC-RN-81204', 'Acute Injections & Wound Care', 4, 'approved', 1, CURRENT_TIMESTAMP, 'Verified East-City outpatient float nurse.', 1, 1, 1, CURRENT_TIMESTAMP, 25.0165000, 67.1310000, CURRENT_TIMESTAMP, 'fcm-demo-nurse-bilal'),
(5, 'PNC-RN-90331', 'Geriatric & Catheter Care', 3, 'pending', NULL, NULL, 'Awaiting Hospital Administrator credential verification.', 0, 0, 0, NULL, 24.9965000, 67.1140000, NULL, NULL),
(11, 'PNC-RN-79812', 'Respiratory & Post-Op Wound Care', 5, 'approved', 1, CURRENT_TIMESTAMP, 'PNC & Bright Nursing College clinical alumna verified.', 1, 1, 1, CURRENT_TIMESTAMP, 24.9785000, 67.1480000, CURRENT_TIMESTAMP, 'fcm-demo-nurse-sana'),
(12, 'PNC-RN-83450', 'Catheter, NG Tube & Emergency Nursing', 7, 'approved', 8, CURRENT_TIMESTAMP, 'Verified senior male registered nurse.', 1, 1, 1, CURRENT_TIMESTAMP, 24.9850000, 67.1240000, CURRENT_TIMESTAMP, 'fcm-demo-nurse-hamza'),
(13, 'PNC-RN-85109', 'IV Therapy & Vitals Monitoring', 4, 'approved', 1, CURRENT_TIMESTAMP, 'Verified East-City Hospital evening shift nurse.', 0, 0, 1, CURRENT_TIMESTAMP, 24.9225000, 67.0890000, CURRENT_TIMESTAMP, 'fcm-demo-nurse-hina'),
(14, 'PNC-RN-91244', 'Injections & Nebulization Care', 2, 'under_review', NULL, NULL, 'Credential document submitted; under Hospital Admin review.', 0, 0, 0, NULL, 25.0190000, 67.0780000, NULL, NULL)
ON DUPLICATE KEY UPDATE current_lat = VALUES(current_lat), current_lng = VALUES(current_lng);

INSERT IGNORE INTO nurse_service_capabilities (nurse_id, service_id) VALUES
(3, 1), (3, 2), (3, 3), (3, 4), (3, 5), (3, 6), (3, 8),
(4, 1), (4, 2), (4, 3), (4, 5), (4, 8),
(5, 1), (5, 3), (5, 4), (5, 5),
(11, 1), (11, 3), (11, 5), (11, 6), (11, 8),
(12, 1), (12, 3), (12, 4), (12, 6), (12, 7),
(13, 1), (13, 2), (13, 3), (13, 5), (13, 8),
(14, 1), (14, 5), (14, 6);

INSERT INTO service_requests (
  id, request_code, patient_id, service_id, assigned_nurse_id, status,
  patient_address, patient_lat, patient_lng, patient_location_consent, patient_location_consent_at,
  preferred_time_window, patient_notes, assistant_draft_used, cancellation_reason, cancelled_by,
  created_at, accepted_at, en_route_at, arrived_at, completed_at, cancelled_at
) VALUES
(1, 'HH-2026-1001', 6, 3, 3, 'Completed', 'House 22, Street 9, Mashriqi Society, Ahsanabad Sector 2, Scheme 33, Karachi', 25.0010000, 67.1165000, 1, DATE_SUB(NOW(), INTERVAL 1 DAY), '10:00 - 11:00', 'Post-operative knee incision dressing change.', 0, NULL, NULL, DATE_SUB(NOW(), INTERVAL 1 DAY), DATE_SUB(NOW(), INTERVAL 1 DAY), DATE_SUB(NOW(), INTERVAL 1 DAY), DATE_SUB(NOW(), INTERVAL 23 HOUR), DATE_SUB(NOW(), INTERVAL 23 HOUR), NULL),
(2, 'HH-2026-1002', 7, 5, 4, 'Completed', 'Apartment 4B, Sector X, Gulshan-e-Maymar, Scheme 33, Karachi', 25.0180000, 67.1335000, 1, DATE_SUB(NOW(), INTERVAL 2 DAY), '16:00 - 17:00', 'Fasting blood glucose & hypertension follow-up check.', 1, NULL, NULL, DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 47 HOUR), DATE_SUB(NOW(), INTERVAL 47 HOUR), NULL),
(3, 'HH-2026-1003', 15, 6, 11, 'Completed', 'House 14, Street 3, Saadi Town, Scheme 33, Karachi', 24.9798000, 67.1512000, 1, DATE_SUB(NOW(), INTERVAL 2 DAY), '09:00 - 10:00', 'Prescribed morning bronchodilator nebulization session.', 1, NULL, NULL, DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 47 HOUR), DATE_SUB(NOW(), INTERVAL 47 HOUR), NULL),
(4, 'HH-2026-1004', 16, 8, NULL, 'Pending', 'Flat 302, Block B, Gulzar-e-Hijri Sector 15-A, Scheme 33, Karachi', 24.9642000, 67.1235000, 1, DATE_SUB(NOW(), INTERVAL 30 MINUTE), '15:00 - 17:00 Today', 'Dr. Mahira discharge summary recommends suture removal today.', 1, NULL, NULL, DATE_SUB(NOW(), INTERVAL 30 MINUTE), NULL, NULL, NULL, NULL, NULL),
(5, 'HH-2026-1005', 17, 1, 12, 'En Route', 'Bungalow R-48, Sector Z, Gulshan-e-Maymar, Karachi', 25.0235000, 67.1360000, 1, DATE_SUB(NOW(), INTERVAL 3 HOUR), '12:00 - 14:00 Today', 'Prescribed Ceftriaxone IV injection (prescription slip at reception).', 0, NULL, NULL, DATE_SUB(NOW(), INTERVAL 3 HOUR), DATE_SUB(NOW(), INTERVAL 30 MINUTE), DATE_SUB(NOW(), INTERVAL 10 MINUTE), NULL, NULL, NULL),
(6, 'HH-2026-1006', 7, 4, NULL, 'Cancelled', 'Apartment 4B, Sector X, Gulshan-e-Maymar, Scheme 33, Karachi', 25.0180000, 67.1335000, 1, DATE_SUB(NOW(), INTERVAL 2 DAY), '18:00 - 19:00', 'Catheter check rescheduled to hospital outpatient clinic.', 0, 'Patient chose in-person outpatient visit at East-City Hospital.', 7, DATE_SUB(NOW(), INTERVAL 2 DAY), NULL, NULL, NULL, NULL, DATE_SUB(NOW(), INTERVAL 47 HOUR))
ON DUPLICATE KEY UPDATE status = VALUES(status);

INSERT IGNORE INTO request_offers (request_id, nurse_id, haversine_distance_km, rank_order, offer_status, responded_at) VALUES
(1, 3, 0.331, 1, 'accepted', DATE_SUB(NOW(), INTERVAL 1 DAY)),
(2, 4, 0.302, 1, 'accepted', DATE_SUB(NOW(), INTERVAL 2 DAY)),
(3, 11, 0.354, 1, 'accepted', DATE_SUB(NOW(), INTERVAL 2 DAY)),
(4, 11, 2.942, 1, 'offered', NULL),
(4, 3, 4.355, 2, 'offered', NULL),
(4, 4, 5.862, 3, 'offered', NULL),
(5, 12, 4.448, 1, 'accepted', DATE_SUB(NOW(), INTERVAL 30 MINUTE)),
(5, 4, 0.928, 2, 'superseded', NULL);

INSERT IGNORE INTO request_messages (request_id, sender_id, sender_role, body, client_msg_id) VALUES
(1, 6, 'patient', 'Gate is opposite Mashriqi Society mosque, green door.', 'seed-msg-1'),
(1, 3, 'nurse', 'Arriving from East-City Hospital Ahsanabad in 5 minutes.', 'seed-msg-2'),
(5, 17, 'patient', 'Security guard at Sector Z barrier has been informed.', 'seed-msg-3'),
(5, 12, 'nurse', 'En route along Gulshan-e-Maymar Avenue, ETA 12 minutes.', 'seed-msg-4');

INSERT INTO audit_logs (actor_id, actor_role, action, target_type, target_id, metadata_json, ip_address) VALUES
(1, 'admin', 'SYSTEM_SEED_INITIALIZED', 'hospital_settings', '1', JSON_OBJECT('hospital', 'East-City Hospital', 'location', 'Ahsanabad Scheme 33, Karachi', 'services', 8, 'users', 17), '127.0.0.1');
