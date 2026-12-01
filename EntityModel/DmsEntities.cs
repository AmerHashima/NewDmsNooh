using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace NEWDMS.EntityModel
{
    [Table("BRANCH")]
    public class Branch
    {
        [Key] [Column("BRANCH_NO")] public int Id { get; set; }
        [Required, MaxLength(150)] [Column("BRANCH_NAME")] public string Name { get; set; }
        [MaxLength(300)] [Column("ADDRESS")] public string Address { get; set; }
        [MaxLength(30)] [Column("PHONE")] public string Phone { get; set; }
        [Column("IS_ACTIVE")] public bool IsActive { get; set; } = true;
        public virtual ICollection<Employee> Employees { get; set; } = new HashSet<Employee>();
        public virtual ICollection<Patient> Patients { get; set; } = new HashSet<Patient>();
    }

    [Table("EMPLOYEE")]
    public class Employee
    {
        [Key] [Column("EMP_ID")] public int Id { get; set; }
        [Required, MaxLength(200)] [Column("EMP_NAME")] public string Name { get; set; }
        [MaxLength(100)] [Column("JOB_TITLE")] public string JobTitle { get; set; }
        [Column("BRANCH_NO")] public int BranchId { get; set; }
        [Column("IS_DOCTOR")] public bool IsDoctor { get; set; }
        [Column("IS_ACTIVE")] public bool IsActive { get; set; } = true;
        [ForeignKey(nameof(BranchId))] public virtual Branch Branch { get; set; }
    }

    [Table("PATIENT_FILE")]
    public class Patient
    {
        [Key] [Column("PF_SEQ")] public long Id { get; set; }
        [Required, MaxLength(50)] [Column("FILE_NO")] public string FileNo { get; set; }
        [Column("BRANCH_NO")] public int BranchId { get; set; }
        [MaxLength(200)] [Column("NAME")] public string NameEnglish { get; set; }
        [MaxLength(200)] [Column("NAME_AR")] public string NameArabic { get; set; }
        [MaxLength(30)] [Column("CIVIL_ID")] public string CivilId { get; set; }
        [MaxLength(30)] [Column("PATIENT_MOBILE")] public string Mobile1 { get; set; }
        [MaxLength(30)] [Column("PATIENT_MOBILE2")] public string Mobile2 { get; set; }
        [MaxLength(20)] [Column("GENDER")] public string Gender { get; set; }
        [MaxLength(100)] [Column("NATIONALITY")] public string Nationality { get; set; }
        [Column("BIRTH_DATE")] public DateTime? BirthDate { get; set; }
        [Column("FILE_DATE")] public DateTime FileDate { get; set; } = DateTime.Now;
        [MaxLength(100)] [Column("STATE")] public string State { get; set; }
        [MaxLength(100)] [Column("AREA")] public string Area { get; set; }
        [MaxLength(20)] [Column("BLOODTYPE")] public string BloodType { get; set; }
        [Column("NOTE")] public string Notes { get; set; }
        [Column("IS_DIABTIC")] public bool IsDiabetic { get; set; }
        [Column("IS_PREGNANT")] public bool IsPregnant { get; set; }
        [Column("IS_HIGH_BLOOD_PRESSURE")] public bool HasHighBloodPressure { get; set; }
        [Column("CREATED_DATE")] public DateTime CreatedDate { get; set; } = DateTime.Now;
        [MaxLength(100)] [Column("CREATED_BY")] public string CreatedBy { get; set; }
        [ForeignKey(nameof(BranchId))] public virtual Branch Branch { get; set; }
        public virtual ICollection<Appointment> Appointments { get; set; } = new HashSet<Appointment>();
        public virtual ICollection<Invoice> Invoices { get; set; } = new HashSet<Invoice>();
        public virtual ICollection<TreatmentPlan> TreatmentPlans { get; set; } = new HashSet<TreatmentPlan>();
    }

    [Table("APPOINTMENT")]
    public class Appointment
    {
        [Key] [Column("APPT_SEQ")] public long Id { get; set; }
        [Column("PF_SEQ")] public long PatientId { get; set; }
        [Column("EMP_ID")] public int DoctorId { get; set; }
        [Column("BRANCH_NO")] public int BranchId { get; set; }
        [Column("APPT_DATE")] public DateTime AppointmentDate { get; set; }
        [Column("DURATION")] public int DurationMinutes { get; set; }
        [MaxLength(30)] [Column("STATUS")] public string Status { get; set; }
        [MaxLength(30)] [Column("REGISTERED_WAY")] public string RegisteredWay { get; set; }
        [MaxLength(100)] [Column("APPT_NATURE")] public string Nature { get; set; }
        [MaxLength(30)] [Column("CALL_STATUS")] public string CallStatus { get; set; }
        [Column("REGISTRATION_NOTE")] public string RegistrationNote { get; set; }
        [Column("CANCEL_REASON")] public string CancelReason { get; set; }
        [Column("CREATED_DATE")] public DateTime CreatedDate { get; set; } = DateTime.Now;
        [ForeignKey(nameof(PatientId))] public virtual Patient Patient { get; set; }
        [ForeignKey(nameof(DoctorId))] public virtual Employee Doctor { get; set; }
        [ForeignKey(nameof(BranchId))] public virtual Branch Branch { get; set; }
    }

    [Table("TREATMENT_CATEGORY")]
    public class TreatmentCategory
    {
        [Key] [Column("CATEGORY_ID")] public int Id { get; set; }
        [Required, MaxLength(150)] [Column("CATEGORY_NAME")] public string Name { get; set; }
        public virtual ICollection<Treatment> Treatments { get; set; } = new HashSet<Treatment>();
    }

    [Table("TREATMENT")]
    public class Treatment
    {
        [Key] [Column("TREATMENT_ID")] public int Id { get; set; }
        [Column("CATEGORY_ID")] public int CategoryId { get; set; }
        [Required, MaxLength(200)] [Column("TREATMENT_NAME")] public string Name { get; set; }
        [MaxLength(50)] [Column("TCODE")] public string Code { get; set; }
        [Column("PRICE", TypeName = "money")] public decimal Price { get; set; }
        [Column("IS_ACTIVE")] public bool IsActive { get; set; } = true;
        [ForeignKey(nameof(CategoryId))] public virtual TreatmentCategory Category { get; set; }
    }

    [Table("TREATMENT_PLAN")]
    public class TreatmentPlan
    {
        [Key] [Column("PLAN_ID")] public long Id { get; set; }
        [Column("PF_SEQ")] public long PatientId { get; set; }
        [Column("DOCTOR_ID")] public int DoctorId { get; set; }
        [Column("PLAN_DATE")] public DateTime PlanDate { get; set; } = DateTime.Now;
        [MaxLength(30)] [Column("STATUS")] public string Status { get; set; }
        [ForeignKey(nameof(PatientId))] public virtual Patient Patient { get; set; }
        [ForeignKey(nameof(DoctorId))] public virtual Employee Doctor { get; set; }
        public virtual ICollection<TreatmentPlanItem> Items { get; set; } = new HashSet<TreatmentPlanItem>();
    }

    [Table("TREATMENT_PLAN_ITEM")]
    public class TreatmentPlanItem
    {
        [Key] [Column("ITEM_ID")] public long Id { get; set; }
        [Column("PLAN_ID")] public long PlanId { get; set; }
        [Column("TREATMENT_ID")] public int TreatmentId { get; set; }
        [MaxLength(20)] [Column("TOOTH_NO")] public string ToothNo { get; set; }
        [Column("QTY")] public int Quantity { get; set; } = 1;
        [Column("UNIT_PRICE", TypeName = "money")] public decimal UnitPrice { get; set; }
        [MaxLength(30)] [Column("STATUS")] public string Status { get; set; }
        [ForeignKey(nameof(PlanId))] public virtual TreatmentPlan Plan { get; set; }
        [ForeignKey(nameof(TreatmentId))] public virtual Treatment Treatment { get; set; }
    }

    [Table("INVOICE")]
    public class Invoice
    {
        [Key] [Column("INVOICE_ID")] public long Id { get; set; }
        [Column("PF_SEQ")] public long PatientId { get; set; }
        [Column("BRANCH_NO")] public int BranchId { get; set; }
        [Column("INVOICE_DATE")] public DateTime InvoiceDate { get; set; } = DateTime.Now;
        [MaxLength(30)] [Column("INVOICE_TYPE")] public string InvoiceType { get; set; }
        [Column("TOTAL_AMOUNT", TypeName = "money")] public decimal TotalAmount { get; set; }
        [Column("DISCOUNT_AMOUNT", TypeName = "money")] public decimal DiscountAmount { get; set; }
        [Column("PAID_AMOUNT", TypeName = "money")] public decimal PaidAmount { get; set; }
        [MaxLength(30)] [Column("STATUS")] public string Status { get; set; }
        [ForeignKey(nameof(PatientId))] public virtual Patient Patient { get; set; }
        [ForeignKey(nameof(BranchId))] public virtual Branch Branch { get; set; }
        public virtual ICollection<InvoiceItem> Items { get; set; } = new HashSet<InvoiceItem>();
        public virtual ICollection<Payment> Payments { get; set; } = new HashSet<Payment>();
    }

    [Table("INVOICE_ITEM")]
    public class InvoiceItem
    {
        [Key] [Column("ITEM_ID")] public long Id { get; set; }
        [Column("INVOICE_ID")] public long InvoiceId { get; set; }
        [Column("TREATMENT_ID")] public int? TreatmentId { get; set; }
        [Required, MaxLength(250)] [Column("DESCRIPTION")] public string Description { get; set; }
        [Column("QTY")] public int Quantity { get; set; } = 1;
        [Column("UNIT_PRICE", TypeName = "money")] public decimal UnitPrice { get; set; }
        [ForeignKey(nameof(InvoiceId))] public virtual Invoice Invoice { get; set; }
        [ForeignKey(nameof(TreatmentId))] public virtual Treatment Treatment { get; set; }
    }

    [Table("PAYMENT")]
    public class Payment
    {
        [Key] [Column("PAYMENT_ID")] public long Id { get; set; }
        [Column("INVOICE_ID")] public long InvoiceId { get; set; }
        [Column("AMOUNT", TypeName = "money")] public decimal Amount { get; set; }
        [Column("PAYMENT_DATE")] public DateTime PaymentDate { get; set; } = DateTime.Now;
        [MaxLength(30)] [Column("PAYMENT_METHOD")] public string PaymentMethod { get; set; }
        [MaxLength(100)] [Column("RECEIVED_BY")] public string ReceivedBy { get; set; }
        [ForeignKey(nameof(InvoiceId))] public virtual Invoice Invoice { get; set; }
    }

    [Table("PATIENT_ADVANCE_ACCOUNT")]
    public class AdvanceAccount
    {
        [Key] [Column("PAA_SEQ")] public long Id { get; set; }
        [Index("UX_ADVANCE_PATIENT", IsUnique = true)] [Column("PF_SEQ")] public long PatientId { get; set; }
        [Column("ACCOUNT_BASE", TypeName = "money")] public decimal OpeningBalance { get; set; }
        [Column("ACCOUNT_BALANCE", TypeName = "money")] public decimal Balance { get; set; }
        [Column("ACCOUNT_CREATION_DATE")] public DateTime CreatedDate { get; set; } = DateTime.Now;
        [ForeignKey(nameof(PatientId))] public virtual Patient Patient { get; set; }
        public virtual ICollection<AccountTransaction> Transactions { get; set; } = new HashSet<AccountTransaction>();
    }

    [Table("ACCOUNT_INFO")]
    public class AccountTransaction
    {
        [Key] [Column("TRANSACTION_ID")] public long Id { get; set; }
        [Column("PAA_SEQ")] public long AdvanceAccountId { get; set; }
        [MaxLength(20)] [Column("TRX_TYPE")] public string TransactionType { get; set; }
        [Column("BALANCE_BEFORE", TypeName = "money")] public decimal BalanceBefore { get; set; }
        [Column("AMOUNT", TypeName = "money")] public decimal Amount { get; set; }
        [Column("BALANCE_AFTER", TypeName = "money")] public decimal BalanceAfter { get; set; }
        [Column("TRX_DATE")] public DateTime TransactionDate { get; set; } = DateTime.Now;
        [MaxLength(100)] [Column("TRX_BY")] public string TransactionBy { get; set; }
        [ForeignKey(nameof(AdvanceAccountId))] public virtual AdvanceAccount AdvanceAccount { get; set; }
    }

    [Table("INSURANCE_COMPANY")]
    public class InsuranceCompany
    {
        [Key] [Column("COMPANY_ID")] public int Id { get; set; }
        [Required, MaxLength(200)] [Column("COMPANY_NAME")] public string Name { get; set; }
        [Column("IS_ACTIVE")] public bool IsActive { get; set; } = true;
        public virtual ICollection<InsuranceProcedure> Procedures { get; set; } = new HashSet<InsuranceProcedure>();
    }

    [Table("INSURANCE_PROCEDURE")]
    public class InsuranceProcedure
    {
        [Key] [Column("IP_SEQ")] public long Id { get; set; }
        [Column("COMPANY_ID")] public int CompanyId { get; set; }
        [Column("TREATMENT_ID")] public int TreatmentId { get; set; }
        [MaxLength(100)] [Column("CATEGORY")] public string Category { get; set; }
        [Column("INSU_PRICE", TypeName = "money")] public decimal InsurancePrice { get; set; }
        [ForeignKey(nameof(CompanyId))] public virtual InsuranceCompany Company { get; set; }
        [ForeignKey(nameof(TreatmentId))] public virtual Treatment Treatment { get; set; }
    }

    [Table("LAB_REQUEST")]
    public class LabRequest
    {
        [Key] [Column("REQUEST_ID")] public long Id { get; set; }
        [Column("PF_SEQ")] public long PatientId { get; set; }
        [Column("DOCTOR_ID")] public int DoctorId { get; set; }
        [Column("REQUEST_DATE")] public DateTime RequestDate { get; set; } = DateTime.Now;
        [MaxLength(30)] [Column("STATUS")] public string Status { get; set; }
        [Column("DETAILS")] public string Details { get; set; }
        [ForeignKey(nameof(PatientId))] public virtual Patient Patient { get; set; }
        [ForeignKey(nameof(DoctorId))] public virtual Employee Doctor { get; set; }
    }
}

