/// This file contains utils for determining type of a folder
/// Whether it's a legendary "year folder", album, trash, etc
import 'dart:io';

import 'package:gpth/utils.dart';
import 'package:path/path.dart' as p;

/// Google translates year folder names to the language of the account.
///
/// Bare years ("2025") are left out on purpose - that could be an album
const _yearFolderPrefixes = [
  'Photos from', // EN
  'Fotos del', // ES
];

final _yearFolderRegex =
    RegExp('^(${_yearFolderPrefixes.join('|')}) (20|19|18)\\d{2}\$');

bool isYearFolder(Directory dir) =>
    _yearFolderRegex.hasMatch(p.basename(dir.path));

Future<bool> isAlbumFolder(Directory dir) =>
    dir.parent.list().whereType<Directory>().any((e) => isYearFolder(e));
