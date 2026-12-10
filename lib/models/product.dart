class Product{

  int? id;
  String? title;
  String? description;
  String? thumbnail;
  bool isFavorite;

  Product({
    this.id,
    this.title,
    this.description,
    this.thumbnail,
    this.isFavorite = false,
  }
      );

  factory Product.fromJson(Map<String,dynamic> json){
    return Product(
      id: (json['id'] as num?)?.toInt(),
      title: json['title']?.toString(),
      description: json['description']?.toString(),
      thumbnail: json['thumbnail']?.toString(),

    );
  }

  Map<String,dynamic> toJson(){
    final Map<String,dynamic> data = <String,dynamic>{};
    data['id'] = id;
    data['title'] = title;
    data['description'] = description;
    data['thumbnail'] = thumbnail;

    return data;
  }


}


/*
Si algo no es null, ejecuta el método. Si es null, devuelve null.


 id -> (json['id'] as num?)?.toInt()

title -> json['title']?.toString()

 description -> json['description']?.toString()

 thumbnail -> json['thumbnail']?.toString() (es la URL directa de la imagen, sin tener que armar prefijos raros)

 isFavorite -> false por defecto
 */