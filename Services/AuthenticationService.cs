using System;
using System.Linq;
using System.Threading.Tasks;
using Microsoft.EntityFrameworkCore;
using MyDailyJournal.Data;
using MyDailyJournal.Models;
using MyDailyJournal.Helpers;
using Microsoft.Extensions.Logging;

namespace MyDailyJournal.MauiBlazor.Services
{
    public class AuthenticationService
    {
        private readonly JournalDbContext _db;
        private readonly ILogger<AuthenticationService> _logger;
        private bool _isAuthenticated = false;

        // ✅ Inject DbContext and Logger
        public AuthenticationService(JournalDbContext db, ILogger<AuthenticationService> logger)
        {
            _db = db;
            _logger = logger;
        }

        // Check if user is authenticated
        public bool IsAuthenticated => _isAuthenticated;

        // Check if app is being set up for the first time
        public async Task<bool> IsFirstTimeSetup()
        {
            return !await _db.UserSecurity.AnyAsync();
        }

        // Create a new PIN
        public async Task<bool> CreatePin(string pin)
        {
            try
            {
                if (pin.Length < 4 || pin.Length > 6 || !pin.All(char.IsDigit))
                {
                    _logger.LogWarning("PIN validation failed: Length={Length}, IsDigit={IsDigit}", pin.Length, pin.All(char.IsDigit));
                    return false;
                }

                var security = new UserSecurity
                {
                    UserId = "primary_user",
                    PinHash = PasswordHelper.HashPassword(pin),
                    PasswordHash = null,
                    IsUsingPin = true,
                    AutoLockMinutes = 15,
                    CreatedAt = DateTime.Now,
                    UpdatedAt = DateTime.Now
                };

                _db.UserSecurity.Add(security);
                await _db.SaveChangesAsync();

                _isAuthenticated = true;
                return true;
            }
            catch (Exception ex)
            {
                _logger.LogError(ex, "ERROR in CreatePin");
                return false;
            }
        }

        // Create a new Password
        public async Task<bool> CreatePassword(string password)
        {
            try
            {
                // Validate password (minimum 6 characters)
                if (string.IsNullOrWhiteSpace(password) || password.Length < 6)
                    return false;

                var security = new UserSecurity
                {
                    UserId = "primary_user",
                    PinHash = null,
                    PasswordHash = PasswordHelper.HashPassword(password),
                    IsUsingPin = false,
                    AutoLockMinutes = 15,
                    CreatedAt = DateTime.Now,
                    UpdatedAt = DateTime.Now
                };

                _db.UserSecurity.Add(security);
                await _db.SaveChangesAsync();

                _isAuthenticated = true;
                return true;
            }
            catch
            {
                return false;
            }
        }

        // Validate an existing PIN
        public async Task<bool> ValidatePin(string pin)
        {
            try
            {
                var security = await _db.UserSecurity
                    .FirstOrDefaultAsync(s => s.UserId == "primary_user");

                if (security == null || string.IsNullOrEmpty(security.PinHash))
                    return false;

                bool isValid = PasswordHelper.VerifyPassword(pin, security.PinHash);
                if (isValid)
                {
                    _isAuthenticated = true;
                }
                return isValid;
            }
            catch
            {
                return false;
            }
        }

        // Validate an existing Password
        public async Task<bool> ValidatePassword(string password)
        {
            try
            {
                var security = await _db.UserSecurity
                    .FirstOrDefaultAsync(s => s.UserId == "primary_user");

                if (security == null || string.IsNullOrEmpty(security.PasswordHash))
                    return false;

                bool isValid = PasswordHelper.VerifyPassword(password, security.PasswordHash);
                if (isValid)
                {
                    _isAuthenticated = true;
                }
                return isValid;
            }
            catch
            {
                return false;
            }
        }

        // Get the authentication method (PIN or Password)
        public async Task<bool> IsUsingPin()
        {
            try
            {
                var security = await _db.UserSecurity
                    .FirstOrDefaultAsync(s => s.UserId == "primary_user");

                return security?.IsUsingPin ?? true; // Default to PIN if not set
            }
            catch
            {
                return true;
            }
        }

        // Logout
        public void Logout()
        {
            _isAuthenticated = false;
        }

        // Change the PIN
        public async Task<bool> ChangePin(string oldPin, string newPin)
        {
            try
            {
                var security = await _db.UserSecurity
                    .FirstOrDefaultAsync(s => s.UserId == "primary_user");

                if (security == null)
                    return false;

                // Verify old PIN
                if (!PasswordHelper.VerifyPassword(oldPin, security.PinHash))
                    return false;

                // Validate new PIN
                if (newPin.Length < 4 || newPin.Length > 6 || !newPin.All(char.IsDigit))
                    return false;

                // Update to new PIN
                security.PinHash = PasswordHelper.HashPassword(newPin);
                security.UpdatedAt = DateTime.Now;

                await _db.SaveChangesAsync();
                return true;
            }
            catch
            {
                return false;
            }
        }

        // Change the Password
        public async Task<bool> ChangePassword(string oldPassword, string newPassword)
        {
            try
            {
                var security = await _db.UserSecurity
                    .FirstOrDefaultAsync(s => s.UserId == "primary_user");

                if (security == null)
                    return false;

                // Verify old password
                if (!PasswordHelper.VerifyPassword(oldPassword, security.PasswordHash))
                    return false;

                // Validate new password
                if (string.IsNullOrWhiteSpace(newPassword) || newPassword.Length < 6)
                    return false;

                // Update to new password
                security.PasswordHash = PasswordHelper.HashPassword(newPassword);
                security.UpdatedAt = DateTime.Now;

                await _db.SaveChangesAsync();
                return true;
            }
            catch
            {
                return false;
            }
        }
        
        public async Task<List<JournalEntry>> GetEntries(DateTime? startDate = null, DateTime? endDate = null)
        {
            var query = _db.JournalEntries.AsQueryable();

            if (startDate.HasValue)
                query = query.Where(e => e.EntryDate >= startDate.Value);

            if (endDate.HasValue)
                query = query.Where(e => e.EntryDate <= endDate.Value);

            return await query.OrderByDescending(e => e.EntryDate).ToListAsync();
        }
    }
}
