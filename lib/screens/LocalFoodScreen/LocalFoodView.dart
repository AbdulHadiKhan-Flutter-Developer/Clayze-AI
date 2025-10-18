// ignore_for_file: use_build_context_synchronously, use_key_in_widget_constructors, must_be_immutable

import 'package:flutter/material.dart';
import 'package:foodcalorietracker/constant/AppAssets.dart';
import 'package:foodcalorietracker/constant/AppColor.dart';
import 'package:foodcalorietracker/data/local/dbhelper.dart';
import 'package:foodcalorietracker/screens/LocalFoodScreen/LocalFoodController.dart';
import 'package:foodcalorietracker/screens/SettingScreen/SettingController.dart';
import 'package:foodcalorietracker/widgets/AppWidgets.dart';
import 'package:get/get.dart';

import '../../constant/FontFamily.dart';

class LocalFoodView extends GetView<LocalFoodController> {
  Dbhelper? dbref = Dbhelper.getinstance;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.theme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: context.theme.scaffoldBackgroundColor,
        leading: AppWidgets.backButton(context, () {
          Get.back();
        }),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 15),
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 119, 255, 8),
              ),
              onPressed: () async {
                final settings = Get.find<SettingController>();

                if (!settings.isPremium.value) {
                  showPaywall(context);
                  return;
                }

                final suggestion = await controller.mockAISuggest();

                showDialog(
                  context: context,
                  builder: (ctx) {
                    return AlertDialog(
                      title: Text(
                        "AI Suggestion",
                        style: TextStyle(
                          color: const Color.fromARGB(255, 119, 255, 8),
                        ),
                      ),
                      content: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text("Meal: ${suggestion["name"]}"),
                          Text("Calories: ${suggestion["kcal"]} kcal"),
                          Text("Protein: ${suggestion["protein"]} g"),
                          Text("Carbs: ${suggestion["carbs"]} g"),
                          Text("Fat: ${suggestion["fat"]} g"),
                        ],
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(ctx),
                          child: Text(
                            "Cancel",
                            style: TextStyle(
                              color: const Color.fromARGB(255, 119, 255, 8),
                            ),
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            controller.onAddButton(
                              context,
                              FoodItem(
                                name: suggestion["name"],
                                quantity: "1 serving",
                                calories: suggestion["kcal"],
                                protein: suggestion["protein"],
                                carbs: suggestion["carbs"],
                                fats: suggestion["fat"],
                              ),
                            );
                            Navigator.pop(ctx);
                          },
                          child: Text(
                            "Add",
                            style: TextStyle(
                              color: const Color.fromARGB(255, 119, 255, 8),
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                );
              },
              icon: Icon(Icons.lightbulb, color: Colors.white),
              label: Text("AI Suggest", style: TextStyle(color: Colors.white)),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.only(
          left: 8,
          right: 8,
          top: 8,
          bottom: MediaQuery.of(context).padding.bottom,
        ),
        child: GetBuilder<LocalFoodController>(
          builder: (controller) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Quick Add',
                  style: TextStyle(
                    color: const Color.fromARGB(255, 119, 255, 8),
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 5),
                Obx(() {
                  if (controller.recentMeals.isEmpty) {
                    return Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        "No recent meals yet",
                        style: context.textTheme.bodyMedium,
                      ),
                    );
                  }
                  return SizedBox(
                    height: 60,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: controller.recentMeals.length,
                      itemBuilder: (context, index) {
                        final meal = controller.recentMeals[index];
                        return GestureDetector(
                          onTap: () {
                            controller.onAddButton(
                              context,
                              FoodItem(
                                name: meal[Dbhelper.recentcolumnmealname],
                                calories:
                                    meal[Dbhelper.recentcolumnmealcalories],
                                carbs: meal[Dbhelper.recentcolumnmealcarbs],
                                protein: meal[Dbhelper.recentcolummealprotien],
                                quantity:
                                    meal[Dbhelper.recentcolumnmealquantity],
                                fats: meal[Dbhelper.recentcolumnmealfats],
                              ),
                            );
                          },
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Container(
                              decoration: BoxDecoration(
                                color: const Color.fromARGB(255, 119, 255, 8),
                                borderRadius: BorderRadius.circular(15),
                              ),
                              child: Padding(
                                padding: EdgeInsets.all(5),
                                child: Column(
                                  children: [
                                    Text(
                                      meal[Dbhelper.recentcolumnmealname],
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 11,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Text(
                                      'Calorie: ${meal[Dbhelper.recentcolumnmealcalories]}',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 9,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  );
                }),

                Padding(
                  padding: const EdgeInsets.all(10),
                  child: TextField(
                    style: TextStyle(
                      color: context.theme.scaffoldBackgroundColor,
                      fontFamily: poppins,
                      fontWeight: FontWeight.w500,
                    ),
                    onTapOutside: (event) {
                      FocusScope.of(context).unfocus();
                    },
                    controller: controller.textController,
                    onChanged: (value) {
                      controller.textController.text = value;
                      controller.searchFilter(controller.textController.text);
                      controller.update();
                    },
                    minLines: 1,
                    maxLines: 4,
                    keyboardType: TextInputType.multiline,
                    decoration: InputDecoration(
                      prefixIcon: Icon(
                        Icons.search,
                        color: context.theme.focusColor,
                      ),
                      fillColor: context.theme.primaryColor,
                      filled: true,
                      hintText: 'Search by Food Name/Dish'.tr,
                      constraints: const BoxConstraints(
                        minHeight: 30,
                        maxWidth: double.infinity,
                      ),
                      hintStyle: TextStyle(
                        color: context.theme.scaffoldBackgroundColor,
                        fontWeight: FontWeight.w500,
                        fontSize: 16,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(
                          color: Colors.grey.withOpacity(0.3),
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(color: context.theme.focusColor),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(
                          color: Colors.grey.withOpacity(0.3),
                        ),
                      ),
                    ),
                  ),
                ),

                Expanded(
                  child: ListView.builder(
                    itemCount: controller.filteredItems.length,
                    itemBuilder: (context, index) {
                      var item = controller.filteredItems[index];
                      return ListTile(
                        title: Text(
                          controller.filteredItems[index].name,
                          style: context.textTheme.titleSmall,
                        ),
                        subtitle: Text(
                          controller.filteredItems[index].quantity,
                          style: TextStyle(fontFamily: poppins, fontSize: 16),
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              "${controller.filteredItems[index].calories} Cal",
                              style: TextStyle(
                                color: AppColor.grey,
                                fontFamily: poppins,
                                fontSize: 14,
                              ),
                            ).paddingOnly(right: 10),
                            GestureDetector(
                              onTap: () async {
                                controller.onAddButton(
                                  context,
                                  controller.filteredItems[index],
                                );
                                dbref!.addrecentmeal(
                                  name: item.name,
                                  calorie: item.calories,
                                  fats: item.fats,
                                  carbs: item.carbs,
                                  protein: item.protein,
                                  quantity: item.quantity,
                                );
                                controller.recentMeals.value =
                                    await dbref!.fetchrecentmeal();
                              },
                              child: Image.asset(
                                AppAssets.moreIcon,
                                color: context.theme.focusColor,
                                height: 26,
                                width: 26,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  void showPaywall(BuildContext context) {
    showDialog(
      context: context,

      builder: (ctx) {
        return AlertDialog(
          title: Text(
            "Go Premium",
            style: TextStyle(color: const Color.fromARGB(255, 119, 255, 8)),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text("Unlock premium features:"),
              SizedBox(height: 8),
              Text("• AI meal suggestions"),
              Text("• Unlimited history"),
              Text("• Priority support"),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text(
                "Close",
                style: TextStyle(color: const Color.fromARGB(255, 119, 255, 8)),
              ),
            ),
          ],
        );
      },
    );
  }
}
