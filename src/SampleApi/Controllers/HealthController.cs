using Microsoft.AspNetCore.Mvc;
using System;

namespace SampleApi.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class HealthController : ControllerBase
    {
        // ✅ Healthy check endpoint
        [HttpGet("ok")]
        public IActionResult OkCheck()
        {
            return Ok("API is healthy ✅");
        }

        // ❌ Failing endpoint (always throws 500)
        [HttpGet("fail")]
        public IActionResult Fail()
        {
            throw new Exception("Simulated failure for New Relic alert testing 🚨");
        }
    }
}
