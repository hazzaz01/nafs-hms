# Demo accounts

Run the connected demo dataset with:

```bash
php artisan db:seed --class=DemoDataSeeder
```

The existing admin account uses `123456789`. All other demo accounts use `123456`.

| Role | Email |
| --- | --- |
| Admin | `admin@hms.com` |
| Doctor | `kamal.hossain@nafs.test` |
| Patient | `patient@nafs.test` |
| Nurse | `nurse@nafs.test` |
| Receptionist | `receptionist@nafs.test` |
| Pharmacist | `pharmacist@nafs.test` |
| Accountant | `accountant@nafs.test` |
| Case Manager | `case.manager@nafs.test` |
| Lab Technician | `lab.technician@nafs.test` |

The seeder is idempotent: it updates its named demo records and preserves records entered through the application.
