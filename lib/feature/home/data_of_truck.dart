class MenuItem {

  final String name;
  final double smallPrice;
  final double? mediumPrice;
  
  final double? largePrice;

  MenuItem({required this.name, required this.smallPrice, this.mediumPrice ,this.largePrice});
}

class Truck {
  final String id;
  final String name;
  final String category;
  final String district;
  final String imagePath;
  final String description;
  final String workingHours;
  final String locationUrl;
  final List<MenuItem> menu;

  Truck(this.id, {
    required this.name,
    required this.category,
    required this.district,
    required this.imagePath,
    required this.description,
    required this.workingHours,
    required this.locationUrl,
    required this.menu,
  });
}

final List<Truck> trucks = [
  Truck(
    "1",
    name: "سمرة وجمرة",
    category: "شاي",
    district: "البساتين",
    imagePath: "assets/images/ Samra w Jamra.png",
    description: "عربة لبيع الشاي بانواع كثيرة",
    workingHours: " 4:30 PM-4:30AM",
    locationUrl: "https://maps.app.goo.gl/RPPtWoDg9XcpjcG86",
    menu: [
     MenuItem(name: "شاي أحمر (جمر)", smallPrice: 4, largePrice: 7),
    MenuItem(name: "شاي مغربي", smallPrice: 6, largePrice: 8),
    MenuItem(name: "كرك (جمر)", smallPrice: 6, largePrice: 10),
    MenuItem(name: "شاي طائفي", smallPrice: 5, largePrice: null),

    MenuItem(name: "قهوة عربي (جمر)", smallPrice: 6, largePrice: 8),
    MenuItem(name: "قهوة تركي", smallPrice: 6, largePrice: null),

    MenuItem(name: "سحلب", smallPrice: 8, largePrice: null),
    MenuItem(name: "ليمون، زنجبيل، عسل", smallPrice: 8, largePrice: null),
    MenuItem(name: "ليمون، زنجبيل", smallPrice: 6, largePrice: null),
    MenuItem(name: "بابونج ألماني", smallPrice: 6, largePrice: null),
    MenuItem(name: "يانسون", smallPrice: 6, largePrice: null),

    MenuItem(name: "آيس بلاك سمرة", smallPrice: 12, largePrice: null),
    MenuItem(name: "موهيتو", smallPrice: 10, largePrice: null),
    MenuItem(name: "آيس تي", smallPrice: 10, largePrice: null),
    MenuItem(name: "ماء", smallPrice: 1, largePrice: null),
    ],
  ),
  Truck(
    "2",
    name: "ويجز",
    category: "اكل",
    district: "البساتين",
    imagePath: "assets/images/wiggs.png",
    description: "عربة لبيع اجنحة الدجاج بنكهات متنوعه",
    workingHours: " 6:30PM-4:00AM",
    locationUrl: "https://maps.app.goo.gl/cRYz2Q4HZssadTgs6",
    menu: [
      MenuItem(name: "بطاطس مقلية (Fries)", smallPrice: 8.0),
    MenuItem(name: "بطاطس مع دجاج (Fries with chicken)", smallPrice: 16.0),
    MenuItem(name: "6 Wings + Ranch Sauce + Fries", smallPrice: 20.0),
    MenuItem(name: "8 Wings + Ranch Sauce + Fries", smallPrice: 25.0),
    MenuItem(name: "10 Wings + Ranch Sauce + Fries", smallPrice: 29.0),
    MenuItem(name: "6 Boneless + Ranch Sauce + Fries", smallPrice: 22.0),
    MenuItem(name: "8 Boneless + Ranch Sauce + Fries", smallPrice: 26.0),
    MenuItem(name: "10 Boneless + Ranch Sauce + Fries", smallPrice: 30.0),
    MenuItem(name: "صوص رانش (Ranch Sauce)", smallPrice: 3.0),
    MenuItem(name: "صوص خارجي (Extera Sauce)", smallPrice: 3.0),
    MenuItem(name: "Cola", smallPrice: 4.0),
    MenuItem(name: "Diet Cola", smallPrice: 4.0),
    MenuItem(name: "Sprite", smallPrice: 4.0),
    MenuItem(name: "Peach Iced Tea", smallPrice: 15.0),
    MenuItem(name: "Water", smallPrice: 2.0),
    ],
  ),
   Truck(
    "3",
    name: "The Souff",
    category: "حلى",
    district: "البساتين",
    imagePath: "assets/images/the souff.png",
    description: "عربة لبيع حلى السوفليه",
    workingHours: "Mon-Fri: 1:00 PM - 9:00 PM",
    locationUrl: "https://maps.app.goo.gl/7TvKTsd3thY8twUx8",
    menu: [
     MenuItem(name: "Signature Souffle", smallPrice: 18.0),
    MenuItem(name: "Kinder Souffle", smallPrice: 21.0),
    MenuItem(name: "Water", smallPrice: 1.0),
    ],
  ),
  
  Truck(
    "4",
    name: "Cove",
    category: "حلى",
    district: "البساتين",
    imagePath: "assets/images/cove.png",
    description: "عربة لبيع حلى التيراميسو الشهير ",
    workingHours: "sat-thu: 8:00PM-1:30AM \ fri: 8:00PM-3:00AM",
    locationUrl: "https://maps.app.goo.gl/bQw6gy4g1baKuMnE7",
    menu: [
      MenuItem(name: "TIRAMISU", smallPrice: 19.0),
    MenuItem(name: "COFFEE OF THE DAY", smallPrice: 7.0),
    MenuItem(name: "WATER", smallPrice: 1.0),
    ],
  ),
  Truck(
    "5",
    name: "كورن لاب",
    category: "اكل",
    district: "البساتين",
    imagePath: "assets/images/cornlab.png",
    description: "عربة لبيع الذرة مع إضافات متنوعه",
    workingHours: "sat-wed: 6:00PM-12:45AM \ thu-fri: 6:00PM-3:30AM",
    locationUrl: "https://maps.app.goo.gl/bnfzwhM2sgrRPEC67",
    menu: [
      MenuItem(name: "CLASIC CORN", smallPrice: 13.0), // Without Sauce
    MenuItem(name: "X \"CORN LAB\"", smallPrice: 16.0), // With Sauce
    MenuItem(name: "Sour", smallPrice: 14.0),
    MenuItem(name: "PARMESAN", smallPrice: 15.0),
    MenuItem(name: "TAKIS", smallPrice: 2.0), // Topping
    MenuItem(name: "CHEETOS", smallPrice: 2.0), // Topping
    MenuItem(name: "DORITOS", smallPrice: 2.0), // Topping
    MenuItem(name: "BLUE LAB MOJITO", smallPrice: 14.0), // Drink
    MenuItem(name: "RED LAB MOJITO", smallPrice: 14.0), // Drink
    MenuItem(name: "WATER", smallPrice: 2.0), // Drink
    ],
  ),
  Truck(
    "6",
    name: "اورا",
    category: "اكل",
    district: "البساتين",
    imagePath: "assets/images/Aura.png",
    description: "عربة لبيع الطعام المتنوع",
    workingHours: "6:00PM - 4:30AM",
    locationUrl: "https://maps.app.goo.gl/rCrgXH1hitvmHcPa7",
    menu: [
    MenuItem(name: "سجنتشر باستا", smallPrice: 22.0, largePrice: 27.0),
    MenuItem(name: "بينا باستا", smallPrice: 20.0, largePrice: 25.0),
    MenuItem(name: "ترافل باستا", smallPrice: 22.0, largePrice: 26.0),
    MenuItem(name: "ذره بالشيتوس", smallPrice: 15.0),  // سعر واحد فقط
    MenuItem(name: "ذره بالدوريتوس", smallPrice: 15.0), // سعر واحد فقط
    MenuItem(name: "سجنتشر أورّا", smallPrice: 12.0, largePrice: 18.0),
    MenuItem(name: "عصير ليمون نعناع", smallPrice: 12.0, largePrice: 15.0),
    MenuItem(name: "عصير بطيخ", smallPrice: 12.0, largePrice: 15.0),
    MenuItem(name: "موهيتو باشن فروت", smallPrice: 12.0, largePrice: 15.0),
    MenuItem(name: "موهيتو فراولة", smallPrice: 12.0, largePrice: 15.0),
    MenuItem(name: "موهيتو بطيخ", smallPrice: 12.0, largePrice: 15.0),
    MenuItem(name: "سوفليه", smallPrice: 13.0),  // سعر واح
    ],
  ),
  Truck(
    "7",
    name: "بالحب",
    category: "شاي",
    district: "المرجان",
    imagePath: "assets/images/Bel Hob.png",
    description: "عربة لبيع الشاي بانواعه لكن ليس هناك أسعار محددة انت من تحدد السعر المناسب للمشروب",
    workingHours: "8:30PM-3:00AM",
    locationUrl: "https://maps.app.goo.gl/9LAaB5kGBBbCsX4X9",
    menu: [
      // MenuItem(name: "Chicken Taco", smallPrice: 4.0),
      // MenuItem(name: "Beef Taco", smallPrice: 4.5),
      // MenuItem(name: "Nachos", smallPrice: 3.5),
    ],
  ),
  Truck(
        "8",

    name: "البراد" ,
    category: "شاي",
    district: "المحمدية",
    imagePath: "assets/images/Al barad.png",
    description: "عربة تقدم شاي الجمر المييز ومجموعه متنوعه من المشروبات الساخنة ",
    workingHours: "4:00PM-5:00AM",
    locationUrl: "https://maps.app.goo.gl/5cUzcHUVcjiRt5wy5",
    menu: [
      MenuItem(name: "شاي البراد", smallPrice: 5.0),
    MenuItem(name: "شاي مغربي", smallPrice: 5.0),
    MenuItem(name: "شاي كرك", smallPrice: 6.0),
    MenuItem(name: "قهوة عربي", smallPrice: 5.0),
    MenuItem(name: "قهوة فرنسي", smallPrice: 5.0),
    MenuItem(name: "قهوة تركي", smallPrice: 5.0),
    MenuItem(name: "قهوة تركي بالحليب", smallPrice: 7.0),
    MenuItem(name: "سحلب", smallPrice: 6.0),
    MenuItem(name: "موهيتو كورد", smallPrice: 11.0),
    MenuItem(name: "موهيتو سفن أب", smallPrice: 9.0),
    MenuItem(name: "ماء", smallPrice: 1.0),
    MenuItem(name: "كيكة البراد", smallPrice: 3.0),
    MenuItem(name: "بانكيك", smallPrice: 8.0),
    MenuItem(name: "كرواسون", smallPrice: 6.0),
    MenuItem(name: "كوكيز", smallPrice: 6.0),
    ],
  ),
  Truck(
        "9",  
    name: "pina",
    category: "حلى",
    district: "المحمدية",
    imagePath: "assets/images/pina.png",
    description: "Tropical twist on every street",
    workingHours: "sat-thu:9:00PM-3:30AM \ fri:10:30PM-3:30AM",
    locationUrl: "https://maps.app.goo.gl/PuwjjLiYvMrtvBUj9",
    menu: [
      MenuItem(name: "Pürple", smallPrice: 21.99),
    MenuItem(name: "Tropi Twist", smallPrice: 21.99),
    MenuItem(name: "Bite Me", smallPrice: 21.99),
    MenuItem(name: "Piña Pops", smallPrice: 29.99),
    ],
  ),
  Truck(
        "10", 
    name: "بليلة وسحلب ",
    category: "اكل",
    district: "المحمدية",
    imagePath: "assets/images/Balila Sahlab.png",
    description: "عربة لبيع البليلة والسحلب",
    workingHours: "4:30PM-12:30AM",
    locationUrl: "https://maps.app.goo.gl/Yyzz6K5gfgGYbc3v9",
    menu: [
     MenuItem(name: "بليلة - علب", smallPrice: 5.0, mediumPrice: 7.0, largePrice: 10.0),
  MenuItem(name: "بليلة - قدر", smallPrice: 75.0, mediumPrice: 100.0, largePrice: 100.0),

  MenuItem(name: "سحلب", smallPrice: 7.0, mediumPrice: 10.0, largePrice: 15.0),
  MenuItem(name: "قهوة لوز", smallPrice: 7.0, mediumPrice: 10.0, largePrice: 15.0),

  MenuItem(name: "سولتد كراميل", smallPrice: 10.0, largePrice: 15.0),
  MenuItem(name: "فانيلا", smallPrice: 10.0, largePrice: 15.0),

  MenuItem(name: "عصير برتقال", smallPrice: 8.0, largePrice: 10.0),
  MenuItem(name: "عصير موهيتو", smallPrice: 10.0, largePrice: 15.0),

  MenuItem(name: "ثلاجة كبيرة", smallPrice: 130.0),
  MenuItem(name: "ثلاجة صغيرة", smallPrice: 80.0),
    ],
  ),
  Truck(
    "11"
,    name: "Velvet & Vine",
    category: "حلى",
    district: "المحمدية",
    imagePath: "assets/images/velvet & vine.png",
    description: "عربة لبيع الفراولة بالشوكلاته",
    workingHours: "8:00PM-1:00AM",
    locationUrl: "https://maps.app.goo.gl/ojxQVY3tSBgo6tMb9",
    menu: [
     MenuItem(name: "ماء", smallPrice: 2.0),
  MenuItem(name: "قهوة اليوم", smallPrice: 10.0),

  // Add-ons
  MenuItem(name: "Lotus", smallPrice: 5.0),
  MenuItem(name: "Pretzel", smallPrice: 5.0),
  MenuItem(name: "Banana", smallPrice: 5.0),
  MenuItem(name: "Marshmallows", smallPrice: 5.0),
  MenuItem(name: "Extra Chocolate", smallPrice: 5.0),
    ],
  ),
  Truck(
    "12"
,    name: "كرانشي فرايز",
    category: "اكل",
    district: "المحمدية",
    imagePath: "assets/images/Crunchy Fries.png",
    description: "عربة لبيع البطاطس المقلية مع إضافات متنوعه",
    workingHours: "7:00PM-2:00AM",
    locationUrl: "https://maps.app.goo.gl/mCpVyQtuTcxA6f7g6",
    menu: [
     MenuItem(name: "سجنتشر كرانشي فرايز", smallPrice: 16.0, largePrice: 21.0),
  MenuItem(name: "تشيز فرايز", smallPrice: 11.0, largePrice: 16.0),
  MenuItem(name: "كلاسيك فرايز", smallPrice: 7.0, largePrice: 12.0),

  MenuItem(name: "كرسبي دجاج", smallPrice: 12.0),
  MenuItem(name: "هوت دوق", smallPrice: 12.0),

  MenuItem(name: "ذرة", smallPrice: 0.0),
  MenuItem(name: "فلفل رومي", smallPrice: 0.0),
  MenuItem(name: "بصل أخضر", smallPrice: 0.0),
  MenuItem(name: "لحم", smallPrice: 4.0),
  MenuItem(name: "دجاج", smallPrice: 4.0),
  MenuItem(name: "جبنة", smallPrice: 4.0),
  MenuItem(name: "بيبروني", smallPrice: 4.0),
  MenuItem(name: "رانش", smallPrice: 4.0),
  MenuItem(name: "بصل", smallPrice: 2.0),

  MenuItem(name: "مشروب غازي", smallPrice: 3.0),
  MenuItem(name: "ماء", smallPrice: 2.0),

  // Sweet - الحل
  MenuItem(name: "بطاطا حلوة كراميل", smallPrice: 10.0),
  MenuItem(name: "بطاطا حلوة كريم", smallPrice: 10.0),
    ],
  ),
  Truck(
    "13",
    name: "Get Wing",
    category: "اكل",
    district: "المحمدية",
    imagePath: "assets/images/ger wings.png",
    description: "عربة لبيع اجنحة الدجاج بنكهات متعددة",
    workingHours: "5:00PM-3:00AM",
    locationUrl: "https://maps.app.goo.gl/oBWJLsNddeP8H8e5A",
    menu: [
    MenuItem(name: "٥ قطع بدون عظم + بطاطس مقلية + صوص الرانش", smallPrice: 20.0),
  MenuItem(name: "١٠ قطع بدون عظم + بطاطس مقلية + صوص الرانش", smallPrice: 29.0),

  MenuItem(name: "بافلو صوص", smallPrice: 4.0),
  MenuItem(name: "فلفل بالليمون", smallPrice: 4.0),
  MenuItem(name: "هوني ماسترد", smallPrice: 4.0),
  MenuItem(name: "مانجو هايبينيرو", smallPrice: 4.0),
  MenuItem(name: "باربكيو", smallPrice: 4.0),
  MenuItem(name: "ثوم بالبارميزان", smallPrice: 4.0),

  MenuItem(name: "صوص الرانش", smallPrice: 3.0),
  MenuItem(name: "آيس تي خوخ", smallPrice: 12.0),
  MenuItem(name: "ماء", smallPrice: 1.0),

  // MenuItem(name: "إضافة أي صوص", smallPrice: 4.0),
    ],
  ),
  Truck(
    "14",
    name: "it's coated",
    category: "حلى",
    district: "المحمدية",
    imagePath: "assets/images/it_s coated.png",
    description: "عربة لبيع الفراولة المغطى بالشوكلاته",
    workingHours: "MON-SAT: 8:00PM-2:00AM  / SUN: CLOSED",
    locationUrl: "https://maps.app.goo.gl/pJU3qaekAxjt6rSB6",
    menu: [
      // MenuItem(name: "Chicken Taco", smallPrice: 4.0),
      // MenuItem(name: "Beef Taco", smallPrice: 4.5),
      // MenuItem(name: "Nachos", smallPrice: 3.5),
    ],
  ),
  Truck(
    "15",
    name: "بوحمد",
    category: "اكل",
    district: "ابحر الشمالية",
    imagePath: "assets/images/Bu Hamad.png",
    description: "عربة لبيع الشباتي والكرك",
    workingHours: "6:00AM-6:00PM",
    locationUrl: "https://maps.app.goo.gl/vW6VPs82CAJoHcx76",
    menu: [
     MenuItem(name: "دبل جبنة", smallPrice: 12.0),
  MenuItem(name: "جبنة كرفت", smallPrice: 10.0),
  MenuItem(name: "زبدة الفول السوداني", smallPrice: 12.0),

  // بوكس اللّمة
  MenuItem(name: "بوكس كبير يحتوي على تشكيلة شبـاتي بوحمد", smallPrice: 95.0),

  // تغميسة بوحمد
  MenuItem(name: "تشمل صوصات مختلفة + خبز شبـاتي", smallPrice: 24.0),

  // Sandwiches - شبـاتي
  MenuItem(name: "سادة", smallPrice: 3.0),
  MenuItem(name: "لبنة", smallPrice: 3.0),
  MenuItem(name: "لبنة و زعتر", smallPrice: 4.0),
  MenuItem(name: "جبنة", smallPrice: 4.0),
  MenuItem(name: "جبنة سايلة", smallPrice: 5.0),
  MenuItem(name: "جبنة كرفت", smallPrice: 6.0),
  MenuItem(name: "جبنة و نوتيلا", smallPrice: 7.0),
  MenuItem(name: "جبنة و عسل", smallPrice: 7.0),
  MenuItem(name: "مسقطية", smallPrice: 5.0),
  MenuItem(name: "بطاطس", smallPrice: 5.0),
  MenuItem(name: "بيض مسلوق", smallPrice: 6.0),
  MenuItem(name: "بيض شكشوكة", smallPrice: 6.0),
  MenuItem(name: "بيض مقلي مع بطاطس", smallPrice: 7.0),
  MenuItem(name: "حلاوة شبـاتي", smallPrice: 6.0),
  MenuItem(name: "حلاوة شبـاتي مع زبدة الفول السوداني", smallPrice: 7.0),
  MenuItem(name: "تونة", smallPrice: 8.0),
  MenuItem(name: "كبدة", smallPrice: 10.0),
  MenuItem(name: "دجاج", smallPrice: 10.0),
  MenuItem(name: "هوت دوق", smallPrice: 10.0),
  MenuItem(name: "نقانق", smallPrice: 10.0),
  MenuItem(name: "كبدة مع نوتيلا", smallPrice: 12.0),

  // وجبات
  MenuItem(name: "فسحة", smallPrice: 7.0),
  MenuItem(name: "كبسولة", smallPrice: 9.0),
  MenuItem(name: "تركي مان", smallPrice: 11.0),

  // Drinks - المشروبات
  MenuItem(name: "مشروبات غازية", smallPrice: 3.0),
  MenuItem(name: "مياه", smallPrice: 1.0),
  MenuItem(name: "ريدبول", smallPrice: 8.0),

  // كرك
  MenuItem(name: "كوب صغير", smallPrice: 4.0),
  MenuItem(name: "كوب كبير", smallPrice: 5.0),
    ],
  ),
  Truck(
    "16",
    name: "Mr.potato",
    category: "اكل",
    district: "ابحر الشمالية",
    imagePath: "assets/images/mr.potato.png",
    description: "عربة لبيع البطاطس المقلية مع إضافات متنوعه",
    workingHours: "5:30PM-1:00AM",
    locationUrl: "https://maps.app.goo.gl/yWZW1AYrJMt3kYqX7",
    menu: [
       MenuItem(name: "BIG FRIES", smallPrice: 10.0),
  MenuItem(name: "SMALL FRIES", smallPrice: 5.0),
    ],
  ),
  Truck(
    "17",
    name: "كوكيز فرنزي",
    category: "حلى",
    district: "ابحر الشمالية",
    imagePath: "assets/images/Cookies Frenzy.png",
    description: "عربة لبيع الكوكيز",
    workingHours: "7:30PM-10:30PM",
    locationUrl: "https://maps.app.goo.gl/u5MKyyDduncaiYkN7",
    menu: [
      // MenuItem(name: "Chicken Taco", smallPrice: 4.0),
      // MenuItem(name: "Beef Taco", smallPrice: 4.5),
      // MenuItem(name: "Nachos", smallPrice: 3.5),
    ],
  ),
  Truck(
    "18",
    name: "جمرة غضى",
    category: "شاي",
    district: "ابحر الشمالية",
    imagePath: "assets/images/Jamrat Ghada.png",
    description: "عربة لبيع الشاي",
    workingHours: "5:00PM-5:00AM",
    locationUrl: "https://maps.app.goo.gl/mbZZkFRySmWeebLm6",
    menu: [
       MenuItem(name: "شاي جمر", smallPrice: 4.0, largePrice: 5.0),
  MenuItem(name: "شاي عراقي", smallPrice: 5.0, largePrice: 6.0),
  MenuItem(name: "شاي مغربي", smallPrice: 5.0, largePrice: 6.0),
  MenuItem(name: "طائفي", smallPrice: 4.0, largePrice: 5.0),
  MenuItem(name: "كرك", smallPrice: 5.0, largePrice: 6.0),

  // حليب
  MenuItem(name: "حليب بالزنجبيل", smallPrice: 5.0, largePrice: 6.0),
  MenuItem(name: "ليمون بالزنجبيل", smallPrice: 5.0, largePrice: 6.0),
  MenuItem(name: "اناناس بالزنجبيل", smallPrice: 5.0, largePrice: 6.0),
  MenuItem(name: "قهوة سعودية", smallPrice: 6.0, largePrice: 7.0),
  MenuItem(name: "قهوة تركية", smallPrice: 6.0, largePrice: 7.0),
  MenuItem(name: "قهوة فرنسية", smallPrice: 7.0, largePrice: 8.0),
  MenuItem(name: "سحلب", smallPrice: 6.0, largePrice: 7.0),

  MenuItem(name: "موهبتو", smallPrice: 10.0 ),
  MenuItem(name: "آيس تي", smallPrice: 10.0 ),
    ],
  ),
 
];
