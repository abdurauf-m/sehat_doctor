class PatientsModel {
  final String image, name, id;
  final bool isPatient;

  PatientsModel({
    required this.image,
    required this.name,
    required this.id,
    this.isPatient = false,
  });
}
