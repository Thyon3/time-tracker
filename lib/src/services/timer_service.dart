import 'dart:async';
import 'package:flutter/foundation.dart';

/// Service for managing timer functionality
class TimerService {
  static final TimerService _instance = TimerService._internal();
  factory TimerService() => _instance;
  TimerService._internal();

  Timer? _timer;
  DateTime? _startTime;
  Duration _elapsedTime = Duration.zero;
  bool _isRunning = false;
  bool _isPaused = false;

  final StreamController<TimerState> _stateController = 
      StreamController<TimerState>.broadcast();
  
  Stream<TimerState> get timerState => _stateController.stream;

  TimerState get currentState => TimerState(
    isRunning: _isRunning,
    isPaused: _isPaused,
    elapsedTime: _elapsedTime,
    startTime: _startTime,
  );

  /// Start the timer
  void startTimer() {
    if (_isRunning && !_isPaused) return;

    if (_isPaused) {
      _isPaused = false;
      _isRunning = true;
    } else {
      _startTime = DateTime.now();
      _elapsedTime = Duration.zero;
      _isRunning = true;
      _isPaused = false;
    }

    _timer = Timer.periodic(const Duration(seconds: 1), _updateTimer);
    _emitState();
    
    if (kDebugMode) {
      print('Timer started');
    }
  }

  /// Pause the timer
  void pauseTimer() {
    if (!_isRunning || _isPaused) return;

    _timer?.cancel();
    _isPaused = true;
    _isRunning = false;
    _emitState();
    
    if (kDebugMode) {
      print('Timer paused');
    }
  }

  /// Stop and reset the timer
  void stopTimer() {
    _timer?.cancel();
    _isRunning = false;
    _isPaused = false;
    _elapsedTime = Duration.zero;
    _startTime = null;
    _emitState();
    
    if (kDebugMode) {
      print('Timer stopped');
    }
  }

  /// Reset the timer without stopping
  void resetTimer() {
    _elapsedTime = Duration.zero;
    _startTime = _isRunning ? DateTime.now() : null;
    _emitState();
    
    if (kDebugMode) {
      print('Timer reset');
    }
  }

  /// Update timer callback
  void _updateTimer(Timer timer) {
    if (_startTime != null) {
      _elapsedTime = DateTime.now().difference(_startTime!);
      _emitState();
    }
  }

  /// Emit current timer state
  void _emitState() {
    _stateController.add(currentState);
  }

  /// Get formatted time string
  String get formattedTime {
    final hours = _elapsedTime.inHours;
    final minutes = _elapsedTime.inMinutes.remainder(60);
    final seconds = _elapsedTime.inSeconds.remainder(60);
    
    return '${hours.toString().padLeft(2, '0')}:'
           '${minutes.toString().padLeft(2, '0')}:'
           '${seconds.toString().padLeft(2, '0')}';
  }

  /// Get elapsed time in hours
  double get elapsedHours {
    return _elapsedTime.inSeconds / 3600.0;
  }

  /// Get elapsed time in minutes
  int get elapsedMinutes {
    return _elapsedTime.inMinutes;
  }

  /// Check if timer is running
  bool get isRunning => _isRunning;

  /// Check if timer is paused
  bool get isPaused => _isPaused;

  /// Dispose the service
  void dispose() {
    _timer?.cancel();
    _stateController.close();
  }
}

/// Timer state data class
class TimerState {
  const TimerState({
    required this.isRunning,
    required this.isPaused,
    required this.elapsedTime,
    required this.startTime,
  });

  final bool isRunning;
  final bool isPaused;
  final Duration elapsedTime;
  final DateTime? startTime;

  TimerState copyWith({
    bool? isRunning,
    bool? isPaused,
    Duration? elapsedTime,
    DateTime? startTime,
  }) {
    return TimerState(
      isRunning: isRunning ?? this.isRunning,
      isPaused: isPaused ?? this.isPaused,
      elapsedTime: elapsedTime ?? this.elapsedTime,
      startTime: startTime ?? this.startTime,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is TimerState &&
        other.isRunning == isRunning &&
        other.isPaused == isPaused &&
        other.elapsedTime == elapsedTime &&
        other.startTime == startTime;
  }

  @override
  int get hashCode {
    return isRunning.hashCode ^
        isPaused.hashCode ^
        elapsedTime.hashCode ^
        startTime.hashCode;
  }
}
