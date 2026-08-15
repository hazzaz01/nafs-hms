<?php

namespace Database\Seeders;

use App\Models\Accountant;
use App\Models\CaseHandler;
use App\Models\Department;
use App\Models\LabTechnician;
use App\Models\Nurse;
use App\Models\Patient;
use App\Models\Pharmacist;
use App\Models\Receptionist;
use App\Models\User;
use Carbon\Carbon;
use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Hash;

class DemoDataSeeder extends Seeder
{
    private Carbon $now;

    public function run(): void
    {
        $this->now = Carbon::now();

        $this->seedRoleUsers();
        $this->seedDoctors();
        $this->seedMedicineCatalog();
        $this->seedLegacyCatalogsAndWorkflows();
        $this->seedExtendedWorkflows();
    }

    private function seedDoctors(): void
    {
        foreach (['Dental', 'Cardiology', 'Neurology', 'Gastroenterology', 'Orthopedics', 'Urology'] as $title) {
            $this->upsert('doctor_departments', ['title' => $title]);
        }

        $this->call(DoctorTableSeeder::class);
    }

    private function seedRoleUsers(): void
    {
        $users = [
            ['role' => 'Patient', 'model' => Patient::class, 'email' => 'patient@nafs.test', 'first_name' => 'Demo', 'last_name' => 'Patient', 'designation' => 'Patient', 'qualification' => null, 'gender' => 0],
            ['role' => 'Nurse', 'model' => Nurse::class, 'email' => 'nurse@nafs.test', 'first_name' => 'Nadia', 'last_name' => 'Akter', 'designation' => 'Senior Nurse', 'qualification' => 'BSc Nursing', 'gender' => 1],
            ['role' => 'Receptionist', 'model' => Receptionist::class, 'email' => 'receptionist@nafs.test', 'first_name' => 'Rafiq', 'last_name' => 'Hasan', 'designation' => 'Receptionist', 'qualification' => 'BBA', 'gender' => 0],
            ['role' => 'Pharmacist', 'model' => Pharmacist::class, 'email' => 'pharmacist@nafs.test', 'first_name' => 'Maliha', 'last_name' => 'Noor', 'designation' => 'Pharmacist', 'qualification' => 'BPharm', 'gender' => 1],
            ['role' => 'Accountant', 'model' => Accountant::class, 'email' => 'accountant@nafs.test', 'first_name' => 'Sabbir', 'last_name' => 'Ahmed', 'designation' => 'Accountant', 'qualification' => 'MCom', 'gender' => 0],
            ['role' => 'Case Manager', 'model' => CaseHandler::class, 'email' => 'case.manager@nafs.test', 'first_name' => 'Farzana', 'last_name' => 'Islam', 'designation' => 'Case Manager', 'qualification' => 'MPH', 'gender' => 1],
            ['role' => 'Lab Technician', 'model' => LabTechnician::class, 'email' => 'lab.technician@nafs.test', 'first_name' => 'Imran', 'last_name' => 'Kabir', 'designation' => 'Lab Technician', 'qualification' => 'BSc MLT', 'gender' => 0],
        ];

        foreach ($users as $data) {
            $department = Department::where('name', $data['role'])->firstOrFail();
            $user = User::updateOrCreate(
                ['email' => $data['email']],
                [
                    'department_id' => $department->id,
                    'first_name' => $data['first_name'],
                    'last_name' => $data['last_name'],
                    'password' => Hash::make('123456'),
                    'designation' => $data['designation'],
                    'phone' => '0170000'.str_pad((string) $department->id, 4, '0', STR_PAD_LEFT),
                    'gender' => $data['gender'],
                    'qualification' => $data['qualification'],
                    'dob' => '1990-01-01',
                    'blood_group' => 'O+',
                    'status' => 1,
                    'language' => 'en',
                    'email_verified_at' => $this->now,
                ]
            );

            $owner = $data['model']::firstOrCreate(['user_id' => $user->id]);
            $user->update(['owner_id' => $owner->id, 'owner_type' => $data['model']]);
            $user->syncRoles([$department->id]);
        }
    }

    private function seedMedicineCatalog(): void
    {
        foreach (['Antipyretics', 'Analgesics', 'Antibiotics'] as $name) {
            $this->upsert('categories', ['name' => $name], ['is_active' => 1]);
        }

        foreach (['Square Pharmaceuticals', 'Beximco Pharma', 'Incepta'] as $name) {
            $this->upsert('brands', ['name' => $name]);
        }

        $medicines = [
            ['name' => 'Paracetamol 500mg', 'category' => 'Antipyretics', 'brand' => 'Square Pharmaceuticals', 'selling_price' => 2.5, 'buying_price' => 1.8, 'quantity' => 500],
            ['name' => 'Naproxen 250mg', 'category' => 'Analgesics', 'brand' => 'Beximco Pharma', 'selling_price' => 8, 'buying_price' => 6, 'quantity' => 250],
            ['name' => 'Azithromycin 500mg', 'category' => 'Antibiotics', 'brand' => 'Incepta', 'selling_price' => 35, 'buying_price' => 28, 'quantity' => 150],
        ];

        foreach ($medicines as $medicine) {
            $this->upsert('medicines', ['name' => $medicine['name']], [
                'category_id' => DB::table('categories')->where('name', $medicine['category'])->value('id'),
                'brand_id' => DB::table('brands')->where('name', $medicine['brand'])->value('id'),
                'selling_price' => $medicine['selling_price'],
                'buying_price' => $medicine['buying_price'],
                'quantity' => $medicine['quantity'],
                'side_effects' => 'Use as directed by the physician.',
                'description' => 'Demo pharmacy stock for workflow simulation.',
                'salt_composition' => $medicine['name'],
            ]);
        }
    }

    private function seedLegacyCatalogsAndWorkflows(): void
    {
        $seeders = [
            'accounts' => AccountTableSeeder::class,
            'bed_types' => BedTypeTableSeeder::class,
            'beds' => BedTableSeeder::class,
            'blood_banks' => BloodBankSeeder::class,
            'blood_donors' => BloodDonorTableSeeder::class,
            'document_types' => DocumentTypesTableSeeder::class,
            'services' => ServiceTableSeeder::class,
            'insurances' => InsuranceTableSeeder::class,
            'packages' => PackageTableSeeder::class,
            'charge_categories' => ChargeCategoryTableSeeder::class,
            'charges' => ChargeTableSeeder::class,
            'radiology_categories' => RadiologyCategoryTableSeeder::class,
            'pathology_categories' => PathologyCategoryTableSeeder::class,
            'radiology_tests' => RadiologyTestTableSeeder::class,
            'pathology_tests' => PathologyTestTableSeeder::class,
            'diagnosis_categories' => DiagnosisCategorySeeder::class,
            'incomes' => IncomeTableSeeder::class,
            'expenses' => ExpenseTableSeeder::class,
            'patient_cases' => CaseTableSeeder::class,
            'advanced_payments' => AdvancedPaymentTableSeeder::class,
            'payments' => PaymentTableSeeder::class,
            'employee_payrolls' => EmployeePayrollTableSeeder::class,
        ];

        foreach ($seeders as $table => $seeder) {
            if (DB::table($table)->doesntExist()) {
                $this->call($seeder);
            }
        }
    }

    private function seedExtendedWorkflows(): void
    {
        $patient = DB::table('patients')->orderBy('id')->first();
        $patientUserId = DB::table('users')->where('owner_type', Patient::class)->where('owner_id', $patient->id)->value('id');
        $doctor = DB::table('doctors')->orderBy('id')->first();
        $doctorDepartmentId = $doctor->doctor_department_id;
        $case = DB::table('patient_cases')->orderBy('id')->first();
        $adminId = DB::table('users')->where('email', 'admin@hms.com')->value('id');

        $this->upsert('appointments', ['problem' => 'DEMO: recurring chest discomfort'], [
            'patient_id' => $patient->id,
            'doctor_id' => $doctor->id,
            'department_id' => $doctorDepartmentId,
            'opd_date' => $this->now->copy()->addDays(2)->setTime(10, 0),
            'is_completed' => 0,
            'custom_field' => null,
            'payment_status' => 1,
            'payment_type' => 1,
        ]);
        $appointmentId = DB::table('appointments')->where('problem', 'DEMO: recurring chest discomfort')->value('id');
        $this->upsert('patient_queues', ['appointment_id' => $appointmentId], ['no' => 1]);

        $this->upsert('notice_boards', ['title' => 'DEMO: Monthly clinical coordination meeting'], ['description' => 'All departments meet in Conference Room A at 10:00 AM.']);
        $this->upsert('enquiries', ['email' => 'visitor.enquiry@nafs.test'], ['full_name' => 'Demo Enquirer', 'contact_no' => '01711111111', 'type' => 1, 'message' => 'Please share the cardiology consultation process.', 'viewed_by' => $adminId, 'status' => 1]);
        $this->upsert('call_logs', ['name' => 'Demo Follow-up Call'], ['phone' => '01712223344', 'date' => $this->now->toDateString(), 'follow_up_date' => $this->now->copy()->addDays(3)->toDateString(), 'note' => 'Confirm diagnostic report collection.', 'call_type' => 1]);
        $this->upsert('visitors', ['name' => 'Demo Patient Attendant'], ['purpose' => 1, 'phone' => '01713334455', 'id_card' => 'NID-DEMO-001', 'no_of_person' => '1', 'date' => $this->now->toDateString(), 'in_time' => '09:00:00', 'out_time' => '10:30:00', 'note' => 'Visiting admitted patient.']);
        $this->upsert('postals', ['reference_no' => 'DEMO-POST-IN-001'], ['from_title' => 'Diagnostic Partner', 'to_title' => 'Hospital Lab', 'date' => $this->now->toDateString(), 'address' => 'Dhaka, Bangladesh', 'type' => 1]);
        $this->upsert('postals', ['reference_no' => 'DEMO-POST-OUT-001'], ['from_title' => 'Hospital Accounts', 'to_title' => 'Insurance Partner', 'date' => $this->now->toDateString(), 'address' => 'Dhaka, Bangladesh', 'type' => 2]);

        $this->upsert('ambulances', ['vehicle_number' => 'DHAKA-METRO-DEMO-01'], ['vehicle_model' => 'Toyota Hiace', 'year_made' => '2022', 'driver_name' => 'Khaled Mia', 'driver_license' => 'DL-DEMO-1001', 'driver_contact' => '01714445566', 'note' => 'Demo emergency ambulance', 'is_available' => 1, 'vehicle_type' => 1]);
        $ambulanceId = DB::table('ambulances')->where('vehicle_number', 'DHAKA-METRO-DEMO-01')->value('id');
        $this->upsert('ambulance_calls', ['patient_id' => $patient->id, 'ambulance_id' => $ambulanceId, 'date' => $this->now->toDateString()], ['driver_name' => 'Khaled Mia', 'amount' => 1500]);

        $this->upsert('item_categories', ['name' => 'Demo Medical Consumables']);
        $itemCategoryId = DB::table('item_categories')->where('name', 'Demo Medical Consumables')->value('id');
        $this->upsert('items', ['name' => 'Disposable Examination Gloves'], ['item_category_id' => $itemCategoryId, 'unit' => 'Box', 'description' => 'Powder-free gloves for clinical use.', 'available_quantity' => 90]);
        $itemId = DB::table('items')->where('name', 'Disposable Examination Gloves')->value('id');
        $this->upsert('item_stocks', ['item_id' => $itemId, 'supplier_name' => 'Demo Medical Supply'], ['item_category_id' => $itemCategoryId, 'store_name' => 'Main Store', 'quantity' => 100, 'purchase_price' => 850, 'description' => 'Initial demo inventory purchase.']);
        $nurseUserId = DB::table('users')->where('email', 'nurse@nafs.test')->value('id');
        $this->upsert('issued_items', ['user_id' => $nurseUserId, 'item_id' => $itemId, 'issued_date' => $this->now->toDateString()], ['department_id' => Department::where('name', 'Nurse')->value('id'), 'issued_by' => 'Demo Store Officer', 'return_date' => null, 'item_category_id' => $itemCategoryId, 'quantity' => 10, 'description' => 'Issued to nursing station.', 'status' => 0]);

        $this->upsert('vaccinations', ['name' => 'Demo Influenza Vaccine'], ['manufactured_by' => 'Demo Biologics', 'brand' => 'FluSafe']);
        $vaccinationId = DB::table('vaccinations')->where('name', 'Demo Influenza Vaccine')->value('id');
        $this->upsert('vaccinated_patients', ['vaccination_serial_number' => 'DEMO-VAC-001'], ['patient_id' => $patient->id, 'vaccination_id' => $vaccinationId, 'dose_number' => '1', 'dose_given_date' => $this->now->copy()->subDays(10), 'description' => 'Demo vaccination record.']);

        $this->upsert('operation_categories', ['name' => 'Demo General Surgery']);
        $operationCategoryId = DB::table('operation_categories')->where('name', 'Demo General Surgery')->value('id');
        $this->upsert('operations', ['name' => 'Demo Minor Wound Repair'], ['operation_category_id' => $operationCategoryId]);

        $this->upsert('birth_reports', ['patient_id' => $patient->id, 'case_id' => $case->case_id], ['doctor_id' => $doctor->id, 'date' => $this->now->copy()->subMonths(3), 'description' => 'Demo birth report for reporting workflow.']);
        $this->upsert('death_reports', ['patient_id' => $patient->id, 'case_id' => $case->case_id], ['doctor_id' => $doctor->id, 'date' => $this->now->copy()->subMonths(2), 'description' => 'Demo historical death report for reporting workflow.']);
        $this->upsert('investigation_reports', ['patient_id' => $patient->id, 'title' => 'DEMO: Complete blood count review'], ['date' => $this->now->copy()->subDay(), 'description' => 'Values are within the expected demo range.', 'doctor_id' => $doctor->id, 'status' => 1]);
        $this->upsert('operation_reports', ['patient_id' => $patient->id, 'case_id' => $case->case_id], ['doctor_id' => $doctor->id, 'date' => $this->now->copy()->subWeek(), 'description' => 'Demo minor procedure completed without complications.']);
        $this->upsert('odontograms', ['patient_id' => $patient->id, 'doctor_id' => $doctor->id], ['odontogram' => json_encode(['18' => 'healthy', '17' => 'filling']), 'description' => 'Demo dental chart.']);

        $this->upsert('opd_patient_departments', ['opd_number' => 'OPD-DEMO-001'], ['patient_id' => $patient->id, 'height' => '170 cm', 'weight' => '68 kg', 'bp' => '120/80', 'symptoms' => 'Intermittent chest discomfort', 'notes' => 'Demo outpatient workflow', 'appointment_date' => $this->now->copy()->addDays(2), 'case_id' => $case->id, 'is_old_patient' => 0, 'doctor_id' => $doctor->id, 'standard_charge' => 800, 'payment_mode' => 1, 'custom_field' => null]);
        $bed = DB::table('beds')->orderBy('id')->first();
        $packageId = DB::table('packages')->orderBy('id')->value('id');
        $insuranceId = DB::table('insurances')->orderBy('id')->value('id');
        $this->upsert('patient_admissions', ['patient_admission_id' => 'ADM-DEMO-001'], ['patient_id' => $patient->id, 'doctor_id' => $doctor->id, 'admission_date' => $this->now->copy()->subDay(), 'discharge_date' => $this->now->copy()->addDays(3), 'package_id' => $packageId, 'insurance_id' => $insuranceId, 'bed_id' => $bed->id, 'policy_no' => 'POL-DEMO-001', 'agent_name' => 'Demo Insurance Agent', 'guardian_name' => 'Demo Guardian', 'guardian_relation' => 'Sibling', 'guardian_contact' => '01715556677', 'guardian_address' => 'Dhaka, Bangladesh', 'status' => 1]);
        $this->upsert('bed_assigns', ['patient_id' => $patient->id, 'case_id' => $case->case_id], ['bed_id' => $bed->id, 'assign_date' => $this->now->copy()->subDay(), 'discharge_date' => $this->now->copy()->addDays(3), 'status' => 1]);
        $this->upsert('ipd_patient_departments', ['ipd_number' => 'IPD-DEMO-001'], ['patient_id' => $patient->id, 'height' => '170 cm', 'weight' => '68 kg', 'bp' => '120/80', 'symptoms' => 'Observation after procedure', 'notes' => 'Demo inpatient workflow', 'admission_date' => $this->now->copy()->subDay(), 'case_id' => $case->id, 'is_old_patient' => 0, 'doctor_id' => $doctor->id, 'bed_type_id' => $bed->bed_type, 'bed_id' => $bed->id, 'custom_field' => null]);

        $accountId = DB::table('accounts')->orderBy('id')->value('id');
        $this->upsert('invoices', ['invoice_id' => 'INV-DEMO-001'], ['patient_id' => $patient->id, 'invoice_date' => $this->now->toDateString(), 'amount' => 1500, 'discount' => 100, 'status' => 1]);
        $invoiceId = DB::table('invoices')->where('invoice_id', 'INV-DEMO-001')->value('id');
        $this->upsert('invoice_items', ['invoice_id' => $invoiceId, 'description' => 'Demo consultation and diagnostics'], ['account_id' => $accountId, 'quantity' => 1, 'price' => 1500, 'total' => 1500]);
        $this->upsert('bills', ['bill_id' => 'BILL-DEMO-001'], ['patient_id' => $patient->id, 'patient_admission_id' => 'ADM-DEMO-001', 'bill_date' => $this->now, 'amount' => 3200, 'status' => 'Paid', 'payment_mode' => 'Cash']);
        $billId = DB::table('bills')->where('bill_id', 'BILL-DEMO-001')->value('id');
        $this->upsert('bill_items', ['bill_id' => $billId, 'item_name' => 'Demo room and clinical charges'], ['qty' => 1, 'price' => 3200, 'amount' => 3200]);

        $documentTypeId = DB::table('document_types')->orderBy('id')->value('id');
        $this->upsert('documents', ['title' => 'DEMO: Patient consent form'], ['document_type_id' => $documentTypeId, 'patient_id' => $patient->id, 'uploaded_by' => $adminId]);
        $this->upsert('doctor_opd_charges', ['doctor_id' => $doctor->id], ['standard_charge' => 800]);

        $this->upsert('prescriptions', ['patient_id' => $patient->id, 'doctor_id' => $doctor->id], ['food_allergies' => 'None reported', 'high_blood_pressure' => 'No', 'diabetic' => 'No', 'medical_history' => 'Demo clinical history', 'current_medication' => 'None', 'status' => 1, 'plus_rate' => '76', 'temperature' => '98.4 F', 'problem_description' => 'Intermittent chest discomfort', 'test' => 'ECG and CBC', 'advice' => 'Rest, hydrate, and return with reports.', 'next_visit_qty' => '7', 'next_visit_time' => 'days']);
        $prescriptionId = DB::table('prescriptions')->where('patient_id', $patient->id)->where('doctor_id', $doctor->id)->value('id');
        $medicineId = DB::table('medicines')->where('name', 'Paracetamol 500mg')->value('id');
        $this->upsert('prescriptions_medicines', ['prescription_id' => $prescriptionId, 'medicine' => $medicineId], ['dosage' => '1 tablet', 'day' => '3 days', 'time' => 'After meals', 'comment' => 'Use only if needed for pain or fever.']);

        $diagnosisCategoryId = DB::table('diagnosis_categories')->orderBy('id')->value('id');
        $this->upsert('patient_diagnosis_tests', ['report_number' => 'DIAG-DEMO-001'], ['patient_id' => $patient->id, 'doctor_id' => $doctor->id, 'category_id' => $diagnosisCategoryId]);
        $diagnosisId = DB::table('patient_diagnosis_tests')->where('report_number', 'DIAG-DEMO-001')->value('id');
        $this->upsert('patient_diagnosis_properties', ['patient_diagnosis_id' => $diagnosisId, 'property_name' => 'Hemoglobin'], ['property_value' => '13.8 g/dL']);

        $bloodDonorId = DB::table('blood_donors')->orderBy('id')->value('id');
        $this->upsert('blood_donations', ['blood_donor_id' => $bloodDonorId], ['bags' => 2]);
        $this->upsert('blood_issues', ['doctor_id' => $doctor->id, 'donor_id' => $bloodDonorId, 'patient_id' => $patient->id], ['issue_date' => $this->now->copy()->subDays(2), 'amount' => 1200, 'remarks' => 'Demo blood issue for an admitted patient.']);

        $this->upsert('purchase_medicines', ['purchase_no' => 'PUR-DEMO-001'], ['tax' => 5, 'total' => 2800, 'net_amount' => 2940, 'payment_type' => 1, 'payment_status' => 1, 'discount' => 0, 'note' => 'Demo pharmacy purchase', 'payment_note' => 'Paid in cash']);
        $purchaseId = DB::table('purchase_medicines')->where('purchase_no', 'PUR-DEMO-001')->value('id');
        $this->upsert('purchased_medicines', ['purchase_medicines_id' => $purchaseId, 'medicine_id' => $medicineId], ['expiry_date' => $this->now->copy()->addYear(), 'lot_no' => 'LOT-DEMO-001', 'tax' => 5, 'quantity' => 100, 'amount' => 2800]);
        $this->upsert('medicine_bills', ['bill_number' => 'MED-BILL-DEMO-001'], ['patient_id' => $patient->id, 'doctor_id' => $doctor->id, 'model_type' => Patient::class, 'model_id' => (string) $patient->id, 'discount' => 0, 'net_amount' => 25, 'total' => 25, 'tax_amount' => 0, 'payment_status' => 1, 'payment_type' => 1, 'note' => 'Demo pharmacy sale', 'bill_date' => $this->now]);
        $medicineBillId = DB::table('medicine_bills')->where('bill_number', 'MED-BILL-DEMO-001')->value('id');
        $this->upsert('sale_medicines', ['medicine_bill_id' => $medicineBillId, 'medicine_id' => $medicineId], ['sale_quantity' => 10, 'sale_price' => 2.5, 'tax' => 0, 'expiry_date' => $this->now->copy()->addYear(), 'amount' => 25]);
        $this->upsert('used_medicines', ['medicine_id' => $medicineId, 'model_id' => $medicineBillId, 'model_type' => 'App\\Models\\MedicineBill'], ['stock_used' => 10]);

        $this->upsert('live_consultations', ['meeting_id' => 'DEMO-CONSULT-001'], ['doctor_id' => $doctor->id, 'patient_id' => $patient->id, 'consultation_title' => 'Demo follow-up consultation', 'consultation_date' => $this->now->copy()->addDays(4), 'host_video' => 1, 'participant_video' => 1, 'consultation_duration_minutes' => '30', 'type' => 'OPD', 'type_number' => 'OPD-DEMO-001', 'created_by' => (string) $adminId, 'status' => 0, 'description' => 'Demo online follow-up.', 'meta' => json_encode(['join_url' => '#']), 'time_zone' => 'Asia/Dhaka', 'password' => 'demo123', 'platform_type' => 'zoom']);
        $this->upsert('live_meetings', ['meeting_id' => 'DEMO-MEETING-001'], ['consultation_title' => 'Demo staff handover', 'consultation_date' => $this->now->copy()->addDays(1), 'consultation_duration_minutes' => '30', 'host_video' => 1, 'participant_video' => 1, 'description' => 'Daily clinical handover simulation.', 'created_by' => (string) $adminId, 'meta' => json_encode(['join_url' => '#']), 'time_zone' => 'Asia/Dhaka', 'password' => 'demo123', 'status' => 0]);
        $liveMeetingId = DB::table('live_meetings')->where('meeting_id', 'DEMO-MEETING-001')->value('id');
        $this->upsert('live_meetings_candidates', ['user_id' => $nurseUserId, 'live_meeting_id' => $liveMeetingId]);

        $this->upsert('mails', ['to' => 'patient@nafs.test', 'subject' => 'DEMO: Appointment preparation'], ['message' => 'Please arrive 15 minutes early and bring prior reports.', 'attachments' => null, 'user_id' => $adminId]);
        $this->upsert('sms', ['send_to' => $patientUserId, 'send_by' => $adminId], ['phone_number' => '01700000003', 'message' => 'DEMO: Your hospital appointment is confirmed.']);
        $this->upsert('testimonials', ['name' => 'Demo Patient'], ['description' => 'The appointment and diagnostic workflow was clear and easy to follow.']);
        $this->upsert('transactions', ['stripe_transaction_id' => 'DEMO-CASH-TXN-001'], ['amount' => 1500, 'user_id' => $patientUserId, 'status' => 'succeeded', 'meta' => json_encode(['type' => 'demo', 'payment_method' => 'cash'])]);

        $this->upsert('complaints', ['patient_id' => $patientUserId, 'title' => 'DEMO: Waiting-area feedback'], ['description' => 'Please add clearer directions near the diagnostic wing.', 'status' => 1, 'response' => 'Signage request has been sent to facilities.', 'resolved_by' => $adminId, 'resolved_at' => $this->now]);
    }

    private function upsert(string $table, array $identity, array $values = []): void
    {
        DB::table($table)->updateOrInsert($identity, array_merge($values, [
            'created_at' => $this->now,
            'updated_at' => $this->now,
        ]));
    }
}
