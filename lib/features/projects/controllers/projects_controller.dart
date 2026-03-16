import 'package:get/get.dart';
import 'package:flutter_portfolio/features/projects/models/project_model.dart';

class ProjectsController extends GetxController {
  final RxList<ProjectModel> projects = <ProjectModel>[
    const ProjectModel(
      title: 'Taxi Booking App',
      description:
          'A production-level ride-hailing application built with Flutter '
          'and GetX. Features real-time tracking, payment integration, '
          'and clean architecture.',
      technologies: ['Flutter', 'GetX', 'Firebase', 'Google Maps'],
      githubUrl: 'https://github.com/yourusername/taxi-app',
    ),
    const ProjectModel(
      title: 'E-Commerce App',
      description:
          'Full-featured shopping app with product catalog, cart '
          'management, wishlist, and Stripe payment integration.',
      technologies: ['Flutter', 'REST API', 'Stripe', 'GetX'],
      githubUrl: 'https://github.com/yourusername/ecommerce-app',
    ),
    const ProjectModel(
      title: 'Chat Application',
      description:
          'Real-time messaging app with Firebase backend featuring '
          'group chats, media sharing, and push notifications.',
      technologies: ['Flutter', 'Firebase', 'FCM', 'GetX'],
      githubUrl: 'https://github.com/yourusername/chat-app',
    ),
    const ProjectModel(
      title: 'Weather App',
      description:
          'Beautiful weather application with animated backgrounds, '
          '7-day forecast, and location-based weather data.',
      technologies: ['Flutter', 'OpenWeather API', 'Animations'],
      githubUrl: 'https://github.com/yourusername/weather-app',
    ),
    const ProjectModel(
      title: 'Task Manager',
      description:
          'Productivity app with drag-and-drop task boards, reminders, '
          'team collaboration, and offline support.',
      technologies: ['Flutter', 'Hive', 'GetX', 'Notifications'],
      githubUrl: 'https://github.com/yourusername/task-manager',
    ),
    const ProjectModel(
      title: 'Portfolio Website',
      description:
          'This responsive portfolio built entirely with Flutter Web, '
          'featuring smooth animations and a modern dark theme.',
      technologies: ['Flutter Web', 'GetX', 'Animations'],
      githubUrl: 'https://github.com/yourusername/portfolio',
    ),
  ].obs;
}
