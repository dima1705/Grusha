import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'lat_lng.dart';
import 'place.dart';
import 'uploaded_file.dart';
import '/backend/backend.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '/backend/schema/structs/index.dart';
import '/auth/firebase_auth/auth_util.dart';

String returnProfileGreeting(DateTime timestamp) {
  // return "morning" if it is morning, "afternoon" if afternoon and "night" if it is night
  var hour = timestamp.hour;
  if (hour >= 0 && hour < 12) {
    return "Good morning,";
  } else if (hour >= 12 && hour < 17) {
    return "Good afternoon,";
  } else {
    return "Goodnight,";
  }
}

int? calculateResponseCost(double? budget) {
  try {
    // Проверка на null
    if (budget == null) {
      debugPrint('Бюджет не указан');
      return 0;
    }

    // Преобразуем в double
    double amount = budget.toDouble();

    // Проверяем диапазоны бюджета
    if (amount <= 0) {
      return 0;
    } else if (amount < 90) {
      return 700;
    } else if (amount >= 90 && amount < 200) {
      return 2000;
    } else if (amount >= 200 && amount < 800) {
      return 3000;
    } else if (amount >= 800 && amount < 1200) {
      return 6000;
    } else {
      // amount >= 1200
      return 12000;
    }
  } catch (e) {
    debugPrint('Ошибка расчета стоимости отклика: $e');
    return 0;
  }
}

String? getReviewsWord(int? count) {
  // Проверка на null и отрицательные значения
  if (count == null || count < 0) {
    return 'отзывов';
  }

  // Получаем последние две цифры числа
  final int lastTwoDigits = count % 100;
  final int lastDigit = count % 10;

  // Проверяем исключения для 11-19
  if (lastTwoDigits >= 11 && lastTwoDigits <= 19) {
    return 'отзывов';
  }

  // Проверяем последнюю цифру
  switch (lastDigit) {
    case 1:
      return 'отзыв';
    case 2:
    case 3:
    case 4:
      return 'отзыва';
    default:
      return 'отзывов';
  }
}
