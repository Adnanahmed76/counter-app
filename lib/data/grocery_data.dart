class GroceryData {

static List<Map<String, dynamic>> groceryProducts = [
  {
    "id": "1",
    "name": "Apple",
    "description": "Fresh and juicy red apples, 1 kg pack",
    "price": 180.0,
    "image": "https://img.freepik.com/free-psd/close-up-delicious-apple_23-2151868338.jpg"
  },
  {
    "id": "2",
    "name": "Banana",
    "description": "Ripe bananas, one dozen",
    "price": 60.0,
    "image": "https://images.unsplash.com/photo-1571771894821-ce9b6c11b08e?fm=jpg&q=60&w=3000&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mnx8YmFuYW5hc3xlbnwwfHwwfHx8MA%3D%3D"
  },
  {
    "id": "3",
    "name": "Tomato",
    "description": "Fresh red tomatoes, 1 kg pack",
    "price": 40.0,
    "image": "https://upload.wikimedia.org/wikipedia/commons/8/89/Tomato_je.jpg"
  },
  {
    "id": "4",
    "name": "Potato",
    "description": "Organic potatoes, 1 kg pack",
    "price": 35.0,
    "image": "https://www.jiomart.com/images/product/original/590001788/nutrafresh-potato-low-sugar-2-kg-product-images-o590001788-p590001788-0-202408132027.jpg?im=Resize=(1000,1000)"
  },
  {
    "id": "5",
    "name": "Milk",
    "description": "Toned milk, 1 liter pack",
    "price": 64.0,
    "image": "https://www.shutterstock.com/image-vector/illustration-milk-carton-cup-260nw-2422290685.jpg"
  },
  {
    "id": "6",
    "name": "Potato Chips",
    "description": "Crispy salted potato chips, 52g pack",
    "price": 20.0,
    "image": "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ7qkXJaQNt9HcAqP-juI4Y4Cun0lgnAmI8ZQ&s"
  },
  {
    "id": "7",
    "name": "Chocolate",
    "description": "Dairy Milk chocolate bar, 110g",
    "price": 99.0,
    "image": "data:image/jpeg;base64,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"
  },
  {
    "id": "8",
    "name": "Bread",
    "description": "Whole wheat bread, 400g pack",
    "price": 45.0,
    "image": "https://www.allrecipes.com/thmb/CjzJwg2pACUzGODdxJL1BJDRx9Y=/1500x0/filters:no_upscale():max_bytes(150000):strip_icc()/6788-amish-white-bread-DDMFS-4x3-6faa1e552bdb4f6eabdd7791e59b3c84.jpg"
  }
];

}