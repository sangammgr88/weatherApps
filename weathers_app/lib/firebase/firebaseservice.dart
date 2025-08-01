import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/weather_model.dart';

class FirebaseService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  User? getCurrentUser() {
    try {
      return _auth.currentUser;
    } catch (e) {
      print('Error getting current user: $e');
      return null;
    }
  }

  Future<void> saveWeatherHistory(String userId, WeatherModel weather) async {
    try {
      User? currentUser = _auth.currentUser;
      if (currentUser == null) {
        throw Exception('No authenticated user found');
      }
      if (currentUser.uid != userId) {
        throw Exception(
          'User ID mismatch: $userId does not match authenticated user ${currentUser.uid}',
        );
      }

      await _firestore
          .collection('users')
          .doc(userId)
          .collection('weather_history')
          .add({
            'cityName': weather.cityName,
            'temperature': weather.temperature,
            'description': weather.description,
            'icon': weather.icon,
            'feelsLike': weather.feelsLike,
            'humidity': weather.humidity,
            'windSpeed': weather.windSpeed,
            'timestamp': FieldValue.serverTimestamp(),
          });
      print('Weather history saved for city: ${weather.cityName}');
    } catch (e) {
      print(
        'Error saving weather history for user $userId, city ${weather.cityName}: $e',
      );
      throw Exception('Failed to save weather history: $e');
    }
  }

  Future<void> saveFavoriteCity(String userId, String cityName) async {
    try {
      await _firestore
          .collection('users')
          .doc(userId)
          .collection('favorite_cities')
          .doc(cityName)
          .set({'name': cityName, 'timestamp': FieldValue.serverTimestamp()});
    } catch (e) {
      print('Error saving favorite city: $e');
      throw Exception('Failed to save favorite city');
    }
  }

  Future<void> removeFavoriteCity(String userId, String cityName) async {
    try {
      await _firestore
          .collection('users')
          .doc(userId)
          .collection('favorite_cities')
          .doc(cityName)
          .delete();
    } catch (e) {
      print('Error removing favorite city: $e');
      throw Exception('Failed to remove favorite city');
    }
  }

  Stream<QuerySnapshot> getFavoriteCities(String userId) {
    return _firestore
        .collection('users')
        .doc(userId)
        .collection('favorite_cities')
        .snapshots();
  }
}
