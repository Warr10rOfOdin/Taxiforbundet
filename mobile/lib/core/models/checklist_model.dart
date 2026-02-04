import 'package:cloud_firestore/cloud_firestore.dart';

class ChecklistModel {
  final String checklistId;
  final String title;
  final String category;
  final List<ChecklistStep> steps;
  final DateTime updatedAt;
  final String version;

  ChecklistModel({
    required this.checklistId,
    required this.title,
    required this.category,
    this.steps = const [],
    required this.updatedAt,
    required this.version,
  });

  factory ChecklistModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return ChecklistModel(
      checklistId: doc.id,
      title: data['title'] ?? '',
      category: data['category'] ?? '',
      steps: (data['steps'] as List<dynamic>?)
              ?.map((e) => ChecklistStep.fromMap(e as Map<String, dynamic>))
              .toList() ??
          [],
      updatedAt: (data['updatedAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      version: data['version'] ?? '1.0',
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'title': title,
      'category': category,
      'steps': steps.map((s) => s.toMap()).toList(),
      'updatedAt': Timestamp.fromDate(updatedAt),
      'version': version,
    };
  }
}

class ChecklistStep {
  final String title;
  final String why;
  final List<String> actions;
  final List<String> docLinks;

  ChecklistStep({
    required this.title,
    required this.why,
    this.actions = const [],
    this.docLinks = const [],
  });

  factory ChecklistStep.fromMap(Map<String, dynamic> map) {
    return ChecklistStep(
      title: map['title'] ?? '',
      why: map['why'] ?? '',
      actions: List<String>.from(map['actions'] ?? []),
      docLinks: List<String>.from(map['docLinks'] ?? []),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'why': why,
      'actions': actions,
      'docLinks': docLinks,
    };
  }
}

class UserChecklistState {
  final String uid;
  final String checklistId;
  final List<StepState> stepStates;
  final DateTime updatedAt;

  UserChecklistState({
    required this.uid,
    required this.checklistId,
    this.stepStates = const [],
    required this.updatedAt,
  });

  factory UserChecklistState.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return UserChecklistState(
      uid: data['uid'] ?? '',
      checklistId: data['checklistId'] ?? '',
      stepStates: (data['stepStates'] as List<dynamic>?)
              ?.map((e) => StepState.fromMap(e as Map<String, dynamic>))
              .toList() ??
          [],
      updatedAt: (data['updatedAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'uid': uid,
      'checklistId': checklistId,
      'stepStates': stepStates.map((s) => s.toMap()).toList(),
      'updatedAt': Timestamp.fromDate(updatedAt),
    };
  }
}

class StepState {
  final int stepIndex;
  final bool done;
  final String? notes;
  final List<String> evidenceRefs;

  StepState({
    required this.stepIndex,
    this.done = false,
    this.notes,
    this.evidenceRefs = const [],
  });

  factory StepState.fromMap(Map<String, dynamic> map) {
    return StepState(
      stepIndex: map['stepIndex'] ?? 0,
      done: map['done'] ?? false,
      notes: map['notes'],
      evidenceRefs: List<String>.from(map['evidenceRefs'] ?? []),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'stepIndex': stepIndex,
      'done': done,
      'notes': notes,
      'evidenceRefs': evidenceRefs,
    };
  }
}
