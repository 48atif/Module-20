import 'dart:convert';
import 'package:flutter/material.dart';
import '../core/api_urls.dart';
import '../core/network_caller.dart';
import '../models/task_model.dart';

class TaskProvider extends ChangeNotifier {
  List<TaskModel> taskList = [];
  bool isLoading = false;

  Future<void> fetchTasks(String status) async {
    isLoading = true;
    notifyListeners();

    final response =
        await NetworkCaller.get(ApiUrls.taskListByStatus(status));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      taskList = (data['data'] as List)
          .map((e) => TaskModel.fromJson(e))
          .toList();
    }

    isLoading = false;
    notifyListeners();
  }

  Future<void> addTask(String title, String desc) async {
    await NetworkCaller.post(ApiUrls.createTask, {
      "title": title,
      "description": desc,
      "status": "New",
    });
    fetchTasks("New");
  }

  Future<void> deleteTask(String id) async {
    await NetworkCaller.get(ApiUrls.deleteTask(id));
    fetchTasks("New");
  }
}
