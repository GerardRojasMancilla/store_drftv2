//Esos paquete se agreagnar para que trabaje bien drift
import 'package:flutter/material.dart';
import 'package:drift/drift.dart' as drift; // Permite usar drift.Value(...) al crear MoviesCompanion.
//estos se pone pq junta el http con el db
import 'package:exam_upc_u202413142/models/product.dart';
import 'package:exam_upc_u202413142/utils/database.dart';
import 'package:exam_upc_u202413142/utils/http_helper.dart';


//esto se pone pq trabajara con otra pantalla que en este caso es detalles
import 'package:exam_upc_u202413142/UI/product_detail.dart';


class ProductList extends StatefulWidget {

  final AppDatabase db;

  const ProductList({super.key, required this.db});

  @override
  State<ProductList> createState() => _ProductListState();
}

class _ProductListState extends State<ProductList> {
  // Instancia del helper HTTP para consultar la API de películas.
  final HttpHelper _helper = HttpHelper();

  // Lista de productos cargadas desde la API.
  List<Product> _products = [];

  bool _loading = true;
  // Controlador para leer y limpiar el texto escrito en el campo de búsqueda.
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState(){
    super.initState();

    //Carga los datos de la API
    _loadProducts();

  }

  Future<void> _loadProducts() async{
    final List<Product> fetched = await _helper.getProducts();

    if(!mounted) return;

    setState(() {
      _products = fetched;
      _loading = false;
    });

  }

  // Busca productos en la API usando _helper.searchProducts(query) y actualiza la lista en pantalla.
  Future<void> _searchProducts(String query) async {
    // Activa el indicador de carga mientras espera la respuesta de la API.
    setState(() {
      _loading = true;
    });

    // Llama al método searchProducts del HttpHelper pasando el texto ingresado.
    final List<Product> fetched = await _helper.searchProducts(query);

    // Evita llamar a setState si el widget ya se destruyó mientras esperaba la petición.
    if (!mounted) return;

    // Guarda los resultados obtenidos y oculta el indicador de carga.
    setState(() {
      _products = fetched;
      _loading = false;
    });
  }


  @override
  Widget build(BuildContext context) {
    // Organiza en columna la barra de búsqueda arriba y la lista ocupando el resto del espacio.
    return Column(
      children: [
        // Espaciado exterior alrededor del campo de búsqueda.
        Padding(
          padding: const EdgeInsets.all(8.0),
          // Campo de texto para escribir el término de búsqueda.
          child: TextField(
            controller: _searchController,
            decoration: InputDecoration(
              hintText: 'Buscar producto...',
              prefixIcon: const Icon(Icons.search),
              // Botón a la derecha para limpiar el texto y volver a cargar todos los productos.
              suffixIcon: IconButton(
                icon: const Icon(Icons.clear),
                onPressed: () {
                  _searchController.clear();
                  _searchProducts('');
                },
              ),
              border: const OutlineInputBorder(),
            ),
            // Ejecuta la búsqueda al presionar Enter/buscar en el teclado.
            onSubmitted: _searchProducts,
          ),
        ),
        // Expande el área inferior para que el indicador o el ListView tenga altura definida dentro del Column.
        Expanded(
          child: _loading
              ? const Center(child: CircularProgressIndicator())
              : ListView.builder(
            itemCount: _products.length,
            itemBuilder: (BuildContext context, int index) {
              return ProductRow(product: _products[index], db: widget.db);
            },
          ),
        ),
      ],
    );
  }
}


class ProductRow extends StatefulWidget {

  final Product product;
  final AppDatabase db;
  //ojo cuidado tener aqui que se debe cambiar con el de arriba
  //debem ser iguales por ser el constructor del ProductRow
  const ProductRow({super.key, required this.product, required this.db});

  @override
  State<ProductRow> createState() => _ProductRowState();
}

class _ProductRowState extends State<ProductRow> {

  // Estado local que indica si esta película está guardada en favoritos (inicia en false por defecto).
  bool _favorite = false;

  @override
  void initState(){
    super.initState();
    _checkFavorite();
  }

  // Consulta en la base de datos Drift si existe la película por su 'id' y actualiza la UI.
  Future<void> _checkFavorite() async{

    if(widget.product.id == null)return;

    final bool fav = await widget.db.isProductFavorite(widget.product.id!);

    if (!mounted) return;

    setState(() {
      _favorite = fav;
      widget.product.isFavorite = fav;
    });

  }

  ProductsDbCompanion _toCompanion(Product product){
    return ProductsDbCompanion(
      id: drift.Value(product.id!),
      title: drift.Value(product.title ?? ''),
      description: drift.Value(product.description ?? ''),
      thumbnail: drift.Value(product.thumbnail ?? ''),
      isFavorite: const drift.Value(true),
    );
  }

  //Guardar o eliminar al pulsar icono favorito
  Future<void> _onFavoritePressed() async {
    // Guarda de seguridad: si la película no tiene 'id', no se puede borrar ni guardar en Drift.
    if (widget.product.id == null) return;
    // Si '_favorite' es true, significa que ya estaba guardada y ahora se quiere quitar de favoritos.
    if (_favorite) {
      await widget.db.deleteProductById(widget.product.id!);
    } else {
      // Si '_favorite' es false, convierte 'widget.movie' a 'MoviesCompanion' y la inserta en Drift.
      await widget.db.insertProduct(_toCompanion(widget.product));
    }

    if (!mounted) return;
    // Actualiza el estado local y del modelo para que la UI redibuje el ícono de inmediato.
    setState(() {
      // Invierte el booleano ('!'): si era true pasa a false, y si era false pasa a true.
      _favorite = !_favorite;
      // Mantiene sincronizado el campo 'isFavorite' del objeto 'Movie'.
      widget.product.isFavorite = _favorite;
    });
  }


  @override
  Widget build(BuildContext context) {

    final String url = widget.product.thumbnail ?? '';

    return Card(
        child:ListTile(
          // 'leading': widget a la izquierda (póster de la película o ícono de respaldo).
            leading: widget.product.thumbnail != null ?
            Image.network(
              url,
              width: 50,
              height:75,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => const Icon(Icons.production_quantity_limits_outlined),
            ): const Icon(Icons.production_quantity_limits_outlined),

            //Si widget.product.title NO es null, usa su valor. Si es null, usa '' (cadena vacía)
            //ojo este title y subtitle es propio del listtile
            title: Text(widget.product.title ?? ''),

            subtitle: Text(
              widget.product.description ?? '',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),

            // 'trailing': botón a la derecha de la fila para marcar/desmarcar favorito.
            trailing: IconButton(
              icon: Icon(
                Icons.favorite,
                color: _favorite ? Colors.red : Colors.grey,
              ),
              onPressed: _onFavoritePressed,
            ),

            //termina y comienza on tap
            // 'onTap': qué pasa al tocar cualquier otra parte de la fila.
            onTap:(){
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ProductDetail(
                    product: widget.product,
                    db: widget.db,
                  ),
                ),
              ).then((_) => _checkFavorite());
            }

        )


    );
  }
}