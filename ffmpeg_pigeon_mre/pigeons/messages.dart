// Copyright 2013 The Flutter Authors
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.
import 'package:pigeon/pigeon.dart';

@ConfigurePigeon(
  PigeonOptions(
    input: 'pigeons/messages.dart',
    dartOut: 'lib/messages.g.dart',
    kotlinOptions: KotlinOptions(),
    kotlinOut:
        'android/app/src/main/kotlin/com/example/ffmpeg_pigeon_mre/MreApi.g.kt',
  ),
)
@HostApi()
abstract class MreApi {
  @TaskQueue(type: TaskQueueType.serialBackgroundThread)
  int sum(int a, int b);
}
