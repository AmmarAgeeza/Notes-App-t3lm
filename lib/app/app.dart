import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notes_app_t3lm/cubit/note_cubit.dart';
import 'package:notes_app_t3lm/cubit/category_cubit.dart';
import 'package:notes_app_t3lm/core/theme/app_theme.dart';
import 'package:notes_app_t3lm/core/routes.dart';
import 'package:notes_app_t3lm/data/database_helper.dart';
class NotesApp extends StatelessWidget {
  const NotesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => NoteCubit(DatabaseHelper.instance)),
        BlocProvider(create: (_) => CategoryCubit()),
      ],
      child: MaterialApp(
        title: 'T3lm Notes',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        onGenerateRoute: Routes.generateRoute,
        initialRoute: Routes.home,
      ),
    );
  }
}
