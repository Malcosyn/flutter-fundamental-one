class CustomerReviews {
  CustomerReviews({
      this.name, 
      this.review, 
      this.date,});

  CustomerReviews.fromJson(dynamic json) {
    name = json['name'];
    review = json['review'];
    date = json['date'];
  }
  String? name;
  String? review;
  String? date;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['name'] = name;
    map['review'] = review;
    map['date'] = date;
    return map;
  }

}