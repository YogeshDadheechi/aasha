class productdb {
  final int id;
  final String name;
  final String range1;
  final String range2;
  final String range3;
  final String optcode;


  productdb({ this.id,
    this.name,
    this.range1,
    this.range2,
    this.range3,
    this.optcode
  });

  productdb.fromMap(Map<String, dynamic> res)
      : id = res["id"],
        name = res["name"],
        range1 = res["range1"],
        range2 = res["range2"],
        range3 = res["range3"],
        optcode = res["optcode"];


  Map<String, Object> toMap() {
    return {
      'id': id,
      'name': name,
      'range1': range1,
      'range2': range2,
      'range3': range3,
      'optcode':optcode
    };
  }


}