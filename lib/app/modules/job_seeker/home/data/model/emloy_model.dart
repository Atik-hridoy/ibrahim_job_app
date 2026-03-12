class EmployData {
  bool? success;
  String? message;
  Data? data;

  EmployData({this.success, this.message, this.data});

  EmployData.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  String? date;
  Today? today;
  Wallet? wallet;

  Data({this.date, this.today, this.wallet});

  Data.fromJson(Map<String, dynamic> json) {
    date = json['date'];
    today = json['today'] != null ? new Today.fromJson(json['today']) : null;
    wallet =
    json['wallet'] != null ? new Wallet.fromJson(json['wallet']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['date'] = this.date;
    if (this.today != null) {
      data['today'] = this.today!.toJson();
    }
    if (this.wallet != null) {
      data['wallet'] = this.wallet!.toJson();
    }
    return data;
  }
}

class Today {
  int? assignedJobs;
  int? completedJobs;
  int? earning;
  List<dynamic>? assignedWork;

  Today({this.assignedJobs, this.completedJobs, this.earning, this.assignedWork});

  Today.fromJson(Map<String, dynamic> json) {
    assignedJobs = json['assignedJobs'];
    completedJobs = json['completedJobs'];
    earning = json['earning'];
    if (json['assignedWork'] != null) {
      assignedWork = List<dynamic>.from(json['assignedWork']);
    } else {
      assignedWork = [];
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['assignedJobs'] = assignedJobs;
    data['completedJobs'] = completedJobs;
    data['earning'] = earning;
    if (assignedWork != null) {
      data['assignedWork'] = assignedWork;
    }
    return data;
  }
}

class Wallet {
  int? totalEarnings;
  int? availableBalance;
  int? withdrawnFund;

  Wallet({this.totalEarnings, this.availableBalance, this.withdrawnFund});

  Wallet.fromJson(Map<String, dynamic> json) {
    totalEarnings = json['totalEarnings'];
    availableBalance = json['availableBalance'];
    withdrawnFund = json['withdrawnFund'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['totalEarnings'] = this.totalEarnings;
    data['availableBalance'] = this.availableBalance;
    data['withdrawnFund'] = this.withdrawnFund;
    return data;
  }
}