class TodoModel {
  final String name;
  final String data;
  final String time;
  final double id;

  TodoModel({
    required this.name,
    required this.data,
    required this.time,
    required this.id,
  });

  TodoModel copyWith({
    String? name,
    String? data,
    String? time,
    double? id,
  }) {
    return TodoModel(
      name: name ?? this.name,
      data: data ?? this.data,
      time: time ?? this.time,
      id: id ?? this.id,
    );
  }
}
