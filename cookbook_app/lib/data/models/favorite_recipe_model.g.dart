// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'favorite_recipe_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class FavoriteRecipeModelAdapter extends TypeAdapter<FavoriteRecipeModel> {
  @override
  final int typeId = 0;

  @override
  FavoriteRecipeModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return FavoriteRecipeModel(
      id: fields[0] as String,
      name: fields[1] as String,
      category: fields[2] as String?,
      area: fields[3] as String?,
      instructions: fields[4] as String,
      thumbnail: fields[5] as String,
      tags: fields[6] as String?,
      youtubeUrl: fields[7] as String?,
      ingredients: (fields[8] as List).cast<String>(),
      measures: (fields[9] as List).cast<String>(),
      source: fields[10] as String?,
      savedAt: fields[11] as DateTime,
      rating: fields[12] as double?,
      notes: fields[13] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, FavoriteRecipeModel obj) {
    writer
      ..writeByte(14)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.category)
      ..writeByte(3)
      ..write(obj.area)
      ..writeByte(4)
      ..write(obj.instructions)
      ..writeByte(5)
      ..write(obj.thumbnail)
      ..writeByte(6)
      ..write(obj.tags)
      ..writeByte(7)
      ..write(obj.youtubeUrl)
      ..writeByte(8)
      ..write(obj.ingredients)
      ..writeByte(9)
      ..write(obj.measures)
      ..writeByte(10)
      ..write(obj.source)
      ..writeByte(11)
      ..write(obj.savedAt)
      ..writeByte(12)
      ..write(obj.rating)
      ..writeByte(13)
      ..write(obj.notes);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is FavoriteRecipeModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
