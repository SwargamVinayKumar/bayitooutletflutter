import 'package:bayitooutlet/components/custom_textfield.dart';
import 'package:bayitooutlet/components/quick_action_card.dart';
import 'package:bayitooutlet/pages/add_seat_page.dart';
import 'package:bayitooutlet/pages/amenities_page.dart';
import 'package:bayitooutlet/utils/custom_color.dart';
import 'package:bayitooutlet/utils/state_ful_wrapper.dart';
import 'package:bayitooutlet/viewModel/table_view_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

import '../components/custom_gradient_button.dart';
import '../components/seat_counter_component.dart';

class CreateTablePage extends StatefulWidget {
  const CreateTablePage({super.key});

  @override
  State<CreateTablePage> createState() => _CreateTablePageState();
}

class _CreateTablePageState extends State<CreateTablePage> {
  final TableViewModel tableViewModel = Get.find<TableViewModel>();
  final ImagePicker picker = ImagePicker();

  final List<Map<String, dynamic>> categories = [
    {
      "title": "Corner Table",
      "value":"Corner",
      "icon": Icons.table_bar_outlined,
    },
    {
      "title": "Middle Table",
      "value":"Middle",
      "icon": Icons.deck_outlined,
    },
    {
      "title": "Ventilation Table",
      "value":"Ventilation",
      "icon": Icons.window_sharp,
    },
    {
      "title": "Stress Free Table",
      "value":"Stress Free",
      "icon": Icons.coffee_outlined,
    },
    {
      "title": "Luxury table",
      "value":"Luxury",
      "icon": Icons.star_border_purple500_outlined,
    },
    {
      "title": "Family Table",
      "value":"Family",
      "icon": Icons.family_restroom,
    },
    {
      "title": "Photography Table",
      "value":"Photography",
      "icon": Icons.camera,
    },
    {
      "title": "Work Table",
      "value":"Work",
      "icon": Icons.laptop,
    },
    {
      "title": "Business Table",
      "value":"Business",
      "icon": Icons.handshake,
    },
    {
      "title": "Study Table",
      "value":"Study",
      "icon": Icons.book,
    },
    {
      "title": "Sofa Type Table",
      "value":"Sofa Type",
      "icon": Icons.chair,
    },
    {
      "title": "Date & Couple Table",
      "value":"Date & Couple",
      "icon": Icons.deck_outlined,
    },
    {"title": "SocialMedia Table", "value": "SocialMedia", "icon": Icons.deck_outlined},


    {"title": "Kids Table", "value": "Kids", "icon": Icons.deck_outlined},
    {"title": "Global Guest Table", "value": "Global Guest", "icon": Icons.deck_outlined},
  ];

  @override
  Widget build(BuildContext context) {
    return StatefulWrapper(
      onInit: (){
        tableViewModel.selectedAmenities.clear();
        tableViewModel.vip.value = false;
        tableViewModel.party99.value = false;
      },
      child: Scaffold(
        backgroundColor: const Color(0xffF8F8F8),
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          centerTitle: true,
          leading: IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(
              Icons.arrow_back_ios_new,
              color: Colors.black,
              size: 20,
            ),
          ),
          title: const Text(
            "Create Table",
            style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.w700,
              fontSize: 20,
            ),
          ),
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 24),
                const Text(
                  "Table Name",
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 8),
                CustomTextFieldComponent(
                  hintText: "Table Name",
                  textController: tableViewModel.tableNumberController,
                ),
                const SizedBox(height: 12),
                const Text(
                  "Description (Optional)",
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 8),
                CustomTextFieldComponent(
                  hintText: "Description",
                  textController: tableViewModel.descriptionController,
                ),
                const SizedBox(height: 18),
                const Text(
                  "Vip Table",
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 8),
                Obx(() => InkWell(
                  onTap: (){
                    tableViewModel.vip.value = !tableViewModel.vip.value;
                  },
                    child: Container(width: 120,height: 70,decoration: BoxDecoration(borderRadius: BorderRadius.circular(20),color: tableViewModel.vip.value == true ? CustomColors.secondary : CustomColors.primary),child: Center(child: Image.asset("assets/images/VIP.png",width: 100,height: 50,)),))),
                const SizedBox(height: 12),
                const Text(
                  "Party99 Table",
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 8),
                Obx(() => InkWell(
                    onTap: (){
                      tableViewModel.party99.value = !tableViewModel.party99.value;
                    },
                    child: Container(width: 120,height: 70,decoration: BoxDecoration(borderRadius: BorderRadius.circular(20),color: tableViewModel.party99.value == true ? CustomColors.secondary : CustomColors.primary),child: Center(child: Image.asset("assets/images/party99_tag.png",width: 100,height: 50,)),))),
                const SizedBox(height: 12),
                const Text(
                  "Category",
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: List.generate(
                    categories.length,
                        (index) {
                      return SizedBox(
                        width: (MediaQuery.of(context).size.width - 60) / 3,
                        child: Obx(() => QuickActionCard(
                          title: categories[index]["title"],
                          asset: categories[index]["value"],
                          icon: Icons.table_bar,
                          isSelected: tableViewModel.selectedCategory.value == categories[index]["value"],
                          onTap: () {
                            tableViewModel.selectedCategory.value = categories[index]["value"];
                          },
                        )),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  "Table Images",
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 8),
                SizedBox(
                  height: 100,
                  child: Obx(() => ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: tableViewModel.tableImages.length + 1,
                    itemBuilder: (context, index) {
                      if (index == tableViewModel.tableImages.length) {
                        return GestureDetector(
                          onTap: () async {
                            final List<XFile> images = await picker.pickMultiImage();
                            if (images.isNotEmpty) {
                              tableViewModel.tableImages.addAll(images.map((e) => File(e.path)));
                            }
                          },
                          child: Container(
                            width: 100,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: Colors.grey.shade300),
                            ),
                            child: const Icon(Icons.add_a_photo, color: Colors.grey),
                          ),
                        );
                      }
                      return Stack(
                        children: [
                          Container(
                            width: 100,
                            margin: const EdgeInsets.only(right: 10),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              image: DecorationImage(
                                image: FileImage(tableViewModel.tableImages[index]),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          Positioned(
                            top: 5,
                            right: 15,
                            child: GestureDetector(
                              onTap: () => tableViewModel.tableImages.removeAt(index),
                              child: Container(
                                decoration: const BoxDecoration(color: Colors.black54, shape: BoxShape.circle),
                                padding: const EdgeInsets.all(4),
                                child: const Icon(Icons.close, color: Colors.white, size: 18),
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  )),
                ),
                const SizedBox(height: 18),
                const Text(
                  "Amenities",
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 8),
                InkWell(
                  onTap: () => Get.to(() => const AmenitiesPage(type: "table")),
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.apps, color: CustomColors.primary),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Obx(() => Text(
                            tableViewModel.selectedAmenities.isEmpty
                                ? "Select Amenities"
                                : "${tableViewModel.selectedAmenities.length} Amenities Selected",
                            style: const TextStyle(fontWeight: FontWeight.w500),
                          )),
                        ),
                        const Icon(Icons.arrow_forward_ios, size: 16),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                const Text(
                  "Capacity (Seats)",
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
                Obx(() => SeatCounterComponent(
                  value: tableViewModel.seatCount.value,
                  min: 1,
                  max: 20,
                  onChanged: (value) {
                    tableViewModel.seatCount.value = value;
                  },
                )),
                const SizedBox(height: 12),
                CustomGradientButton(
                  title: "Add Seats",
                  onTap: () {
                    if(tableViewModel.tableNumberController.text.trim().isEmpty){
                      Get.snackbar('Success', "Please enter table name");
                      return;
                    }
                    if(tableViewModel.tableImages.isEmpty){
                      Get.snackbar('Success', "Add at least one table image");
                      return;
                    }
                    Get.to(() => const AddSeatPage());
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
