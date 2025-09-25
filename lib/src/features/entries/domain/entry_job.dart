import 'package:equatable/equatable.dart';
import 'package:time_tracker/src/features/entries/domain/entry.dart';
import 'package:time_tracker/src/features/jobs/domain/job.dart';

class EntryJob extends Equatable {
  const EntryJob(this.entry, this.job);

  final Entry entry;
  final Job job;

  @override
  List<Object?> get props => [entry, job];

  @override
  bool? get stringify => true;
}
