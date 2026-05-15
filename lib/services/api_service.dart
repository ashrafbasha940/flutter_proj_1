import 'dart:async';

class ApiService {
  // Simulated base URL
  static const String baseUrl = "https://api.corepro.com/v1";

  // Mock Login Call
  Future<Map<String, dynamic>> login(String email, String password) async {
    await Future.delayed(const Duration(seconds: 1)); // Simulate network lag
    
    // Demo Response
    if (email == "alex.morgan@corepro.com" && password == "Password@123") {
      return {
        "status": "success",
        "token": "jwt_token_demo_12345",
        "user": {
          "id": "1",
          "name": "Alex Morgan",
          "email": "alex.morgan@corepro.com"
        }
      };
    } else {
      throw Exception("Invalid credentials");
    }
  }

  // Mock Signup Call
  Future<Map<String, dynamic>> signup(String name, String email, String password) async {
    await Future.delayed(const Duration(seconds: 1));
    
    return {
      "status": "success",
      "message": "User registered successfully",
      "userId": "101"
    };
  }

  // Mock Fetch Profile
  Future<Map<String, dynamic>> getUserProfile() async {
    await Future.delayed(const Duration(milliseconds: 500));
    
    return {
      "name": "Alex Morgan",
      "role": "Senior Project Manager",
      "email": "alex.morgan@corepro.com",
      "phone": "+1 (555) 234-8901",
      "location": "San Francisco, CA",
      "bio": "Driving organizational efficiency through data-led project management. With over 12 years of experience in enterprise logistics, Alex specializes in scaling operational workflows and leading cross-functional teams toward high-impact milestones.",
      "skills": ["Agile Mastery", "PMP Certified", "Leadership"]
    };
  }

  // Mock Home Dashboard Data
  Future<Map<String, dynamic>> getDashboardStats() async {
    await Future.delayed(const Duration(milliseconds: 800));
    
    return {
      "activeProjects": 12,
      "weeklyTrend": "+2 this week",
      "totalEarnings": 14280,
      "efficiency": 94
    };
  }

  // Mock Recent Activity
  Future<List<Map<String, dynamic>>> getRecentActivity() async {
    await Future.delayed(const Duration(milliseconds: 600));
    
    return [
      {
        "title": "Invoice #882 Paid",
        "subtitle": "2 hours ago • Project Alpha",
        "type": "invoice"
      },
      {
        "title": "New Collaborator",
        "subtitle": "5 hours ago • Sarah Miller",
        "type": "user"
      },
      {
        "title": "Deadline Approaching",
        "subtitle": "Tomorrow • Beta Launch",
        "type": "alert"
      }
    ];
  }

  // Mock Settings Update
  Future<bool> updateSettings(Map<String, dynamic> settings) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return true; // Assume success
  }
}
