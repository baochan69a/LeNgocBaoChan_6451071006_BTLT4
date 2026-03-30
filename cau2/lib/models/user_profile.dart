class UserProfile {
  String name;
  String age;
  String gender;
  String maritalStatus;
  double income;

  UserProfile({
    this.name = '',
    this.age = '',
    this.gender = 'Nam',
    this.maritalStatus = 'Kết hôn', // Default giống ảnh
    this.income = 15.0, // Default giống ảnh
  });
}
