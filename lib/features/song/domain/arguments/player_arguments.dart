import 'package:pmusic/core/arguments/navigation_arguments.dart';
import 'package:pmusic/features/auth/domain/entities/song.dart';

final class PlayerArguments extends RouteArguments {
  const PlayerArguments({required this.currentSong});

  final Song currentSong;

  @override
  List<Object> get props => [];
}
