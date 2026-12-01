using System.Data.Entity;
using System.Data.Entity.ModelConfiguration.Conventions;

namespace NEWDMS.EntityModel
{
    public class DmsDbContext : DbContext
    {
        public const string LocalConnectionString =
            "Data Source=.;Initial Catalog=NEWDMS_Local;Integrated Security=True;MultipleActiveResultSets=True;TrustServerCertificate=True";

        public DmsDbContext() : base(LocalConnectionString) { }

        public DbSet<Branch> Branches { get; set; }
        public DbSet<Employee> Employees { get; set; }
        public DbSet<Patient> Patients { get; set; }
        public DbSet<Appointment> Appointments { get; set; }
        public DbSet<TreatmentCategory> TreatmentCategories { get; set; }
        public DbSet<Treatment> Treatments { get; set; }
        public DbSet<TreatmentPlan> TreatmentPlans { get; set; }
        public DbSet<TreatmentPlanItem> TreatmentPlanItems { get; set; }
        public DbSet<Invoice> Invoices { get; set; }
        public DbSet<InvoiceItem> InvoiceItems { get; set; }
        public DbSet<Payment> Payments { get; set; }
        public DbSet<AdvanceAccount> AdvanceAccounts { get; set; }
        public DbSet<AccountTransaction> AccountTransactions { get; set; }
        public DbSet<InsuranceCompany> InsuranceCompanies { get; set; }
        public DbSet<InsuranceProcedure> InsuranceProcedures { get; set; }
        public DbSet<LabRequest> LabRequests { get; set; }

        protected override void OnModelCreating(DbModelBuilder modelBuilder)
        {
            modelBuilder.Conventions.Remove<PluralizingTableNameConvention>();
            // Clinical and financial history must never be cascade-deleted.
            // This also avoids SQL Server's multiple-cascade-path restriction.
            modelBuilder.Conventions.Remove<OneToManyCascadeDeleteConvention>();
            modelBuilder.Entity<Patient>().HasIndex(x => new { x.BranchId, x.FileNo }).IsUnique();
            modelBuilder.Entity<Patient>().HasIndex(x => x.CivilId);
            modelBuilder.Entity<Appointment>().HasIndex(x => new { x.DoctorId, x.AppointmentDate });
            modelBuilder.Entity<Invoice>().HasIndex(x => new { x.PatientId, x.InvoiceDate });
            base.OnModelCreating(modelBuilder);
        }
    }

    public class DmsLocalInitializer : CreateDatabaseIfNotExists<DmsDbContext>
    {
        protected override void Seed(DmsDbContext context)
        {
            var branch = new Branch { Name = "Main Branch", Address = "Local development database" };
            context.Branches.Add(branch);
            context.TreatmentCategories.Add(new TreatmentCategory { Name = "General Dentistry" });
            context.InsuranceCompanies.Add(new InsuranceCompany { Name = "Cash / Self Pay" });
            context.SaveChanges();
            base.Seed(context);
        }
    }
}

