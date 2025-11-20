using System.Data.SqlClient;
using System.Data;
using Microsoft.AspNetCore.Mvc;
using Address_Book.Models;   // <-- Make sure your CountryModel namespace is correct

namespace Address_Book.Controllers
{
    public class CountryController : Controller
    {
        private readonly IConfiguration configuration;

        public CountryController(IConfiguration _configuration)
        {
            configuration = _configuration;
        }

        // ==============================
        // COUNTRY LIST
        // ==============================
        public IActionResult CountryList()
        {
            string connectionString = configuration.GetConnectionString("ConnectionString");
            SqlConnection connection = new SqlConnection(connectionString);
            connection.Open();

            SqlCommand command = connection.CreateCommand();
            command.CommandType = CommandType.StoredProcedure;
            command.CommandText = "SP_GetAllCountries";

            SqlDataReader reader = command.ExecuteReader();
            DataTable table = new DataTable();
            table.Load(reader);

            return View(table);
        }

        // ==============================
        // LOAD ADD COUNTRY PAGE
        // ==============================
        public IActionResult AddCountry()
        {
            return View();
        }

        // ==============================
        // SUBMIT COUNTRY (POST)
        // ==============================
        [HttpPost]
        [ValidateAntiForgeryToken]
        public IActionResult SubmitCountry(CountryModel model)
        {
            if (!ModelState.IsValid)
            {
                return View("AddCountry", model);
            }

            string connectionString = configuration.GetConnectionString("ConnectionString");

            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                connection.Open();

                SqlCommand cmd = new SqlCommand("SP_InsertCountry", connection);
                cmd.CommandType = CommandType.StoredProcedure;

                cmd.Parameters.AddWithValue("@CountryName", model.CountryName);
                cmd.Parameters.AddWithValue("@CountryCode", model.CountryCode);

                cmd.ExecuteNonQuery();
            }

            return RedirectToAction("CountryList");
        }
    }
}
