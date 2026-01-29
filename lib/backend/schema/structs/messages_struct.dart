// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class MessagesStruct extends BaseStruct {
  MessagesStruct({
    String? message,
    MessageType? whom,
    DateTime? created,
    String? photo,
    bool? hasPhoto,
  })  : _message = message,
        _whom = whom,
        _created = created,
        _photo = photo,
        _hasPhoto = hasPhoto;

  // "message" field.
  String? _message;
  String get message => _message ?? '';
  set message(String? val) => _message = val;

  bool hasMessage() => _message != null;

  // "whom" field.
  MessageType? _whom;
  MessageType? get whom => _whom;
  set whom(MessageType? val) => _whom = val;

  bool hasWhom() => _whom != null;

  // "created" field.
  DateTime? _created;
  DateTime? get created => _created;
  set created(DateTime? val) => _created = val;

  bool hasCreated() => _created != null;

  // "photo" field.
  String? _photo;
  String get photo => _photo ?? '';
  set photo(String? val) => _photo = val;

  bool hasPhotoField() => _photo != null;

  // "hasPhoto" field.
  bool? _hasPhoto;
  bool get hasPhoto => _hasPhoto ?? false;
  set hasPhoto(bool? val) => _hasPhoto = val;

  bool hasHasPhoto() => _hasPhoto != null;

  static MessagesStruct fromMap(Map<String, dynamic> data) => MessagesStruct(
        message: data['message'] as String?,
        whom: data['whom'] is MessageType
            ? data['whom']
            : deserializeEnum<MessageType>(data['whom']),
        created: data['created'] as DateTime?,
        photo: data['photo'] as String?,
        hasPhoto: data['hasPhoto'] as bool?,
      );

  static MessagesStruct? maybeFromMap(dynamic data) =>
      data is Map ? MessagesStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'message': _message,
        'whom': _whom?.serialize(),
        'created': _created,
        'photo': _photo,
        'hasPhoto': _hasPhoto,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'message': serializeParam(
          _message,
          ParamType.String,
        ),
        'whom': serializeParam(
          _whom,
          ParamType.Enum,
        ),
        'created': serializeParam(
          _created,
          ParamType.DateTime,
        ),
        'photo': serializeParam(
          _photo,
          ParamType.String,
        ),
        'hasPhoto': serializeParam(
          _hasPhoto,
          ParamType.bool,
        ),
      }.withoutNulls;

  static MessagesStruct fromSerializableMap(Map<String, dynamic> data) =>
      MessagesStruct(
        message: deserializeParam(
          data['message'],
          ParamType.String,
          false,
        ),
        whom: deserializeParam<MessageType>(
          data['whom'],
          ParamType.Enum,
          false,
        ),
        created: deserializeParam(
          data['created'],
          ParamType.DateTime,
          false,
        ),
        photo: deserializeParam(
          data['photo'],
          ParamType.String,
          false,
        ),
        hasPhoto: deserializeParam(
          data['hasPhoto'],
          ParamType.bool,
          false,
        ),
      );

  @override
  String toString() => 'MessagesStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is MessagesStruct &&
        message == other.message &&
        whom == other.whom &&
        created == other.created &&
        photo == other.photo &&
        hasPhoto == other.hasPhoto;
  }

  @override
  int get hashCode =>
      const ListEquality().hash([message, whom, created, photo, hasPhoto]);
}

MessagesStruct createMessagesStruct({
  String? message,
  MessageType? whom,
  DateTime? created,
  String? photo,
  bool? hasPhoto,
}) =>
    MessagesStruct(
      message: message,
      whom: whom,
      created: created,
      photo: photo,
      hasPhoto: hasPhoto,
    );
