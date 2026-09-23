import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_clean_architecture_template/core/error/failures.dart';
import 'package:flutter_clean_architecture_template/core/error/result.dart';
import 'package:flutter_clean_architecture_template/domain/entities/note.dart';
import 'package:flutter_clean_architecture_template/domain/repositories/note_repository.dart';
import 'package:flutter_clean_architecture_template/features/notes/note_list/note_list_screen.dart';
import 'package:flutter_clean_architecture_template/features/notes/providers/note_data_providers.dart';

class _EmptyNoteRepository implements NoteRepository {
  @override
  Future<Result<Note, Failure>> createNote(
    String title,
    String content, {
    DateTime? date,
  }) async => const Err(ServerFailure());

  @override
  Future<Result<Unit, Failure>> deleteNote(String noteId) async =>
      const Success(unit);

  @override
  Future<Result<List<Note>, Failure>> getNotes() async =>
      const Success(<Note>[]);

  @override
  Future<Result<Note, Failure>> updateNote(Note note) async => Success(note);
}

void main() {
  testWidgets('NoteListScreen shows the note list', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          noteRepositoryProvider.overrideWithValue(_EmptyNoteRepository()),
        ],
        child: const MaterialApp(home: NoteListScreen()),
      ),
    );
    await tester.pump();
    await tester.pump();

    expect(find.text('My Notes'), findsOneWidget);
  });
}
