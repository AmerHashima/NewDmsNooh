using System;
using System.Data.Entity;
using System.Linq;

namespace NEWDMS.EntityModel
{
    public static class CreateLocalDatabase
    {
        public static void Main()
        {
            Database.SetInitializer(new DmsLocalInitializer());
            using (var context = new DmsDbContext())
            {
                context.Database.Initialize(false);
                Console.WriteLine("Database: " + context.Database.Connection.Database);
                Console.WriteLine("Server: " + context.Database.Connection.DataSource);
                Console.WriteLine("Branches: " + context.Branches.Count());
            }
        }
    }
}

