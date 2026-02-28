import '../../../shared/data/model/product_item_model.dart';

const _lettuceUrl =
    'https://images.pexels.com/photos/11287049/pexels-photo-11287049.jpeg?auto=compress&cs=tinysrgb&w=300';
const _appleUrl =
    'https://images.pexels.com/photos/102104/pexels-photo-102104.jpeg?auto=compress&cs=tinysrgb&w=300';
const _fishUrl =
    'https://pixabay.com/get/ga7fd87a1181da75c6e50d7a44a3dc4ce5b1b8bc1f894c69fc7905574f134e7897383920e4a15539570040438a5b639a5.jpg';
const _chickenUrl =
    'https://pixabay.com/get/g1604ceeca503c39f3facc1a30e3f794a051cb8fdf1f599409a5fcb068065e9624a003329078134f56ac01acfe6651dcf.jpg';

const _tomatoAsset = 'assets/images/Tomato.png';
const _chilliAsset = 'assets/images/Chilli.png';

const _tshirtUrl = 'https://picsum.photos/seed/tshirt321/200/200';
const _jeansUrl = 'https://picsum.photos/seed/jeans456/200/200';
const _jacketUrl = 'https://picsum.photos/seed/jacket789/200/200';
const _dressUrl = 'https://picsum.photos/seed/dress111/200/200';
const _sweaterUrl = 'https://picsum.photos/seed/sweater222/200/200';
const _shortsUrl = 'https://picsum.photos/seed/shorts333/200/200';

List<ProductSection> getHomeProductSections() {
  return [
    ProductSection(
      title: 'En Çok Satılanlar',
      products: [
        ProductItemModel(
          id: '1',
          name: 'Domates',
          price: 10,
          unit: 'kg',
          imageUrl: _tomatoAsset,
          isAssetImage: true,
          isFavorite: true,
        ),
        ProductItemModel(
          id: '2',
          name: 'Marul',
          price: 12,
          unit: 'kg',
          imageUrl: _lettuceUrl,
          discountPercent: 20,
        ),
        ProductItemModel(
          id: '3',
          name: 'Biber',
          price: 8,
          unit: 'kg',
          imageUrl: _chilliAsset,
          isAssetImage: true,
        ),
        ProductItemModel(
          id: '4',
          name: 'Elma',
          price: 15,
          unit: 'kg',
          imageUrl: _appleUrl,
          isFavorite: true,
        ),
        ProductItemModel(
          id: '5',
          name: 'Balık',
          price: 18,
          unit: 'kg',
          imageUrl: _fishUrl,
        ),
        ProductItemModel(
          id: '6',
          name: 'Tavuk',
          price: 22,
          unit: 'kg',
          imageUrl: _chickenUrl,
        ),
      ],
    ),
    ProductSection(
      title: 'Özel İndirimler',
      products: [
        ProductItemModel(
          id: '7',
          name: 'Tavuk',
          price: 22,
          unit: 'kg',
          imageUrl: _chickenUrl,
          discountPercent: 15,
        ),
        ProductItemModel(
          id: '8',
          name: 'Balık',
          price: 18,
          unit: 'kg',
          imageUrl: _fishUrl,
          discountPercent: 25,
        ),
        ProductItemModel(
          id: '9',
          name: 'Domates',
          price: 10,
          unit: 'kg',
          imageUrl: _tomatoAsset,
          isAssetImage: true,
          discountPercent: 10,
        ),
        ProductItemModel(
          id: '10',
          name: 'Marul',
          price: 12,
          unit: 'kg',
          imageUrl: _lettuceUrl,
          discountPercent: 30,
        ),
        ProductItemModel(
          id: '11',
          name: 'Elma',
          price: 15,
          unit: 'kg',
          imageUrl: _appleUrl,
          discountPercent: 20,
        ),
        ProductItemModel(
          id: '12',
          name: 'Biber',
          price: 8,
          unit: 'kg',
          imageUrl: _chilliAsset,
          isAssetImage: true,
          discountPercent: 5,
        ),
      ],
    ),
    ProductSection(
      title: 'En Güçlü İndirimler',
      products: [
        ProductItemModel(
          id: '13',
          name: 'Tavuk',
          price: 22,
          unit: 'kg',
          imageUrl: _chickenUrl,
          discountPercent: 40,
        ),
        ProductItemModel(
          id: '14',
          name: 'Elma',
          price: 15,
          unit: 'kg',
          imageUrl: _appleUrl,
          discountPercent: 35,
        ),
        ProductItemModel(
          id: '15',
          name: 'Marul',
          price: 12,
          unit: 'kg',
          imageUrl: _lettuceUrl,
          discountPercent: 45,
          isFavorite: true,
        ),
        ProductItemModel(
          id: '16',
          name: 'Biber',
          price: 8,
          unit: 'kg',
          imageUrl: _chilliAsset,
          isAssetImage: true,
          discountPercent: 30,
        ),
        ProductItemModel(
          id: '17',
          name: 'Balık',
          price: 18,
          unit: 'kg',
          imageUrl: _fishUrl,
          discountPercent: 50,
        ),
        ProductItemModel(
          id: '18',
          name: 'Domates',
          price: 10,
          unit: 'kg',
          imageUrl: _tomatoAsset,
          isAssetImage: true,
          discountPercent: 25,
        ),
      ],
    ),
    ProductSection(
      title: 'Özel Günler',
      products: [
        ProductItemModel(
          id: '19',
          name: 'Balık',
          price: 18,
          unit: 'kg',
          imageUrl: _fishUrl,
          isFavorite: true,
        ),
        ProductItemModel(
          id: '20',
          name: 'Elma',
          price: 15,
          unit: 'kg',
          imageUrl: _appleUrl,
        ),
        ProductItemModel(
          id: '21',
          name: 'Domates',
          price: 10,
          unit: 'kg',
          imageUrl: _tomatoAsset,
          isAssetImage: true,
          discountPercent: 15,
        ),
        ProductItemModel(
          id: '22',
          name: 'Tavuk',
          price: 22,
          unit: 'kg',
          imageUrl: _chickenUrl,
          discountPercent: 20,
        ),
        ProductItemModel(
          id: '23',
          name: 'Marul',
          price: 12,
          unit: 'kg',
          imageUrl: _lettuceUrl,
        ),
        ProductItemModel(
          id: '24',
          name: 'Biber',
          price: 8,
          unit: 'kg',
          imageUrl: _chilliAsset,
          isAssetImage: true,
        ),
      ],
    ),
    ProductSection(
      title: 'Sana Beğenebileceğin Ürünler',
      products: [
        ProductItemModel(
          id: '25',
          name: 'Domates',
          price: 10,
          unit: 'kg',
          imageUrl: _tomatoAsset,
          isAssetImage: true,
          isFavorite: true,
        ),
        ProductItemModel(
          id: '26',
          name: 'Elma',
          price: 15,
          unit: 'kg',
          imageUrl: _appleUrl,
          discountPercent: 10,
        ),
        ProductItemModel(
          id: '27',
          name: 'Marul',
          price: 12,
          unit: 'kg',
          imageUrl: _lettuceUrl,
        ),
        ProductItemModel(
          id: '28',
          name: 'Biber',
          price: 8,
          unit: 'kg',
          imageUrl: _chilliAsset,
          isAssetImage: true,
          isFavorite: true,
        ),
        ProductItemModel(
          id: '29',
          name: 'Tavuk',
          price: 22,
          unit: 'kg',
          imageUrl: _chickenUrl,
        ),
        ProductItemModel(
          id: '30',
          name: 'Balık',
          price: 18,
          unit: 'kg',
          imageUrl: _fishUrl,
          discountPercent: 15,
        ),
      ],
    ),
    ProductSection(
      title: 'En Çok Satılan (Giyim)',
      products: [
        ProductItemModel(
          id: '31',
          name: 'T-Shirt',
          price: 25,
          unit: 'adet',
          imageUrl: _tshirtUrl,
          isFavorite: true,
        ),
        ProductItemModel(
          id: '32',
          name: 'Kot Pantolon',
          price: 45,
          unit: 'adet',
          imageUrl: _jeansUrl,
          discountPercent: 30,
        ),
        ProductItemModel(
          id: '33',
          name: 'Ceket',
          price: 60,
          unit: 'adet',
          imageUrl: _jacketUrl,
        ),
        ProductItemModel(
          id: '34',
          name: 'Elbise',
          price: 35,
          unit: 'adet',
          imageUrl: _dressUrl,
          discountPercent: 25,
        ),
        ProductItemModel(
          id: '35',
          name: 'Kazak',
          price: 40,
          unit: 'adet',
          imageUrl: _sweaterUrl,
        ),
        ProductItemModel(
          id: '36',
          name: 'Şort',
          price: 20,
          unit: 'adet',
          imageUrl: _shortsUrl,
          isFavorite: true,
        ),
      ],
    ),
    ProductSection(
      title: 'Sebze',
      products: [
        ProductItemModel(
          id: '37',
          name: 'Domates',
          price: 10,
          unit: 'kg',
          imageUrl: _tomatoAsset,
          isAssetImage: true,
        ),
        ProductItemModel(
          id: '38',
          name: 'Marul',
          price: 12,
          unit: 'kg',
          imageUrl: _lettuceUrl,
          isFavorite: true,
        ),
        ProductItemModel(
          id: '39',
          name: 'Biber',
          price: 8,
          unit: 'kg',
          imageUrl: _chilliAsset,
          isAssetImage: true,
          discountPercent: 15,
        ),
        ProductItemModel(
          id: '40',
          name: 'Elma',
          price: 15,
          unit: 'kg',
          imageUrl: _appleUrl,
        ),
        ProductItemModel(
          id: '41',
          name: 'Tavuk',
          price: 22,
          unit: 'kg',
          imageUrl: _chickenUrl,
          discountPercent: 10,
        ),
        ProductItemModel(
          id: '42',
          name: 'Balık',
          price: 18,
          unit: 'kg',
          imageUrl: _fishUrl,
        ),
      ],
    ),
    ProductSection(
      title: 'Kıyafet',
      products: [
        ProductItemModel(
          id: '43',
          name: 'Elbise',
          price: 35,
          unit: 'adet',
          imageUrl: _dressUrl,
          discountPercent: 20,
        ),
        ProductItemModel(
          id: '44',
          name: 'Ceket',
          price: 60,
          unit: 'adet',
          imageUrl: _jacketUrl,
          isFavorite: true,
        ),
        ProductItemModel(
          id: '45',
          name: 'Kazak',
          price: 40,
          unit: 'adet',
          imageUrl: _sweaterUrl,
          discountPercent: 15,
        ),
        ProductItemModel(
          id: '46',
          name: 'T-Shirt',
          price: 25,
          unit: 'adet',
          imageUrl: _tshirtUrl,
        ),
        ProductItemModel(
          id: '47',
          name: 'Şort',
          price: 20,
          unit: 'adet',
          imageUrl: _shortsUrl,
          discountPercent: 30,
        ),
        ProductItemModel(
          id: '48',
          name: 'Kot Pantolon',
          price: 45,
          unit: 'adet',
          imageUrl: _jeansUrl,
          isFavorite: true,
        ),
      ],
    ),
  ];
}
