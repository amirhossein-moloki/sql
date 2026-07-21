# Database Relationship Explanation


## Users - Patients

Relationship:

One To One


دلیل:

هر بیمار یک حساب کاربری دارد
و هر حساب فقط متعلق به یک بیمار است.



## WorkingDays - WorkingShifts

Relationship:

One To Many


دلیل:

یک روز کاری می‌تواند چند شیفت داشته باشد.



## Patients - Appointments

Relationship:

One To Many


دلیل:

یک بیمار می‌تواند چندین نوبت در تاریخ‌های مختلف داشته باشد.



## WorkingShifts - Appointments

Relationship:

One To Many


دلیل:

در یک شیفت چندین زمان مراجعه وجود دارد.



## Appointments - Payments

Relationship:

One To One


دلیل:

برای هر نوبت یک پرداخت ثبت می‌شود.
