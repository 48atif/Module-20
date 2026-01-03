class ApiUrls {
  static const String baseUrl = "https://task.teamrabbil.com/api/v1";

  static const String login = "$baseUrl/Login";
  static const String register = "$baseUrl/Registration";
  static const String createTask = "$baseUrl/createTask";
  static String taskListByStatus(String status) =>
      "$baseUrl/listTaskByStatus/$status";
  static String deleteTask(String id) =>
      "$baseUrl/deleteTask/$id";
  static String updateTask(String id, String status) =>
      "$baseUrl/updateTaskStatus/$id/$status";
}
