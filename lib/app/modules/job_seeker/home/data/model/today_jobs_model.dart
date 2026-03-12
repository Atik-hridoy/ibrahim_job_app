// class TodayJobs {
//   bool? success;
//   String? message;
//   Data? data;
//
//   TodayJobs({this.success, this.message, this.data});
//
//   TodayJobs.fromJson(Map<String, dynamic> json) {
//     success = json['success'];
//     message = json['message'];
//     data = json['data'] != null ? new Data.fromJson(json['data']) : null;
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['success'] = this.success;
//     data['message'] = this.message;
//     if (this.data != null) {
//       data['data'] = this.data!.toJson();
//     }
//     return data;
//   }
// }
//
// class Data {
//   List<Data>? data;
//   Meta? meta;
//
//   Data({this.data, this.meta});
//
//   Data.fromJson(Map<String, dynamic> json) {
//     if (json['data'] != null) {
//       data = <Data>[];
//       json['data'].forEach((v) {
//         data!.add(new Data.fromJson(v));
//       });
//     }
//     meta = json['meta'] != null ? new Meta.fromJson(json['meta']) : null;
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     if (this.data != null) {
//       data['data'] = this.data!.map((v) => v.toJson()).toList();
//     }
//     if (this.meta != null) {
//       data['meta'] = this.meta!.toJson();
//     }
//     return data;
//   }
// }
//
// class Data {
//   String? sId;
//   String? title;
//   String? category;
//   Schedule? schedule;
//   int? totalWorkers;
//   int? budget;
//   String? status;
//   String? streetAddress;
//   String? description;
//   String? requirements;
//   String? paymentStatus;
//   String? createdBy;
//   List<Null>? assignedWorkers;
//   int? iV;
//   List<Null>? workerDetails;
//
//   Data(
//       {this.sId,
//         this.title,
//         this.category,
//         this.schedule,
//         this.totalWorkers,
//         this.budget,
//         this.status,
//         this.streetAddress,
//         this.description,
//         this.requirements,
//         this.paymentStatus,
//         this.createdBy,
//         this.assignedWorkers,
//         this.iV,
//         this.workerDetails});
//
//   Data.fromJson(Map<String, dynamic> json) {
//     sId = json['_id'];
//     title = json['title'];
//     category = json['Category'];
//     schedule = json['schedule'] != null
//         ? new Schedule.fromJson(json['schedule'])
//         : null;
//     totalWorkers = json['totalWorkers'];
//     budget = json['budget'];
//     status = json['status'];
//     streetAddress = json['streetAddress'];
//     description = json['description'];
//     requirements = json['requirements'];
//     paymentStatus = json['paymentStatus'];
//     createdBy = json['createdBy'];
//     if (json['AssignedWorkers'] != null) {
//       assignedWorkers = <Null>[];
//       json['AssignedWorkers'].forEach((v) {
//         assignedWorkers!.add(new Null.fromJson(v));
//       });
//     }
//     iV = json['__v'];
//     if (json['workerDetails'] != null) {
//       workerDetails = <Null>[];
//       json['workerDetails'].forEach((v) {
//         workerDetails!.add(new Null.fromJson(v));
//       });
//     }
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['_id'] = this.sId;
//     data['title'] = this.title;
//     data['Category'] = this.category;
//     if (this.schedule != null) {
//       data['schedule'] = this.schedule!.toJson();
//     }
//     data['totalWorkers'] = this.totalWorkers;
//     data['budget'] = this.budget;
//     data['status'] = this.status;
//     data['streetAddress'] = this.streetAddress;
//     data['description'] = this.description;
//     data['requirements'] = this.requirements;
//     data['paymentStatus'] = this.paymentStatus;
//     data['createdBy'] = this.createdBy;
//     if (this.assignedWorkers != null) {
//       data['AssignedWorkers'] =
//           this.assignedWorkers!.map((v) => v.toJson()).toList();
//     }
//     data['__v'] = this.iV;
//     if (this.workerDetails != null) {
//       data['workerDetails'] =
//           this.workerDetails!.map((v) => v.toJson()).toList();
//     }
//     return data;
//   }
// }
//
// class Schedule {
//   String? date;
//   String? startTime;
//   String? endTime;
//
//   Schedule({this.date, this.startTime, this.endTime});
//
//   Schedule.fromJson(Map<String, dynamic> json) {
//     date = json['date'];
//     startTime = json['startTime'];
//     endTime = json['endTime'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['date'] = this.date;
//     data['startTime'] = this.startTime;
//     data['endTime'] = this.endTime;
//     return data;
//   }
// }
//
// class Meta {
//   int? total;
//   int? page;
//
//   Meta({this.total, this.page});
//
//   Meta.fromJson(Map<String, dynamic> json) {
//     total = json['total'];
//     page = json['page'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['total'] = this.total;
//     data['page'] = this.page;
//     return data;
//   }
// }

class TodayJobs {
  bool? success;
  String? message;
  TodayData? data; // নাম পরিবর্তন করে TodayData করা হয়েছে

  TodayJobs({this.success, this.message, this.data});

  TodayJobs.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    data = json['data'] != null ? TodayData.fromJson(json['data']) : null;
  }
}

class TodayData {
  List<JobItem>? data; // JobItem ব্যবহার করা হয়েছে
  Meta? meta;

  TodayData({this.data, this.meta});

  TodayData.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <JobItem>[];
      json['data'].forEach((v) {
        data!.add(JobItem.fromJson(v));
      });
    }
    meta = json['meta'] != null ? Meta.fromJson(json['meta']) : null;
  }
}

class JobItem {
  String? sId;
  String? title;
  String? category;
  Schedule? schedule;
  int? totalWorkers;
  int? budget;
  String? status;
  String? streetAddress;
  String? description;
  String? requirements;
  String? paymentStatus;
  String? createdBy;
  List<dynamic>? assignedWorkers; // Null এর বদলে dynamic
  int? iV;
  List<dynamic>? workerDetails; // Null এর বদলে dynamic

  JobItem({
    this.sId,
    this.title,
    this.category,
    this.schedule,
    this.totalWorkers,
    this.budget,
    this.status,
    this.streetAddress,
    this.description,
    this.requirements,
    this.paymentStatus,
    this.createdBy,
    this.assignedWorkers,
    this.iV,
    this.workerDetails,
  });

  JobItem.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    title = json['title'];
    category = json['Category'];
    schedule = json['schedule'] != null ? Schedule.fromJson(json['schedule']) : null;
    totalWorkers = json['totalWorkers'];
    budget = json['budget'];
    status = json['status'];
    streetAddress = json['streetAddress'];
    description = json['description'];
    requirements = json['requirements'];
    paymentStatus = json['paymentStatus'];
    createdBy = json['createdBy'];

    // এরর সমাধান: List<Null> এর বদলে dynamic হ্যান্ডেল করা
    if (json['AssignedWorkers'] != null) {
      assignedWorkers = List<dynamic>.from(json['AssignedWorkers']);
    }

    iV = json['__v'];

    if (json['workerDetails'] != null) {
      workerDetails = List<dynamic>.from(json['workerDetails']);
    }
  }
}

class Schedule {
  String? date;
  String? startTime;
  String? endTime;

  Schedule({this.date, this.startTime, this.endTime});

  Schedule.fromJson(Map<String, dynamic> json) {
    date = json['date'];
    startTime = json['startTime'];
    endTime = json['endTime'];
  }
}

class Meta {
  int? total;
  int? page;

  Meta({this.total, this.page});

  Meta.fromJson(Map<String, dynamic> json) {
    total = json['total'];
    page = json['page'];
  }
}