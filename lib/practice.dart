// custom exception
import 'dart:math';
import 'dart:ui';

import 'package:flutter/material.dart';

class InvalidScoreException implements Exception {
  final String reason;
  InvalidScoreException(this.reason);

  @override
  String toString() => 'InvalidScoreException :$reason';
}

//class object (constructor ,method,getter)
class Learner {
  late final String name;
  String? nickname;
  int? _points;

  Learner({required this.name, this.nickname, int point = 0}) : _points = point;

  int? get point => _points;

  String label() {
    final display = (nickname != null && nickname!.trim().isNotEmpty)
        ? '${nickname!.trim()}($name)'
        : name;

    return '$display - $_points pts';
  }

  void addPoints(int delta) {
    if (delta < 0) {
      throw InvalidScoreException('points delta cannot be negative : $delta');
    }
    _points = delta;
  }
}

//Functions with named & optional parameters  + Arrow Syntax
String formatTier(int score, {String prefix = 'Tier'}) => switch (score) {
  >= 90 => '$prefix: Gold',
  >= 70 => '$prefix: Silver',
  >= 50 => '$prefix: Bronze',
  _ => '$prefix: Starter',
};

//Asynchronous  Programming
Future<int> fetchBonusPoints(String LearnerName) async {
  await Future<void>.delayed(const Duration(milliseconds: 150));
  return LearnerName.length * 6;
}

Stream<String> milestoneStream(List<String> steps) async* {
  for (final Step in steps) {
    await Future<void>.delayed(const Duration(milliseconds: 100));
    yield 'Completes: $Step';
  }
}

Future<void> main() async {
  //List map
  const String labName = 'Dart & Git vs Code Lab';
  var includeExtra = true;

  final Learners = <Learner>[
    Learner(name: "subodh ", nickname: "sub", point: 75),
    Learner(name: "pabitra ", point: 92),
    if (includeExtra) Learner(name: "Guest", point: 45),
  ];

  final Map<String, int> scoreBoard = {
    for (final l in Learners) l.name: ?l.point,
  };

  print('===$labName===');
  for (final Learner in Learners) {
    final currentScore = scoreBoard[Learner.name] ?? 0;
    final tier = formatTier(currentScore);
    print('${Learner.label()} ->$tier');
  }

  //error handling
  try {
    Learners.first.addPoints(-10);
  } on InvalidScoreException catch (e) {
    print('Caught expected error: $e');
  } finally {
    print('Error  handling  check finished ');
  }

  //Async future and stream check

  final bonus = await fetchBonusPoints(Learners.first.name);
  print('Fetched bonus for ${Learners.first.name}: + $bonus pts');

  await for (final event in milestoneStream([
    'Git Init ',
    'Dart Lab ',
    'PR Flow',
  ])) {
    print(event);
  }
}
