// To parse this JSON data, do
//
//     final welcome = welcomeFromJson(jsonString);

import 'dart:convert';

ProductModel productFromJson(String str) =>
    ProductModel.fromJson(json.decode(str));

String welcomeToJson(ProductModel data) => json.encode(data.toJson());

class ProductModel {
  Meta? meta;
  List<ProductData>? data;
  Paging? paging;

  ProductModel({this.meta, this.data, this.paging});

  factory ProductModel.fromJson(Map<String, dynamic> json) => ProductModel(
    meta: Meta.fromJson(json["meta"]),
    data: List<ProductData>.from(
      json["data"].map((x) => ProductData.fromJson(x)),
    ),
    paging: Paging.fromJson(json["paging"]),
  );

  Map<String, dynamic> toJson() => {
    "meta": meta?.toJson(),
    "data": List<dynamic>.from(data!.map((x) => x.toJson())),
    "paging": paging?.toJson(),
  };
}

class ProductData {
  int? id;
  String? name;
  String? info;
  String? code;
  String? status;
  int? price;
  int? admin;
  int? maxBranchFee;
  DateTime? createdAt;
  DateTime? updatedAt;
  ProductGroup? productGroup;

  ProductData({
    this.id,
    this.name,
    this.info,
    this.code,
    this.status,
    this.price,
    this.admin,
    this.maxBranchFee,
    this.createdAt,
    this.updatedAt,
    this.productGroup,
  });

  factory ProductData.fromJson(Map<String, dynamic> json) => ProductData(
    id: json["id"],
    name: json["name"],
    info: json["info"],
    code: json["code"],
    status: json["status"],
    price: (json["price"] as num).toInt(),
    admin: (json["admin"] as num).toInt(),
    maxBranchFee: (json["maxBranchFee"] as num).toInt(),
    createdAt: DateTime.parse(json["createdAt"]),
    updatedAt: DateTime.parse(json["updatedAt"]),
    productGroup: ProductGroup.fromJson(json["productGroup"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "info": info,
    "code": code,
    "status": status,
    "price": price,
    "admin": admin,
    "maxBranchFee": maxBranchFee,
    "createdAt": createdAt?.toIso8601String(),
    "updatedAt": updatedAt?.toIso8601String(),
    "productGroup": productGroup?.toJson(),
  };
}

class ProductGroup {
  int? id;
  String? name;
  List<dynamic>? prefixIdentifiers;
  String? customerIdType;
  FileClass? file;
  DateTime? createdAt;
  DateTime? updatedAt;
  ProductCategory? productSubCategory;

  ProductGroup({
    this.id,
    this.name,
    this.prefixIdentifiers,
    this.customerIdType,
    this.file,
    this.createdAt,
    this.updatedAt,
    this.productSubCategory,
  });

  factory ProductGroup.fromJson(Map<String, dynamic> json) => ProductGroup(
    id: json["id"],
    name: json["name"],
    prefixIdentifiers: List<dynamic>.from(
      json["prefixIdentifiers"].map((x) => x),
    ),
    customerIdType: json["customerIdType"],
    file: FileClass.fromJson(json["file"]),
    createdAt: DateTime.parse(json["createdAt"]),
    updatedAt: DateTime.parse(json["updatedAt"]),
    productSubCategory: ProductCategory.fromJson(json["productSubCategory"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "prefixIdentifiers": List<dynamic>.from(prefixIdentifiers!.map((x) => x)),
    "customerIdType": customerIdType,
    "file": file?.toJson(),
    "createdAt": createdAt?.toIso8601String(),
    "updatedAt": updatedAt?.toIso8601String(),
    "productSubCategory": productSubCategory?.toJson(),
  };
}

class FileClass {
  int? id;
  String? name;
  String? url;
  String? type;
  List<String>? contentType;

  FileClass({this.id, this.name, this.url, this.type, this.contentType});

  factory FileClass.fromJson(Map<String, dynamic> json) => FileClass(
    id: json["id"],
    name: json["name"],
    url: json["url"],
    type: json["type"],
    contentType: List<String>.from(json["contentType"].map((x) => x)),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "url": url,
    "type": type,
    "contentType": List<dynamic>.from(contentType!.map((x) => x)),
  };
   FileClass copyWith({
        int? id,
        String? name,
        String? url,
        String? type,
        List<String>? contentType,
    }) => 
        FileClass(
            id: id ?? this.id,
            name: name ?? this.name,
            url: url ?? this.url,
            type: type ?? this.type,
            contentType: contentType ?? this.contentType,
        );
}

class ProductSubCategory {
  int? id;
  String? name;
  FileClass? file;
  DateTime? createdAt;
  DateTime? updatedAt;
  ProductCategory? productCategory;

  ProductSubCategory({
    this.id,
    this.name,
    this.file,
    this.createdAt,
    this.updatedAt,
    this.productCategory,
  });

  factory ProductSubCategory.fromJson(Map<String, dynamic> json) =>
      ProductSubCategory(
        id: json["id"],
        name: json["name"],
        file: FileClass.fromJson(json["file"]),
        createdAt: DateTime.parse(json["createdAt"]),
        updatedAt: DateTime.parse(json["updatedAt"]),
        productCategory: ProductCategory.fromJson(json["productCategory"]),
      );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "file": file?.toJson(),
    "createdAt": createdAt!.toIso8601String(),
    "updatedAt": updatedAt!.toIso8601String(),
    "productCategory": productCategory!.toJson(),
  };
  ProductSubCategory copyWith({
    int? id,
    String? name,
    FileClass? file,
    DateTime? createdAt,
    DateTime? updatedAt,
    ProductCategory? productCategory,
  }) => ProductSubCategory(
    id: id ?? this.id,
    name: name ?? this.name,
    file: file ?? this.file,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    productCategory: productCategory ?? this.productCategory,
  );
}

class ProductCategory {
  int? id;
  String? name;
  FileClass? file;
  DateTime? createdAt;
  DateTime? updatedAt;

  ProductCategory({
    this.id,
    this.name,
    this.file,
    this.createdAt,
    this.updatedAt,
  });

  factory ProductCategory.fromJson(Map<String, dynamic> json) =>
      ProductCategory(
        id: json["id"],
        name: json["name"],
        file: FileClass.fromJson(json["file"]),
        createdAt: DateTime.parse(json["createdAt"]),
        updatedAt: DateTime.parse(json["updatedAt"]),
      );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "file": file?.toJson(),
    "createdAt": createdAt!.toIso8601String(),
    "updatedAt": updatedAt!.toIso8601String(),
  };
  ProductCategory copyWith({
    int? id,
    String? name,
    FileClass? file,
    DateTime? createdAt,
    DateTime? updatedAt
  }) => ProductCategory(
    id: id ?? this.id,
    name: name ?? this.name,
    file: file ?? this.file,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt
  );
}

class Meta {
  bool? status;
  int? code;
  dynamic errors;

  Meta({this.status, this.code, this.errors});

  factory Meta.fromJson(Map<String, dynamic> json) =>
      Meta(status: json["status"], code: json["code"], errors: json["errors"]);

  Map<String, dynamic> toJson() => {
    "status": status,
    "code": code,
    "errors": errors,
  };
}

class Paging {
  int? page;
  int? totalPage;
  int? size;
  int? totalElements;
  bool? hasNext;
  bool? hasPrevious;

  Paging({
    this.page,
    this.totalPage,
    this.size,
    this.totalElements,
    this.hasNext,
    this.hasPrevious,
  });

  factory Paging.fromJson(Map<String, dynamic> json) => Paging(
    page: json["page"],
    totalPage: json["totalPage"],
    size: json["size"],
    totalElements: json["totalElements"],
    hasNext: json["hasNext"],
    hasPrevious: json["hasPrevious"],
  );

  Map<String, dynamic> toJson() => {
    "page": page,
    "totalPage": totalPage,
    "size": size,
    "totalElements": totalElements,
    "hasNext": hasNext,
    "hasPrevious": hasPrevious,
  };
}
