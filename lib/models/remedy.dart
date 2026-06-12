class Remedy {
  final String ailmentEn;
  final String ailmentTe;
  final List<RemedyDetail> remedies;

  Remedy({
    required this.ailmentEn,
    required this.ailmentTe,
    required this.remedies,
  });
}

class RemedyDetail {
  final String name;
  final String benefit;
  final List<String> ingredients;
  final List<String> steps;
  final String? fact;
  final String? principle;
  final String? precaution;
  final String? imageUrl;

  RemedyDetail({
    required this.name,
    required this.benefit,
    required this.ingredients,
    required this.steps,
    this.fact,
    this.principle,
    this.precaution,
    this.imageUrl,
  });
}
